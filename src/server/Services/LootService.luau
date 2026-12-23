--!strict
--[[
	Server-authoritative loot rolls. Common auto-collect; valuable notify + optional pickup.
]]

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local LootTables = require(ReplicatedStorage.Shared.definitions.LootTables)
local Rarity = require(ReplicatedStorage.Shared.definitions.Rarity)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "LootService"

export type PendingLoot = {
	lootId: string,
	definitionId: string,
	quantity: number,
	ownerUserId: number,
	expiresAt: number,
	valuable: boolean,
}

local LootService = {}
LootService.__index = LootService

function LootService.new(deps: {
	profileService: any,
	inventoryService: any,
	transactionService: any,
	lootNotifyRemote: RemoteEvent,
	lootPickupRemote: RemoteEvent,
	remoteGate: any,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_tx = deps.transactionService,
		_notify = deps.lootNotifyRemote,
		_pickup = deps.lootPickupRemote,
		_gate = deps.remoteGate,
		_pending = {} :: { [string]: PendingLoot },
	}, LootService)
	return self
end

function LootService:Start()
	self._pickup.OnServerEvent:Connect(function(player: Player, payload: any)
		local admitted = self._gate:Admit(player, "LootPickup", payload, function(p)
			local trust = Validate.rejectClientTrustedFields(p)
			if not trust.ok then
				return trust
			end
			return Validate.maxKeys(p, 4)
		end)
		if not admitted.ok then
			return
		end
		local body = admitted.value
		self:Pickup(player, body.lootId, body.clientToken)
	end)
end

local function rollQuantity(minQ: number, maxQ: number): number
	if maxQ <= minQ then
		return minQ
	end
	return math.random(minQ, maxQ)
end

