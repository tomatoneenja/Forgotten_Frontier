--!strict
--[[
	Dungeon encounter stages. Spawn counts scale later by party size.
]]

export type SpawnGroup = {
	definitionId: string,
	soloCount: number,
	perExtraMember: number,
	maxCount: number,
}

export type EncounterDefinition = {
	id: string,
	dungeonId: string,
	roomId: string,
	displayName: string,
	kind: string, -- Safe | Combat | Boss | Exit
	objective: string,
	spawns: { SpawnGroup },
	doorAfterId: string?,
	nextId: string?,
}

local Encounters = {}

Encounters.ById = {
	enc_watch_entrance = {
		id = "enc_watch_entrance",
		dungeonId = "dungeon_sealed_watch",
		roomId = "room_entrance",
		displayName = "The Forgotten Gate [PH]",
		kind = "Safe",
		objective = "Ready in the forgotten gate.",
		spawns = {},
		doorAfterId = "door_hall_a",
		nextId = "enc_watch_slimes",
	},
	enc_watch_slimes = {
		id = "enc_watch_slimes",
		dungeonId = "dungeon_sealed_watch",
		roomId = "room_slimes",
		displayName = "The Shattered Halls [PH]",
		kind = "Combat",
		objective = "Defeat the sanctum sentinels.",
		spawns = {
			{ definitionId = "enemy_dungeon_slime", soloCount = 3, perExtraMember = 1, maxCount = 6 },
		},
		doorAfterId = "door_hall_b",
		nextId = "enc_watch_mixed",
	},
	enc_watch_mixed = {
		id = "enc_watch_mixed",
		dungeonId = "dungeon_sealed_watch",
		roomId = "room_mixed",
		displayName = "The Ancient Forge [PH]",
		kind = "Combat",
		objective = "Defeat the forge defenders and sanctum warden.",
		spawns = {
			{ definitionId = "enemy_dungeon_bandit", soloCount = 2, perExtraMember = 0, maxCount = 3 },
			{ definitionId = "mob_corrupted_acolyte", soloCount = 1, perExtraMember = 0, maxCount = 2 },
			{ definitionId = "mob_sanctum_warden", soloCount = 1, perExtraMember = 0, maxCount = 1 },
		},
		doorAfterId = "door_boss_gate",
		nextId = "enc_watch_boss",
	},
	enc_watch_boss = {
		id = "enc_watch_boss",
		dungeonId = "dungeon_sealed_watch",
		roomId = "room_boss",
		displayName = "The Guardian's Sanctum [PH]",
		kind = "Boss",
		objective = "Defeat the Bound Warden [PH].",
		spawns = {
			{ definitionId = "boss_bound_warden", soloCount = 1, perExtraMember = 0, maxCount = 1 },
		},
		doorAfterId = "door_reward",
		nextId = "enc_watch_exit",
	},
	enc_watch_exit = {
		id = "enc_watch_exit",
		dungeonId = "dungeon_sealed_watch",
		roomId = "room_reward",
		displayName = "Reward Chamber",
		kind = "Exit",
		objective = "Claim rewards and exit.",
		spawns = {},
		doorAfterId = nil,
		nextId = nil,
	},
} :: { [string]: EncounterDefinition }

Encounters.ORDER = {
	"enc_watch_entrance",
	"enc_watch_slimes",
	"enc_watch_mixed",
	"enc_watch_boss",
	"enc_watch_exit",
} :: { string }

function Encounters.get(id: string): EncounterDefinition?
	return Encounters.ById[id]
end

function Encounters.forDungeon(dungeonId: string): { EncounterDefinition }
	local list = {}
	for _, id in ipairs(Encounters.ORDER) do
		local def = Encounters.ById[id]
		if def and def.dungeonId == dungeonId then
			table.insert(list, def)
		end
	end
	return list
end

return Encounters
