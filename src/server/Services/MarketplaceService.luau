--!strict
--[[
	Fixed-price global marketplace. Development DataStore only.
	Settlement is server-authoritative, idempotent, and mailbox-backed for offline sellers.
]]

local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "MarketplaceService"
local KEY = "listings_v1"

local MarketplaceService = {}
MarketplaceService.__index = MarketplaceService

function MarketplaceService.new(deps: {
	profileService: any,
	inventoryService: any,
	transactionService: any,
	interactionService: any,
	remoteGate: any,
	actionRemote: RemoteEvent,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_tx = deps.transactionService,
		_interaction = deps.interactionService,
		_gate = deps.remoteGate,
		_action = deps.actionRemote,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
		_listings = {} :: { [string]: any },
		_store = nil :: any,
		_busy = {} :: { [string]: boolean },
	}, MarketplaceService)
	return self
end

function MarketplaceService:_load()
	if Config.IS_PRODUCTION then
		return
	end
	local ok, store = pcall(function()
		return DataStoreService:GetDataStore(Config.MARKETPLACE_DATASTORE_NAME)
	end)
	if ok then
		self._store = store
		local loaded, data = pcall(function()
			return store:GetAsync(KEY)
		end)
		if loaded and typeof(data) == "table" then
			self._listings = data
		end
	end
end

function MarketplaceService:_save()
	if self._store == nil then
		return
	end
	pcall(function()
		self._store:SetAsync(KEY, self._listings)
	end)
end

function MarketplaceService:_publicListings(filter: string?, category: string?)
	local now = os.time()
	local list = {}
	for id, listing in pairs(self._listings) do
		if listing.status == "open" and (listing.expiresAt or 0) > now then
			local def = Items.get(listing.definitionId)
			local nameOk = filter == nil or filter == "" or (def and string.find(string.lower(def.displayName), string.lower(filter), 1, true))
			local catOk = category == nil or category == "" or (def and def.category == category)
			if nameOk and catOk then
				table.insert(list, {
					listingId = id,
					definitionId = listing.definitionId,
					displayName = if def then def.displayName else listing.definitionId,
					rarity = if def then def.rarity else "Common",
					category = if def then def.category else "Material",
					quantity = listing.quantity,
					price = listing.price,
					sellerName = listing.sellerName or "Adventurer",
					expiresAt = listing.expiresAt,
				})
			end
		end
	end
	return list
end

function MarketplaceService:Push(player: Player, filter: string?, category: string?)
	local active = self._profiles:GetProfile(player)
	self._update:FireClient(player, {
		listings = self:_publicListings(filter, category),
		pendingPrimary = if active and active.data.marketplace then active.data.marketplace.pendingPrimary else 0,
		fee = Config.MARKETPLACE_LISTING_FEE,
		saleFeeBps = Config.MARKETPLACE_SALE_FEE_BPS,
	})
end

function MarketplaceService:_countSeller(userId: number): number
	local n = 0
	local now = os.time()
	for _, listing in pairs(self._listings) do
		if listing.sellerUserId == userId and listing.status == "open" and (listing.expiresAt or 0) > now then
			n += 1
		end
	end
	return n
end

function MarketplaceService:ListItem(player: Player, instanceId: string, quantity: number, price: number): Result.Result<any>
	local item = self._inventory:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or not def.tradable or def.bindOnPickup or def.isUnique or def.category == "Quest" then
		return Result.publicErr(Result.Codes.ITEM_BOUND)
	end
	if self._inventory:IsEquipped(player, instanceId) then
		return Result.publicErr(Result.Codes.ITEM_BOUND)
	end
	quantity = math.floor(quantity)
	price = math.floor(price)
	if quantity < 1 or quantity > item.quantity then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	if price < Config.MARKETPLACE_MIN_PRICE or price > Config.MARKETPLACE_MAX_PRICE then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	if self:_countSeller(player.UserId) >= Config.MARKETPLACE_MAX_LISTINGS then
		return Result.publicErr(Result.Codes.BUSY)
	end
	local fee = self._tx:SpendPrimary(player, Config.MARKETPLACE_LISTING_FEE, "mlistfee:" .. instanceId .. ":" .. tostring(os.time()))
	if not fee.ok then
		return fee
	end
	local removed = self._inventory:RemoveByInstanceId(player, instanceId, quantity)
	if not removed.ok then
		self._tx:GrantPrimary(player, Config.MARKETPLACE_LISTING_FEE, "mlistrefund:" .. instanceId)
		return removed
	end
	local listingId = HttpService:GenerateGUID(false)
	self._listings[listingId] = {
		listingId = listingId,
		sellerUserId = player.UserId,
		sellerName = player.DisplayName,
		definitionId = item.definitionId,
		quantity = quantity,
		price = price,
		createdAt = os.time(),
		expiresAt = os.time() + Config.MARKETPLACE_DURATION_SECONDS,
		status = "open",
	}
	self:_save()
	self:Push(player)
	return Result.ok({ listingId = listingId })
