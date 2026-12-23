--!strict
--[[
	Same-server direct trade. Two-sided confirm. Offer changes clear confirms.
	Atomic swap or neither side completes.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")

local Config = require(ReplicatedStorage.Shared.Config)
local Result = require(ReplicatedStorage.Shared.Result)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local TradeService = {}
TradeService.__index = TradeService

function TradeService.new(deps: {
	profileService: any,
	inventoryService: any,
	transactionService: any,
	remoteGate: any,
	actionRemote: RemoteEvent,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_tx = deps.transactionService,
		_gate = deps.remoteGate,
		_action = deps.actionRemote,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
		_sessions = {} :: { [string]: any },
		_playerSession = {} :: { [number]: string },
	}, TradeService)
	return self
end

function TradeService:_blocked(a: Player, b: Player): boolean
	local ok, allowed = pcall(function()
		return TextChatService:CanUsersDirectChatAsync(a.UserId, { b.UserId })
	end)
	if ok and allowed == false then
		return true
	end
	return false
end

function TradeService:_canOffer(player: Player, instanceId: string, quantity: number): boolean
	local item = self._inventory:FindByInstanceId(player, instanceId)
	if item == nil then
		return false
	end
	local def = Items.get(item.definitionId)
	if def == nil or not def.tradable or def.bindOnPickup or def.isUnique or def.category == "Quest" then
		return false
	end
	if self._inventory:IsEquipped(player, instanceId) then
		return false
	end
	return quantity >= 1 and quantity <= item.quantity
end

function TradeService:_push(session: any)
	for _, userId in ipairs({ session.a, session.b }) do
		local player = Players:GetPlayerByUserId(userId)
		if player then
			self._update:FireClient(player, session)
		end
	end
end

function TradeService:_close(sessionId: string, reason: string)
	local session = self._sessions[sessionId]
	if session == nil then
		return
	end
	session.status = "closed"
	session.reason = reason
	self:_push(session)
	self._playerSession[session.a] = nil
	self._playerSession[session.b] = nil
	self._sessions[sessionId] = nil
end

function TradeService:Request(player: Player, targetUserId: number): Result.Result<any>
	local other = Players:GetPlayerByUserId(targetUserId)
	if other == nil or other == player then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if self:_blocked(player, other) then
		return Result.publicErr(Result.Codes.TRADE_BLOCKED)
	end
	local aRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local bRoot = other.Character and other.Character:FindFirstChild("HumanoidRootPart")
	if aRoot == nil or bRoot == nil or not aRoot:IsA("BasePart") or not bRoot:IsA("BasePart") then
		return Result.publicErr(Result.Codes.OUT_OF_RANGE)
	end
	if (aRoot.Position - bRoot.Position).Magnitude > Config.TRADE_RANGE then
		return Result.publicErr(Result.Codes.OUT_OF_RANGE)
	end
	if self._playerSession[player.UserId] or self._playerSession[other.UserId] then
		return Result.publicErr(Result.Codes.BUSY)
	end
	local sessionId = tostring(player.UserId) .. ":" .. tostring(other.UserId) .. ":" .. tostring(os.clock())
	self._sessions[sessionId] = {
		id = sessionId,
		a = player.UserId,
		b = other.UserId,
		status = "pending",
		offers = {
			[tostring(player.UserId)] = { items = {}, coins = 0, confirmed = false },
			[tostring(other.UserId)] = { items = {}, coins = 0, confirmed = false },
		},
		expiresAt = os.clock() + Config.TRADE_TIMEOUT_SECONDS,
	}
	self._playerSession[player.UserId] = sessionId
	self._playerSession[other.UserId] = sessionId
	self:_push(self._sessions[sessionId])
	return Result.ok({ sessionId = sessionId })
end

function TradeService:_sessionFor(player: Player)
	local id = self._playerSession[player.UserId]
	if id == nil then
		return nil
	end
	return self._sessions[id]
end

function TradeService:Accept(player: Player): Result.Result<any>
	local session = self:_sessionFor(player)
	if session == nil or session.status ~= "pending" or session.b ~= player.UserId then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	session.status = "open"
	session.expiresAt = os.clock() + Config.TRADE_TIMEOUT_SECONDS
	self:_push(session)
	return Result.ok(true)
end

function TradeService:SetOffer(player: Player, items: any, coins: any): Result.Result<any>
	local session = self:_sessionFor(player)
	if session == nil or session.status ~= "open" then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if typeof(items) ~= "table" then
		items = {}
	end
	local cleaned = {}
	for _, row in ipairs(items) do
		if typeof(row) == "table" and typeof(row.instanceId) == "string" then
			local qty = math.floor(tonumber(row.quantity) or 0)
			if self:_canOffer(player, row.instanceId, qty) then
				table.insert(cleaned, { instanceId = row.instanceId, quantity = qty })
			else
				return Result.publicErr(Result.Codes.ITEM_BOUND)
			end
		end
	end
	local coinAmount = math.max(0, math.floor(tonumber(coins) or 0))
	local active = self._profiles:GetProfile(player)
	if active == nil or active.data.wallet.primary < coinAmount then
		return Result.publicErr(Result.Codes.INSUFFICIENT_FUNDS)
	end
	session.offers[tostring(player.UserId)] = { items = cleaned, coins = coinAmount, confirmed = false }
	session.offers[tostring(session.a)].confirmed = false
	session.offers[tostring(session.b)].confirmed = false
	session.expiresAt = os.clock() + Config.TRADE_TIMEOUT_SECONDS
	self:_push(session)
	return Result.ok(true)
end

function TradeService:_restoreSide(fromPlayer: Player, toPlayer: Player, moved: { { definitionId: string, quantity: number } }, coins: number)
	if coins > 0 then
		self._tx:SpendPrimary(toPlayer, coins, "traderoll:" .. toPlayer.UserId)
		self._tx:GrantPrimary(fromPlayer, coins, "traderollback:" .. fromPlayer.UserId)
	end
	for _, row in ipairs(moved) do
		self._inventory:RemoveByDefinition(toPlayer, row.definitionId, row.quantity)
		self._inventory:AddItem(fromPlayer, row.definitionId, row.quantity)
	end
end

function TradeService:_applySide(fromPlayer: Player, toPlayer: Player, offer: any): (boolean, { { definitionId: string, quantity: number } })
	local moved = {}
	for _, row in ipairs(offer.items) do
		local item = self._inventory:FindByInstanceId(fromPlayer, row.instanceId)
		if item == nil then
			return false, moved
		end
		if not self._inventory:CanAdd(toPlayer, item.definitionId, row.quantity) then
			return false, moved
		end
	end
	if offer.coins > 0 then
		local spent = self._tx:SpendPrimary(fromPlayer, offer.coins, "trade:" .. fromPlayer.UserId .. ":" .. toPlayer.UserId .. ":" .. tostring(os.clock()))
		if not spent.ok then
			return false, moved
		end
	end
	if offer.coins > 0 then
		self._tx:GrantPrimary(toPlayer, offer.coins, "tradein:" .. toPlayer.UserId .. ":" .. fromPlayer.UserId)
	end
	for _, row in ipairs(offer.items) do
		local item = self._inventory:FindByInstanceId(fromPlayer, row.instanceId)
		if item == nil then
			return false, moved
		end
		local definitionId = item.definitionId
		local removed = self._inventory:RemoveByInstanceId(fromPlayer, row.instanceId, row.quantity)
		if not removed.ok then
			return false, moved
		end
		local added = self._inventory:AddItem(toPlayer, definitionId, row.quantity)
		if not added.ok then
			self._inventory:AddItem(fromPlayer, definitionId, row.quantity)
			return false, moved
		end
		table.insert(moved, { definitionId = definitionId, quantity = row.quantity })
	end
	return true, moved
end

function TradeService:Confirm(player: Player): Result.Result<any>
	local session = self:_sessionFor(player)
	if session == nil or session.status ~= "open" then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	session.offers[tostring(player.UserId)].confirmed = true
	self:_push(session)
	if session.offers[tostring(session.a)].confirmed and session.offers[tostring(session.b)].confirmed then
		local pa = Players:GetPlayerByUserId(session.a)
		local pb = Players:GetPlayerByUserId(session.b)
		if pa == nil or pb == nil then
			self:_close(session.id, "offline")
			return Result.publicErr(Result.Codes.NOT_READY)
		end
		local offerA = session.offers[tostring(session.a)]
		local offerB = session.offers[tostring(session.b)]
		-- Validate both sides before mutating.
		for _, row in ipairs(offerA.items) do
			if not self:_canOffer(pa, row.instanceId, row.quantity) then
				self:_close(session.id, "invalid")
				return Result.publicErr(Result.Codes.ITEM_BOUND)
			end
		end
		for _, row in ipairs(offerB.items) do
			if not self:_canOffer(pb, row.instanceId, row.quantity) then
				self:_close(session.id, "invalid")
				return Result.publicErr(Result.Codes.ITEM_BOUND)
			end
		end
		local function canReceive(toPlayer: Player, fromPlayer: Player, offer: any): boolean
			for _, row in ipairs(offer.items) do
				local item = self._inventory:FindByInstanceId(fromPlayer, row.instanceId)
				if item == nil or not self._inventory:CanAdd(toPlayer, item.definitionId, row.quantity) then
					return false
				end
			end
			return true
		end
		if not canReceive(pb, pa, offerA) or not canReceive(pa, pb, offerB) then
			self:_close(session.id, "full")
			return Result.publicErr(Result.Codes.INVENTORY_FULL)
		end
		local aOk, movedA = self:_applySide(pa, pb, offerA)
		local bOk = false
		local movedB = {}
		if aOk then
			bOk, movedB = self:_applySide(pb, pa, offerB)
		end
		if not aOk or not bOk then
			if aOk then
				self:_restoreSide(pa, pb, movedA, offerA.coins)
			end
			if bOk then
				self:_restoreSide(pb, pa, movedB, offerB.coins)
			end
			self:_close(session.id, "failed")
			return Result.publicErr(Result.Codes.INTERNAL)
		end
		self:_close(session.id, "complete")
	end
	return Result.ok(true)
end

function TradeService:Start()
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		local admitted = self._gate:Admit(player, "TradeAction", payload, function(p)
			return Validate.maxKeys(p, 8)
		end)
		if not admitted.ok or not self._profiles:IsReady(player) then
			return
		end
		local result: Result.Result<any>
		if payload.action == "Request" then
			result = self:Request(player, payload.targetUserId)
		elseif payload.action == "Accept" then
			result = self:Accept(player)
		elseif payload.action == "Offer" then
			result = self:SetOffer(player, payload.items, payload.coins)
		elseif payload.action == "Confirm" then
			result = self:Confirm(player)
		elseif payload.action == "Cancel" then
			local session = self:_sessionFor(player)
			if session then
				self:_close(session.id, "cancel")
			end
			result = Result.ok(true)
		else
			result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		end
		if self._feedback and not result.ok then
			self._feedback:FireClient(player, { kind = "Toast", text = result.message or result.code })
		end
	end)
	Players.PlayerRemoving:Connect(function(player)
		local session = self:_sessionFor(player)
		if session then
			self:_close(session.id, "left")
		end
	end)
	task.spawn(function()
		while true do
			task.wait(1)
			local now = os.clock()
			for sessionId, session in pairs(self._sessions) do
				if (session.expiresAt or 0) <= now then
					self:_close(sessionId, "timeout")
				end
			end
		end
	end)
end

return TradeService
