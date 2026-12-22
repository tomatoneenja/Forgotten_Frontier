--!strict
--[[
	Regional event templates. Timing values are playtest defaults, not a locked calendar.
]]

export type EventDefinition = {
	id: string,
	displayName: string,
	kind: string, -- Waves | Boss
	locationId: string,
	durationSeconds: number,
	announceSeconds: number,
	intervalSeconds: number,
	cooldownSeconds: number,
	activityKillThreshold: number,
	activityCooldownSeconds: number,
	waveQuota: number?,
	bossEnemyId: string?,
	markerOffset: Vector3,
	baselineCurrency: number,
	baselineCombatXP: number,
	milestoneCurrency: number,
	fullCurrency: number,
	lootTableId: string,
}

local Events = {}

Events.ById = {
	event_frontier_muster = {
		id = "event_frontier_muster",
		displayName = "Frontier Muster [PH]",
		kind = "Waves",
		locationId = "event_oldwatch_ground",
		durationSeconds = 480,
		announceSeconds = 20,
		intervalSeconds = 1500,
		cooldownSeconds = 900,
		activityKillThreshold = 12,
		activityCooldownSeconds = 1200,
		waveQuota = 8,
		bossEnemyId = nil,
		markerOffset = Vector3.new(420, 16, 2100),
		baselineCurrency = 12,
		baselineCombatXP = 10,
		milestoneCurrency = 10,
		fullCurrency = 8,
		lootTableId = "loot_event_muster",
	},
	event_lock_surge = {
		id = "event_lock_surge",
		displayName = "Lock Surge [PH]",
		kind = "Boss",
		locationId = "event_oldwatch_ground",
		durationSeconds = 480,
		announceSeconds = 20,
		intervalSeconds = 1500,
		cooldownSeconds = 900,
		activityKillThreshold = 12,
		activityCooldownSeconds = 1200,
		waveQuota = nil,
		bossEnemyId = "boss_lock_surge",
		markerOffset = Vector3.new(420, 16, 2100),
		baselineCurrency = 12,
		baselineCombatXP = 10,
		milestoneCurrency = 10,
		fullCurrency = 8,
		lootTableId = "loot_event_lock_surge",
	},
} :: { [string]: EventDefinition }

Events.Ids = { "event_frontier_muster", "event_lock_surge" } :: { string }

-- Stagger the second event so both are not always live together.
Events.INITIAL_DELAY = {
	event_frontier_muster = 90,
	event_lock_surge = 840,
} :: { [string]: number }

function Events.get(id: string): EventDefinition?
	return Events.ById[id]
end

function Events.isValid(id: string): boolean
	return Events.ById[id] ~= nil
end

return Events
