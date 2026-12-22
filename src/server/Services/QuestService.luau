--!strict
--[[
	Server-authoritative quest engine: accept, progress, turn-in, rewards, journal.
	Client never grants quest completion or rewards.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Types = require(ReplicatedStorage.Shared.Types)
local Quests = require(ReplicatedStorage.Shared.definitions.Quests)
local QuestLogic = require(ReplicatedStorage.Shared.QuestLogic)
local Npcs = require(ReplicatedStorage.Shared.definitions.Npcs)
local EquipmentSlots = require(ReplicatedStorage.Shared.definitions.EquipmentSlots)
local Config = require(ReplicatedStorage.Shared.Config)

type QuestProgress = Types.QuestProgress

local SCOPE = "QuestService"
local STARTER_PICKAXE = "tool_copper_pickaxe"
local STARTER_EXTRAS = {
	"weapon_copper_sword",
	"tool_copper_axe",
	"tool_copper_rod",
} :: { string }
local VISIT_RANGE = 28
local PARTY_SHARE_RANGE = 80

local QuestService = {}
QuestService.__index = QuestService

function QuestService.new(deps: {
	profileService: any,
	inventoryService: any,
	progressionService: any?,
	transactionService: any?,
	remoteGate: any?,
	questUpdateRemote: RemoteEvent,
	questActionRemote: RemoteEvent?,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_progression = deps.progressionService,
		_tx = deps.transactionService,
		_gate = deps.remoteGate,
		_questRemote = deps.questUpdateRemote,
		_actionRemote = deps.questActionRemote,
		_feedback = deps.feedbackRemote,
		_visitConn = nil :: RBXScriptConnection?,
		_visitAcc = 0,
		_party = nil :: any,
	}, QuestService)
	return self
end

function QuestService:SetPartyService(partyService: any)
	self._party = partyService
end

function QuestService:SetProgressionService(progression: any)
	self._progression = progression
end

function QuestService:SetTransactionService(tx: any)
	self._tx = tx
end

local function emptyQuestState(): any
	return {
		active = {},
		completed = {},
		abandoned = {},
		pinned = {},
		rewarded = {},
		dialogueFlags = {},
		repeatCounts = {},
		lastCompletedAt = {},
	}
end

function QuestService:_ensureQuestShape(data: any)
	if data.quests == nil then
		data.quests = emptyQuestState()
	end
	local q = data.quests
	q.active = q.active or {}
	q.completed = q.completed or {}
	q.abandoned = q.abandoned or {}
	q.pinned = q.pinned or {}
	q.rewarded = q.rewarded or {}
	q.dialogueFlags = q.dialogueFlags or {}
	q.repeatCounts = q.repeatCounts or {}
	q.lastCompletedAt = q.lastCompletedAt or {}
	if data.relationships == nil then
		data.relationships = {}
	end
	if data.settings then
		if data.settings.showQuestMarkers == nil then
			data.settings.showQuestMarkers = true
		end
	end
end

function QuestService:_toast(player: Player, message: string)
	if self._feedback then
		self._feedback:FireClient(player, { kind = "Quest", message = message })
	end
end

function QuestService:_grantStarters(player: Player, active: any)
	if not self._inventory:HasDefinition(player, STARTER_PICKAXE) then
		local added = self._inventory:AddItem(player, STARTER_PICKAXE, 1)
		if added.ok then
			local instance = added.value
			if instance then
				self._inventory:Equip(player, instance.instanceId)
			end
			Logger.info(SCOPE, "Granted starter pickaxe to " .. tostring(player.UserId))
		end
	else
		local equipped = self._inventory:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
		if equipped ~= STARTER_PICKAXE then
			for _, item in ipairs(active.data.inventory.items) do
				if item.definitionId == STARTER_PICKAXE then
					self._inventory:Equip(player, item.instanceId)
					break
				end
			end
		end
	end
	for _, defId in ipairs(STARTER_EXTRAS) do
		if not self._inventory:HasDefinition(player, defId) then
			local added = self._inventory:AddItem(player, defId, 1)
			if added.ok and defId == "weapon_copper_sword" and added.value then
				self._inventory:Equip(player, added.value.instanceId, EquipmentSlots.Weapon1)
			end
		end
	end
	if self._inventory:HasDefinition(player, "weapon_copper_sword") then
		local w1 = self._inventory:GetEquippedDefinitionId(player, EquipmentSlots.Weapon1)
		local w2 = self._inventory:GetEquippedDefinitionId(player, EquipmentSlots.Weapon2)
		if w1 ~= "weapon_copper_sword" and w2 ~= "weapon_copper_sword" then
			for _, item in ipairs(active.data.inventory.items) do
				if item.definitionId == "weapon_copper_sword" then
					self._inventory:Equip(player, item.instanceId, EquipmentSlots.Weapon1)
					break
				end
			end
		else
			self._inventory:SetHeldFocus(player, "Weapon")
		end
	end
	local seedOrder = {
		"weapon_copper_sword",
		STARTER_PICKAXE,
		"tool_copper_axe",
		"tool_copper_rod",
	}
	for slotIndex, defId in ipairs(seedOrder) do
		for _, item in ipairs(active.data.inventory.items) do
			if item.definitionId == defId then
				self._inventory:AssignHotbar(player, slotIndex, item.instanceId)
				break
			end
		end
	end
	if self._inventory:HasDefinition(player, "weapon_copper_sword") then
		self._inventory:ActivateHotbar(player, 1)
	end
end

function QuestService:_migrateLegacy(player: Player, active: any)
	self:_ensureQuestShape(active.data)
	local quests = active.data.quests
	-- Old auto-accepted mining intro: keep progress if it already exists.
	local intro = quests.active.quest_intro_first_ore
	if intro and intro.objectives and intro.objectives.mine_copper == nil then
		intro.objectives.mine_copper = 0
	end
	if quests.completed.quest_intro_first_ore and not quests.completed.quest_main_arrival then
		-- Returning miners already passed onboarding work; do not softlock the new chain.
		quests.completed.quest_main_arrival = true
		quests.rewarded.quest_main_arrival = true
	end
	if quests.completed.quest_dungeon_intro then
		quests.rewarded.quest_dungeon_intro = quests.rewarded.quest_dungeon_intro or true
	end
	for questId, progress in pairs(quests.active) do
		local def = Quests.get(questId)
		if def then
			progress.currentStage = progress.currentStage or 1
			progress.status = progress.status or "Active"
			progress.objectives = progress.objectives or {}
			progress.acceptedAt = progress.acceptedAt or os.time()
			local stage = def.stages[progress.currentStage]
			if stage then
				for _, objective in ipairs(stage.objectives) do
					if progress.objectives[objective.key] == nil then
						progress.objectives[objective.key] = 0
					end
				end
			end
		end
	end
	self:_syncRetroactive(player, active)
end

function QuestService:_syncRetroactive(player: Player, active: any)
	for questId, progress in pairs(active.data.quests.active) do
		local def = Quests.get(questId)
		if def then
			local stage = def.stages[progress.currentStage]
			if stage then
				for _, objective in ipairs(stage.objectives) do
					if objective.type == "discover" or objective.type == "investigate" then
						if active.data.world and active.data.world.discoveries[objective.targetId] == true then
							progress.objectives[objective.key] = math.max(progress.objectives[objective.key] or 0, objective.count)
						end
					elseif objective.type == "visit" and active.data.world then
						if active.data.world.unlockedCheckpoints[objective.targetId] == true then
							progress.objectives[objective.key] = math.max(progress.objectives[objective.key] or 0, objective.count)
						end
					elseif objective.type == "deliver" then
						local have = self._inventory:CountOf(player, objective.targetId)
						if have >= objective.count then
							progress.objectives[objective.key] = math.max(progress.objectives[objective.key] or 0, 0)
						end
					elseif objective.type == "gather" and questId ~= "quest_intro_first_ore" and questId ~= "quest_main_skill_tour" then
						local have = self._inventory:CountOf(player, objective.targetId)
						if have > 0 then
							progress.objectives[objective.key] = math.min(objective.count, math.max(progress.objectives[objective.key] or 0, have))
						end
					end
				end
			end
			self:_refreshReadyState(active, questId, def, progress)
		end
	end
	self:_turnInReady(player)
end

function QuestService:_turnInReady(player: Player)
	if self._turningIn then
		return
	end
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	self._turningIn = true
	local readyIds = {}
	for questId, progress in pairs(active.data.quests.active) do
		if progress.status == "ReadyToTurnIn" then
			table.insert(readyIds, questId)
		end
	end
	for _, questId in ipairs(readyIds) do
		self:TurnIn(player, questId)
	end
	self._turningIn = false
end

function QuestService:_isLocked(def: any): boolean
	-- Phase 5 opens the interior; lockedUntil remains a data hook for future gates.
	if def.lockedUntil == "dungeon_interior" then
		return false
	end
	return typeof(def.lockedUntil) == "string" and def.lockedUntil ~= ""
end

function QuestService:_eligible(active: any, def: any): (boolean, string?)
	if self:_isLocked(def) then
		return false, "UNAVAILABLE"
	end
	if def.rotation == "weekly" then
		-- Weekly quests stay acceptable all week; no attendance fail.
	end
	local completed = active.data.quests.completed
	if def.repeatable ~= true and completed[def.id] == true then
		return false, "COMPLETED"
	end
	if active.data.quests.active[def.id] then
		return false, "ACTIVE"
	end
	local prereq = def.prerequisites
	if prereq then
		if not QuestLogic.prerequisitesMet(prereq.quests, completed) then
			return false, "PREREQ"
		end
		if prereq.minAdventurerLevel and active.data.progression.adventurerLevel < prereq.minAdventurerLevel then
			return false, "LEVEL"
		end
	end
	if def.repeatable == true then
		local last = active.data.quests.lastCompletedAt[def.id]
		local cd = def.cooldownSeconds or 0
		if last and cd > 0 and (os.time() - last) < cd then
			return false, "COOLDOWN"
		end
		if def.rotation == "weekly" then
			local week = QuestLogic.utcWeekIndex(os.time())
			local lastWeek = last and QuestLogic.utcWeekIndex(last) or -1
			if lastWeek == week then
				return false, "ROTATION"
			end
		end
	end
	return true, nil
end

function QuestService:_newProgress(def: any): QuestProgress
	local objectives = {}
	local stage = def.stages[1]
	if stage then
		for _, objective in ipairs(stage.objectives) do
			objectives[objective.key] = 0
		end
	end
	return {
		status = "Active",
		currentStage = 1,
		objectives = objectives,
		acceptedAt = os.time(),
	}
end

function QuestService:Accept(player: Player, questId: string): Result.Result<any>
	local def = Quests.get(questId)
	if def == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureQuestShape(active.data)
	if active.data.quests.abandoned[questId] then
		return self:Resume(player, questId)
	end
	local ok, reason = self:_eligible(active, def)
	if not ok then
		return Result.err(Result.Codes.INVALID_TARGET, reason or "Quest unavailable.")
	end
	active.data.quests.active[questId] = self:_newProgress(def)
	if #active.data.quests.pinned < QuestLogic.PINNED_LIMIT then
		table.insert(active.data.quests.pinned, questId)
	end
	self:_syncRetroactive(player, active)
	self._profiles:MarkDirty(player)
	self._profiles:SaveCheckpoint(player, "QuestAccept")
	self:_toast(player, "Quest accepted: " .. def.displayName)
	self:_push(player)
	return Result.ok({ questId = questId })
end

function QuestService:Abandon(player: Player, questId: string): Result.Result<any>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureQuestShape(active.data)
	local progress = active.data.quests.active[questId]
	if progress == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	progress.status = "Abandoned"
	active.data.quests.abandoned[questId] = progress
	active.data.quests.active[questId] = nil
	self:_unpin(active, questId)
	self._profiles:MarkDirty(player)
	self:_toast(player, "Quest abandoned. Progress is kept.")
	self:_push(player)
	return Result.ok(true)
end

function QuestService:Resume(player: Player, questId: string): Result.Result<any>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureQuestShape(active.data)
	local progress = active.data.quests.abandoned[questId]
	if progress == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	progress.status = "Active"
	active.data.quests.active[questId] = progress
	active.data.quests.abandoned[questId] = nil
	self._profiles:MarkDirty(player)
	self:_toast(player, "Quest resumed.")
	self:_push(player)
	return Result.ok(true)
end

function QuestService:_unpin(active: any, questId: string)
	local nextPinned = {}
	for _, id in ipairs(active.data.quests.pinned) do
		if id ~= questId then
			table.insert(nextPinned, id)
		end
	end
	active.data.quests.pinned = nextPinned
end

function QuestService:Pin(player: Player, questId: string, pinned: boolean): Result.Result<any>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureQuestShape(active.data)
	if active.data.quests.active[questId] == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if pinned then
		if not QuestLogic.canPin(active.data.quests.pinned, questId, Config.PINNED_QUEST_LIMIT or QuestLogic.PINNED_LIMIT) then
			return Result.err(Result.Codes.INVALID_TARGET, "Pinned quest limit reached.")
		end
		local already = false
		for _, id in ipairs(active.data.quests.pinned) do
			if id == questId then
				already = true
			end
		end
		if not already then
			table.insert(active.data.quests.pinned, questId)
		end
	else
		self:_unpin(active, questId)
	end
	self._profiles:MarkDirty(player)
	self:_push(player)
	return Result.ok(true)
end

function QuestService:_refreshReadyState(active: any, questId: string, def: any, progress: any)
	local stage = def.stages[progress.currentStage]
	if stage == nil then
		return
	end
	if QuestLogic.stageRequiredComplete(stage.objectives, progress.objectives) then
		if progress.currentStage < #def.stages then
			progress.currentStage += 1
			local nextStage = def.stages[progress.currentStage]
			if nextStage then
				for _, objective in ipairs(nextStage.objectives) do
					if progress.objectives[objective.key] == nil then
						progress.objectives[objective.key] = 0
					end
				end
			end
			progress.status = "Active"
		else
			progress.status = "ReadyToTurnIn"
		end
	end
end

function QuestService:_grantRewards(player: Player, def: any, bonus: boolean)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	self:_ensureQuestShape(active.data)
	local rewardKey = def.id
	if def.repeatable == true then
		local count = (active.data.quests.repeatCounts[def.id] or 0) + 1
		rewardKey = def.id .. ":" .. tostring(count)
	elseif active.data.quests.rewarded[def.id] == true then
		return
	end
	local token = "quest:" .. rewardKey
	local rewards = def.rewards
	if self._tx and rewards.primaryCurrency and rewards.primaryCurrency > 0 then
		self._tx:GrantPrimary(player, rewards.primaryCurrency, token .. ":cur")
	end
	if self._progression and rewards.skillId and rewards.skillXP and rewards.skillXP > 0 then
		self._progression:AwardSkillXP(player, rewards.skillId, rewards.skillXP)
	end
	if self._tx and rewards.items then
		self._tx:GrantItems(player, rewards.items, token .. ":items", false)
	end
	local flags = active.data.quests.dialogueFlags
	local dialogueBonus = 0
	if def.id == "quest_main_recover_seals" and flags.dialogue_sela_steady == true then
		dialogueBonus = 4
	elseif def.id == "quest_main_resolution" and flags.dialogue_mara_eager == true then
		dialogueBonus = 4
	elseif def.id == "quest_main_missing_patrol" and flags.dialogue_rook_quiet == true then
		dialogueBonus = 3
	end
	if self._tx and dialogueBonus > 0 then
		self._tx:GrantPrimary(player, dialogueBonus, token .. ":dialogue")
	end
	if bonus and def.bonusRewards then
		local bonusRewards = def.bonusRewards
		if self._tx and bonusRewards.primaryCurrency and bonusRewards.primaryCurrency > 0 then
			self._tx:GrantPrimary(player, bonusRewards.primaryCurrency, token .. ":bonus")
		end
		if self._progression and bonusRewards.skillId and bonusRewards.skillXP then
			self._progression:AwardSkillXP(player, bonusRewards.skillId, bonusRewards.skillXP)
		end
		if self._tx and bonusRewards.items then
			self._tx:GrantItems(player, bonusRewards.items, token .. ":bonusitems", false)
		end
	end
	if def.repeatable == true then
		active.data.quests.repeatCounts[def.id] = (active.data.quests.repeatCounts[def.id] or 0) + 1
		active.data.quests.lastCompletedAt[def.id] = os.time()
	else
		active.data.quests.rewarded[def.id] = true
	end
end

function QuestService:TurnIn(player: Player, questId: string): Result.Result<any>
	local def = Quests.get(questId)
	local active = self._profiles:GetProfile(player)
	if def == nil or active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureQuestShape(active.data)
	local progress = active.data.quests.active[questId]
	if progress == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	self:_refreshReadyState(active, questId, def, progress)
	if progress.status ~= "ReadyToTurnIn" then
		return Result.err(Result.Codes.INVALID_TARGET, "Objectives incomplete.")
	end
	if active.data.quests.rewarded[questId] == true and def.repeatable ~= true then
		return Result.err(Result.Codes.INVALID_TARGET, "Reward already claimed.")
	end
	local stage = def.stages[progress.currentStage] or def.stages[#def.stages]
	local bonus = stage ~= nil and QuestLogic.bonusComplete(stage.objectives, progress.objectives)
	self:_grantRewards(player, def, bonus)
	active.data.quests.active[questId] = nil
	if def.repeatable ~= true then
		active.data.quests.completed[questId] = true
	end
	if questId == "quest_main_arrival" then
		active.data.quests.dialogueFlags.metMara = true
	elseif questId == "quest_main_first_craft" then
		active.data.quests.dialogueFlags.helpedForge = true
	elseif questId == "quest_main_missing_patrol" then
		active.data.quests.dialogueFlags.toldPatrolTruth = true
	elseif questId == "quest_main_recover_seals" then
		active.data.quests.dialogueFlags.sealsReturned = true
	elseif questId == "quest_main_resolution" then
		active.data.quests.dialogueFlags.arcResolved = true
	elseif questId == "quest_side_orin_lore" then
		active.data.quests.dialogueFlags.heardLockHint = true
	end
	self:_unpin(active, questId)
	self:_offerFollowups(player, active)
	self:_turnInReady(player)
	self._profiles:MarkDirty(player)
	self._profiles:SaveCheckpoint(player, "QuestComplete")
	self._profiles:PushReadySnapshot(player)
	self:_toast(player, "Quest complete: " .. def.displayName)
	self:_push(player)
	Logger.info(SCOPE, string.format("Complete user=%d quest=%s", player.UserId, questId))
	return Result.ok({ questId = questId, bonus = bonus })
end

function QuestService:_offerFollowups(player: Player, active: any)
	for _, questId in ipairs(Quests.MAIN_ORDER) do
		local def = Quests.get(questId)
		if def and active.data.quests.completed[questId] ~= true and active.data.quests.active[questId] == nil then
			local ok = self:_eligible(active, def)
			if ok then
				active.data.quests.active[questId] = self:_newProgress(def)
				if #active.data.quests.pinned < QuestLogic.PINNED_LIMIT then
					table.insert(active.data.quests.pinned, questId)
				end
				self:_toast(player, "New quest: " .. def.displayName)
				break
			end
		end
	end
	self:_syncRetroactive(player, active)
end

function QuestService:_tryAutoTurnIn(player: Player, questId: string)
	local def = Quests.get(questId)
	local active = self._profiles:GetProfile(player)
	if def == nil or active == nil then
		return
	end
	local progress = active.data.quests.active[questId]
	if progress and progress.status == "ReadyToTurnIn" then
		self:TurnIn(player, questId)
	end
end

function QuestService:Report(player: Player, eventType: string, targetId: string, amount: number?)
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return
	end
	self:_ensureQuestShape(active.data)
	local add = amount or 1
	local dirty = false
	local readyIds = {}
	for questId, progress in pairs(active.data.quests.active) do
		local def = Quests.get(questId)
		if def and progress.status ~= "ReadyToTurnIn" then
			local stage = def.stages[progress.currentStage]
			if stage then
				for _, objective in ipairs(stage.objectives) do
					local targetOk = objective.targetId == targetId
						or objective.targetId == "enemy_any"
					if targetOk and QuestLogic.eventMatches(objective.type, eventType) then
						if objective.type == "deliver" then
							-- Deliver progress is confirmed on talk/turn-in, not pickup.
						else
							local current = progress.objectives[objective.key] or 0
							if current < objective.count then
								progress.objectives[objective.key] = math.min(objective.count, current + add)
								dirty = true
							end
						end
					end
				end
				self:_refreshReadyState(active, questId, def, progress)
				if progress.status == "ReadyToTurnIn" then
					table.insert(readyIds, questId)
				end
			end
		end
	end
	if dirty then
		self._profiles:MarkDirty(player)
		self:_push(player)
	end
	for _, questId in ipairs(readyIds) do
		self:_tryAutoTurnIn(player, questId)
	end
	self:_shareParty(player, eventType, targetId, add)
end

function QuestService:_shareParty(source: Player, eventType: string, targetId: string, amount: number)
	if eventType ~= "kill" and eventType ~= "gather" and eventType ~= "catch" then
		return
	end
	local sourceRoot = source.Character and source.Character:FindFirstChild("HumanoidRootPart")
	if sourceRoot == nil or not sourceRoot:IsA("BasePart") then
		return
	end
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= source then
			local otherRoot = other.Character and other.Character:FindFirstChild("HumanoidRootPart")
			if otherRoot and otherRoot:IsA("BasePart") then
				local dist = (otherRoot.Position - sourceRoot.Position).Magnitude
				local sameParty = self._party ~= nil and self._party:AreSameParty(source, other)
				local contributed = dist <= PARTY_SHARE_RANGE
				if QuestLogic.participationOk(false, sameParty, contributed) then
					local active = self._profiles:GetProfile(other)
					if active then
						self:_ensureQuestShape(active.data)
						for questId, progress in pairs(active.data.quests.active) do
							local def = Quests.get(questId)
							if def and def.partyShare == true then
								self:_applyShared(other, def, progress, eventType, targetId, amount)
							end
						end
					end
				end
			end
		end
	end
end

function QuestService:_applyShared(player: Player, def: any, progress: any, eventType: string, targetId: string, amount: number)
	local stage = def.stages[progress.currentStage]
	if stage == nil then
		return
	end
	local dirty = false
	for _, objective in ipairs(stage.objectives) do
		local targetOk = objective.targetId == targetId or objective.targetId == "enemy_any"
		if targetOk and QuestLogic.eventMatches(objective.type, eventType) then
			local current = progress.objectives[objective.key] or 0
			if current < objective.count then
				progress.objectives[objective.key] = math.min(objective.count, current + amount)
				dirty = true
			end
		end
	end
	if dirty then
		local active = self._profiles:GetProfile(player)
		if active then
			self:_refreshReadyState(active, def.id, def, progress)
			self._profiles:MarkDirty(player)
			self:_push(player)
			if progress.status == "ReadyToTurnIn" then
				self:_tryAutoTurnIn(player, def.id)
			end
		end
	end
end

function QuestService:OnTalk(player: Player, npcId: string)
	self:Report(player, "talk", npcId, 1)
	if npcId == "npc_guide_mara" then
		local active = self._profiles:GetProfile(player)
		if active then
			self:_ensureQuestShape(active.data)
			active.data.quests.dialogueFlags.metMara = true
			self._profiles:MarkDirty(player)
		end
	end
	self:_tryDeliver(player, npcId)
end

function QuestService:_tryDeliver(player: Player, npcId: string)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	self:_ensureQuestShape(active.data)
	for questId, progress in pairs(active.data.quests.active) do
		local def = Quests.get(questId)
		if def and (def.turnInNpcId == npcId or def.giverNpcId == npcId) then
			local stage = def.stages[progress.currentStage]
			if stage then
				for _, objective in ipairs(stage.objectives) do
					if objective.type == "deliver" then
						local have = self._inventory:CountOf(player, objective.targetId)
						if have >= objective.count then
							local removed = self._inventory:RemoveByDefinition(player, objective.targetId, objective.count)
							if removed.ok then
								progress.objectives[objective.key] = objective.count
								self:_refreshReadyState(active, questId, def, progress)
								self._profiles:MarkDirty(player)
							end
						end
					end
				end
			end
			if progress.status == "ReadyToTurnIn" then
				self:TurnIn(player, questId)
			end
		end
	end
	self:_push(player)
end

function QuestService:ApplyDialogueChoice(player: Player, npcId: string, choiceId: string, flag: string?, relationshipDelta: number?)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	self:_ensureQuestShape(active.data)
	if typeof(flag) == "string" and flag ~= "" then
		active.data.quests.dialogueFlags[flag] = true
	end
	if typeof(relationshipDelta) == "number" then
		local current = active.data.relationships[npcId] or 0
		active.data.relationships[npcId] = math.clamp(current + relationshipDelta, 0, 100)
	end
	self._profiles:MarkDirty(player)
	self:_push(player)
end

function QuestService:OnMiningSuccess(player: Player, _nodeDefId: string, granted: { { definitionId: string, quantity: number } })
	for _, g in ipairs(granted) do
		self:Report(player, "gather", g.definitionId, g.quantity)
	end
end

function QuestService:OnGather(player: Player, definitionId: string, amount: number)
	self:Report(player, "gather", definitionId, amount)
end

function QuestService:OnCatch(player: Player, definitionId: string, amount: number)
	self:Report(player, "catch", definitionId, amount)
end

function QuestService:OnCraft(player: Player, recipeId: string, amount: number, isRefining: boolean?)
	if isRefining then
		self:Report(player, "refine", recipeId, amount)
	else
		self:Report(player, "craft", recipeId, amount)
	end
end

function QuestService:OnKill(player: Player, enemyDefinitionId: string)
	self:Report(player, "kill", enemyDefinitionId, 1)
	if enemyDefinitionId == "enemy_slime_elite" then
		local active = self._profiles:GetProfile(player)
		if active and active.data.quests.active.quest_main_recover_seals then
			if self._inventory:CountOf(player, "quest_watch_seal") <= 0 then
				self._inventory:AddItem(player, "quest_watch_seal", 1)
				self:_toast(player, "The elite slime drops a cracked Watch Seal.")
			end
		end
	end
end

function QuestService:OnDiscover(player: Player, discoveryId: string)
	self:Report(player, "discover", discoveryId, 1)
	self:Report(player, "investigate", discoveryId, 1)
	self:NotifyExternalQuest(player)
end

function QuestService:OnVisit(player: Player, locationId: string)
	self:Report(player, "visit", locationId, 1)
end

function QuestService:OnInvestigate(player: Player, targetId: string)
	self:Report(player, "investigate", targetId, 1)
	self:Report(player, "interact", targetId, 1)
end

function QuestService:OnDungeonComplete(player: Player, dungeonId: string)
	self:Report(player, "complete_dungeon", dungeonId, 1)
end

function QuestService:ForceAcceptForProbe(player: Player, questId: string): Result.Result<any>
	local def = Quests.get(questId)
	local active = self._profiles:GetProfile(player)
	if def == nil or active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureQuestShape(active.data)
	if active.data.quests.active[questId] then
		return Result.ok({ questId = questId })
	end
	active.data.quests.active[questId] = self:_newProgress(def)
	self:_syncRetroactive(player, active)
	self._profiles:MarkDirty(player)
	self:_push(player)
	return Result.ok({ questId = questId, forced = true })
end

function QuestService:NotifyExternalQuest(player: Player)
	local active = self._profiles:GetProfile(player)
	if active then
		self:_ensureQuestShape(active.data)
		if active.data.world.discoveries.dungeon_oldwatch_entrance and active.data.quests.completed.quest_dungeon_intro ~= true then
			if active.data.quests.active.quest_dungeon_intro == nil then
				local def = Quests.get("quest_dungeon_intro")
				if def then
					active.data.quests.active.quest_dungeon_intro = self:_newProgress(def)
					self:_toast(player, "Discovery: the sealed gate. Check the journal.")
				end
			end
		end
		local discoveryOffers = {
			secret_region_overlook = "quest_side_overlook",
			journal_softwood_1 = "quest_side_journal_circuit",
			journal_lanternmere_1 = "quest_side_journal_circuit",
			journal_copperdeep_1 = "quest_side_journal_circuit",
			journal_oldwatch_1 = "quest_side_journal_circuit",
			collect_oldwatch_seal = "quest_side_orin_lore",
		}
		for discoveryId, questId in pairs(discoveryOffers) do
			if active.data.world.discoveries[discoveryId] == true then
				local def = Quests.get(questId)
				if def and active.data.quests.completed[questId] ~= true and active.data.quests.active[questId] == nil then
					local ok = self:_eligible(active, def)
					if ok then
						self:_toast(player, "Quest available: " .. def.displayName .. ". Open the journal or talk to the giver.")
					end
				end
			end
		end
		self:_syncRetroactive(player, active)
	end
	self:_push(player)
end

function QuestService:_objectiveText(player: Player): string?
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return nil
	end
	self:_ensureQuestShape(active.data)
	local pinned = active.data.quests.pinned
	local questId = pinned[1]
	if questId == nil then
		for id in pairs(active.data.quests.active) do
			questId = id
			break
		end
	end
	if questId == nil then
		if active.data.quests.completed.quest_main_resolution then
			return "Local mystery resolved. Side roads and the sealed gate remain."
		end
		return "Talk to Mara in the plaza."
	end
	local def = Quests.get(questId)
	local progress = active.data.quests.active[questId]
	if def == nil or progress == nil then
		return def and def.completeHint or nil
	end
	local stage = def.stages[progress.currentStage]
	if stage == nil then
		return def.description
	end
	for _, objective in ipairs(stage.objectives) do
		if objective.optional ~= true then
			local current = progress.objectives[objective.key] or 0
			if current < objective.count then
				return string.format("%s (%d/%d)", objective.hint or def.description, current, objective.count)
			end
		end
	end
	return def.displayName .. " — return to turn in."
end

function QuestService:_journalPayload(player: Player): any
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return { quests = {}, pinned = {}, markersEnabled = true }
	end
	self:_ensureQuestShape(active.data)
	local list = {}
	local function pushDef(def: any, status: string, progress: any?)
		local objectives = {}
		local stage = def.stages[(progress and progress.currentStage) or 1]
		if stage then
			for _, objective in ipairs(stage.objectives) do
				local current = progress and (progress.objectives[objective.key] or 0) or 0
				if status == "Completed" then
					current = objective.count
				end
				table.insert(objectives, {
					key = objective.key,
					type = objective.type,
					text = objective.hint or objective.key,
					count = objective.count,
					current = current,
					optional = objective.optional == true,
					locationId = objective.locationId,
				})
			end
		end
		table.insert(list, {
			id = def.id,
			questType = def.questType,
			title = def.displayName,
			description = def.description,
			status = status,
			stage = progress and progress.currentStage or 0,
			stageTitle = stage and stage.title or "",
			objectives = objectives,
			lore = def.lore,
			regionId = def.regionId,
			giverNpcId = def.giverNpcId,
			rewards = def.rewards,
			locked = self:_isLocked(def),
		})
	end
	for _, questId in ipairs(Quests.Ids) do
		local def = Quests.get(questId)
		if def then
			if active.data.quests.active[questId] then
				pushDef(def, active.data.quests.active[questId].status, active.data.quests.active[questId])
			elseif active.data.quests.abandoned[questId] then
				local abandoned = active.data.quests.abandoned[questId]
				local status = if abandoned.status == "Failed" then "Failed" else "Abandoned"
				pushDef(def, status, abandoned)
			elseif active.data.quests.completed[questId] then
				pushDef(def, "Completed", nil)
			else
				local ok, reason = self:_eligible(active, def)
				if self:_isLocked(def) then
					pushDef(def, "Unavailable", nil)
				elseif ok then
					pushDef(def, "Available", nil)
				elseif reason == "PREREQ" or reason == "LEVEL" then
					-- Hide distant locked chain entries except the next main quest.
				end
			end
		end
	end
	local markers = {}
	if active.data.settings.showQuestMarkers ~= false then
		for _, questId in ipairs(active.data.quests.pinned) do
			local def = Quests.get(questId)
			local progress = active.data.quests.active[questId]
			if def and progress then
				local stage = def.stages[progress.currentStage]
				if stage then
					for _, objective in ipairs(stage.objectives) do
						if objective.optional ~= true and (progress.objectives[objective.key] or 0) < objective.count then
							local locationId = objective.locationId or objective.targetId
							local pos = self:_resolveMarkerPos(locationId)
							table.insert(markers, {
								questId = questId,
								locationId = locationId,
								label = objective.hint or def.displayName,
								x = pos and pos.X or nil,
								y = pos and pos.Y or nil,
								z = pos and pos.Z or nil,
							})
							break
						end
					end
				end
			end
		end
	end
	local memory = {}
	local flags = active.data.quests.dialogueFlags
	if flags.metMara then
		table.insert(memory, "Mara marked you as a newcomer who stayed.")
	end
	if flags.dialogue_mara_eager then
		table.insert(memory, "You asked Mara to show the honest start.")
	elseif flags.dialogue_mara_wary then
		table.insert(memory, "You asked Mara what the catch was.")
	end
	if flags.dialogue_rook_quiet then
		table.insert(memory, "Rook asked you to keep the patrol search quiet.")
	elseif flags.dialogue_rook_public then
		table.insert(memory, "Rook wants the town to hear facts, not panic.")
	end
	if flags.dialogue_sela_steady then
		table.insert(memory, "You promised Sela the seal would come straight back.")
	end
	if flags.dialogue_orin_listen then
		table.insert(memory, "Orin explained the seals as locks, not ornaments.")
	end
	if flags.arcResolved then
		table.insert(memory, "The local patrol mystery is closed. The gate is not.")
	end
	return {
		quests = list,
		pinned = active.data.quests.pinned,
		markers = markers,
		markersEnabled = active.data.settings.showQuestMarkers ~= false,
		dialogueFlags = active.data.quests.dialogueFlags,
		memory = memory,
		objectiveText = self:_objectiveText(player),
	}
end

function QuestService:_resolveMarkerPos(locationId: string?): Vector3?
	if typeof(locationId) ~= "string" or locationId == "" then
		return nil
	end
	local npc = Npcs.get(locationId)
	if npc then
		return Vector3.new(npc.spawn.x, npc.spawn.y, npc.spawn.z)
	end
	local world = Workspace:FindFirstChild("World")
	if world == nil then
		return nil
	end
	for _, inst in ipairs(world:GetDescendants()) do
		if inst:IsA("BasePart") or inst:IsA("Model") then
			local match = inst:GetAttribute("CheckpointId") == locationId
				or inst:GetAttribute("DiscoverId") == locationId
				or inst:GetAttribute("TalkId") == locationId
				or inst:GetAttribute("NpcId") == locationId
			if match then
				if inst:IsA("BasePart") then
					return inst.Position
				end
				local part = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
				if part then
					return part.Position
				end
			end
		end
	end
	if locationId == "landmark_hub_beacon" then
		local hub = world:FindFirstChild("Hub")
		local beacon = hub and hub:FindFirstChild("TownBeacon_PH")
		local part = beacon and (if beacon:IsA("BasePart") then beacon else beacon:FindFirstChildWhichIsA("BasePart", true))
		if part and part:IsA("BasePart") then
			return part.Position
		end
	end
	return nil
end

function QuestService:ListBoardActions(player: Player): { any }
	local actions = {}
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return actions
	end
	self:_ensureQuestShape(active.data)
	for _, questId in ipairs(Quests.Ids) do
		local def = Quests.get(questId)
		if def and def.questType ~= "Main" then
			if active.data.quests.abandoned[questId] then
				table.insert(actions, { kind = "Resume", questId = questId, label = "Resume: " .. def.displayName })
			else
				local ok = self:_eligible(active, def)
				if ok then
					table.insert(actions, { kind = "Accept", questId = questId, label = "Accept: " .. def.displayName })
				end
			end
		end
	end
	return actions
end

function QuestService:ResetForCleanArcProbe(player: Player): boolean
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return false
	end
	self:_ensureQuestShape(active.data)
	active.data.quests = emptyQuestState()
	active.data.relationships = {}
	if active.data.world then
		active.data.world.discoveries = {}
		active.data.world.unlockedCheckpoints = { checkpoint_hub = true }
		active.data.world.lastCheckpointId = "checkpoint_hub"
	end
	local strip = { "ore_copper", "fish_minnow", "log_softwood", "ingot_copper", "quest_watch_seal", "equip_copper_bracelet" }
	for _, defId in ipairs(strip) do
		local have = self._inventory:CountOf(player, defId)
		if have > 0 then
			self._inventory:RemoveByDefinition(player, defId, have)
		end
	end
	self._profiles:MarkDirty(player)
	return true
end

function QuestService:_push(player: Player)
	local text = self:_objectiveText(player)
	self._profiles:SetObjectiveText(player, text)
	local payload = self:_journalPayload(player)
	payload.objectiveText = text
	local active = self._profiles:GetProfile(player)
	if active then
		payload.active = active.data.quests.active.quest_intro_first_ore
		payload.completed = active.data.quests.completed.quest_intro_first_ore == true
		payload.questId = "quest_intro_first_ore"
	end
	self._questRemote:FireClient(player, payload)
end

function QuestService:EnsureIntro(player: Player)
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return
	end
	self:_grantStarters(player, active)
	self:_migrateLegacy(player, active)
	if active.data.quests.completed.quest_main_arrival ~= true and active.data.quests.active.quest_main_arrival == nil then
		if active.data.quests.abandoned.quest_main_arrival == nil then
			self:Accept(player, "quest_main_arrival")
		end
	end
	self:_offerFollowups(player, active)
	self:_turnInReady(player)
	self:_push(player)
	self._inventory:PushSnapshot(player)
	self:_toast(player, "Journal updated. Press J for quests.")
end

function QuestService:_visitTick()
	for _, player in ipairs(Players:GetPlayers()) do
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			local beacon = Workspace:FindFirstChild("World")
			local hub = beacon and beacon:FindFirstChild("Hub")
			local beaconModel = hub and hub:FindFirstChild("TownBeacon_PH")
			local beaconPart = beaconModel and (beaconModel:IsA("BasePart") and beaconModel or beaconModel:FindFirstChildWhichIsA("BasePart", true))
			if beaconPart and beaconPart:IsA("BasePart") then
				if (root.Position - beaconPart.Position).Magnitude <= VISIT_RANGE then
					self:OnVisit(player, "landmark_hub_beacon")
				end
			end
			for _, npcId in ipairs(Npcs.Ids) do
				local def = Npcs.get(npcId)
				if def then
					local pos = Vector3.new(def.spawn.x, def.spawn.y, def.spawn.z)
					if (root.Position - pos).Magnitude <= VISIT_RANGE then
						self:OnVisit(player, npcId)
					end
				end
			end
		end
	end
end

function QuestService:_onAction(player: Player, payload: any)
	if self._gate then
		local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
		local admitted = self._gate:Admit(player, "QuestAction", payload, function(p)
			local trust = Validate.rejectClientTrustedFields(p)
			if not trust.ok then
				return trust
			end
			return Validate.maxKeys(p, 6)
		end)
		if not admitted.ok then
			return
		end
	end
	if typeof(payload) ~= "table" or typeof(payload.action) ~= "string" then
		return
	end
	if payload.action == "Accept" and typeof(payload.questId) == "string" then
		self:Accept(player, payload.questId)
	elseif payload.action == "Abandon" and typeof(payload.questId) == "string" then
		self:Abandon(player, payload.questId)
	elseif payload.action == "Resume" and typeof(payload.questId) == "string" then
		self:Resume(player, payload.questId)
	elseif payload.action == "Pin" and typeof(payload.questId) == "string" then
		self:Pin(player, payload.questId, true)
	elseif payload.action == "Unpin" and typeof(payload.questId) == "string" then
		self:Pin(player, payload.questId, false)
	elseif payload.action == "TurnIn" and typeof(payload.questId) == "string" then
		self:TurnIn(player, payload.questId)
	elseif payload.action == "SetMarkers" then
		local active = self._profiles:GetProfile(player)
		if active then
			active.data.settings.showQuestMarkers = payload.enabled ~= false
			self._profiles:MarkDirty(player)
			self:_push(player)
		end
	elseif payload.action == "Journal" then
		self:_push(player)
	end
end

function QuestService:Start()
	self._profiles:OnProfileReady(function(player, _active)
		self:EnsureIntro(player)
	end)
	if self._actionRemote then
		self._actionRemote.OnServerEvent:Connect(function(player: Player, payload: any)
			self:_onAction(player, payload)
		end)
	end
	self._visitConn = RunService.Heartbeat:Connect(function(dt)
		self._visitAcc += dt
		if self._visitAcc >= 1 then
			self._visitAcc = 0
			self:_visitTick()
		end
	end)
end

return QuestService
