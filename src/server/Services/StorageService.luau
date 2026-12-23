--!strict
--[[
	Personal storage. Inventory stays at 20. Server-authoritative deposit/withdraw.
]]

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Result = require(ReplicatedStorage.Shared.Result)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local StorageService = {}
StorageService.__index = StorageService

function StorageService.new(deps: {
	profileService: any,
	inventoryService: any,
	interactionService: any,
	remoteGate: any,
	actionRemote: RemoteEvent,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_interaction = deps.interactionService,
		_gate = deps.remoteGate,
		_action = deps.actionRemote,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
	}, StorageService)
	return self
end

function StorageService:_bank(player: Player)
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return nil, nil
	end
	if active.data.inventory.bank == nil then
		active.data.inventory.bank = { items = {} }
	end
	return active, active.data.inventory.bank
end

function StorageService:_canStore(player: Player, item, def): boolean
	if def == nil then
		return false
	end
	if def.category == "Quest" or def.isUnique or def.bindOnPickup or item.boundToUserId ~= nil then
		return false
	end
	if self._inventory:IsEquipped(player, item.instanceId) then
		return false
	end
	return true
end

function StorageService:_slotsUsed(bank): number
	return #bank.items
end

function StorageService:TryAdd(player: Player, definitionId: string, quantity: number): Result.Result<boolean>
	local active, bank = self:_bank(player)
	if active == nil or bank == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local def = Items.get(definitionId)
	if def == nil or def.category == "Quest" or def.isUnique or def.bindOnPickup then
		return Result.publicErr(Result.Codes.ITEM_BOUND)
	end
	local remaining = quantity
	if def.stackLimit > 1 then
		for _, item in ipairs(bank.items) do
			if item.definitionId == definitionId and item.quantity < def.stackLimit then
				local add = math.min(def.stackLimit - item.quantity, remaining)
				item.quantity += add
				remaining -= add
				if remaining <= 0 then
					break
				end
			end
		end
	end
	while remaining > 0 do
		if self:_slotsUsed(bank) >= Config.BANK_CAPACITY then
			return Result.publicErr(Result.Codes.STORAGE_FULL)
		end
		local stack = math.min(remaining, def.stackLimit)
		table.insert(bank.items, {
			instanceId = HttpService:GenerateGUID(false),
			definitionId = definitionId,
			quantity = stack,
			acquiredAt = os.time(),
		})
		remaining -= stack
	end
	self._profiles:MarkDirty(player)
	self:Push(player)
	return Result.ok(true)
end

function StorageService:Deposit(player: Player, instanceId: string, quantity: number?): Result.Result<boolean>
	local item = self._inventory:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if not self:_canStore(player, item, def) then
		return Result.publicErr(Result.Codes.ITEM_BOUND)
	end
	local qty = math.floor(quantity or item.quantity)
	if qty < 1 or qty > item.quantity then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	local added = self:TryAdd(player, item.definitionId, qty)
	if not added.ok then
		return added
	end
	return self._inventory:RemoveByInstanceId(player, instanceId, qty)
end

function StorageService:Withdraw(player: Player, instanceId: string, quantity: number?): Result.Result<boolean>
	local active, bank = self:_bank(player)
	if active == nil or bank == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	for i, item in ipairs(bank.items) do
		if item.instanceId == instanceId then
			local qty = math.floor(quantity or item.quantity)
			if qty < 1 or qty > item.quantity then
				return Result.publicErr(Result.Codes.INVALID_QUANTITY)
			end
			if not self._inventory:CanAdd(player, item.definitionId, qty) then
				return Result.publicErr(Result.Codes.INVENTORY_FULL)
			end
			local added = self._inventory:AddItem(player, item.definitionId, qty)
			if not added.ok then
				return added
			end
			item.quantity -= qty
			if item.quantity <= 0 then
				table.remove(bank.items, i)
			end
			self._profiles:MarkDirty(player)
			self:Push(player)
			return Result.ok(true)
		end
	end
	return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
end

function StorageService:Push(player: Player)
	local _, bank = self:_bank(player)
	if bank == nil then
		return
	end
	self._update:FireClient(player, {
		capacity = Config.BANK_CAPACITY,
		used = #bank.items,
		items = bank.items,
	})
end

function StorageService:Start()
	self._interaction:RegisterHandler("Storage", function(player, _info, _action)
		self:Push(player)
		return Result.ok({ openStorage = true })
	end)
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		local admitted = self._gate:Admit(player, "StorageAction", payload, function(p)
			local keys = Validate.maxKeys(p, 6)
			if not keys.ok then
				return keys
			end
			return Validate.stringField(p, "action", 1, 24)
		end)
		if not admitted.ok or not self._profiles:IsReady(player) then
			return
		end
		local result: Result.Result<any>
		local nearStorage = self._interaction:IsNearType(player, "Storage", "npc_hobb_quartermaster")
		if payload.action == "Open" then
			if not nearStorage then
				result = Result.publicErr(Result.Codes.OUT_OF_RANGE)
			else
				self:Push(player)
				result = Result.ok(true)
			end
		elseif payload.action == "Deposit" then
			if not nearStorage or typeof(payload.instanceId) ~= "string" then
				result = Result.publicErr(if nearStorage then Result.Codes.INVALID_PAYLOAD else Result.Codes.OUT_OF_RANGE)
			else
				result = self:Deposit(player, payload.instanceId, payload.quantity)
			end
		elseif payload.action == "Withdraw" then
			if not nearStorage or typeof(payload.instanceId) ~= "string" then
				result = Result.publicErr(if nearStorage then Result.Codes.INVALID_PAYLOAD else Result.Codes.OUT_OF_RANGE)
			else
				result = self:Withdraw(player, payload.instanceId, payload.quantity)
			end
		else
			result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		end
		if self._feedback and not result.ok then
			self._feedback:FireClient(player, { kind = "Toast", text = result.message or result.code })
		end
	end)
	self._profiles:OnProfileReady(function(player, _active)
		self:Push(player)
	end)
end

return StorageService
