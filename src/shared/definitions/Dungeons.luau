--!strict
--[[
	Provisional dungeon catalogue. Names and numbers are playtest defaults.
]]

export type DungeonDefinition = {
	id: string,
	displayName: string,
	discoveryId: string,
	questUnlockId: string,
	requiredQuestId: string,
	maxPartySize: number,
	gateGroupRadius: number,
	readySeconds: number,
	rejoinSeconds: number,
	arrivalWaitSeconds: number,
	interiorOrigin: Vector3,
	returnCheckpointId: string,
	completionCurrency: number,
	completionCombatXP: number,
	completionItems: { { definitionId: string, quantity: number } },
	discoveryJournalId: string,
	discoveryCurrency: number,
}

local Dungeons = {}

Dungeons.DEFAULT_ID = "dungeon_sealed_watch"

Dungeons.ById = {
	dungeon_sealed_watch = {
		id = "dungeon_sealed_watch",
		displayName = "The Sealed Watch [PH]",
		discoveryId = "dungeon_oldwatch_entrance",
		questUnlockId = "quest_side_dungeon_interior",
		requiredQuestId = "quest_main_resolution",
		maxPartySize = 4,
		gateGroupRadius = 24,
		readySeconds = 20,
		rejoinSeconds = 90,
		arrivalWaitSeconds = 12,
		interiorOrigin = Vector3.new(0, 80, 8200),
		returnCheckpointId = "checkpoint_dungeon",
		completionCurrency = 45,
		completionCombatXP = 36,
		completionItems = {
			{ definitionId = "ingot_iron", quantity = 2 },
			{ definitionId = "mat_sanctum_shard", quantity = 3 },
		},
		discoveryJournalId = "journal_sealed_watch",
		discoveryCurrency = 8,
	},
} :: { [string]: DungeonDefinition }

function Dungeons.get(id: string): DungeonDefinition?
	return Dungeons.ById[id]
end

function Dungeons.isValid(id: string): boolean
	return Dungeons.ById[id] ~= nil
end

return Dungeons