local function pickWeighted(entries): any?
	local total = 0
	for _, e in ipairs(entries) do
		total += math.max(0, e.weight or 0)
	end
	if total <= 0 then
		return nil
	end
	local roll = math.random() * total
	local acc = 0
	for _, e in ipairs(entries) do
		acc += math.max(0, e.weight or 0)
		if roll <= acc then
			return e
		end
	end
	return entries[#entries]
end

function LootService:_grantOrPending(player: Player, definitionId: string, quantity: number, valuable: boolean)
	local def = Items.get(definitionId)
	if def == nil then
		return
	end
	local isValuable = valuable == true or (def.rarity ~= Rarity.Common and def.stackLimit == 1)
	if not isValuable then
		if self._inventory:CanAdd(player, definitionId, quantity) then
			self._inventory:AddItem(player, definitionId, quantity)
			self._notify:FireClient(player, {
				kind = "AutoCollect",
				definitionId = definitionId,
				quantity = quantity,
				rarity = def.rarity,
			})
		else
			isValuable = true
		end
	end
	if isValuable then
		local lootId = HttpService:GenerateGUID(false)
		self._pending[lootId] = {
			lootId = lootId,
			definitionId = definitionId,
			quantity = quantity,
			ownerUserId = player.UserId,
			expiresAt = os.clock() + 60,
			valuable = true,
		}
		self._notify:FireClient(player, {
			kind = "Valuable",
			lootId = lootId,
			definitionId = definitionId,
			quantity = quantity,
			rarity = def.rarity,
			displayName = def.displayName,
		})
	end

	-- Transmog unlock on obtain
	if def.transmogEligible and def.appearanceId then
		local active = self._profiles:GetProfile(player)
		if active and not active.data.transmogUnlocks[def.appearanceId] then
			active.data.transmogUnlocks[def.appearanceId] = true
			self._profiles:MarkDirty(player)
		end
	end
	-- Collection log
	local active = self._profiles:GetProfile(player)
	if active then
		active.data.collections["item_" .. definitionId] = true
		self._profiles:MarkDirty(player)
	end
end

function LootService:RollForPlayer(player: Player, tableId: string, participationOk: boolean?): Result.Result<{ any }>
	if participationOk == false then
		return Result.ok({})
	end
	local tableDef = LootTables.get(tableId)
	if tableDef == nil then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	local granted = {}
	if tableDef.guaranteed then
		for _, entry in ipairs(tableDef.guaranteed) do
			local qty = rollQuantity(entry.minQuantity, entry.maxQuantity)
			self:_grantOrPending(player, entry.definitionId, qty, entry.valuable == true)
			table.insert(granted, { definitionId = entry.definitionId, quantity = qty })
		end
	end

	-- Milestone unique drops grant once per table. Repeat kills keep ordinary guaranteed/chance loot.
	if tableDef.firstClearGuaranteed then
		active.data.progressFlags = active.data.progressFlags or {}
		local flag = "first_clear_" .. tableId
		if active.data.progressFlags[flag] ~= true then
			for _, entry in ipairs(tableDef.firstClearGuaranteed) do
				local qty = rollQuantity(entry.minQuantity, entry.maxQuantity)
				self:_grantOrPending(player, entry.definitionId, qty, entry.valuable == true)
				table.insert(granted, { definitionId = entry.definitionId, quantity = qty, firstClear = true })
			end
			active.data.progressFlags[flag] = true
			self._profiles:MarkDirty(player)
		end
	end

	if tableDef.entries and #tableDef.entries > 0 then
		-- Pity: force high-pity entry if threshold met
		local forced = nil
		for _, entry in ipairs(tableDef.entries) do
			if entry.pityKey and entry.pityThreshold then
				local count = active.data.progression.pityCounters[entry.pityKey] or 0
				if count + 1 >= entry.pityThreshold then
					forced = entry
					active.data.progression.pityCounters[entry.pityKey] = 0
					break
				end
			end
		end
		local chosen = forced or pickWeighted(tableDef.entries)
		if chosen then
			for _, entry in ipairs(tableDef.entries) do
				if entry.pityKey and entry ~= chosen then
					active.data.progression.pityCounters[entry.pityKey] =
						(active.data.progression.pityCounters[entry.pityKey] or 0) + 1
				elseif entry.pityKey and entry == chosen then
					active.data.progression.pityCounters[entry.pityKey] = 0
				end
			end
			local qty = rollQuantity(chosen.minQuantity, chosen.maxQuantity)
			self:_grantOrPending(player, chosen.definitionId, qty, chosen.valuable == true)
			table.insert(granted, { definitionId = chosen.definitionId, quantity = qty })
			if chosen.collectionId then
				active.data.collections[chosen.collectionId] = true
			end
			self._profiles:MarkDirty(player)
		end
	end

	self._inventory:PushSnapshot(player)
	if typeof(self._profiles.PushReadySnapshot) == "function" then
		self._profiles:PushReadySnapshot(player)
	end
	return Result.ok(granted)
end

function LootService:ProbeSetPity(player: Player, pityKey: string, value: number)
	local active = self._profiles:GetProfile(player)
	if active == nil or typeof(pityKey) ~= "string" then
		return
	end
	active.data.progression.pityCounters[pityKey] = math.max(0, math.floor(value))
	self._profiles:MarkDirty(player)
end

function LootService:ProbeGetPity(player: Player, pityKey: string): number
	local active = self._profiles:GetProfile(player)
	if active == nil or typeof(pityKey) ~= "string" then
		return 0
	end
	return active.data.progression.pityCounters[pityKey] or 0
end

function LootService:Pickup(player: Player, lootId: string, clientToken: string?): Result.Result<boolean>
	local pending = self._pending[lootId]
	if pending == nil or pending.ownerUserId ~= player.UserId then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	if os.clock() > pending.expiresAt then
		self._pending[lootId] = nil
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	if not self._inventory:CanAdd(player, pending.definitionId, pending.quantity) then
		return Result.publicErr(Result.Codes.INVENTORY_FULL)
	end
	local token = if typeof(clientToken) == "string" then clientToken else lootId
	local res = self._tx:GrantItems(player, {
		{ definitionId = pending.definitionId, quantity = pending.quantity },
	}, token, true)
	if res.ok then
		self._pending[lootId] = nil
		local def = Items.get(pending.definitionId)
		if def and def.transmogEligible and def.appearanceId then
			local active = self._profiles:GetProfile(player)
			if active then
				active.data.transmogUnlocks[def.appearanceId] = true
				self._profiles:MarkDirty(player)
			end
		end
	end
	return res
end

function LootService:SellItem(player: Player, instanceId: string): Result.Result<number>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if active.data.inventory.lockedItems[instanceId] or active.data.inventory.favourites[instanceId] then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local item = self._inventory:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or not def.sellable or def.isUnique or def.bindOnPickup or def.category == "Quest" then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	for _, equippedId in pairs(active.data.inventory.equipment) do
		if equippedId == instanceId then
			return Result.publicErr(Result.Codes.UNAUTHORIZED)
		end
	end
	local value = (def.sellValue or 1) * item.quantity
	local removed = self._inventory:RemoveByInstanceId(player, instanceId, item.quantity)
	if not removed.ok then
		-- fallback: remove by definition
		self._inventory:RemoveByDefinition(player, item.definitionId, item.quantity)
	end
	local granted = self._tx:GrantPrimary(player, value, "sell:" .. instanceId)
	if granted.ok then
		self._inventory:PushSnapshot(player)
		if typeof(self._profiles.PushReadySnapshot) == "function" then
			self._profiles:PushReadySnapshot(player)
		end
	end
	return granted
end


function LootService:DismantleItem(player: Player, instanceId: string): Result.Result<boolean>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if active.data.inventory.lockedItems[instanceId] or active.data.inventory.favourites[instanceId] then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local item = self._inventory:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or not def.dismantleEligible then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	-- Predictable recovery: 1 copper ingot TEMPORARY
	local removed = self._inventory:RemoveByInstanceId(player, instanceId, 1)
	if not removed.ok then
		return removed
	end
	if self._inventory:CanAdd(player, "ingot_copper", 1) then
		self._inventory:AddItem(player, "ingot_copper", 1)
	end
	self._inventory:PushSnapshot(player)
	return Result.ok(true)
end

function LootService:EnhanceItem(player: Player, instanceId: string): Result.Result<{ level: number, cost: number }>
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local item = self._inventory:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or def.equipSlot == nil then
		return Result.publicErr(Result.Codes.INVALID_ITEM)
	end
	local level = math.floor(item.enhancementLevel or 0)
	local maxLevel = Config.ENHANCE_MAX_LEVEL or 10
	if level >= maxLevel then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end

	local cost = math.max(1, math.floor((Config.ENHANCE_BASE_COST or 25) * (level + 1)))
	local spent = self._tx:SpendPrimary(player, cost, "enhance:" .. instanceId .. ":" .. tostring(level))
	if not spent.ok then
		return spent :: any
	end
	item.enhancementLevel = level + 1
	self._profiles:MarkDirty(player)
	self._inventory:PushSnapshot(player)
	if typeof(self._profiles.PushReadySnapshot) == "function" then
		self._profiles:PushReadySnapshot(player)
	end
	Logger.info(SCOPE, string.format(
		"Enhanced user=%d item=%s level=%d cost=%d",
		player.UserId,
		item.definitionId,
		item.enhancementLevel,
		cost
	))
	return Result.ok({ level = item.enhancementLevel, cost = cost })
end


function LootService:ResetPlayer(player: Player)
	for id, pending in pairs(self._pending) do
		if pending.ownerUserId == player.UserId then
			self._pending[id] = nil
		end
	end
end

return LootService
