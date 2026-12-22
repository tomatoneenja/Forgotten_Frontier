--!strict
--[[
	Optional skill contracts. Server grants rewards once; cooldown + completion caps.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Contracts = require(ReplicatedStorage.Shared.definitions.Contracts)
local QuestLogic = require(ReplicatedStorage.Shared.QuestLogic)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "ContractService"

local ContractService = {}
ContractService.__index = ContractService

function ContractService.new(deps: {
	profileService: any,
	progressionService: any,
	transactionService: any,
	remoteGate: any,
	contractActionRemote: RemoteEvent,
	contractUpdateRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_progression = deps.progressionService,
		_tx = deps.transactionService,
		_gate = deps.remoteGate,
		_action = deps.contractActionRemote,
		_update = deps.contractUpdateRemote,
	}, ContractService)
	return self
end

function ContractService:Start()
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)
	self._profiles:OnProfileReady(function(player)
		self:PushUpdate(player)
	end)
end

function ContractService:PushUpdate(player: Player)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	local list = {}
	local hasTier = active.data.achievements["contracts_tier_1"] == true
		or active.data.progression.adventurerLevel >= 3
	local now = os.time()
	local daily = QuestLogic.pickRotation(Contracts.DailyPool, 3, QuestLogic.utcDayIndex(now))
	local weekly = QuestLogic.pickRotation(Contracts.WeeklyPool, 1, QuestLogic.utcWeekIndex(now))
	local visible = {}
	for _, id in ipairs(Contracts.PermanentIds) do
		visible[id] = true
	end
	for _, id in ipairs(daily) do
		visible[id] = true
	end
	for _, id in ipairs(weekly) do
		visible[id] = true
	end
	for _, id in ipairs(Contracts.Ids) do
		local def = Contracts.get(id)
		if def and visible[id] and (def.tier <= 1 or hasTier) then
			local progress = active.data.contracts.active[id]
			table.insert(list, {
				id = id,
				displayName = def.displayName,
				skillId = def.skillId,
				requiredCount = def.requiredCount,
				progress = if progress then progress.progress else 0,
				active = progress ~= nil,
				completedCount = active.data.contracts.completedCounts[id] or 0,
				rotation = def.rotation,
			})
		end
	end
	self._update:FireClient(player, {
		contracts = list,
		refreshExplanation = Contracts.RefreshExplanation,
		dailyIds = daily,
		weeklyIds = weekly,
	})
end

function ContractService:Accept(player: Player, contractId: string): Result.Result<boolean>
	if not Contracts.isValid(contractId) then
		return Result.publicErr(Result.Codes.CONTRACT_LOCKED)
	end
	local def = Contracts.get(contractId)
	assert(def ~= nil)
	if def.rotation == "daily" or def.rotation == "weekly" then
		local now = os.time()
		local allowed = false
		local pool = if def.rotation == "daily"
			then QuestLogic.pickRotation(Contracts.DailyPool, 3, QuestLogic.utcDayIndex(now))
			else QuestLogic.pickRotation(Contracts.WeeklyPool, 1, QuestLogic.utcWeekIndex(now))
		for _, id in ipairs(pool) do
			if id == contractId then
				allowed = true
			end
		end
		if not allowed then
			return Result.publicErr(Result.Codes.CONTRACT_LOCKED)
		end
	end
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if active.data.contracts.active[contractId] then
		return Result.publicErr(Result.Codes.BUSY)
	end
	local last = active.data.contracts.lastCompletedAt[contractId]
	if last and (os.time() - last) < def.cooldownSeconds then
		return Result.publicErr(Result.Codes.CONTRACT_COOLDOWN)
	end
	local completed = active.data.contracts.completedCounts[contractId] or 0
	if def.maxCompletions > 0 and completed >= def.maxCompletions then
		return Result.publicErr(Result.Codes.CONTRACT_LOCKED)
	end
	active.data.contracts.active[contractId] = { progress = 0, acceptedAt = os.time() }
	self._profiles:MarkDirty(player)
	self:PushUpdate(player)
	return Result.ok(true)
end

function ContractService:_progress(player: Player, objectiveType: string, targetId: string, amount: number)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	for contractId, state in pairs(active.data.contracts.active) do
		local def = Contracts.get(contractId)
		if def and def.objectiveType == objectiveType and def.targetId == targetId then
			state.progress = math.min(def.requiredCount, state.progress + amount)
			if state.progress >= def.requiredCount then
				self:_complete(player, contractId)
			else
				self._profiles:MarkDirty(player)
				self:PushUpdate(player)
			end
		end
	end
end

function ContractService:_complete(player: Player, contractId: string)
	local active = self._profiles:GetProfile(player)
	local def = Contracts.get(contractId)
	if active == nil or def == nil then
		return
	end
	active.data.contracts.active[contractId] = nil
	active.data.contracts.completedCounts[contractId] = (active.data.contracts.completedCounts[contractId] or 0) + 1
	active.data.contracts.lastCompletedAt[contractId] = os.time()

	local token = "contract:" .. contractId .. ":" .. tostring(active.data.contracts.completedCounts[contractId])
	if def.rewards.skillXP and def.rewards.skillXP > 0 then
		self._progression:AwardSkillXP(player, def.skillId, def.rewards.skillXP)
	end
	if def.rewards.primaryCurrency and def.rewards.primaryCurrency > 0 then
		self._tx:GrantPrimary(player, def.rewards.primaryCurrency, token .. ":cur")
	end
	if def.rewards.items then
		self._tx:GrantItems(player, def.rewards.items, token .. ":items", true)
	end
	self._profiles:MarkDirty(player)
	self._profiles:SaveCheckpoint(player, "ContractComplete")
	self:PushUpdate(player)
	Logger.info(SCOPE, string.format("Complete user=%d contract=%s", player.UserId, contractId))
end

function ContractService:ReportGather(player: Player, definitionId: string, amount: number)
	self:_progress(player, "Gather", definitionId, amount)
end

function ContractService:ReportCraft(player: Player, recipeId: string, amount: number)
	self:_progress(player, "Craft", recipeId, amount)
end

function ContractService:ReportCatch(player: Player, definitionId: string, amount: number)
	self:_progress(player, "Catch", definitionId, amount)
end

function ContractService:ReportDefeat(player: Player, enemyDefinitionId: string)
	self:_progress(player, "Defeat", enemyDefinitionId, 1)
end

function ContractService:_onAction(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "ContractAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		return Validate.maxKeys(p, 4)
	end)
	if not admitted.ok then
		return
	end
	if payload.action == "Accept" then
		self:Accept(player, payload.contractId)
	elseif payload.action == "List" then
		self:PushUpdate(player)
	end
end

return ContractService
