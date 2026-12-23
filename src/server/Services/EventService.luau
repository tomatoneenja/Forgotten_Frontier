--!strict
--[[
	Public regional events: muster waves and lock-surge boss.
	Drop-in, contribution-based, no attendance penalty.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local EncounterLogic = require(ReplicatedStorage.Shared.EncounterLogic)
local Events = require(ReplicatedStorage.Shared.definitions.Events)
local Logger = require(ReplicatedStorage.Shared.Logger)

local SCOPE = "EventService"

local EventService = {}
EventService.__index = EventService

function EventService.new(deps: {
	profileService: any,
	enemyService: any,
	contributionService: any,
	transactionService: any,
	progressionService: any,
	lootService: any,
	questService: any,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_enemies = deps.enemyService,
		_contrib = deps.contributionService,
		_tx = deps.transactionService,
		_progression = deps.progressionService,
		_loot = deps.lootService,
		_quests = deps.questService,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
		_active = nil :: any,
		_announcing = nil :: any,
		_nextAt = {} :: { [string]: number },
		_cooldownUntil = {} :: { [string]: number },
		_activityKills = 0,
		_activityReadyAt = 0,
		_rewarded = {} :: { [string]: boolean },
		_social = nil :: any,
		_marker = nil :: BasePart?,
	}, EventService)
	return self
end

function EventService:GetActiveScopeForPlayer(player: Player): string?
	if self._active == nil then
		return nil
	end
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") and self._marker then
		if (root.Position - self._marker.Position).Magnitude <= 70 then
			return self._active.scopeId
		end
	end
	return nil
end

function EventService:_broadcast(payload: { [string]: any })
	self._update:FireAllClients(payload)
	if typeof(payload.message) == "string" then
		for _, player in ipairs(Players:GetPlayers()) do
			self._feedback:FireClient(player, { message = payload.message })
		end
	end
end

function EventService:_ensureGround()
	local world = Workspace:FindFirstChild("World")
	local region = world and world:FindFirstChild("Region")
	local folder = region and region:FindFirstChild("EventGround")
	if folder == nil and region then
		folder = Instance.new("Folder")
		folder.Name = "EventGround"
		folder.Parent = region
	end
	local marker = folder and folder:FindFirstChild("EventMarker_PH")
	if marker == nil and folder then
		local part = Instance.new("Part")
		part.Name = "EventMarker_PH"
		part.Anchored = true
		part.Size = Vector3.new(18, 1, 18)
		part.Position = Vector3.new(40, 14.1, 3600)
		part.Color = Color3.fromRGB(64, 180, 170)
		part.Material = Enum.Material.SmoothPlastic
		part:SetAttribute("PLACEHOLDER", true)
		part.Parent = folder
		marker = part
	end
	if marker and marker:IsA("BasePart") then
		marker.Position = Vector3.new(40, 14.1, 3600)
		self._marker = marker
	end
end

function EventService:_nearbyParticipantCount(): number
	if self._marker == nil then
		return 1
	end
	local count = 0
	for _, player in ipairs(Players:GetPlayers()) do
		local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") and (root.Position - self._marker.Position).Magnitude <= 70 then
			count += 1
		end
	end
	return math.max(1, count)
end

function EventService:_beginEvent(eventId: string, reason: string)
	local def = Events.get(eventId)
	if def == nil or self._marker == nil or self._active ~= nil then
		return
	end
	local scopeId = eventId .. ":" .. tostring(os.time())
	self._active = {
		eventId = eventId,
		scopeId = scopeId,
		def = def,
		endsAt = os.clock() + def.durationSeconds,
		kills = 0,
		reason = reason,
	}
	self:_broadcast({
		kind = "EventStart",
		eventId = eventId,
		displayName = def.displayName,
		position = { x = self._marker.Position.X, y = self._marker.Position.Y, z = self._marker.Position.Z },
		message = def.displayName .. " has begun near Oldwatch.",
	})
	if def.kind == "Waves" then
		self:_spawnWave()
	elseif def.bossEnemyId then
		local scale = EncounterLogic.scaleForParty(self:_nearbyParticipantCount(), true)
		self._enemies:SpawnOwned(def.bossEnemyId, self._marker.Position + Vector3.new(0, 4, 0), {
			ownerKind = "event",
			ownerId = scopeId,
			hpMult = scale.hpMult,
			damageMult = scale.damageMult,
		})
	end
	Logger.info(SCOPE, "Started " .. eventId .. " via " .. reason)
end

function EventService:StartEvent(eventId: string, reason: string, skipAnnounce: boolean?)
	if self._active ~= nil or self._announcing ~= nil then
		return
	end
	local def = Events.get(eventId)
	if def == nil or self._marker == nil then
		return
	end
	local announceSeconds = def.announceSeconds or 0
	if skipAnnounce == true or announceSeconds <= 0 then
		self:_beginEvent(eventId, reason)
		return
	end
	self._announcing = {
		eventId = eventId,
		reason = reason,
	}
	self:_broadcast({
		kind = "EventAnnounce",
		eventId = eventId,
		displayName = def.displayName,
		seconds = announceSeconds,
		position = { x = self._marker.Position.X, y = self._marker.Position.Y, z = self._marker.Position.Z },
		message = def.displayName .. " begins in " .. tostring(announceSeconds) .. "s near Oldwatch.",
	})
	task.delay(announceSeconds, function()
		if self._announcing == nil or self._announcing.eventId ~= eventId then
			return
		end
		self._announcing = nil
		self:_beginEvent(eventId, reason)
	end)
	Logger.info(SCOPE, "Announced " .. eventId .. " via " .. reason)
end

function EventService:_spawnWave()
	if self._active == nil or self._marker == nil then
		return
	end
	local remaining = (self._active.def.waveQuota or 8) - self._active.kills
	local toSpawn = math.clamp(remaining, 0, 4)
	for i = 1, toSpawn do
		local offset = Vector3.new((i - 2) * 5, 3, 6)
		self._enemies:SpawnOwned("enemy_event_raider", self._marker.Position + offset, {
			ownerKind = "event",
			ownerId = self._active.scopeId,
		})
	end
end

function EventService:OnEnemyDied(enemy: any, attacker: Player)
	if self._active == nil or enemy.ownerKind ~= "event" or enemy.ownerId ~= self._active.scopeId then
		return
	end
	if attacker then
		self._contrib:AddObjective(self._active.scopeId, attacker.UserId, 1)
	end
	if self._active.def.kind == "Waves" then
		self._active.kills += 1
		if self._active.kills >= (self._active.def.waveQuota or 8) then
			self:Resolve("Success")
		else
			self:_spawnWave()
		end
	elseif enemy.boss == true then
		self:Resolve("Success")
	end
end

function EventService:SetSocialService(socialService: any)
	self._social = socialService
end

function EventService:NoteRegionalKill()
	self._activityKills += 1
end

function EventService:_grant(player: Player, tier: string)
	if self._active == nil or tier == "None" then
		return
	end
	local token = EncounterLogic.rewardToken("event", self._active.scopeId, player.UserId)
	if self._rewarded[token] then
		return
	end
	self._rewarded[token] = true
	local def = self._active.def
	local currency = def.baselineCurrency
	if tier == "Milestone" or tier == "Full" then
		currency += def.milestoneCurrency
	end
	if tier == "Full" then
		currency += def.fullCurrency
	end
	self._tx:GrantPrimary(player, currency, token)
	self._progression:AwardSkillXP(player, "Combat", def.baselineCombatXP)
	if typeof(self._profiles.PushReadySnapshot) == "function" then
		self._profiles:PushReadySnapshot(player)
	end
	self._loot:RollForPlayer(player, def.lootTableId, true)
end

function EventService:Resolve(result: string)
	if self._active == nil then
		return
	end
	local scopeId = self._active.scopeId
	local eventId = self._active.eventId
	local def = self._active.def
	for _, player in ipairs(Players:GetPlayers()) do
		local idle = self._contrib:IsIdle(scopeId, player.UserId, Config.EVENT_IDLE_SECONDS)
		local score = self._contrib:Score(scopeId, player.UserId)
		local tier = EncounterLogic.eventTier(score, idle)
		if result == "Success" then
			self:_grant(player, tier)
		elseif tier ~= "None" then
			-- Failure still grants baseline only for active contributors.
			self:_grant(player, "Baseline")
		end
		if tier ~= "None" and self._quests then
			-- Contribution, not last-hit, advances contribute_event quests.
			self._quests:Report(player, "contribute_event", eventId, 5)
			local activeEvent = self._profiles:GetProfile(player)
			if activeEvent then
				activeEvent.data.progressFlags = activeEvent.data.progressFlags or {}
				activeEvent.data.progressFlags[eventId] = true
				if eventId == "event_lock_surge" then
					activeEvent.data.progression.knownRecipes.recipe_colossus_bark_component = true
				end
				self._profiles:MarkDirty(player)
			end
		end
	end
	if self._social then
		local participants = {}
		for _, player in ipairs(Players:GetPlayers()) do
			local idle = self._contrib:IsIdle(scopeId, player.UserId, Config.EVENT_IDLE_SECONDS)
			local score = self._contrib:Score(scopeId, player.UserId)
			if EncounterLogic.eventTier(score, idle) ~= "None" then
				table.insert(participants, player)
			end
		end
		if #participants > 0 then
			self._social:OpenCommendWindow("event:" .. scopeId, participants)
		end
	end
	self._enemies:DespawnOwner("event", scopeId)
	self._contrib:Clear(scopeId)
	self:_broadcast({
		kind = "EventEnd",
		eventId = eventId,
		result = result,
		message = def.displayName .. " ended: " .. result,
	})
	self._cooldownUntil[eventId] = os.clock() + def.cooldownSeconds
	self._nextAt[eventId] = os.clock() + def.intervalSeconds
	self._active = nil
	self._activityKills = 0
end

function EventService:Start()
	self:_ensureGround()
	local now = os.clock()
	for _, eventId in ipairs(Events.Ids) do
		self._nextAt[eventId] = now + (Events.INITIAL_DELAY[eventId] or 90)
		self._cooldownUntil[eventId] = 0
	end
	self._activityReadyAt = now + 60

	RunService.Heartbeat:Connect(function()
		local t = os.clock()
		if self._announcing ~= nil then
			return
		end
		if self._active then
			if t >= self._active.endsAt then
				self:Resolve("Timeout")
			else
				for _, player in ipairs(Players:GetPlayers()) do
					if self:GetActiveScopeForPlayer(player) then
						self._contrib:TickPresence(self._active.scopeId, player)
					end
				end
			end
			return
		end
		for _, eventId in ipairs(Events.Ids) do
			if t >= (self._nextAt[eventId] or math.huge) and t >= (self._cooldownUntil[eventId] or 0) then
				self:StartEvent(eventId, "Schedule")
				return
			end
		end
		local muster = Events.get("event_frontier_muster")
		if muster and self._activityKills >= muster.activityKillThreshold and t >= self._activityReadyAt then
			self:StartEvent("event_frontier_muster", "Activity")
			self._activityReadyAt = t + muster.activityCooldownSeconds
		end
	end)
end

function EventService:ProbeStart(eventId: string)
	self:StartEvent(eventId, "Probe", true)
end

function EventService:ProbeAnnounce(eventId: string)
	self:StartEvent(eventId, "ProbeAnnounce", false)
end

function EventService:ProbeResolve(result: string)
	self:Resolve(result)
end

return EventService
