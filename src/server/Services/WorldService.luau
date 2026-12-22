--!strict
--[[
	Server-authoritative world state: checkpoints, discoveries, safe zones,
	shortcuts, fall recovery, and dungeon-intro hook.
]]

local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local WorldCatalog = require(ReplicatedStorage.Shared.definitions.WorldCatalog)

local SCOPE = "WorldService"
local FALL_Y = -18
local DAY_CYCLE_SECONDS = 720

local WorldService = {}
WorldService.__index = WorldService

function WorldService.new(deps: {
	profileService: any,
	interactionService: any,
	transactionService: any,
	questService: any?,
	feedbackRemote: RemoteEvent,
	worldUpdateRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_interaction = deps.interactionService,
		_tx = deps.transactionService,
		_quests = deps.questService,
		_feedback = deps.feedbackRemote,
		_worldRemote = deps.worldUpdateRemote,
		_checkpointParts = {} :: { [string]: BasePart },
		_safeVolumes = {} :: { BasePart },
		_fallVolumes = {} :: { BasePart },
		_shortcutGates = {} :: { [string]: { BasePart } },
		_heartbeat = nil :: RBXScriptConnection?,
		_cycle = nil :: RBXScriptConnection?,
		_dungeon = nil :: any,
		_events = nil :: any,
	}, WorldService)
	return self
end

function WorldService:SetDungeonService(dungeonService: any)
	self._dungeon = dungeonService
end

function WorldService:SetEventService(eventService: any)
	self._events = eventService
end

function WorldService:SetQuestService(questService: any)
	self._quests = questService
end

local function getRoot(player: Player): BasePart?
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root
	end
	return nil
end

local function pointInPart(point: Vector3, part: BasePart): boolean
	local localPos = part.CFrame:PointToObjectSpace(point)
	local half = part.Size * 0.5
	return math.abs(localPos.X) <= half.X and math.abs(localPos.Y) <= half.Y and math.abs(localPos.Z) <= half.Z
end

function WorldService:_ensureWorldShape(data: any)
	if data.world == nil then
		data.world = {}
	end
	if data.world.discoveries == nil then
		data.world.discoveries = {}
	end
	if data.world.unlockedCheckpoints == nil then
		data.world.unlockedCheckpoints = {}
	end
	if data.world.unlockedShortcuts == nil then
		data.world.unlockedShortcuts = {}
	end
	if data.world.lastCheckpointId == nil then
		data.world.lastCheckpointId = WorldCatalog.HUB_CHECKPOINT_ID
	end
	data.world.unlockedCheckpoints[WorldCatalog.HUB_CHECKPOINT_ID] = true
end

function WorldService:_scanWorld()
	table.clear(self._checkpointParts)
	table.clear(self._safeVolumes)
	table.clear(self._fallVolumes)
	table.clear(self._shortcutGates)

	local world = Workspace:FindFirstChild("World")
	if world == nil then
		Logger.warn(SCOPE, "Workspace.World missing; world systems idle")
		return
	end

	local checkpoints = world:FindFirstChild("Checkpoints")
	if checkpoints then
		for _, child in ipairs(checkpoints:GetDescendants()) do
			if child:IsA("BasePart") then
				local id = child:GetAttribute("CheckpointId")
				if typeof(id) == "string" and WorldCatalog.isCheckpoint(id) then
					self._checkpointParts[id] = child
				end
			end
		end
	end

	local safe = world:FindFirstChild("SafeZones")
	if safe then
		for _, child in ipairs(safe:GetDescendants()) do
			if child:IsA("BasePart") then
				table.insert(self._safeVolumes, child)
			end
		end
	end

	local bounds = world:FindFirstChild("Boundaries")
	if bounds then
		for _, child in ipairs(bounds:GetDescendants()) do
			if child:IsA("BasePart") and child:GetAttribute("FallRecovery") == true then
				table.insert(self._fallVolumes, child)
			end
		end
	end

	for _, inst in ipairs(CollectionService:GetTagged("FF_ShortcutGate")) do
		local shortcutId = inst:GetAttribute("ShortcutId")
		if typeof(shortcutId) == "string" then
			local list = self._shortcutGates[shortcutId]
			if list == nil then
				list = {}
				self._shortcutGates[shortcutId] = list
			end
			if inst:IsA("BasePart") then
				table.insert(list, inst)
			end
			for _, d in ipairs(inst:GetDescendants()) do
				if d:IsA("BasePart") then
					table.insert(list, d)
				end
			end
		end
	end
