--!strict
--[[
	Provisional world IDs for checkpoints, discoveries, shortcuts, and map pins.
	Names are working labels pending owner approval. Positions are layout hints;
	live Studio instances remain the interaction source of truth.
]]

export type CheckpointDef = {
	id: string,
	displayName: string,
	areaId: string,
	safe: boolean,
}

export type DiscoveryDef = {
	id: string,
	displayName: string,
	kind: string, -- Landmark | Journal | Collectible | Chest | Dungeon | Shortcut | Region
	areaId: string,
	rewardPrimary: number,
	journalText: string?,
	shortcutId: string?,
}

local WorldCatalog = {}

WorldCatalog.HUB_CHECKPOINT_ID = "checkpoint_hub"
WorldCatalog.DUNGEON_DISCOVERY_ID = "dungeon_oldwatch_entrance"
WorldCatalog.DUNGEON_QUEST_ID = "quest_dungeon_intro"

WorldCatalog.Checkpoints = {
	checkpoint_hub = { id = "checkpoint_hub", displayName = "Town Plaza", areaId = "hub", safe = true },
	checkpoint_softwood = { id = "checkpoint_softwood", displayName = "Softwood Verge", areaId = "softwood", safe = true },
	checkpoint_lanternmere = { id = "checkpoint_lanternmere", displayName = "Lanternmere Pier", areaId = "lanternmere", safe = true },
	checkpoint_copperdeep = { id = "checkpoint_copperdeep", displayName = "Copperdeep Camp", areaId = "copperdeep", safe = true },
	checkpoint_oldwatch = { id = "checkpoint_oldwatch", displayName = "Oldwatch Gate", areaId = "oldwatch", safe = true },
	checkpoint_outpost = { id = "checkpoint_outpost", displayName = "Frontier Outpost", areaId = "outpost", safe = true },
	checkpoint_dungeon = { id = "checkpoint_dungeon", displayName = "Dungeon Threshold", areaId = "dungeon", safe = true },
} :: { [string]: CheckpointDef }

