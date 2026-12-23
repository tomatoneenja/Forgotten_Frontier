--!strict
--[[
	Server-authoritative NPC merchant buy/sell. Prices from Merchants defs; never trust client prices.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local Merchants = require(ReplicatedStorage.Shared.definitions.Merchants)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "MerchantService"

local MerchantService = {}
MerchantService.__index = MerchantService

function MerchantService.new(deps: {
	profileService: any,
	inventoryService: any,
	transactionService: any,
	lootService: any,
	interactionService: any,
	remoteGate: any,
	merchantActionRemote: RemoteEvent,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_tx = deps.transactionService,
		_loot = deps.lootService,
		_interaction = deps.interactionService,
		_gate = deps.remoteGate,
		_action = deps.merchantActionRemote,
		_feedback = deps.feedbackRemote,
		_recent = {} :: { [string]: number },
	}, MerchantService)
	return self
end

function MerchantService:_tokenSeen(player: Player, token: string): boolean
	local key = tostring(player.UserId) .. ":" .. token
	local t = os.clock()
	local seen = self._recent[key]
	if seen and (t - seen) < 30 then
		return true
	end
	self._recent[key] = t
	return false
end

function MerchantService:_catalog(merchantId: string): any
	local merchant = Merchants.get(merchantId)
	if merchant == nil then
		return nil
	end
	local stock = {}
	for _, entry in ipairs(merchant.stock) do
		local def = Items.get(entry.definitionId)
		table.insert(stock, {
			definitionId = entry.definitionId,
			displayName = if def then def.displayName else entry.definitionId,
			buyPrice = entry.buyPrice,
			rarity = if def then def.rarity else "Common",
		})
	end
	return {
		merchantId = merchant.id,
		displayName = merchant.displayName,
		stock = stock,
	}
end

function MerchantService:Start()
	self._interaction:RegisterHandler("Merchant", function(_player, info, _action)
		local merchantId = info.definitionId
		if typeof(merchantId) ~= "string" or not Merchants.isValid(merchantId) then
			return Result.publicErr(Result.Codes.INVALID_TARGET)
		end
		local catalog = self:_catalog(merchantId)
		if catalog == nil then
			return Result.publicErr(Result.Codes.INVALID_TARGET)
		end
		return Result.ok(catalog)
	end)

	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)
end

function MerchantService:Buy(player: Player, merchantId: string, definitionId: string, quantity: number, interactId: string?): Result.Result<boolean>
	quantity = math.floor(quantity)
	if quantity < 1 or quantity > 50 then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	if not Merchants.isValid(merchantId) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if typeof(interactId) ~= "string" then
		return Result.publicErr(Result.Codes.OUT_OF_RANGE)
	end
	local info = self._interaction:Get(interactId)
	if info == nil or info.interactType ~= "Merchant" or info.definitionId ~= merchantId then
		return Result.publicErr(Result.Codes.OUT_OF_RANGE)
	end
	local prox = self._interaction:ValidateProximity(player, info)
	if not prox.ok then
		return prox
	end
	local unitPrice = Merchants.getBuyPrice(merchantId, definitionId)
	if unitPrice == nil then
		return Result.publicErr(Result.Codes.INVALID_ITEM)
	end
	local total = unitPrice * quantity
	if not self._inventory:CanAdd(player, definitionId, quantity) then
		return Result.publicErr(Result.Codes.INVENTORY_FULL)
	end
	local spent = self._tx:SpendPrimary(player, total, nil)
	if not spent.ok then
		return spent :: any
	end
	local granted = self._tx:GrantItems(player, { { definitionId = definitionId, quantity = quantity } }, nil, true)
	if not granted.ok then
		-- Refund on grant failure
		self._tx:GrantPrimary(player, total, nil)
		return granted
	end
	local bought = self._profiles:GetProfile(player)
	if bought then
		bought.data.progressFlags = bought.data.progressFlags or {}
		bought.data.progressFlags.merchant_bought = true
		self._profiles:MarkDirty(player)
	end
	self._inventory:PushSnapshot(player)
	if typeof(self._profiles.PushReadySnapshot) == "function" then
		self._profiles:PushReadySnapshot(player)
	end
	Logger.info(SCOPE, string.format(
		"Buy user=%d merchant=%s item=%s qty=%d cost=%d",
		player.UserId,
		merchantId,
		definitionId,
		quantity,
		total
	))
	return Result.ok(true)
end

function MerchantService:Sell(player: Player, instanceId: string, interactId: string?): Result.Result<number>
	if typeof(interactId) == "string" then
		local info = self._interaction:Get(interactId)
		if info == nil or info.interactType ~= "Merchant" then
			return Result.publicErr(Result.Codes.OUT_OF_RANGE)
		end
		local prox = self._interaction:ValidateProximity(player, info)
		if not prox.ok then
			return prox
		end
	end
	return self._loot:SellItem(player, instanceId)
end

function MerchantService:_onAction(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "MerchantAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		local keys = Validate.maxKeys(p, 8)
		if not keys.ok then
			return keys
		end
		local action = Validate.stringField(p, "action", 1, 24)
		if not action.ok then
			return action
		end
		local token = Validate.stringField(p, "clientToken", 1, 64)
		if not token.ok then
			return token
		end
		return { ok = true }
	end)
	if not admitted.ok then
		return
	end
	if not self._profiles:IsReady(player) then
		return
	end
	if self:_tokenSeen(player, payload.clientToken) then
		return
	end

	local action = payload.action
	local result: Result.Result<any>
	if action == "Buy" then
		result = self:Buy(
			player,
			payload.merchantId,
			payload.definitionId,
			payload.quantity or 1,
			payload.interactId
		)
	elseif action == "Sell" then
		result = self:Sell(player, payload.instanceId, payload.interactId)
	elseif action == "Catalog" then
		local catalog = self:_catalog(payload.merchantId)
		result = if catalog then Result.ok(catalog) else Result.publicErr(Result.Codes.INVALID_TARGET)
	else
		result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end

	if self._feedback then
		if result.ok then
			if action == "Buy" then
				self._feedback:FireClient(player, { kind = "Toast", text = "Purchased" })
			elseif action == "Sell" then
				self._feedback:FireClient(player, { kind = "Toast", text = "Sold" })
			end
		else
			self._feedback:FireClient(player, {
				kind = "Toast",
				text = tostring(result.message or result.code or "Trade failed"),
			})
		end
	end
end

function MerchantService:ResetPlayer(player: Player)
	local prefix = tostring(player.UserId) .. ":"
	for key in pairs(self._recent) do
		if string.sub(key, 1, #prefix) == prefix then
			self._recent[key] = nil
		end
	end
end

return MerchantService