end

function MarketplaceService:_creditSeller(userId: number, amount: number, definitionId: string?, quantity: number?)
	local seller = Players:GetPlayerByUserId(userId)
	if seller then
		local active = self._profiles:GetProfile(seller)
		if active then
			active.data.marketplace = active.data.marketplace or { pendingPrimary = 0, pendingItems = {} }
			active.data.marketplace.pendingPrimary += amount
			if definitionId and quantity and quantity > 0 then
				table.insert(active.data.marketplace.pendingItems, {
					instanceId = HttpService:GenerateGUID(false),
					definitionId = definitionId,
					quantity = quantity,
					acquiredAt = os.time(),
				})
			end
			self._profiles:MarkDirty(seller)
			return
		end
	end
	-- Offline sellers keep proceeds on the listing record until they claim after rejoin via mailbox merge.
	local mailboxKey = "User_" .. tostring(userId) .. "_mail"
	local mail = self._listings[mailboxKey]
	if typeof(mail) ~= "table" or mail.status ~= "mailbox" then
		mail = { status = "mailbox", pendingPrimary = 0, pendingItems = {} }
		self._listings[mailboxKey] = mail
	end
	mail.pendingPrimary = (mail.pendingPrimary or 0) + amount
	if definitionId and quantity and quantity > 0 then
		table.insert(mail.pendingItems, {
			instanceId = HttpService:GenerateGUID(false),
			definitionId = definitionId,
			quantity = quantity,
			acquiredAt = os.time(),
		})
	end
end

function MarketplaceService:Buy(player: Player, listingId: string, quantity: number, confirmed: boolean?): Result.Result<any>
	if confirmed ~= true then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	if self._busy[listingId] then
		return Result.publicErr(Result.Codes.BUSY)
	end
	self._busy[listingId] = true
	local listing = self._listings[listingId]
	local result: Result.Result<any>
	if listing == nil or listing.status ~= "open" or (listing.expiresAt or 0) <= os.time() then
		result = Result.publicErr(Result.Codes.LISTING_NOT_FOUND)
	elseif listing.sellerUserId == player.UserId then
		result = Result.publicErr(Result.Codes.UNAUTHORIZED)
	else
		quantity = math.floor(quantity)
		if quantity < 1 or quantity > listing.quantity then
			result = Result.publicErr(Result.Codes.INVALID_QUANTITY)
		elseif not self._inventory:CanAdd(player, listing.definitionId, quantity) then
			result = Result.publicErr(Result.Codes.INVENTORY_FULL)
		else
			local unit = listing.price
			local total = unit * quantity
			local paid = self._tx:SpendPrimary(player, total, "mbuy:" .. listingId .. ":" .. player.UserId .. ":" .. tostring(listing.quantity))
			if not paid.ok then
				result = paid
			else
				local granted = self._inventory:AddItem(player, listing.definitionId, quantity)
				if not granted.ok then
					self._tx:GrantPrimary(player, total, "mbuyrefund:" .. listingId)
					result = granted
				else
					listing.quantity -= quantity
					if listing.quantity <= 0 then
						listing.status = "sold"
					end
					local fee = math.floor(total * Config.MARKETPLACE_SALE_FEE_BPS / 10000)
					self:_creditSeller(listing.sellerUserId, math.max(0, total - fee), nil, nil)
					self:_save()
					result = Result.ok(true)
				end
			end
		end
	end
	self._busy[listingId] = nil
	self:Push(player)
	return result
