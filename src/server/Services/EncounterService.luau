--!strict
--[[
	Dungeon encounter stages: spawn groups, doors, clear checks.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local EncounterLogic = require(ReplicatedStorage.Shared.EncounterLogic)
local Encounters = require(ReplicatedStorage.Shared.definitions.Encounters)
local DungeonInterior = require(script.Parent.Parent.DungeonInterior)
local Logger = require(ReplicatedStorage.Shared.Logger)

local SCOPE = "EncounterService"

local EncounterService = {}
EncounterService.__index = EncounterService

function EncounterService.new(deps: {
	enemyService: any,
})
	local self = setmetatable({
		_enemies = deps.enemyService,
		_runs = {} :: { [string]: any },
	}, EncounterService)
	return self
end

function EncounterService:StartRun(runId: string, partySize: number, allowedUserIds: { [number]: boolean })
	self._runs[runId] = {
		stageId = "enc_watch_entrance",
		partySize = partySize,
		allowedUserIds = allowedUserIds,
		cleared = {} :: { [string]: boolean },
		spawned = {} :: { [string]: boolean },
	}
	DungeonInterior.setDoorOpen("door_hall_a", false)
	DungeonInterior.setDoorOpen("door_hall_b", false)
	DungeonInterior.setDoorOpen("door_boss_gate", false)
	DungeonInterior.setDoorOpen("door_reward", false)
	-- Entrance is safe; opening the first hall starts the expedition.
	DungeonInterior.setDoorOpen("door_hall_a", true)
end

function EncounterService:GetStage(runId: string): string?
	local run = self._runs[runId]
	return if run then run.stageId else nil
end

function EncounterService:_spawnMarkers(prefix: string, count: number): { Vector3 }
	local positions = {}
	local root = Workspace:FindFirstChild("FF_DungeonInterior")
	local spawns = root and root:FindFirstChild("Spawns")
	if spawns == nil then
		return positions
	end
	for i = 1, count do
		local marker = spawns:FindFirstChild(prefix .. "_" .. tostring(i))
		if marker and marker:IsA("BasePart") then
			table.insert(positions, marker.Position)
		end
	end
	return positions
end

function EncounterService:EnsureStageSpawns(runId: string)
	local run = self._runs[runId]
	if run == nil or run.spawned[run.stageId] then
		return
	end
	local def = Encounters.get(run.stageId)
	if def == nil then
		return
	end
	if def.kind == "Safe" or def.kind == "Exit" then
		run.spawned[run.stageId] = true
		return
	end
	local scale = EncounterLogic.scaleForParty(run.partySize, def.kind == "Boss")
	if def.kind == "Boss" then
		local cf = DungeonInterior.spawnCFrame("spawn_boss")
		if cf then
			self._enemies:SpawnOwned(def.spawns[1].definitionId, cf.Position, {
				ownerKind = "dungeon",
				ownerId = runId,
				allowedUserIds = run.allowedUserIds,
				hpMult = scale.hpMult,
				damageMult = scale.damageMult,
			})
		end
	else
		for _, group in ipairs(def.spawns) do
			local count = EncounterLogic.spawnCount(group.soloCount, group.perExtraMember, group.maxCount, run.partySize)
			if group.definitionId == "enemy_dungeon_bandit" then
				count = EncounterLogic.mixedBanditCount(run.partySize)
			end
			local prefix = if group.definitionId == "enemy_dungeon_slime"
				then "spawn_slime"
				elseif group.definitionId == "enemy_dungeon_bandit" then "spawn_bandit"
				else "spawn_boar"
			local positions = self:_spawnMarkers(prefix, count)
			for _, pos in ipairs(positions) do
				self._enemies:SpawnOwned(group.definitionId, pos, {
					ownerKind = "dungeon",
					ownerId = runId,
					allowedUserIds = run.allowedUserIds,
					hpMult = scale.hpMult,
					damageMult = scale.damageMult,
				})
			end
		end
	end
	run.spawned[run.stageId] = true
	Logger.info(SCOPE, string.format("Spawned stage %s for %s", run.stageId, runId))
end

function EncounterService:NotifyEnemyDied(runId: string)
	local run = self._runs[runId]
	if run == nil then
		return
	end
	self:EnsureStageSpawns(runId)
	local remaining = self._enemies:CountOwnerAlive("dungeon", runId)
	if remaining > 0 then
		return
	end
	local def = Encounters.get(run.stageId)
	if def == nil or def.kind == "Safe" or def.kind == "Exit" then
		return
	end
	run.cleared[run.stageId] = true
	if def.doorAfterId then
		DungeonInterior.setDoorOpen(def.doorAfterId, true)
	end
	if def.nextId then
		run.stageId = def.nextId
		run.spawned[run.stageId] = false
		if Encounters.get(run.stageId) and Encounters.get(run.stageId).kind ~= "Exit" then
			self:EnsureStageSpawns(runId)
		end
	end
	if run.cleared.enc_watch_boss == true then
		DungeonInterior.setDoorOpen("door_reward", true)
	end
end

function EncounterService:AdvanceFromEntrance(runId: string)
	local run = self._runs[runId]
	if run == nil or run.stageId ~= "enc_watch_entrance" then
		return
	end
	run.cleared.enc_watch_entrance = true
	run.stageId = "enc_watch_slimes"
	run.spawned.enc_watch_slimes = false
	self:EnsureStageSpawns(runId)
end

function EncounterService:ForceBossCleared(runId: string)
	local run = self._runs[runId]
	if run == nil then
		return
	end
	run.cleared.enc_watch_boss = true
	run.stageId = "enc_watch_exit"
	DungeonInterior.setDoorOpen("door_reward", true)
end

function EncounterService:IsBossCleared(runId: string): boolean
	local run = self._runs[runId]
	return run ~= nil and run.cleared.enc_watch_boss == true
end

function EncounterService:Reset(runId: string)
	self._enemies:DespawnOwner("dungeon", runId)
	self._runs[runId] = nil
end

return EncounterService
