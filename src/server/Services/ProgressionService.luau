--!strict
--[[
	Server-only XP awards, milestones, unlocks, specializations, weapon mastery.
	Clients never supply XP amounts.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Types = require(ReplicatedStorage.Shared.Types)
local Skills = require(ReplicatedStorage.Shared.definitions.Skills)
local ProgressionCurves = require(ReplicatedStorage.Shared.definitions.ProgressionCurves)
local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)
local Milestones = require(ReplicatedStorage.Shared.definitions.Milestones)
local Unlocks = require(ReplicatedStorage.Shared.definitions.Unlocks)
local WeaponCategories = require(ReplicatedStorage.Shared.definitions.WeaponCategories)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

type ProgressionNotify = Types.ProgressionNotify

local SCOPE = "ProgressionService"

local ProgressionService = {}
ProgressionService.__index = ProgressionService

function ProgressionService.new(deps: {
	profileService: any,
	notifyRemote: RemoteEvent,
	specializationRemote: RemoteEvent?,
	remoteGate: any?,
	transactionService: any?,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_notifyRemote = deps.notifyRemote,
		_specRemote = deps.specializationRemote,
		_gate = deps.remoteGate,
		_tx = deps.transactionService,
		_feedback = deps.feedbackRemote,
		_milestoneCallbacks = {} :: { (Player, string) -> () },
	}, ProgressionService)
	return self
end

function ProgressionService:SetTransactionService(tx: any)
	self._tx = tx
end

function ProgressionService:OnMilestone(callback: (Player, string) -> ())
	table.insert(self._milestoneCallbacks, callback)
end

function ProgressionService:Start()
	if self._specRemote and self._gate then
		self._specRemote.OnServerEvent:Connect(function(player: Player, payload: any)
			self:_onSpecializationAction(player, payload)
		end)
	end
	self._profiles:OnProfileReady(function(player, _active)
		self:_evaluateMilestones(player, nil)
	end)
end

local function applyLevelUps(level: number, xp: number): (number, number, boolean)
	local leveled = false
	level = ProgressionCurves.clampLevel(level)
	xp = ProgressionCurves.clampXP(xp)
	while level < Config.MAX_LEVEL do
		local need = ProgressionCurves.xpToNext(level)
		if need <= 0 or xp < need then
			break
		end
		xp -= need
		level += 1
		leveled = true
	end
	if level >= Config.MAX_LEVEL then
		xp = 0
	end
	return level, xp, leveled
end

function ProgressionService:_applyUnlock(player: Player, unlockId: string)
	local unlock = Unlocks.get(unlockId)
	local active = self._profiles:GetProfile(player)
	if active == nil or unlock == nil then
		return
	end
	if unlock.kind == "Recipe" and unlock.targetId then
		active.data.progression.knownRecipes[unlock.targetId] = true
	elseif unlock.kind == "Discovery" and unlock.targetId then
		active.data.world.discoveries[unlock.targetId] = true
	elseif unlock.kind == "Flag" then
		active.data.achievements[unlockId] = true
	elseif unlock.kind == "ContractTier" then
		active.data.achievements[unlockId] = true
	elseif unlock.kind == "Node" or unlock.kind == "Spot" or unlock.kind == "Spec" then
		active.data.achievements[unlockId] = true
	end
end

function ProgressionService:_evaluateMilestones(player: Player, skillId: string?): { string }
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return {}
	end
	local fired = {}
	for _, milestoneId in ipairs(Milestones.Ids) do
		local def = Milestones.get(milestoneId)
		if def and not active.data.progression.milestones[milestoneId] then
			local ok = true
			if def.skillId then
				local skill = active.data.progression.skills[def.skillId]
				if skill == nil or skill.level < (def.requiredSkillLevel or 1) then
					ok = false
				end
			end
			if def.requiredAdventurerLevel then
				if active.data.progression.adventurerLevel < def.requiredAdventurerLevel then
					ok = false
				end
			end
			if skillId and def.skillId and def.skillId ~= skillId and def.requiredAdventurerLevel == nil then
				-- still evaluate adventurer ones always; skill-gated only when matching
			end
			if ok then
				active.data.progression.milestones[milestoneId] = true
				for _, unlockId in ipairs(def.unlockIds) do
					self:_applyUnlock(player, unlockId)
				end
				table.insert(fired, milestoneId)
				for _, cb in ipairs(self._milestoneCallbacks) do
					task.spawn(cb, player, milestoneId)
				end
				if self._feedback then
					self._feedback:FireClient(player, {
						kind = "Milestone",
						text = def.displayName .. " unlocked",
					})
				end
			end
		end
	end
	return fired
end

function ProgressionService:HasUnlock(player: Player, unlockId: string): boolean
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return false
	end
	if active.data.progression.milestones[unlockId] then
		return true
	end
	if active.data.achievements[unlockId] then
		return true
	end
	local unlock = Unlocks.get(unlockId)
	if unlock and unlock.kind == "Recipe" and unlock.targetId then
		return active.data.progression.knownRecipes[unlock.targetId] == true
	end
	-- Default recipes without unlock requirement are handled by CraftingService.
	return false
end

function ProgressionService:KnowsRecipe(player: Player, recipeId: string): boolean
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return false
	end
	return active.data.progression.knownRecipes[recipeId] == true
end

function ProgressionService:AwardSkillXP(player: Player, skillId: string, amount: number): Result.Result<ProgressionNotify>
	if typeof(skillId) ~= "string" or not Skills.isValid(skillId) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	if typeof(amount) ~= "number" or amount ~= amount or amount <= 0 then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	amount = math.floor(math.min(amount, 100_000))

	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	local skill = active.data.progression.skills[skillId]
	if skill == nil then
		active.data.progression.skills[skillId] = { level = 1, xp = 0 }
		skill = active.data.progression.skills[skillId]
	end

	local oldSkillLevel = skill.level
	skill.xp += amount
	local skillLeveled: boolean
	skill.level, skill.xp, skillLeveled = applyLevelUps(skill.level, skill.xp)

	local advXP = ProgressionCurves.adventurerXPFromSkillXP(amount)
	local advLeveled = false
	if advXP > 0 then
		active.data.progression.adventurerXP += advXP
		active.data.progression.adventurerLevel, active.data.progression.adventurerXP, advLeveled =
			applyLevelUps(active.data.progression.adventurerLevel, active.data.progression.adventurerXP)
	end

	local fired = self:_evaluateMilestones(player, skillId)
	local unlockIds = {}
	for _, mid in ipairs(fired) do
		local mdef = Milestones.get(mid)
		if mdef then
			for _, uid in ipairs(mdef.unlockIds) do
				table.insert(unlockIds, uid)
			end
		end
	end

	self._profiles:MarkDirty(player)
	self._profiles:PushReadySnapshot(player, nil)

	local notify: ProgressionNotify = {
		skillId = skillId,
		skillLevel = skill.level,
		skillXP = skill.xp,
		skillXPToNext = ProgressionCurves.xpToNext(skill.level),
		adventurerLevel = active.data.progression.adventurerLevel,
		adventurerXP = active.data.progression.adventurerXP,
		adventurerXPToNext = ProgressionCurves.xpToNext(active.data.progression.adventurerLevel),
		leveledUpSkill = skillLeveled or (skill.level > oldSkillLevel),
		leveledUpAdventurer = advLeveled,
		xpGained = amount,
		milestoneId = fired[1],
		unlockIds = unlockIds,
	}
	self._notifyRemote:FireClient(player, notify)
	Logger.info(SCOPE, string.format("AwardSkillXP user=%d skill=%s amount=%d", player.UserId, skillId, amount))
	return Result.ok(notify)
end

function ProgressionService:AwardMasteryXP(player: Player, categoryId: string, amount: number): Result.Result<ProgressionNotify>
	if not WeaponCategories.isValid(categoryId) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	if typeof(amount) ~= "number" or amount ~= amount or amount <= 0 then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	amount = math.floor(math.min(amount, 50_000))
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local mastery = active.data.progression.weaponMastery[categoryId]
	if mastery == nil then
		active.data.progression.weaponMastery[categoryId] = { level = 1, xp = 0 }
		mastery = active.data.progression.weaponMastery[categoryId]
	end
	mastery.xp += amount
	local leveled: boolean
	mastery.level, mastery.xp, leveled = applyLevelUps(mastery.level, mastery.xp)
	self._profiles:MarkDirty(player)
	local notify: ProgressionNotify = {
		adventurerLevel = active.data.progression.adventurerLevel,
		adventurerXP = active.data.progression.adventurerXP,
		adventurerXPToNext = ProgressionCurves.xpToNext(active.data.progression.adventurerLevel),
		masteryCategory = categoryId,
		masteryLevel = mastery.level,
		masteryXP = mastery.xp,
		xpGained = amount,
		leveledUpSkill = leveled,
	}
	self._notifyRemote:FireClient(player, notify)
	return Result.ok(notify)
end

function ProgressionService:ChooseSpecialization(player: Player, specId: string, clientToken: string?): Result.Result<boolean>
	if not Specializations.isValid(specId) then
		return Result.publicErr(Result.Codes.INVALID_SPEC)
	end
	local path = Specializations.get(specId)
	assert(path ~= nil)
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	local current = active.data.progression.specializationChoices[path.skillId]
	if current == nil then
		active.data.progression.specializationChoices[path.skillId] = specId
		for _, rewardId in ipairs(path.milestoneRewardIds) do
			self:_applyUnlock(player, rewardId)
		end
		self._profiles:MarkDirty(player)
		self._profiles:SaveCheckpoint(player, "SpecChoose")
		self._profiles:PushReadySnapshot(player, nil)
		return Result.ok(true)
	end

	if current == specId then
		return Result.publicErr(Result.Codes.ALREADY_CHOSEN)
	end

	-- Switch: first free, later currency
	if not active.data.progression.specializationFreeSwitchUsed then
		active.data.progression.specializationFreeSwitchUsed = true
		active.data.progression.specializationChoices[path.skillId] = specId
		self._profiles:MarkDirty(player)
		self._profiles:SaveCheckpoint(player, "SpecFreeSwitch")
		self._profiles:PushReadySnapshot(player, nil)
		return Result.ok(true)
	end

	if self._tx == nil then
		return Result.publicErr(Result.Codes.INTERNAL)
	end
	local spend = self._tx:SpendPrimary(player, Config.SPECIALIZATION_RESPEC_COST, clientToken or ("spec:" .. specId))
	if not spend.ok then
		return spend
	end
	active.data.progression.specializationChoices[path.skillId] = specId
	self._profiles:MarkDirty(player)
	self._profiles:SaveCheckpoint(player, "SpecPaidSwitch")
	self._profiles:PushReadySnapshot(player, nil)
	return Result.ok(true)
end

function ProgressionService:_onSpecializationAction(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "SpecializationAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		return Validate.maxKeys(p, 4)
	end)
	if not admitted.ok then
		return
	end
	if typeof(payload.action) ~= "string" then
		return
	end
	if payload.action == "Choose" or payload.action == "Switch" then
		self:ChooseSpecialization(player, payload.specId, payload.clientToken)
	end
end

return ProgressionService
