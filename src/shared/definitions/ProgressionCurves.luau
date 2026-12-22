--!strict
--[[
	Prototype XP curves. Values live here — not hardcoded across gameplay scripts.
	Balance is working-default only.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local ProgressionCurves = {}

function ProgressionCurves.xpToNext(level: number): number
	local capped = math.clamp(math.floor(level), 1, Config.MAX_LEVEL)
	if capped >= Config.MAX_LEVEL then
		return 0
	end
	return 100 * capped
end

function ProgressionCurves.clampLevel(level: number): number
	if typeof(level) ~= "number" or level ~= level then
		return 1
	end
	return math.clamp(math.floor(level), 1, Config.MAX_LEVEL)
end

function ProgressionCurves.clampXP(xp: number): number
	if typeof(xp) ~= "number" or xp ~= xp or xp < 0 then
		return 0
	end
	-- Bound absurd values; level-up logic drains XP against curve.
	return math.min(math.floor(xp), 1_000_000_000)
end

function ProgressionCurves.adventurerXPFromSkillXP(skillXP: number): number
	local ratio = Config.ADVENTURER_XP_FROM_SKILL_RATIO
	return math.floor(math.max(0, skillXP) * ratio)
end

return ProgressionCurves