end

function WorldService:IsPositionSafe(position: Vector3): boolean
	for _, volume in ipairs(self._safeVolumes) do
		if volume.Parent and pointInPart(position, volume) then
			return true
		end
	end
	local interior = Workspace:FindFirstChild("FF_DungeonInterior")
	local entranceSafe = interior and interior:FindFirstChild("Safe_Entrance")
	if entranceSafe and entranceSafe:IsA("BasePart") and pointInPart(position, entranceSafe) then
		return true
	end
	return false
end

function WorldService:IsPlayerSafe(player: Player): boolean
	local root = getRoot(player)
	if root == nil then
		return false
	end
	return self:IsPositionSafe(root.Position)
end

function WorldService:_applyShortcutVisual(shortcutId: string, unlocked: boolean)
	local parts = self._shortcutGates[shortcutId]
	if parts == nil then
		return
	end
	for _, part in ipairs(parts) do
		if part.Parent then
			if unlocked then
				part.CanCollide = false
				part.Transparency = math.max(part.Transparency, 0.7)
			else
				part.CanCollide = true
				if part:GetAttribute("PLACEHOLDER") == true then
					part.Transparency = 0.15
				end
			end
		end
	end
end

function WorldService:_refreshShortcutsFor(player: Player)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	self:_ensureWorldShape(active.data)
	for shortcutId in pairs(self._shortcutGates) do
		local unlocked = active.data.world.unlockedShortcuts[shortcutId] == true
		-- Gates are world-shared visually once any nearby player unlocked them this session
		-- plus per-player persistence: open if THIS player has unlocked (solo-first).
		if unlocked then
			self:_applyShortcutVisual(shortcutId, true)
		end
	end
end

function WorldService:PushUpdate(player: Player)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	self:_ensureWorldShape(active.data)
	local discoveries = {}
	for id, def in pairs(WorldCatalog.Discoveries) do
		if active.data.world.discoveries[id] == true then
			table.insert(discoveries, {
				id = id,
				displayName = def.displayName,
				kind = def.kind,
				areaId = def.areaId,
				journalText = def.journalText,
			})
		end
	end
	local checkpoints = {}
	for id, def in pairs(WorldCatalog.Checkpoints) do
		table.insert(checkpoints, {
			id = id,
			displayName = def.displayName,
			unlocked = active.data.world.unlockedCheckpoints[id] == true,
		})
	end
	self._worldRemote:FireClient(player, {
		discoveries = discoveries,
		checkpoints = checkpoints,
		lastCheckpointId = active.data.world.lastCheckpointId,
		unlockedShortcuts = active.data.world.unlockedShortcuts,
	})
end

function WorldService:GetCheckpointCFrame(checkpointId: string): CFrame?
	local part = self._checkpointParts[checkpointId]
	if part then
		return part.CFrame + Vector3.new(0, 4, 0)
	end
	return nil
end

function WorldService:GetRespawnCFrame(player: Player): CFrame
	local active = self._profiles:GetProfile(player)
	local checkpointId = WorldCatalog.HUB_CHECKPOINT_ID
	if active then
		self:_ensureWorldShape(active.data)
		local lastId = active.data.world.lastCheckpointId
		if typeof(lastId) == "string" and active.data.world.unlockedCheckpoints[lastId] == true then
			checkpointId = lastId
		end
	end
	local part = self._checkpointParts[checkpointId]
	if part then
		return part.CFrame + Vector3.new(0, 4, 0)
	end
	local spawn = Workspace:FindFirstChild("SpawnLocation")
	if spawn and spawn:IsA("BasePart") then
		return spawn.CFrame + Vector3.new(0, 4, 0)
	end
	return CFrame.new(0, 6, 0)
end

function WorldService:_recoverPlayer(player: Player)
	local root = getRoot(player)
	if root == nil then
		return
	end
	root.CFrame = self:GetRespawnCFrame(player)
	self._feedback:FireClient(player, { kind = "WorldToast", message = "Returned to a safe checkpoint." })
