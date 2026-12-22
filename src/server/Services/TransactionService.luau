--!strict
--[[
	Idempotent grant helper for currency/items. Domain services call this;
	clients never invent rewards.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)

local SCOPE = "TransactionService"

local TransactionService = {}
TransactionService.__index = TransactionService

function TransactionService.new(deps: {
	profileService: any,
	inventoryService: any,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_seen = {} :: { [string]: number },
	}, TransactionService)
	return self
end

function TransactionService:Start() end

function TransactionService:_seenToken(player: Player, token: string): boolean
	local key = tostring(player.UserId) .. ":" .. token
	local t = os.clock()
	local seen = self._seen[key]
	if seen and (t - seen) < 60 then
		return true
	end
	self._seen[key] = t
	return false
end

function TransactionService:GrantPrimary(player: Player, amount: number, token: string?): Result.Result<number>
	if typeof(amount) ~= "number" or amount ~= amount or amount < 0 then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	amount = math.floor(amount)
	if token and self:_seenToken(player, "cur:" .. token) then
		local active = self._profiles:GetProfile(player)
		return Result.ok(if active then active.data.wallet.primary else 0)
	end
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	active.data.wallet.primary = math.min(1_000_000_000, active.data.wallet.primary + amount)
	self._profiles:MarkDirty(player)
	return Result.ok(active.data.wallet.primary)
end

function TransactionService:SpendPrimary(player: Player, amount: number, token: string?): Result.Result<number>
	if typeof(amount) ~= "number" or amount ~= amount or amount < 0 then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	amount = math.floor(amount)
	if token and self:_seenToken(player, "spend:" .. token) then
		local active = self._profiles:GetProfile(player)
		return Result.ok(if active then active.data.wallet.primary else 0)
	end
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if active.data.wallet.primary < amount then
		return Result.publicErr(Result.Codes.INSUFFICIENT_FUNDS)
	end
	active.data.wallet.primary -= amount
	self._profiles:MarkDirty(player)
	return Result.ok(active.data.wallet.primary)
end

function TransactionService:GrantItems(
	player: Player,
	grants: { { definitionId: string, quantity: number } },
	token: string?,
	allOrNothing: boolean?
): Result.Result<boolean>
	if token and self:_seenToken(player, "items:" .. token) then
		return Result.ok(true)
	end
	if allOrNothing ~= false then
		for _, g in ipairs(grants) do
			if not self._inventory:CanAdd(player, g.definitionId, g.quantity) then
				return Result.publicErr(Result.Codes.INVENTORY_FULL)
			end
		end
	end
	for _, g in ipairs(grants) do
		local res = self._inventory:AddItem(player, g.definitionId, g.quantity)
		if not res.ok then
			return res
		end
	end
	return Result.ok(true)
end

function TransactionService:ResetPlayer(player: Player)
	local prefix = tostring(player.UserId) .. ":"
	for key in pairs(self._seen) do
		if string.sub(key, 1, #prefix) == prefix then
			self._seen[key] = nil
		end
	end
end

return TransactionService