end

function MarketplaceService:Cancel(player: Player, listingId: string): Result.Result<any>
	local listing = self._listings[listingId]
	if listing == nil or listing.sellerUserId ~= player.UserId or listing.status ~= "open" then
		return Result.publicErr(Result.Codes.LISTING_NOT_FOUND)
	end
	if not self._inventory:CanAdd(player, listing.definitionId, listing.quantity) then
		return Result.publicErr(Result.Codes.INVENTORY_FULL)
	end
	listing.status = "cancelled"
	local returned = self._inventory:AddItem(player, listing.definitionId, listing.quantity)
	if not returned.ok then
		listing.status = "open"
		return returned
	end
	self:_save()
	self:Push(player)
	return Result.ok(true)
end

function MarketplaceService:Claim(player: Player): Result.Result<any>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	active.data.marketplace = active.data.marketplace or { pendingPrimary = 0, pendingItems = {} }
	local mailboxKey = "User_" .. tostring(player.UserId) .. "_mail"
	local mail = self._listings[mailboxKey]
	if typeof(mail) == "table" and mail.status == "mailbox" then
		active.data.marketplace.pendingPrimary += mail.pendingPrimary or 0
		for _, item in ipairs(mail.pendingItems or {}) do
			table.insert(active.data.marketplace.pendingItems, item)
		end
		self._listings[mailboxKey] = nil
		self:_save()
	end
	if (active.data.marketplace.pendingPrimary or 0) > 0 then
		self._tx:GrantPrimary(player, active.data.marketplace.pendingPrimary, "mclaim:" .. player.UserId .. ":" .. tostring(os.time()))
		active.data.marketplace.pendingPrimary = 0
	end
	local remain = {}
	for _, item in ipairs(active.data.marketplace.pendingItems) do
		if self._inventory:CanAdd(player, item.definitionId, item.quantity) then
			self._inventory:AddItem(player, item.definitionId, item.quantity)
		else
			table.insert(remain, item)
		end
	end
	active.data.marketplace.pendingItems = remain
	self._profiles:MarkDirty(player)
	self:Push(player)
	return Result.ok(true)
end

function MarketplaceService:Start()
	self:_load()
	self._interaction:RegisterHandler("Marketplace", function(player, _info, _action)
		self:Claim(player)
		self:Push(player)
		return Result.ok({ openMarketplace = true })
	end)
	self._profiles:OnProfileReady(function(player, _active)
		self:Claim(player)
	end)
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		local admitted = self._gate:Admit(player, "MarketplaceAction", payload, function(p)
			return Validate.maxKeys(p, 8)
		end)
		if not admitted.ok or not self._profiles:IsReady(player) then
			return
		end
		local result: Result.Result<any>
		local nearMarket = self._interaction:IsNearType(player, "Marketplace")
		if payload.action == "Browse" then
			if not nearMarket then
				result = Result.publicErr(Result.Codes.OUT_OF_RANGE)
			else
				self:Push(player, payload.filter, payload.category)
				result = Result.ok(true)
			end
		elseif payload.action == "List" then
			if not nearMarket then
				result = Result.publicErr(Result.Codes.OUT_OF_RANGE)
			else
				result = self:ListItem(player, payload.instanceId, payload.quantity or 1, payload.price or 0)
			end
		elseif payload.action == "Buy" then
			if not nearMarket then
				result = Result.publicErr(Result.Codes.OUT_OF_RANGE)
			else
				result = self:Buy(player, payload.listingId, payload.quantity or 1, payload.confirmed)
			end
		elseif payload.action == "Cancel" then
			if not nearMarket then
				result = Result.publicErr(Result.Codes.OUT_OF_RANGE)
			else
				result = self:Cancel(player, payload.listingId)
			end
		elseif payload.action == "Claim" then
			result = self:Claim(player)
		else
			result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		end
		if self._feedback and not result.ok then
			self._feedback:FireClient(player, { kind = "Toast", text = result.message or result.code })
		end
	end)
	Logger.info(SCOPE, "Marketplace ready store=" .. Config.MARKETPLACE_DATASTORE_NAME)
end

return MarketplaceService