end

function WorldService:UnlockCheckpoint(player: Player, info: any): Result.Result<any>
	local checkpointId = info.instance:GetAttribute("CheckpointId")
	if typeof(checkpointId) ~= "string" or not WorldCatalog.isCheckpoint(checkpointId) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureWorldShape(active.data)
	local already = active.data.world.unlockedCheckpoints[checkpointId] == true
	active.data.world.unlockedCheckpoints[checkpointId] = true
	active.data.world.lastCheckpointId = checkpointId
	self._profiles:MarkDirty(player)
	self._profiles:SaveCheckpoint(player, "Checkpoint:" .. checkpointId)
	if self._quests and typeof(self._quests.OnVisit) == "function" then
		self._quests:OnVisit(player, checkpointId)
	end
	self:PushUpdate(player)
	local def = WorldCatalog.getCheckpoint(checkpointId)
	local name = if def then def.displayName else checkpointId
	return Result.ok({
		checkpointId = checkpointId,
		alreadyUnlocked = already,
		message = if already then ("Resting at " .. name) else ("Checkpoint unlocked: " .. name),
	})
end

function WorldService:_grantDiscoveryReward(player: Player, discoveryId: string, amount: number)
	if amount <= 0 then
		return
	end
	self._tx:GrantPrimary(player, amount, "discover:" .. discoveryId)
	self._profiles:PushReadySnapshot(player)
end

function WorldService:ClaimDiscovery(player: Player, info: any): Result.Result<any>
	local discoveryId = info.instance:GetAttribute("DiscoverId")
	if typeof(discoveryId) ~= "string" or not WorldCatalog.isDiscovery(discoveryId) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local def = WorldCatalog.getDiscovery(discoveryId)
	assert(def ~= nil)
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_ensureWorldShape(active.data)

	local already = active.data.world.discoveries[discoveryId] == true
	if already then
		return Result.ok({
			discoveryId = discoveryId,
			alreadyClaimed = true,
			message = def.journalText or (def.displayName .. " already recorded."),
		})
	end

	active.data.world.discoveries[discoveryId] = true
	active.data.collections[discoveryId] = true
	if def.shortcutId then
		active.data.world.unlockedShortcuts[def.shortcutId] = true
		self:_applyShortcutVisual(def.shortcutId, true)
	end

	if discoveryId == WorldCatalog.DUNGEON_DISCOVERY_ID then
		self:_acceptDungeonQuest(player, active)
	end

	self:_grantDiscoveryReward(player, discoveryId, def.rewardPrimary)
	self._profiles:MarkDirty(player)
	self._profiles:SaveCheckpoint(player, "Discover:" .. discoveryId)
	if self._quests and typeof(self._quests.OnDiscover) == "function" then
		self._quests:OnDiscover(player, discoveryId)
	elseif self._quests and typeof(self._quests.NotifyExternalQuest) == "function" then
		self._quests:NotifyExternalQuest(player)
	end
	self:PushUpdate(player)

	local message = def.displayName .. " discovered."
	if def.journalText then
		message = def.journalText
	end
	return Result.ok({
		discoveryId = discoveryId,
		alreadyClaimed = false,
		message = message,
		rewardPrimary = def.rewardPrimary,
	})
end

function WorldService:_acceptDungeonQuest(player: Player, _active: any)
	if self._quests and typeof(self._quests.NotifyExternalQuest) == "function" then
		self._quests:NotifyExternalQuest(player)
	end
end

function WorldService:InspectDungeonGate(player: Player, _info: any): Result.Result<any>
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if active.data.world.discoveries[WorldCatalog.DUNGEON_DISCOVERY_ID] ~= true then
		return Result.ok({ message = "A sealed frontier gate. Something waits beyond Oldwatch." })
	end
	if self._quests and typeof(self._quests.OnInvestigate) == "function" then
		self._quests:OnInvestigate(player, "dungeon_gate")
		self._quests:NotifyExternalQuest(player)
	end
	if self._dungeon and typeof(self._dungeon.HandleGate) == "function" then
		return self._dungeon:HandleGate(player)
	end
	if active.data.quests.completed[WorldCatalog.DUNGEON_QUEST_ID] == true then
		return Result.ok({ message = "The gate remains sealed. Return when the dungeon opens." })
	end
	return Result.ok({ message = "You note the sealed gate. The dungeon interior is not yet open." })
