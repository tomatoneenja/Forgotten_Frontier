--!strict
--[[
	Dungeon instance lifecycle: eligibility, gate-group, reserved teleport or Studio in-place run,
	wipe/reset, completion rewards, return, cleanup.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage.Shared.Config)
local Dungeons = require(ReplicatedStorage.Shared.definitions.Dungeons)
local EncounterLogic = require(ReplicatedStorage.Shared.EncounterLogic)
local Encounters = require(ReplicatedStorage.Shared.definitions.Encounters)
local Environment = require(ReplicatedStorage.Shared.Environment)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
local DungeonInterior = require(script.Parent.Parent.DungeonInterior)
local InstanceStore = require(script.Parent.InstanceStore)
local TeleportHelper = require(script.Parent.TeleportHelper)

local SCOPE = "DungeonService"

local DungeonService = {}
DungeonService.__index = DungeonService

function DungeonService.new(deps: {
	profileService: any,
	combatService: any,
	questService: any,
	transactionService: any,
	progressionService: any,
	lootService: any,
	contributionService: any,
	encounterService: any,
	enemyService: any,
	worldService: any,
	remoteGate: any,
	actionRemote: RemoteEvent,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_combat = deps.combatService,
		_quests = deps.questService,
		_tx = deps.transactionService,
		_progression = deps.progressionService,
		_loot = deps.lootService,
		_contrib = deps.contributionService,
		_encounters = deps.encounterService,
		_enemies = deps.enemyService,
		_world = deps.worldService,
		_gate = deps.remoteGate,
		_action = deps.actionRemote,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
		_store = InstanceStore.new(),
		_ready = nil :: any,
		_run = nil :: any,
		_playerRun = {} :: { [number]: string },
		_rewarded = {} :: { [string]: boolean },
		_lastProgressAt = 0,
		_pendingTeleport = {} :: { [number]: { reservedServerId: string, instanceId: string, roster: { number }, attempts: number } },
		_pendingArrival = nil :: any,
		_dungeonInstance = false,
		_party = nil :: any,
		_social = nil :: any,
	}, DungeonService)
	return self
end

function DungeonService:SetPartyService(partyService: any)
	self._party = partyService
end

function DungeonService:SetSocialService(socialService: any)
	self._social = socialService
end

function DungeonService:_toast(player: Player, message: string)
	self._feedback:FireClient(player, { message = message })
end

function DungeonService:_push(player: Player, payload: { [string]: any })
	self._update:FireClient(player, payload)
end

function DungeonService:GetRunIdForPlayer(player: Player): string?
	return self._playerRun[player.UserId]
end

function DungeonService:CanAdmitFriendJoin(requester: Player, targetUserId: number): boolean
	if self._run == nil then
		return true
	end
	local targetOnRoster = self._run.allowed[targetUserId] == true
	local requesterOnRoster = self._run.allowed[requester.UserId] == true
	if targetOnRoster and not requesterOnRoster then
		return false
	end
	return true
end

function DungeonService:GetRespawnCFrame(player: Player): CFrame?
	if self._playerRun[player.UserId] == nil then
		return nil
	end
	return DungeonInterior.spawnCFrame("spawn_player")
end

function DungeonService:_eligible(player: Player): (boolean, string?)
	local active = self._profiles:GetProfile(player)
	local discovered = active ~= nil and active.data.world.discoveries.dungeon_oldwatch_entrance == true
	local questOk = active ~= nil and active.data.quests.completed.quest_main_resolution == true
	return EncounterLogic.canEnter({
		profileReady = self._profiles:IsReady(player),
		alive = self._combat:IsAlive(player),
		discovered = discovered,
		requiredQuestComplete = questOk,
		alreadyInRun = self._playerRun[player.UserId] ~= nil,
	})
end

function DungeonService:_root(player: Player): BasePart?
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root
	end
	return nil
end

function DungeonService:_nearbyEligible(origin: Vector3, radius: number): { Player }
	local list = {}
	for _, player in ipairs(Players:GetPlayers()) do
		local ok = self:_eligible(player)
		local root = self:_root(player)
		if ok and root and (root.Position - origin).Magnitude <= radius then
			table.insert(list, player)
		end
	end
	return list
end

function DungeonService:_isDungeonInstance(): boolean
	if self._dungeonInstance then
		return true
	end
	if self._run ~= nil and self._run.studioLocal ~= true then
		return true
	end
	if self._pendingArrival ~= nil then
		return true
	end
	return TeleportHelper.isReservedServer()
end

function DungeonService:HandleGate(player: Player): Result.Result<any>
	if self:_isDungeonInstance() then
		return Result.ok({ message = "This gate is already committed to an expedition." })
	end
	if self._run ~= nil then
		if self._run.allowed[player.UserId] then
			self._playerRun[player.UserId] = self._run.instanceId
			self._run.disconnectedAt[player.UserId] = nil
			local spawnCf = DungeonInterior.spawnCFrame("spawn_player")
			local root = self:_root(player)
			if root and spawnCf then
				root.CFrame = spawnCf
			end
			return Result.ok({ message = "Returning to your dungeon expedition." })
		end
		return Result.ok({ message = "This gate is already committed to an expedition." })
	end
	local ok, reason = self:_eligible(player)
	if not ok then
		if reason == "QUEST_LOCKED" then
			return Result.ok({ message = "Finish the town mystery with Mara before entering the interior." })
		end
		if reason == "UNDISCOVERED" then
			return Result.ok({ message = "A sealed frontier gate. Something waits beyond Oldwatch." })
		end
		return Result.ok({ message = "You cannot enter the dungeon right now." })
	end

	local rejoin = self._store:Get("rejoin:" .. tostring(player.UserId))
	if typeof(rejoin) == "table" and typeof(rejoin.reservedServerId) == "string" and (os.time() - (rejoin.at or 0)) <= Dungeons.get(Dungeons.DEFAULT_ID).rejoinSeconds then
		self:_teleportReserved({ player }, rejoin.reservedServerId, rejoin.instanceId, rejoin.roster)
		return Result.ok({ message = "Returning to your dungeon expedition." })
	end

	local def = Dungeons.get(Dungeons.DEFAULT_ID)
	local root = self:_root(player)
	if root == nil or def == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	self._ready = {
		initiator = player.UserId,
		expiresAt = os.clock() + def.readySeconds,
		confirmed = { [player.UserId] = true },
		candidates = {},
	}
	local grouped = false
	if self._party then
		local members = self._party:GetOnlineMembers(player)
		if #members > 1 then
			grouped = true
			self._party:SetActivity(player, "DungeonReady")
			for _, other in ipairs(members) do
				local ok = self:_eligible(other)
				if ok then
					self._ready.candidates[other.UserId] = true
					self:_push(other, {
						kind = "ReadyCheck",
						dungeonId = def.id,
						seconds = def.readySeconds,
						isInitiator = other.UserId == player.UserId,
						message = "Confirm dungeon entry with your party, or enter solo.",
					})
				end
			end
		end
	end
	if not grouped then
		for _, other in ipairs(self:_nearbyEligible(root.Position, def.gateGroupRadius)) do
			self._ready.candidates[other.UserId] = true
			self:_push(other, {
				kind = "ReadyCheck",
				dungeonId = def.id,
				seconds = def.readySeconds,
				isInitiator = other.UserId == player.UserId,
				message = "Confirm dungeon entry with nearby allies, or enter solo.",
			})
		end
	end
	task.delay(def.readySeconds, function()
		self:_finalizeReady()
	end)
	return Result.ok({ message = "Ready check started. Nearby eligible allies may confirm." })
end

function DungeonService:_finalizeReady()
	if self._ready == nil or self._run ~= nil then
		return
	end
	local def = Dungeons.get(Dungeons.DEFAULT_ID)
	if def == nil then
		return
	end
	local rosterPlayers = {}
	local rosterIds = {}
	for userId, confirmed in pairs(self._ready.confirmed) do
		if confirmed then
			local player = Players:GetPlayerByUserId(userId)
			if player and self:_eligible(player) then
				table.insert(rosterPlayers, player)
				table.insert(rosterIds, userId)
			end
		end
	end
	self._ready = nil
	if #rosterPlayers == 0 then
		return
	end
	if #rosterPlayers > def.maxPartySize then
		while #rosterPlayers > def.maxPartySize do
			table.remove(rosterPlayers)
			table.remove(rosterIds)
		end
	end
	self:_beginInstance(rosterPlayers, rosterIds)
end

function DungeonService:_beginInstance(players: { Player }, rosterIds: { number })
	local instanceId = HttpService:GenerateGUID(false)
	local reservedId = TeleportHelper.newReservedId()
	self._store:Set("instance:" .. instanceId, {
		instanceId = instanceId,
		reservedServerId = reservedId,
		roster = rosterIds,
		dungeonId = Dungeons.DEFAULT_ID,
		createdAt = os.time(),
		state = "Starting",
	})
	for _, userId in ipairs(rosterIds) do
		self._store:Set("rejoin:" .. tostring(userId), {
			reservedServerId = reservedId,
			instanceId = instanceId,
			roster = rosterIds,
			at = os.time(),
		})
	end

	if Environment.isStudio() or RunService:IsStudio() then
		-- Normal Studio gate entry stays in-place. Reserved hops and rejoin still use TeleportAsync.
		self:_startLocalRun(instanceId, reservedId, players, rosterIds, true)
		return
	end

	self:_teleportReserved(players, reservedId, instanceId, rosterIds)
end

function DungeonService:_teleportReserved(players: { Player }, reservedId: string, instanceId: string, roster: { number })
	local prepared = {}
	for _, player in ipairs(players) do
		if self._profiles:PrepareForTeleport(player) then
			self._pendingTeleport[player.UserId] = {
				reservedServerId = reservedId,
				instanceId = instanceId,
				roster = roster,
				attempts = 1,
			}
			table.insert(prepared, player)
		else
			self:_toast(player, "Could not save before dungeon travel. You remain at the gate.")
		end
	end
	if #prepared == 0 then
		self._store:Remove("instance:" .. instanceId)
		return
	end
	if self._party then
		self._party:PrepareHop(prepared)
	end
	local partyId = if self._party then self._party:GetPartyId(prepared[1]) else nil
	local ok = TeleportHelper.toReserved(game.PlaceId, prepared, reservedId, {
		ffDungeon = true,
		instanceId = instanceId,
		roster = roster,
		dungeonId = Dungeons.DEFAULT_ID,
		reservedServerId = reservedId,
		ffPartyId = partyId,
	})
	if not ok then
		for _, player in ipairs(prepared) do
			self._pendingTeleport[player.UserId] = nil
			self._profiles:RecoverAfterFailedTeleport(player)
			self:_toast(player, "Dungeon teleport failed. You remain at the gate.")
		end
		self._store:Remove("instance:" .. instanceId)
		for _, userId in ipairs(roster) do
			self._store:Remove("rejoin:" .. tostring(userId))
		end
	end
end

function DungeonService:_startLocalRun(instanceId: string, reservedId: string, players: { Player }, rosterIds: { number }, studioLocal: boolean, partySizeOverride: number?)
	local def = Dungeons.get(Dungeons.DEFAULT_ID)
	if def == nil then
		return
	end
	DungeonInterior.build(def.interiorOrigin, instanceId)
	local allowed = {}
	for _, userId in ipairs(rosterIds) do
		allowed[userId] = true
		self._playerRun[userId] = instanceId
	end
	self._run = {
		instanceId = instanceId,
		reservedServerId = reservedId,
		roster = rosterIds,
		allowed = allowed,
		studioLocal = studioLocal,
		state = "Active",
		startedAt = os.clock(),
		disconnectedAt = {} :: { [number]: number },
		journalClaimed = {} :: { [number]: boolean },
	}
	local partySize = partySizeOverride or math.max(1, #players)
	self._encounters:StartRun(instanceId, partySize, allowed)
	local spawnCf = DungeonInterior.spawnCFrame("spawn_player")
	for _, player in ipairs(players) do
		local root = self:_root(player)
		if root and spawnCf then
			root.CFrame = spawnCf
		end
		self._contrib:Ensure(instanceId, player.UserId)
		self:_push(player, {
			kind = "RunStart",
			dungeonId = def.id,
			stageId = "enc_watch_entrance",
			message = "Entered " .. def.displayName,
		})
	end
	-- Spawn first combat when players leave the entrance.
	Logger.info(SCOPE, "Local dungeon run started " .. instanceId)
end

function DungeonService:HandleInteriorTalk(player: Player, talkId: string): Result.Result<any>?
	local runId = self._playerRun[player.UserId]
	if runId == nil or self._run == nil then
		return nil
	end
	if talkId == "journal_sealed_watch" then
		local active = self._profiles:GetProfile(player)
		local already = active ~= nil and active.data.quests.dialogueFlags.claimed_journal_sealed_watch == true
		if self._run.journalClaimed[player.UserId] or already then
			return Result.ok({ message = "The journal page is already recorded." })
		end
		self._run.journalClaimed[player.UserId] = true
		local def = Dungeons.get(Dungeons.DEFAULT_ID)
		if def then
			self._tx:GrantPrimary(player, def.discoveryCurrency, EncounterLogic.rewardToken("dungeon_journal", "once", player.UserId))
			if active then
				active.data.quests.dialogueFlags.claimed_journal_sealed_watch = true
				self._profiles:MarkDirty(player)
			end
			if typeof(self._profiles.PushReadySnapshot) == "function" then
				self._profiles:PushReadySnapshot(player)
			end
		end
		self._contrib:AddObjective(runId, player.UserId, 1)
		return Result.ok({ message = "A watch journal: the lock was pushed from within. [PH]" })
	end
	if talkId == "dungeon_reward_chest" then
		self:_grantCompletion(player)
		return Result.ok({ message = "Expedition rewards checked." })
	end
	if talkId == "dungeon_exit" then
		self:_leaveRun(player, "Exit")
		return Result.ok({ message = "Returning to the dungeon threshold." })
	end
	return nil
end

function DungeonService:_grantCompletion(player: Player)
	local runId = self._playerRun[player.UserId]
	if runId == nil or self._run == nil then
		return
	end
	if not self._encounters:IsBossCleared(runId) then
		self:_toast(player, "The Bound Warden still holds the inner lock.")
		return
	end
	local token = EncounterLogic.rewardToken("dungeon_complete", runId, player.UserId)
	if self._rewarded[token] then
		self:_toast(player, "Rewards already claimed for this expedition.")
		return
	end
	local idle = self._contrib:IsIdle(runId, player.UserId, Config.DUNGEON_IDLE_SECONDS)
	local score = self._contrib:Score(runId, player.UserId)
	if not EncounterLogic.dungeonEligible(score, idle) then
		self:_toast(player, "No completion reward: contribution was too low or inactive.")
		return
	end
	self._rewarded[token] = true
	local def = Dungeons.get(Dungeons.DEFAULT_ID)
	if def then
		self._tx:GrantPrimary(player, def.completionCurrency, token)
		self._tx:GrantItems(player, def.completionItems, token .. ":items", false)
		self._progression:AwardSkillXP(player, "Combat", def.completionCombatXP)
		if self._party then
			local eligible = 0
			local participants = {}
			for _, member in ipairs(self._party:GetOnlineMembers(player)) do
				local memberIdle = self._contrib:IsIdle(runId, member.UserId, Config.DUNGEON_IDLE_SECONDS)
				local memberScore = self._contrib:Score(runId, member.UserId)
				if EncounterLogic.dungeonEligible(memberScore, memberIdle) then
					eligible += 1
					table.insert(participants, member)
				end
			end
			if eligible >= 2 then
				self._progression:AwardSkillXP(player, "Combat", Config.COOP_BONUS_COMBAT_XP)
				local active = self._profiles:GetProfile(player)
				if active then
					active.data.achievements.ach_group_sealed_watch = true
					self._profiles:MarkDirty(player)
				end
				if self._social then
					self._social:OpenCommendWindow("dungeon:" .. runId, participants)
				end
			elseif self._social then
				self._social:OpenCommendWindow("dungeon:" .. runId, { player })
			end
		elseif self._social then
			self._social:OpenCommendWindow("dungeon:" .. runId, { player })
		end
		if typeof(self._profiles.PushReadySnapshot) == "function" then
			self._profiles:PushReadySnapshot(player)
		end
	end
		local activeClear = self._profiles:GetProfile(player)
		if activeClear then
			activeClear.data.progressFlags = activeClear.data.progressFlags or {}
			activeClear.data.progressFlags.dungeon_clear = true
			activeClear.data.progressFlags.dungeon_clears = (activeClear.data.progressFlags.dungeon_clears or 0) + 1
			if (activeClear.data.progressFlags.dungeon_clears or 0) <= 1 then
				activeClear.data.progression.knownRecipes.recipe_sanctum_ancient_alloy = true
				activeClear.data.progression.knownRecipes.recipe_guardian_core_inlay = true
				activeClear.data.progression.knownRecipes.recipe_relic_warden_chest = true
				activeClear.data.progression.knownRecipes.recipe_relic_explorer_accessory = true
			end
			self._profiles:MarkDirty(player)
		end
		self._loot:RollForPlayer(player, "loot_boss_bound_warden", true)
	if self._quests and typeof(self._quests.OnDungeonComplete) == "function" then
		self._quests:OnDungeonComplete(player, "dungeon_oldwatch_entrance")
	end
	self:_toast(player, "The Sealed Watch yields its reward.")
end

function DungeonService:OnPlayerDefeated(player: Player): boolean
	local runId = self._playerRun[player.UserId]
	if runId == nil or self._run == nil then
		return false
	end
	local anyAlive = false
	for _, userId in ipairs(self._run.roster) do
		local other = Players:GetPlayerByUserId(userId)
		if other and other ~= player and self._combat:IsAlive(other) then
			anyAlive = true
			break
		end
	end
	if anyAlive then
		task.delay(Config.PLAYER_RESPAWN_SECONDS, function()
			if player.Parent then
				self._combat:Respawn(player)
			end
		end)
		return true
	end
	self:_failRun("Wipe")
	return true
end

function DungeonService:_failRun(reason: string)
	if self._run == nil then
		return
	end
	self._run.state = "Failed"
	local players = {}
	for _, userId in ipairs(self._run.roster) do
		local player = Players:GetPlayerByUserId(userId)
		if player then
			table.insert(players, player)
			self:_toast(player, "Expedition failed: " .. reason)
		end
	end
	for _, player in ipairs(players) do
		self:_returnPlayer(player, reason)
	end
	self:_cleanupRun()
end

function DungeonService:_returnPlayer(player: Player, _reason: string)
	local studioLocal = self._run ~= nil and self._run.studioLocal == true
	self._playerRun[player.UserId] = nil
	self._store:Remove("rejoin:" .. tostring(player.UserId))
	if studioLocal then
		if not self._combat:IsAlive(player) then
			self._combat:Respawn(player)
		end
		local cf = self._world:GetCheckpointCFrame("checkpoint_dungeon") or self._world:GetRespawnCFrame(player)
		local root = self:_root(player)
		if root then
			root.CFrame = cf
		end
		self:_push(player, { kind = "RunEnd", message = "Returned to the dungeon threshold." })
		return
	end
	if self:_isDungeonInstance() then
		self._profiles:PrepareForTeleport(player)
		TeleportHelper.toPublic(game.PlaceId, { player }, { ffReturn = "checkpoint_dungeon" })
	end
end

function DungeonService:_remainingInRun(): number
	if self._run == nil then
		return 0
	end
	local remaining = 0
	for _, userId in ipairs(self._run.roster) do
		if self._playerRun[userId] then
			remaining += 1
		end
	end
	return remaining
end

function DungeonService:_leaveRun(player: Player, reason: string)
	self:_returnPlayer(player, reason)
	if self:_remainingInRun() == 0 then
		self:_cleanupRun()
	end
end

function DungeonService:_cleanupRun()
	if self._run == nil then
		return
	end
	local runId = self._run.instanceId
	self._encounters:Reset(runId)
	self._contrib:Clear(runId)
	DungeonInterior.destroy()
	self._store:Remove("instance:" .. runId)
	for _, userId in ipairs(self._run.roster) do
		self._playerRun[userId] = nil
		self._store:Remove("rejoin:" .. tostring(userId))
	end
	self._run = nil
	self._pendingArrival = nil
end

function DungeonService:_maybeAdvanceFromPosition()
	if self._run == nil then
		return
	end
	local stage = self._encounters:GetStage(self._run.instanceId)
	if stage == "enc_watch_entrance" then
		for _, userId in ipairs(self._run.roster) do
			local player = Players:GetPlayerByUserId(userId)
			local root = player and self:_root(player)
			if root and root.Position.Z > (Dungeons.get(Dungeons.DEFAULT_ID).interiorOrigin.Z + 16) then
				self._run.leftEntrance = true
				break
			end
		end
		if self._run.leftEntrance then
			self._encounters:AdvanceFromEntrance(self._run.instanceId)
		end
	elseif stage == "enc_watch_slimes" or stage == "enc_watch_mixed" or stage == "enc_watch_boss" then
		self._encounters:EnsureStageSpawns(self._run.instanceId)
	end

	local now = os.clock()
	if now - self._lastProgressAt < 0.4 then
		return
	end
	self._lastProgressAt = now
	for _, userId in ipairs(self._run.roster) do
		local player = Players:GetPlayerByUserId(userId)
		if player then
			self._contrib:TickPresence(self._run.instanceId, player)
			local stageId = self._encounters:GetStage(self._run.instanceId)
			local def = if stageId then Encounters.get(stageId) else nil
			self:_push(player, {
				kind = "Progress",
				stageId = stageId,
				objective = if def then def.objective else "",
				remaining = self._enemies:CountOwnerAlive("dungeon", self._run.instanceId),
			})
		end
	end
end

function DungeonService:_rosterContains(roster: { any }, userId: number): boolean
	for _, rosterId in ipairs(roster) do
		if rosterId == userId then
			return true
		end
	end
	return false
end

function DungeonService:_rejectArrival(player: Player, reason: string)
	if self:_isDungeonInstance() then
		TeleportHelper.toPublic(game.PlaceId, { player }, { ffReturn = reason })
	end
end

function DungeonService:ValidateArrivalData(player: Player, data: any): (boolean, string?)
	if typeof(data) ~= "table" or data.ffDungeon ~= true then
		return false, "unauthorized"
	end
	if typeof(data.roster) ~= "table" then
		return false, "bad_roster"
	end
	if not self:_rosterContains(data.roster, player.UserId) then
		return false, "unauthorized"
	end
	if typeof(data.instanceId) ~= "string" or data.instanceId == "" then
		return false, "bad_roster"
	end
	return true, nil
end

function DungeonService:_finalizeArrival()
	local pending = self._pendingArrival
	self._pendingArrival = nil
	if pending == nil or self._run ~= nil then
		return
	end
	local players = {}
	local arrivedIds = {}
	for _, userId in ipairs(pending.roster) do
		local member = pending.arrived[userId]
		if member and member.Parent then
			table.insert(players, member)
			table.insert(arrivedIds, userId)
		end
	end
	if #players == 0 then
		self._store:Remove("instance:" .. pending.instanceId)
		return
	end
	-- Start with whoever arrived; original roster stays admitted for late rejoin.
	self._dungeonInstance = true
	self:_startLocalRun(pending.instanceId, pending.reservedServerId, players, pending.roster, false, #players)
	for _, userId in ipairs(pending.roster) do
		if pending.arrived[userId] == nil then
			self._playerRun[userId] = nil
		end
	end
end

function DungeonService:OnReservedArrival(player: Player)
	local join = player:GetJoinData()
	local data = join and join.TeleportData
	local ok, reason = self:ValidateArrivalData(player, data)
	if not ok then
		if self:_isDungeonInstance() then
			self:_rejectArrival(player, reason or "unauthorized")
		elseif typeof(data) == "table" and data.ffDungeon == true then
			self:_toast(player, "Dungeon arrival was not authorized.")
		end
		return
	end
	self._dungeonInstance = true
	local roster = data.roster
	if self._run ~= nil then
		if self._run.allowed[player.UserId] or self:_rosterContains(self._run.roster, player.UserId) then
			self._run.allowed[player.UserId] = true
			self._run.disconnectedAt[player.UserId] = nil
			self._playerRun[player.UserId] = self._run.instanceId
			local spawnCf = DungeonInterior.spawnCFrame("spawn_player")
			local root = self:_root(player)
			if root and spawnCf then
				root.CFrame = spawnCf
			end
			return
		end
		self:_rejectArrival(player, "unauthorized")
		return
	end

	local reservedId = if typeof(data.reservedServerId) == "string" then data.reservedServerId else game.PrivateServerId
	if self._pendingArrival == nil then
		self._pendingArrival = {
			instanceId = data.instanceId,
			reservedServerId = reservedId,
			roster = roster,
			arrived = {},
		}
		local waitSeconds = Dungeons.get(Dungeons.DEFAULT_ID).arrivalWaitSeconds
		task.delay(waitSeconds, function()
			self:_finalizeArrival()
		end)
	end
	self._pendingArrival.arrived[player.UserId] = player
	self:_toast(player, "Waiting for expedition members to arrive.")

	local expected = 0
	for _, userId in ipairs(roster) do
		expected += 1
	end
	local arrivedCount = 0
	for _ in pairs(self._pendingArrival.arrived) do
		arrivedCount += 1
	end
	if arrivedCount >= expected then
		self:_finalizeArrival()
	end
end

function DungeonService:Start()
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		local admitted = self._gate:Admit(player, "DungeonAction", payload, function(p)
			local trust = Validate.rejectClientTrustedFields(p)
			if not trust.ok then
				return trust
			end
			local keys = Validate.maxKeys(p, 4)
			if not keys.ok then
				return keys
			end
			if p.action ~= "Confirm" and p.action ~= "StartNow" and p.action ~= "Abandon" then
				return { ok = false, code = "INVALID_ACTION" }
			end
			return { ok = true }
		end)
		if not admitted.ok or typeof(payload) ~= "table" then
			return
		end
		if payload.action == "Confirm" and self._ready then
			if self._ready.candidates[player.UserId] then
				self._ready.confirmed[player.UserId] = true
				self:_toast(player, "Dungeon entry confirmed.")
			end
		elseif payload.action == "StartNow" and self._ready and self._ready.initiator == player.UserId then
			self:_finalizeReady()
		elseif payload.action == "Abandon" and self._playerRun[player.UserId] then
			self:_leaveRun(player, "Abandon")
		end
	end)

	Players.PlayerAdded:Connect(function(player)
		task.defer(function()
			if not self._profiles:IsReady(player) then
				-- wait briefly for profile
				local waited = 0
				while player.Parent and not self._profiles:IsReady(player) and waited < 8 do
					task.wait(0.25)
					waited += 0.25
				end
			end
			local join = player:GetJoinData()
			local data = join and join.TeleportData
			if typeof(data) == "table" and (data.ffReturn == "checkpoint_dungeon" or data.ffReturn == "unauthorized" or data.ffReturn == "bad_roster") then
				local cf = self._world:GetCheckpointCFrame("checkpoint_dungeon") or self._world:GetRespawnCFrame(player)
				local root = self:_root(player)
				if root then
					root.CFrame = cf
				end
			end
			if self:_isDungeonInstance() or (typeof(data) == "table" and data.ffDungeon == true) then
				self:OnReservedArrival(player)
			end
		end)
	end)

	Players.PlayerRemoving:Connect(function(player)
		local runId = self._playerRun[player.UserId]
		if runId and self._run then
			self._run.disconnectedAt[player.UserId] = os.clock()
			self._playerRun[player.UserId] = nil
			task.delay(Dungeons.get(Dungeons.DEFAULT_ID).rejoinSeconds, function()
				if self._run and self._run.disconnectedAt[player.UserId] then
					local stillGone = Players:GetPlayerByUserId(player.UserId) == nil
					if stillGone then
						self:_dropRosterMember(player.UserId)
						local anyPresent = false
						for _, userId in ipairs(self._run.roster) do
							if Players:GetPlayerByUserId(userId) then
								anyPresent = true
							end
						end
						if not anyPresent then
							self:_cleanupRun()
						end
					end
				end
			end)
		end
	end)

	RunService.Heartbeat:Connect(function()
		if self._run then
			self:_maybeAdvanceFromPosition()
		end
	end)

	TeleportService.TeleportInitFailed:Connect(function(player: Player, _result: Enum.TeleportResult, _message: string, _placeId: number, _options: TeleportOptions)
		local pending = self._pendingTeleport[player.UserId]
		if pending == nil then
			return
		end
		if pending.attempts < 3 then
			pending.attempts += 1
			TeleportHelper.toReserved(game.PlaceId, { player }, pending.reservedServerId, {
				ffDungeon = true,
				instanceId = pending.instanceId,
				roster = pending.roster,
				dungeonId = Dungeons.DEFAULT_ID,
				reservedServerId = pending.reservedServerId,
				ffPartyId = if self._party then self._party:GetPartyId(player) else nil,
			})
			return
		end
		self._pendingTeleport[player.UserId] = nil
		self._profiles:RecoverAfterFailedTeleport(player)
		self:_toast(player, "Dungeon teleport failed. You remain at the gate.")
		self:_clearFailedTeleportRecords(player.UserId, pending.instanceId, pending.roster)
	end)
end

function DungeonService:_dropRosterMember(userId: number)
	if self._run == nil then
		return
	end
	local nextRoster = {}
	for _, rosterId in ipairs(self._run.roster) do
		if rosterId ~= userId then
			table.insert(nextRoster, rosterId)
		end
	end
	self._run.roster = nextRoster
	self._run.allowed[userId] = nil
	self._run.disconnectedAt[userId] = nil
	self._playerRun[userId] = nil
	self._store:Remove("rejoin:" .. tostring(userId))
end

function DungeonService:_clearFailedTeleportRecords(userId: number, instanceId: string, roster: { number })
	self._store:Remove("rejoin:" .. tostring(userId))
	local anyPending = false
	for _, rosterId in ipairs(roster) do
		if self._pendingTeleport[rosterId] ~= nil then
			anyPending = true
			break
		end
	end
	if not anyPending and self._run == nil then
		self._store:Remove("instance:" .. instanceId)
		for _, rosterId in ipairs(roster) do
			self._store:Remove("rejoin:" .. tostring(rosterId))
		end
	end
end

-- Studio/dev probe helpers
function DungeonService:ProbeForceEnter(player: Player, partySize: number?): Result.Result<any>
	local def = Dungeons.get(Dungeons.DEFAULT_ID)
	local active = self._profiles:GetProfile(player)
	if active then
		active.data.world.discoveries.dungeon_oldwatch_entrance = true
		active.data.quests.completed.quest_main_resolution = true
	end
	if def == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if self._run ~= nil then
		self:_cleanupRun()
	end
	local size = EncounterLogic.clampPartySize(partySize or 1, def.maxPartySize)
	self:_beginInstance({ player }, { player.UserId })
	if self._run and size > 1 then
		self._encounters:Reset(self._run.instanceId)
		self._encounters:StartRun(self._run.instanceId, size, self._run.allowed)
	end
	return Result.ok({ message = "Probe entered dungeon.", partySize = size })
end

function DungeonService:ProbeExit(player: Player): Result.Result<any>
	if self._playerRun[player.UserId] == nil then
		return Result.err("NO_RUN", "No active run")
	end
	self:_leaveRun(player, "Exit")
	return Result.ok({
		interior = DungeonInterior ~= nil and game:GetService("Workspace"):FindFirstChild("FF_DungeonInterior") ~= nil,
		runActive = self._run ~= nil,
	})
end

function DungeonService:ProbeSimulateDisconnect(player: Player): Result.Result<any>
	if self._run == nil or self._playerRun[player.UserId] == nil then
		return Result.err("NO_RUN", "No active run")
	end
	self._run.disconnectedAt[player.UserId] = os.clock()
	self._playerRun[player.UserId] = nil
	return Result.ok({ runActive = self._run ~= nil })
end

function DungeonService:ProbeRejoin(player: Player): Result.Result<any>
	return self:HandleGate(player)
end

function DungeonService:ProbeExpireDisconnect(player: Player): Result.Result<any>
	if self._run == nil then
		return Result.err("NO_RUN", "No active run")
	end
	self:_dropRosterMember(player.UserId)
	if self:_remainingInRun() == 0 then
		local anyPresent = false
		for _, userId in ipairs(self._run.roster) do
			if Players:GetPlayerByUserId(userId) then
				anyPresent = true
			end
		end
		if not anyPresent then
			self:_cleanupRun()
		end
	end
	return Result.ok({ runActive = self._run ~= nil, interior = game:GetService("Workspace"):FindFirstChild("FF_DungeonInterior") ~= nil })
end

function DungeonService:ProbeFailedTeleport(player: Player): Result.Result<any>
	local prepared = self._profiles:PrepareForTeleport(player)
	local recovered = self._profiles:RecoverAfterFailedTeleport(player)
	return Result.ok({
		prepared = prepared,
		recovered = recovered,
		ready = self._profiles:IsReady(player),
		z = if self:_root(player) then self:_root(player).Position.Z else nil,
	})
end

function DungeonService:ProbeValidateArrival(player: Player, data: any): Result.Result<any>
	local ok, reason = self:ValidateArrivalData(player, data)
	return Result.ok({ allowed = ok, reason = reason })
end

function DungeonService:ProbeLeaveKeepRejoin(player: Player): Result.Result<any>
	if not self:_isDungeonInstance() or self._run == nil then
		return Result.err("NOT_INSTANCE", "Not on a dungeon instance")
	end
	-- Simulate a disconnect return: keep the rejoin record and reserved run window.
	self._store:Set("rejoin:" .. tostring(player.UserId), {
		reservedServerId = self._run.reservedServerId,
		instanceId = self._run.instanceId,
		roster = self._run.roster,
		at = os.time(),
	})
	self._run.disconnectedAt[player.UserId] = os.clock()
	self._playerRun[player.UserId] = nil
	local prepared = self._profiles:PrepareForTeleport(player)
	if not prepared then
		return Result.ok({ left = false, reason = "PREPARE_FAILED" })
	end
	local ok, result = TeleportHelper.toPublic(game.PlaceId, { player }, { ffReturn = "checkpoint_dungeon" })
	if not ok then
		self._profiles:RecoverAfterFailedTeleport(player)
		return Result.ok({ left = false, reason = tostring(result) })
	end
	return Result.ok({ left = true })
end

function DungeonService:ProbeReservedHop(player: Player): Result.Result<any>
	local reservedId = TeleportHelper.newReservedId()
	local instanceId = HttpService:GenerateGUID(false)
	self._store:Set("instance:" .. instanceId, {
		instanceId = instanceId,
		reservedServerId = reservedId,
		roster = { player.UserId },
		dungeonId = Dungeons.DEFAULT_ID,
		createdAt = os.time(),
		state = "Starting",
	})
	self._store:Set("rejoin:" .. tostring(player.UserId), {
		reservedServerId = reservedId,
		instanceId = instanceId,
		roster = { player.UserId },
		at = os.time(),
	})
	local prepared = self._profiles:PrepareForTeleport(player)
	if not prepared then
		self._store:Remove("instance:" .. instanceId)
		self._store:Remove("rejoin:" .. tostring(player.UserId))
		return Result.ok({ hopped = false, reason = "PREPARE_FAILED" })
	end
	if self._party then
		self._party:PrepareHop({ player })
	end
	local ok, result = TeleportHelper.toReserved(game.PlaceId, { player }, reservedId, {
		ffDungeon = true,
		instanceId = instanceId,
		roster = { player.UserId },
		dungeonId = Dungeons.DEFAULT_ID,
		reservedServerId = reservedId,
		ffPartyId = if self._party then self._party:GetPartyId(player) else nil,
	})
	if not ok then
		self._profiles:RecoverAfterFailedTeleport(player)
		self._store:Remove("instance:" .. instanceId)
		self._store:Remove("rejoin:" .. tostring(player.UserId))
		return Result.ok({ hopped = false, reason = tostring(result), ready = self._profiles:IsReady(player) })
	end
	return Result.ok({ hopped = true, reservedServerId = reservedId, instanceId = instanceId })
end

function DungeonService:ProbeClearAndReward(player: Player): Result.Result<any>
	local runId = self._playerRun[player.UserId]
	if runId == nil then
		return Result.err("NO_RUN", "No active run")
	end
	self._contrib:AddDamage(runId, player.UserId, 40)
	self._contrib:NoteAction(runId, player.UserId)
	self._encounters:ForceBossCleared(runId)
	self:_grantCompletion(player)
	self:_grantCompletion(player) -- idempotency check
	return Result.ok({ rewarded = self._rewarded[EncounterLogic.rewardToken("dungeon_complete", runId, player.UserId)] == true })
end

return DungeonService
