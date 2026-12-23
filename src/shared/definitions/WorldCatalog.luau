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
	checkpoint_ashenwilds = { id = "checkpoint_ashenwilds", displayName = "Ashenwilds Approach", areaId = "outpost", safe = true },
} :: { [string]: CheckpointDef }

WorldCatalog.Discoveries = {
	landmark_hub_beacon = {
		id = "landmark_hub_beacon",
		displayName = "Town Beacon",
		kind = "Landmark",
		areaId = "hub",
		rewardPrimary = 5,
		journalText = "The town beacon marks the safe plaza. Greenveil lies west, Ironridge east, and the north road leads through Wayfarer's Rest to the ruins.",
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
	collect_haven_old_tree = {
		id = "collect_haven_old_tree",
		displayName = "Old Frontier Marker",
		kind = "Landmark",
		areaId = "hub",
		rewardPrimary = 5,
		journalText = "A secondary plaza marker beside the town beacon. The beacon remains the locked landmark.",
	},
	collect_greenveil_camp = {
		id = "collect_greenveil_camp",
		displayName = "Abandoned Woodland Camp",
		kind = "Landmark",
		areaId = "softwood",
		rewardPrimary = 6,
		journalText = "A cold camp on the Softwood loop. Bible Greenveil identity maps here.",
	},
	collect_greenveil_shrine = {
		id = "collect_greenveil_shrine",
		displayName = "Rootbound Shrine",
		kind = "Landmark",
		areaId = "softwood",
		rewardPrimary = 6,
		journalText = "Stone and roots mark a quiet grove shrine.",
	},
	collect_silvermere_marker = {
		id = "collect_silvermere_marker",
		displayName = "Mere Fishing Marker",
		kind = "Landmark",
		areaId = "lanternmere",
		rewardPrimary = 6,
		journalText = "Silvermere Lake sits west of Haven. The live lanternmere IDs still mark this fishing water.",
	},
	collect_ironridge_ledger = {
		id = "collect_ironridge_ledger",
		displayName = "Old Mine Ledger",
		kind = "Landmark",
		areaId = "copperdeep",
		rewardPrimary = 6,
		journalText = "A soaked ledger lists veins deeper than copper.",
	},
	collect_ironridge_overlook = {
		id = "collect_ironridge_overlook",
		displayName = "Upper Ridge Survey Point",
		kind = "Landmark",
		areaId = "copperdeep",
		rewardPrimary = 6,
	},
	collect_ironridge_vein = {
		id = "collect_ironridge_vein",
		displayName = "Deep Veins Crystal Chamber",
		kind = "Landmark",
		areaId = "copperdeep",
		rewardPrimary = 8,
	},
	collect_ruins_causeway = {
		id = "collect_ruins_causeway",
		displayName = "Broken Causeway Inscription",
		kind = "Landmark",
		areaId = "oldwatch",
		rewardPrimary = 6,
		journalText = "The inscription names a lock older than the watch.",
	},
	collect_ruins_library = {
		id = "collect_ruins_library",
		displayName = "Forgotten Library Archive",
		kind = "Landmark",
		areaId = "oldwatch",
		rewardPrimary = 6,
	},
	collect_ruins_temple = {
		id = "collect_ruins_temple",
		displayName = "Sunken Temple Seal",
		kind = "Landmark",
		areaId = "oldwatch",
		rewardPrimary = 6,
	},
	collect_ashen_expedition = {
		id = "collect_ashen_expedition",
		displayName = "Lost Expedition Camp",
		kind = "Landmark",
		areaId = "outpost",
		rewardPrimary = 8,
		journalText = "North of the outpost, ash-stained canvas marks the last expedition.",
	},
	collect_ashen_basin = {
		id = "collect_ashen_basin",
		displayName = "Shattered Basin Monument",
		kind = "Landmark",
		areaId = "dungeon",
		rewardPrimary = 8,
		journalText = "The basin monument warns of a rooted colossus.",
	},
	shortcut_rootbound = {
		id = "shortcut_rootbound",
		displayName = "Rootbound Passage",
		kind = "Shortcut",
		areaId = "softwood",
		rewardPrimary = 5,
		shortcutId = "shortcut_rootbound",
	},
	shortcut_repaired_bridge = {
		id = "shortcut_repaired_bridge",
		displayName = "Repaired Bridge",
		kind = "Shortcut",
		areaId = "copperdeep",
		rewardPrimary = 5,
		shortcutId = "shortcut_repaired_bridge",
	},
	shortcut_ancient_seal = {
		id = "shortcut_ancient_seal",
		displayName = "Ancient Seal Gate",
		kind = "Shortcut",
		areaId = "oldwatch",
		rewardPrimary = 5,
		shortcutId = "shortcut_ancient_seal",
	},
	lore_sanctum_purpose = {
		id = "lore_sanctum_purpose",
		displayName = "Sanctum Purpose",
		kind = "Journal",
		areaId = "dungeon",
		rewardPrimary = 4,
		journalText = "The sanctum once regulated an ancient source. The seal is failing.",
	},
	lore_ancient_seal = {
		id = "lore_ancient_seal",
		displayName = "The Ancient Seal",
		kind = "Journal",
		areaId = "oldwatch",
		rewardPrimary = 4,
		journalText = "Watch seals were pieces of a wider lock, not ornaments.",
	},
	lore_first_settlement = {
		id = "lore_first_settlement",
		displayName = "First Settlement",
		kind = "Journal",
		areaId = "hub",
		rewardPrimary = 4,
		journalText = "The town kept a beacon because the north road used to be a road.",
	},
	lore_lost_expedition = {
		id = "lore_lost_expedition",
		displayName = "Lost Expedition",
		kind = "Journal",
		areaId = "outpost",
		rewardPrimary = 4,
		journalText = "The last party left notes, then silence.",
	},
	lore_ashen_change = {
		id = "lore_ashen_change",
		displayName = "Ashenwilds Transformation",
		kind = "Journal",
		areaId = "outpost",
		rewardPrimary = 4,
		journalText = "The far north burned after the seal cracked.",
	},
	lore_regional_guardian = {
		id = "lore_regional_guardian",
		displayName = "Regional Guardian",
		kind = "Journal",
		areaId = "oldwatch",
		rewardPrimary = 4,
		journalText = "A rooted warden still walks the basin when the lock surges.",
	},
	lore_ruins_dungeon = {
		id = "lore_ruins_dungeon",
		displayName = "Ruins and Sanctum",
		kind = "Journal",
		areaId = "oldwatch",
		rewardPrimary = 4,
		journalText = "The ruins point north. The dungeon is the lock they were built around.",
	},
	lore_old_outpost = {
		id = "lore_old_outpost",
		displayName = "Old Outpost",
		kind = "Journal",
		areaId = "outpost",
		rewardPrimary = 4,
		journalText = "The outpost is a refuge, not a victory.",
	},
	quest_side_hollow_tree = {
		id = "quest_side_hollow_tree",
		displayName = "Hollow Tree Marker",
		kind = "Collectible",
		areaId = "softwood",
		rewardPrimary = 6,
		journalText = "A hollow trunk holds a small cache and a woodcutter's tally.",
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