end

function WorldService:HandleTalk(player: Player, info: any): Result.Result<any>
	local talkId = info.instance:GetAttribute("TalkId")
	local text = info.instance:GetAttribute("TalkText")
	if typeof(text) ~= "string" or text == "" then
		text = "Safe travels on the frontier."
	end
	if talkId == "dungeon_gate" then
		return self:InspectDungeonGate(player, info)
	end
	if self._dungeon and typeof(self._dungeon.HandleInteriorTalk) == "function" then
		local interior = self._dungeon:HandleInteriorTalk(player, talkId)
		if interior ~= nil then
			return interior
		end
	end
	return Result.ok({ message = text })
end

function WorldService:_ensureDungeonGateInteractable()
	local world = Workspace:FindFirstChild("World")
	local region = world and world:FindFirstChild("Region")
	local entrance = region and region:FindFirstChild("DungeonEntrance")
	local gate = entrance and entrance:FindFirstChild("DungeonGateTalk_PH")
	if gate == nil or not gate:IsA("BasePart") then
		return
	end
	if typeof(gate:GetAttribute("InteractId")) ~= "string" then
		gate:SetAttribute("InteractId", "dungeon_gate")
	end
	if typeof(gate:GetAttribute("InteractType")) ~= "string" then
		gate:SetAttribute("InteractType", "Talk")
	end
	if typeof(gate:GetAttribute("TalkId")) ~= "string" then
		gate:SetAttribute("TalkId", "dungeon_gate")
	end
	if typeof(gate:GetAttribute("InteractRadius")) ~= "number" then
		gate:SetAttribute("InteractRadius", 14)
	end
	if not CollectionService:HasTag(gate, "FF_Interactable") then
		CollectionService:AddTag(gate, "FF_Interactable")
	end
end

function WorldService:Start()
	self:_scanWorld()
	self:_ensureDungeonGateInteractable()
	-- Shortcuts start closed until a profile unlocks them.
	for shortcutId in pairs(self._shortcutGates) do
		self:_applyShortcutVisual(shortcutId, false)
	end

	self._interaction:RegisterHandler("Checkpoint", function(player, info, _action)
		return self:UnlockCheckpoint(player, info)
	end)
	self._interaction:RegisterHandler("Discover", function(player, info, _action)
		return self:ClaimDiscovery(player, info)
	end)
	self._interaction:RegisterHandler("Talk", function(player, info, _action)
		return self:HandleTalk(player, info)
	end)

	self._profiles:OnProfileReady(function(player, active)
		self:_ensureWorldShape(active.data)
		self:_refreshShortcutsFor(player)
		self:PushUpdate(player)
	end)

	self._heartbeat = RunService.Heartbeat:Connect(function()
		for _, player in ipairs(Players:GetPlayers()) do
			local root = getRoot(player)
			if root then
				if root.Position.Y < FALL_Y then
					self:_recoverPlayer(player)
				else
					for _, volume in ipairs(self._fallVolumes) do
						if volume.Parent and pointInPart(root.Position, volume) then
							self:_recoverPlayer(player)
							break
						end
					end
				end
			end
		end
	end)

	local started = os.clock()
	self._cycle = RunService.Heartbeat:Connect(function()
		local t = ((os.clock() - started) / DAY_CYCLE_SECONDS) % 1
		Lighting.ClockTime = 8 + t * 12 -- 08:00 to 20:00 visual cycle; never gates content
	end)

	Logger.info(
		SCOPE,
		string.format(
			"Started checkpoints=%d safe=%d shortcuts=%d",
			(function()
				local n = 0
				for _ in pairs(self._checkpointParts) do
					n += 1
				end
				return n
			end)(),
			#self._safeVolumes,
			(function()
				local n = 0
				for _ in pairs(self._shortcutGates) do
					n += 1
				end
				return n
			end)()
		)
	)
end

return WorldService
