--!strict
--[[
	Pure dungeon eligibility, scaling, contribution, and reward helpers.
]]

local Dungeons = require(script.Parent.definitions.Dungeons)
local Encounters = require(script.Parent.definitions.Encounters)

local EncounterLogic = {}

EncounterLogic.IDLE_SECONDS = 20
EncounterLogic.BASELINE_FLOOR = 8
EncounterLogic.MILESTONE_FLOOR = 24
EncounterLogic.FULL_FLOOR = 40
EncounterLogic.DUNGEON_ELIGIBLE_FLOOR = 12

local HP_MULT = { 1.00, 1.45, 1.85, 2.20 }
local DMG_MULT = { 1.00, 1.10, 1.18, 1.25 }
local BOSS_HP_MULT = { 1.00, 1.55, 2.05, 2.50 }

function EncounterLogic.clampPartySize(size: number, maxSize: number?): number
	local cap = maxSize or 4
	if typeof(size) ~= "number" or size ~= size then
		return 1
	end
	return math.clamp(math.floor(size), 1, cap)
end

function EncounterLogic.scaleForParty(partySize: number, isBoss: boolean?): { hpMult: number, damageMult: number }
	local size = EncounterLogic.clampPartySize(partySize, 4)
	return {
		hpMult = if isBoss then BOSS_HP_MULT[size] else HP_MULT[size],
		damageMult = DMG_MULT[size],
	}
end

function EncounterLogic.spawnCount(soloCount: number, perExtraMember: number, maxCount: number, partySize: number): number
	local size = EncounterLogic.clampPartySize(partySize, 4)
	local count = soloCount + math.max(0, size - 1) * perExtraMember
	return math.clamp(count, 0, maxCount)
end

function EncounterLogic.mixedBanditCount(partySize: number): number
	local size = EncounterLogic.clampPartySize(partySize, 4)
	if size >= 3 then
		return 3
	end
	return 2
end

export type EligibilityInput = {
	profileReady: boolean,
	alive: boolean,
	discovered: boolean,
	requiredQuestComplete: boolean,
	alreadyInRun: boolean,
}

function EncounterLogic.canEnter(input: EligibilityInput): (boolean, string?)
	if input.profileReady ~= true then
		return false, "NOT_READY"
	end
	if input.alive ~= true then
		return false, "DEAD"
	end
	if input.discovered ~= true then
		return false, "UNDISCOVERED"
	end
	if input.requiredQuestComplete ~= true then
		return false, "QUEST_LOCKED"
	end
	if input.alreadyInRun == true then
		return false, "ALREADY_IN_RUN"
	end
	return true, nil
end

function EncounterLogic.isIdle(lastActionAt: number, now: number, idleSeconds: number?): boolean
	local window = idleSeconds or EncounterLogic.IDLE_SECONDS
	return (now - lastActionAt) > window
end

function EncounterLogic.contributionScore(damage: number, objectiveCredit: number, activeTicks: number): number
	local dmg = math.max(0, damage)
	local obj = math.max(0, objectiveCredit)
	local ticks = math.max(0, activeTicks)
	return math.floor(dmg + obj * 6 + ticks)
end

function EncounterLogic.eventTier(score: number, idle: boolean): string
	if idle or score < EncounterLogic.BASELINE_FLOOR then
		return "None"
	end
	if score >= EncounterLogic.FULL_FLOOR then
		return "Full"
	end
	if score >= EncounterLogic.MILESTONE_FLOOR then
		return "Milestone"
	end
	return "Baseline"
end

function EncounterLogic.dungeonEligible(score: number, idle: boolean): boolean
	return (not idle) and score >= EncounterLogic.DUNGEON_ELIGIBLE_FLOOR
end

function EncounterLogic.rewardToken(kind: string, runOrEventId: string, userId: number): string
	return string.format("%s:%s:%d", kind, runOrEventId, userId)
end

function EncounterLogic.nextEncounterId(currentId: string): string?
	local def = Encounters.get(currentId)
	if def == nil then
		return nil
	end
	return def.nextId
end

function EncounterLogic.defaultDungeon()
	return Dungeons.get(Dungeons.DEFAULT_ID)
end

return EncounterLogic
