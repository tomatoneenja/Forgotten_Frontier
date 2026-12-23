--!strict
--[[
	Server-only achievement grants into profile.achievements. Titles are cosmetic.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Achievements = require(ReplicatedStorage.Shared.definitions.Achievements)
local Enemies = require(ReplicatedStorage.Shared.definitions.Enemies)
local Items = require(ReplicatedStorage.Shared.definitions.Items)

local AchievementService = {}
AchievementService.__index = AchievementService

function AchievementService.new(deps: {
	profileService: any,
	inventoryService: any,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
	}, AchievementService)
	return self
end

function AchievementService:Start()
	self._profiles:OnProfileReady(function(player, _active)
		self:Evaluate(player)
	end)
	local Players = game:GetService("Players")
	task.spawn(function()
		while true do
			task.wait(5)
			for _, player in ipairs(Players:GetPlayers()) do
				if self._profiles:IsReady(player) then
					self:Evaluate(player)
				end
			end
		end
	end)
end

local function countKeys(map: { [string]: boolean }?, prefix: string?): number
	local n = 0
	if map == nil then
		return 0
	end
	for key, value in pairs(map) do
		if value == true and (prefix == nil or string.sub(key, 1, #prefix) == prefix) then
			n += 1
		end
	end
	return n
end

function AchievementService:_grant(player: Player, data: any, def: any)
	if data.achievements[def.id] == true then
		return
	end
	data.achievements[def.id] = true
	if def.titleId then
		data.collections["title_" .. def.titleId] = true
	end
	self._profiles:MarkDirty(player)
end

function AchievementService:NoteKill(player: Player, enemyId: string)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	active.data.collections["bestiary_" .. enemyId] = true
	local def = Enemies.get(enemyId)
	if def and def.elite then
		active.data.progressFlags = active.data.progressFlags or {}
		active.data.progressFlags.elite_kill = true
	end
	self._profiles:MarkDirty(player)
	self:Evaluate(player)
end

function AchievementService:NoteFlag(player: Player, flag: string)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	active.data.progressFlags = active.data.progressFlags or {}
	active.data.progressFlags[flag] = true
	self._profiles:MarkDirty(player)
	self:Evaluate(player)
end

function AchievementService:Evaluate(player: Player)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	local data = active.data
	data.progressFlags = data.progressFlags or {}
	for _, id in ipairs(Achievements.Ids) do
		local def = Achievements.get(id)
		if def and data.achievements[def.id] ~= true then
			local ok = false
			if def.kind == "skill" and def.targetId and def.count then
				local skill = data.progression.skills[def.targetId]
				ok = skill ~= nil and skill.level >= def.count
			elseif def.kind == "discover" and def.targetId then
				ok = data.world.discoveries[def.targetId] == true
			elseif def.kind == "discover_any_region" then
				ok = data.world.unlockedCheckpoints.checkpoint_softwood == true
					or data.world.unlockedCheckpoints.checkpoint_copperdeep == true
					or data.world.unlockedCheckpoints.checkpoint_lanternmere == true
					or data.world.unlockedCheckpoints.checkpoint_oldwatch == true
			elseif def.kind == "landmark_count" then
				local n = 0
				for _, landmarkId in ipairs(Achievements.LandmarkIds) do
					if data.world.discoveries[landmarkId] == true then
						n += 1
					end
				end
				ok = n >= (def.count or 12)
			elseif def.kind == "secret_count" then
				ok = countKeys(data.world.discoveries, "secret_") + countKeys(data.world.discoveries, "chest_") >= (def.count or 5)
			elseif def.kind == "fish_any" then
				ok = countKeys(data.collections, "item_fish_") > 0
			elseif def.kind == "fish_count" then
				local n = 0
				for _, fishId in ipairs(Achievements.FishIds) do
					if data.collections["item_" .. fishId] == true then
						n += 1
					end
				end
				ok = n >= (def.count or 12)
			elseif def.kind == "bestiary_count" then
				ok = countKeys(data.collections, "bestiary_") >= (def.count or 1)
			elseif def.kind == "bestiary_all" then
				ok = countKeys(data.collections, "bestiary_") >= #Enemies.Ids
			elseif def.kind == "elite_kill" then
				ok = data.progressFlags.elite_kill == true
			elseif def.kind == "event" then
				ok = data.progressFlags.event_lock_surge == true
			elseif def.kind == "dungeon_clear" then
				ok = (data.progressFlags.dungeon_clears or 0) >= 1 or data.progressFlags.dungeon_clear == true
			elseif def.kind == "dungeon_repeats" then
				ok = (data.progressFlags.dungeon_clears or 0) >= (def.count or 2)
			elseif def.kind == "item" and def.targetId then
				ok = data.collections["item_" .. def.targetId] == true or self._inventory:CountOf(player, def.targetId) > 0
			elseif def.kind == "flag" and def.targetId then
				ok = data.progressFlags[def.targetId] == true
			elseif def.kind == "side_quest" then
				for questId, done in pairs(data.quests.completed) do
					if done and string.find(questId, "quest_side_", 1, true) == 1 then
						ok = true
						break
					end
				end
			end
			if ok then
				self:_grant(player, data, def)
			end
		end
	end
	local _ = Items
end

return AchievementService
