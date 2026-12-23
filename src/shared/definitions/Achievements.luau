--!strict
--[[
	Server-verifiable achievement catalogue. Titles are cosmetic.
]]

export type AchievementDef = {
	id: string,
	displayName: string,
	description: string,
	titleId: string?,
	kind: string,
	targetId: string?,
	count: number?,
}

local Achievements = {}

Achievements.ById = {
	ach_first_steps = { id = "ach_first_steps", displayName = "First Steps", description = "Leave the hub on any skill road.", kind = "discover_any_region", titleId = "title_wayfarer" },
	ach_into_mountains = { id = "ach_into_mountains", displayName = "Into the Mountains", description = "Reach Copperdeep.", kind = "discover", targetId = "landmark_copper_shaft" },
	ach_echoes_past = { id = "ach_echoes_past", displayName = "Echoes of the Past", description = "Reach Oldwatch.", kind = "discover", targetId = "landmark_oldwatch_tower" },
	ach_beyond_frontier = { id = "ach_beyond_frontier", displayName = "Beyond the Frontier", description = "Reach the northern outpost.", kind = "discover", targetId = "landmark_outpost" },
	ach_cartographer = { id = "ach_cartographer", displayName = "Cartographer", description = "Discover twelve landmarks.", kind = "landmark_count", count = 12, titleId = "title_cartographer" },
	ach_hidden_places = { id = "ach_hidden_places", displayName = "Hidden Places", description = "Find five secret discoveries.", kind = "secret_count", count = 5 },
	ach_novice_miner = { id = "ach_novice_miner", displayName = "Novice Miner", description = "Reach Mining 3.", kind = "skill", targetId = "Mining", count = 3 },
	ach_master_mineralist = { id = "ach_master_mineralist", displayName = "Master Mineralist", description = "Reach Mining 8.", kind = "skill", targetId = "Mining", count = 8, titleId = "title_master_miner" },
	ach_forester = { id = "ach_forester", displayName = "Forester", description = "Reach Woodcutting 3.", kind = "skill", targetId = "Woodcutting", count = 3 },
	ach_master_forester = { id = "ach_master_forester", displayName = "Master Forester", description = "Reach Woodcutting 8.", kind = "skill", targetId = "Woodcutting", count = 8, titleId = "title_master_forester" },
	ach_first_catch = { id = "ach_first_catch", displayName = "First Catch", description = "Catch any fish.", kind = "fish_any" },
	ach_master_angler = { id = "ach_master_angler", displayName = "Master Angler", description = "Collect twelve fish species.", kind = "fish_count", count = 12, titleId = "title_master_angler" },
	ach_skilled_smith = { id = "ach_skilled_smith", displayName = "Skilled Smith", description = "Reach Smithing 4.", kind = "skill", targetId = "Smithing", count = 4 },
	ach_master_smith = { id = "ach_master_smith", displayName = "Master Smith", description = "Reach Smithing 8.", kind = "skill", targetId = "Smithing", count = 8, titleId = "title_master_smith" },
	ach_first_victory = { id = "ach_first_victory", displayName = "First Victory", description = "Defeat any enemy.", kind = "bestiary_count", count = 1 },
	ach_frontier_defender = { id = "ach_frontier_defender", displayName = "Frontier Defender", description = "Reach Combat 3.", kind = "skill", targetId = "Combat", count = 3 },
	ach_guardians_challenge = { id = "ach_guardians_challenge", displayName = "Guardian's Challenge", description = "Defeat a regional elite.", kind = "elite_kill" },
	ach_colossus_challenger = { id = "ach_colossus_challenger", displayName = "Colossus Challenger", description = "Contribute to the regional boss event.", kind = "event", targetId = "event_lock_surge" },
	ach_bestiary_beginner = { id = "ach_bestiary_beginner", displayName = "Bestiary Beginner", description = "Record seven enemy types.", kind = "bestiary_count", count = 7 },
	ach_bestiary_keeper = { id = "ach_bestiary_keeper", displayName = "Bestiary Keeper", description = "Record every MVP enemy type.", kind = "bestiary_all", titleId = "title_bestiary_keeper" },
	ach_into_sanctum = { id = "ach_into_sanctum", displayName = "Into the Sanctum", description = "Enter the dungeon interior.", kind = "discover", targetId = "dungeon_oldwatch_entrance" },
	ach_forge_restored = { id = "ach_forge_restored", displayName = "Forge Restored", description = "Clear the dungeon forge encounter.", kind = "dungeon_clear" },
	ach_seal_guardian = { id = "ach_seal_guardian", displayName = "Seal Guardian", description = "Defeat the dungeon boss.", kind = "dungeon_clear", titleId = "title_seal_guardian" },
	ach_first_expedition = { id = "ach_first_expedition", displayName = "First Expedition", description = "Complete a dungeon run.", kind = "dungeon_clear" },
	ach_relic_seeker = { id = "ach_relic_seeker", displayName = "Relic Seeker", description = "Obtain a relic fragment.", kind = "item", targetId = "mat_relic_fragment" },
	ach_repeat_explorer = { id = "ach_repeat_explorer", displayName = "Repeat Explorer", description = "Complete the dungeon twice.", kind = "dungeon_repeats", count = 2 },
	ach_first_refinement = { id = "ach_first_refinement", displayName = "First Refinement", description = "Smelt a copper ingot.", kind = "item", targetId = "ingot_copper" },
	ach_first_craft = { id = "ach_first_craft", displayName = "First Craft", description = "Craft a copper bracelet.", kind = "item", targetId = "equip_copper_bracelet" },
	ach_frontier_merchant = { id = "ach_frontier_merchant", displayName = "Frontier Merchant", description = "Buy from a merchant.", kind = "flag", targetId = "merchant_bought" },
	ach_helpful_adventurer = { id = "ach_helpful_adventurer", displayName = "Helpful Adventurer", description = "Complete a side quest.", kind = "side_quest" },
	ach_party_explorers = { id = "ach_party_explorers", displayName = "Party of Explorers", description = "Join or create a party.", kind = "flag", targetId = "party_joined" },
} :: { [string]: AchievementDef }

Achievements.Ids = {} :: { string }
for id in pairs(Achievements.ById) do
	table.insert(Achievements.Ids, id)
end
table.sort(Achievements.Ids)

Achievements.FishIds = {
	"fish_minnow",
	"fish_trout",
	"fish_golden",
	"fish_common_carp",
	"fish_silverfin",
	"fish_golden_perch",
	"fish_bluegill",
	"fish_moonfish",
	"fish_crystal_koi",
	"fish_deepwater_eel",
	"fish_emberfin",
	"fish_ancient_sturgeon",
	"fish_starwater",
} :: { string }

Achievements.LandmarkIds = {
	"collect_haven_old_tree",
	"collect_greenveil_camp",
	"collect_greenveil_shrine",
	"collect_silvermere_marker",
	"collect_ironridge_ledger",
	"collect_ironridge_overlook",
	"collect_ironridge_vein",
	"collect_ruins_causeway",
	"collect_ruins_library",
	"collect_ruins_temple",
	"collect_ashen_expedition",
	"collect_ashen_basin",
} :: { string }

function Achievements.get(id: string): AchievementDef?
	return Achievements.ById[id]
end

function Achievements.isValid(id: string): boolean
	return Achievements.ById[id] ~= nil
end

return Achievements