WorldCatalog.Discoveries = {
	landmark_hub_beacon = {
		id = "landmark_hub_beacon",
		displayName = "Town Beacon",
		kind = "Landmark",
		areaId = "hub",
		rewardPrimary = 5,
		journalText = "The town beacon marks the safe plaza. Follow the gold road north to the frontier gate, then pick a skill path.",
	},
	region_forgotten_frontier = {
		id = "region_forgotten_frontier",
		displayName = "Forgotten Frontier",
		kind = "Region",
		areaId = "softwood",
		rewardPrimary = 8,
		journalText = "Beyond the gate the Forgotten Frontier opens. Four paths lead to mines, forest, ruins, and water, then meet again at the dungeon.",
	},
	landmark_softwood_twins = {
		id = "landmark_softwood_twins",
		displayName = "Twin Oaks",
		kind = "Landmark",
		areaId = "softwood",
		rewardPrimary = 6,
	},
	journal_softwood_1 = {
		id = "journal_softwood_1",
		displayName = "Softwood Journal Page",
		kind = "Journal",
		areaId = "softwood",
		rewardPrimary = 4,
		journalText = "A woodcutter's note: keep to the marked loop; boars nest off the east branch.",
	},
	collect_softwood_charm = {
		id = "collect_softwood_charm",
		displayName = "Bark Charm",
		kind = "Collectible",
		areaId = "softwood",
		rewardPrimary = 6,
	},
	chest_softwood_hidden = {
		id = "chest_softwood_hidden",
		displayName = "Softwood Hollow Chest",
		kind = "Chest",
		areaId = "softwood",
		rewardPrimary = 12,
	},
	shortcut_softwood = {
		id = "shortcut_softwood",
		displayName = "Softwood Rope Bridge",
		kind = "Shortcut",
		areaId = "softwood",
		rewardPrimary = 5,
		shortcutId = "shortcut_softwood",
	},
	landmark_lantern_pier = {
		id = "landmark_lantern_pier",
		displayName = "Lantern Pier",
		kind = "Landmark",
		areaId = "lanternmere",
		rewardPrimary = 6,
	},
	journal_lanternmere_1 = {
		id = "journal_lanternmere_1",
		displayName = "Lanternmere Journal Page",
		kind = "Journal",
		areaId = "lanternmere",
		rewardPrimary = 4,
		journalText = "The mere is calm at the pier. Deep water waits past the reed loop.",
	},
	collect_lanternmere_shell = {
		id = "collect_lanternmere_shell",
		displayName = "Tide Shell",
		kind = "Collectible",
		areaId = "lanternmere",
		rewardPrimary = 6,
	},
	chest_lanternmere_hidden = {
		id = "chest_lanternmere_hidden",
		displayName = "Reed Cache",
		kind = "Chest",
		areaId = "lanternmere",
		rewardPrimary = 12,
	},
	shortcut_lanternmere = {
		id = "shortcut_lanternmere",
		displayName = "Lanternmere Stepping Path",
		kind = "Shortcut",
		areaId = "lanternmere",
		rewardPrimary = 5,
		shortcutId = "shortcut_lanternmere",
	},
	landmark_copper_shaft = {
		id = "landmark_copper_shaft",
		displayName = "Crystal Shaft",
		kind = "Landmark",
		areaId = "copperdeep",
		rewardPrimary = 6,
	},
	journal_copperdeep_1 = {
		id = "journal_copperdeep_1",
		displayName = "Copperdeep Journal Page",
		kind = "Journal",
		areaId = "copperdeep",
		rewardPrimary = 4,
		journalText = "Iron sits deeper than copper. The elite slime keeps the lower loop.",
	},
	collect_copperdeep_crystal = {
		id = "collect_copperdeep_crystal",
		displayName = "Mine Crystal",
		kind = "Collectible",
		areaId = "copperdeep",
		rewardPrimary = 6,
	},
	chest_copperdeep_hidden = {
		id = "chest_copperdeep_hidden",
		displayName = "Collapsed Adit Chest",
		kind = "Chest",
		areaId = "copperdeep",
		rewardPrimary = 12,
	},
	shortcut_copperdeep = {
		id = "shortcut_copperdeep",
		displayName = "Copperdeep Ore Lift",
		kind = "Shortcut",
		areaId = "copperdeep",
		rewardPrimary = 5,
		shortcutId = "shortcut_copperdeep",
	},
	landmark_oldwatch_tower = {
		id = "landmark_oldwatch_tower",
		displayName = "Broken Watchtower",
		kind = "Landmark",
		areaId = "oldwatch",
		rewardPrimary = 6,
	},
	journal_oldwatch_1 = {
		id = "journal_oldwatch_1",
		displayName = "Oldwatch Journal Page",
		kind = "Journal",
		areaId = "oldwatch",
		rewardPrimary = 4,
		journalText = "The watch failed. Something sealed the northern gate after the last patrol.",
	},
	collect_oldwatch_seal = {
		id = "collect_oldwatch_seal",
		displayName = "Watch Seal",
		kind = "Collectible",
		areaId = "oldwatch",
		rewardPrimary = 6,
	},
	chest_oldwatch_hidden = {
		id = "chest_oldwatch_hidden",
		displayName = "Ruin Vault",
		kind = "Chest",
		areaId = "oldwatch",
		rewardPrimary = 12,
	},
	shortcut_oldwatch = {
		id = "shortcut_oldwatch",
		displayName = "Oldwatch Wall Gap",
		kind = "Shortcut",
		areaId = "oldwatch",
		rewardPrimary = 5,
		shortcutId = "shortcut_oldwatch",
	},
	landmark_outpost = {
		id = "landmark_outpost",
		displayName = "Frontier Outpost",
		kind = "Landmark",
		areaId = "outpost",
		rewardPrimary = 6,
	},
	secret_region_overlook = {
		id = "secret_region_overlook",
		displayName = "Frontier Overlook",
		kind = "Chest",
		areaId = "region",
		rewardPrimary = 15,
		journalText = "From the overlook the four trails of the Forgotten Frontier are readable at once.",
	},
	dungeon_oldwatch_entrance = {
		id = "dungeon_oldwatch_entrance",
		displayName = "Sealed Dungeon Entrance",
		kind = "Dungeon",
		areaId = "dungeon",
		rewardPrimary = 10,
		journalText = "A sealed stone gate waits beyond Oldwatch. After the town's mystery is settled, the interior expedition can begin.",
	},
} :: { [string]: DiscoveryDef }

function WorldCatalog.getCheckpoint(id: string): CheckpointDef?
	return WorldCatalog.Checkpoints[id]
end

function WorldCatalog.getDiscovery(id: string): DiscoveryDef?
	return WorldCatalog.Discoveries[id]
end

function WorldCatalog.isCheckpoint(id: string): boolean
	return WorldCatalog.Checkpoints[id] ~= nil
end

function WorldCatalog.isDiscovery(id: string): boolean
	return WorldCatalog.Discoveries[id] ~= nil
end

return WorldCatalog
