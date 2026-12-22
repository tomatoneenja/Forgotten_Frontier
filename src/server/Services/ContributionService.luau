--!strict
--[[
	Session contribution ledger for dungeon and event eligibility.
	Not persisted on player profiles.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local EncounterLogic = require(ReplicatedStorage.Shared.EncounterLogic)

export type ContributionState = {
	damage: number,
	objectiveCredit: number,
	activeTicks: number,
	lastActionAt: number,
	lastPos: Vector3?,
}

local ContributionService = {}
ContributionService.__index = ContributionService

function ContributionService.new()
	local self = setmetatable({
		_byScope = {} :: { [string]: { [number]: ContributionState } },
	}, ContributionService)
	return self
end

function ContributionService:_bucket(scopeId: string): { [number]: ContributionState }
	local bucket = self._byScope[scopeId]
	if bucket == nil then
		bucket = {}
		self._byScope[scopeId] = bucket
	end
	return bucket
end

function ContributionService:Ensure(scopeId: string, userId: number): ContributionState
	local bucket = self:_bucket(scopeId)
	local state = bucket[userId]
	if state == nil then
		state = {
			damage = 0,
			objectiveCredit = 0,
			activeTicks = 0,
			lastActionAt = os.clock(),
			lastPos = nil,
		}
		bucket[userId] = state
	end
	return state
end

function ContributionService:NoteAction(scopeId: string, userId: number)
	local state = self:Ensure(scopeId, userId)
	state.lastActionAt = os.clock()
end

function ContributionService:AddDamage(scopeId: string, userId: number, amount: number)
	local state = self:Ensure(scopeId, userId)
	state.damage += math.max(0, amount)
	state.lastActionAt = os.clock()
end

function ContributionService:AddObjective(scopeId: string, userId: number, amount: number?)
	local state = self:Ensure(scopeId, userId)
	state.objectiveCredit += amount or 1
	state.lastActionAt = os.clock()
end

function ContributionService:TickPresence(scopeId: string, player: Player)
	local state = self:Ensure(scopeId, player.UserId)
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		if state.lastPos and (root.Position - state.lastPos).Magnitude > 1.5 then
			state.activeTicks += 1
			state.lastActionAt = os.clock()
		end
		state.lastPos = root.Position
	end
end

function ContributionService:Score(scopeId: string, userId: number): number
	local state = self:Ensure(scopeId, userId)
	return EncounterLogic.contributionScore(state.damage, state.objectiveCredit, state.activeTicks)
end

function ContributionService:IsIdle(scopeId: string, userId: number, idleSeconds: number?): boolean
	local state = self:Ensure(scopeId, userId)
	return EncounterLogic.isIdle(state.lastActionAt, os.clock(), idleSeconds)
end

function ContributionService:Clear(scopeId: string)
	self._byScope[scopeId] = nil
end

function ContributionService:ClearPlayer(userId: number)
	for _, bucket in pairs(self._byScope) do
		bucket[userId] = nil
	end
end

function ContributionService:Start()
	Players.PlayerRemoving:Connect(function(player)
		self:ClearPlayer(player.UserId)
	end)
end

return ContributionService
