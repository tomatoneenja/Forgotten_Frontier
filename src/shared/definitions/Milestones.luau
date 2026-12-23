--!strict
--[[
	Data-driven skill milestones. Fired once; unlocks granted by ProgressionService.
]]

export type MilestoneDef = {
	id: string,
	skillId: string?,
	requiredSkillLevel: number?,
	requiredAdventurerLevel: number?,
	displayName: string,
	description: string,
	unlockIds: { string },
}

local Milestones = {}

Milestones.ById = {
	mining_level_3 = {
		id = "mining_level_3",
		skillId = "Mining",
		requiredSkillLevel = 3,
		displayName = "Copper Adept",
		description = "Unlock iron veins and iron pickaxe recipe.",
		unlockIds = { "recipe_iron_pickaxe", "node_iron_vein_01", "recipe_smelt_iron" },
	},
	mining_level_5 = {
		id = "mining_level_5",
		skillId = "Mining",
		requiredSkillLevel = 5,
		displayName = "Prospector's Eye",
		description = "Rare copper vein discovery tracked.",
		unlockIds = { "discovery_rare_copper" },
	},
	woodcutting_level_1 = {
		id = "woodcutting_level_1",
		skillId = "Woodcutting",
		requiredSkillLevel = 1,
		displayName = "First Chop",
		description = "Woodcutting available.",
		unlockIds = { "recipe_copper_axe" },
	},
	woodcutting_level_3 = {
		id = "woodcutting_level_3",
		skillId = "Woodcutting",
		requiredSkillLevel = 3,
		displayName = "Oak Hand",
		description = "Unlock oak trees.",
		unlockIds = { "node_oak_tree_01" },
	},
	fishing_level_1 = {
		id = "fishing_level_1",
		skillId = "Fishing",
		requiredSkillLevel = 1,
		displayName = "First Cast",
		description = "Fishing available.",
		unlockIds = { "recipe_copper_rod" },
	},
	fishing_level_3 = {
		id = "fishing_level_3",
		skillId = "Fishing",
		requiredSkillLevel = 3,
		displayName = "Lake Keen",
		description = "Unlock deeper fishing spots.",
		unlockIds = { "spot_lake_deep_01" },
	},
	smithing_level_2 = {
		id = "smithing_level_2",
		skillId = "Smithing",
		requiredSkillLevel = 2,
		displayName = "Apprentice Smith",
		description = "Unlock copper weapon recipes.",
		unlockIds = {
			"recipe_copper_sword",
			"recipe_copper_greatsword",
			"recipe_copper_bow",
			"recipe_copper_staff",
		},
	},
	smithing_level_4 = {
		id = "smithing_level_4",
		skillId = "Smithing",
		requiredSkillLevel = 4,
		displayName = "Armoursmith",
		description = "Unlock copper armour set.",
		unlockIds = {
			"recipe_copper_helmet",
			"recipe_copper_chest",
			"recipe_copper_legs",
			"recipe_copper_boots",
		},
	},
	combat_level_2 = {
		id = "combat_level_2",
		skillId = "Combat",
		requiredSkillLevel = 2,
		displayName = "Fighter",
		description = "Combat specialization unlock.",
		unlockIds = { "spec_combat_available" },
	},
	adventurer_level_3 = {
		id = "adventurer_level_3",
		requiredAdventurerLevel = 3,
		displayName = "Seasoned Adventurer",
		description = "Access basic skill contracts.",
		unlockIds = { "contracts_tier_1" },
	},
	mining_level_3_extra = {
		id = "mining_level_3_extra",
		skillId = "Mining",
		requiredSkillLevel = 3,
		displayName = "Tin and Lumen",
		description = "Unlock tin, lumen, and coal-adjacent T2 mines. Proposed mapping onto current iron unlock.",
		unlockIds = { "node_tin_vein_01", "node_lumen_cluster_01", "node_stone_deposit_01", "node_coal_seam_01" },
	},
	mining_level_5_t3 = {
		id = "mining_level_5_t3",
		skillId = "Mining",
		requiredSkillLevel = 5,
		displayName = "Ridge Metals",
		description = "Proposed T3 mine access.",
		unlockIds = { "node_silver_vein_01", "node_gold_vein_01", "node_azure_cluster_01" },
	},
	mining_level_8_t4 = {
		id = "mining_level_8_t4",
		skillId = "Mining",
		requiredSkillLevel = 8,
		displayName = "Ember Veins",
		description = "Proposed T4 mine access.",
		unlockIds = { "node_starsteel_vein_01", "node_emberstone_deposit_01", "node_ancient_crystal_01" },
	},
	woodcutting_level_3_extra = {
		id = "woodcutting_level_3_extra",
		skillId = "Woodcutting",
		requiredSkillLevel = 3,
		displayName = "Deepwood Timber",
		description = "Unlock birch and bark. Oak remains on the live level-3 gate.",
		unlockIds = { "node_birch_tree_01", "node_bark_tree_01" },
	},
	woodcutting_level_5_t3 = {
		id = "woodcutting_level_5_t3",
		skillId = "Woodcutting",
		requiredSkillLevel = 5,
		displayName = "Grove Timber",
		description = "Proposed T3 wood access.",
		unlockIds = { "node_elderwood_tree_01", "node_silverwood_tree_01" },
	},
	woodcutting_level_8_t4 = {
		id = "woodcutting_level_8_t4",
		skillId = "Woodcutting",
		requiredSkillLevel = 8,
		displayName = "Cinder Timber",
		description = "Proposed T4 wood access.",
		unlockIds = { "node_heartwood_tree_01", "node_emberwood_tree_01" },
	},
	fishing_level_5_t3 = {
		id = "fishing_level_5_t3",
		skillId = "Fishing",
		requiredSkillLevel = 5,
		displayName = "Ruin Waters",
		description = "Proposed T3 fishing access.",
		unlockIds = { "spot_library_pool" },
	},
	fishing_level_8_t4 = {
		id = "fishing_level_8_t4",
		skillId = "Fishing",
		requiredSkillLevel = 8,
		displayName = "Ashen Waters",
		description = "Proposed T4 fishing access.",
		unlockIds = { "spot_ashen_lake", "spot_starwater_pool" },
	},
	smithing_level_3_frontier = {
		id = "smithing_level_3_frontier",
		skillId = "Smithing",
		requiredSkillLevel = 3,
		displayName = "Frontier Smith",
		description = "Unlock tin refine, iron tools, and Frontier gear recipes.",
		unlockIds = {
			"recipe_refine_tin", "recipe_iron_axe", "recipe_iron_rod", "recipe_dungeon_supply", "recipe_gathering_snack",
			"recipe_frontier_helmet", "recipe_frontier_chest", "recipe_frontier_legs", "recipe_frontier_boots",
			"recipe_frontier_bracelet", "recipe_frontier_ring", "recipe_frontier_sword", "recipe_frontier_greatsword",
			"recipe_frontier_bow", "recipe_frontier_staff",
		},
	},
	smithing_level_5_veteran = {
		id = "smithing_level_5_veteran",
		skillId = "Smithing",
		requiredSkillLevel = 5,
		displayName = "Veteran Smith",
		description = "Unlock steel conversion, veteran gear, and T3 tools. Proposed level.",
		unlockIds = {
			"recipe_refine_steel", "recipe_refine_silver", "recipe_refine_gold", "recipe_refine_azure",
			"recipe_steel_pickaxe", "recipe_steel_axe", "recipe_steel_rod", "recipe_advanced_bait",
			"recipe_veteran_helmet", "recipe_veteran_chest", "recipe_veteran_legs", "recipe_veteran_boots",
			"recipe_veteran_bracelet", "recipe_veteran_ring", "recipe_veteran_sword", "recipe_veteran_greatsword",
			"recipe_veteran_bow", "recipe_veteran_staff",
		},
	},
	smithing_level_8_relic = {
		id = "smithing_level_8_relic",
		skillId = "Smithing",
		requiredSkillLevel = 8,
		displayName = "Relic Smith",
		description = "Unlock T4 refine, masterwork tools, and Relic gear. Proposed level.",
		unlockIds = {
			"recipe_refine_starsteel", "recipe_refine_emberstone", "recipe_refine_ancient",
			"recipe_masterwork_pickaxe", "recipe_masterwork_axe", "recipe_masterwork_rod",
			"recipe_relic_helmet", "recipe_relic_chest", "recipe_relic_legs", "recipe_relic_boots",
			"recipe_relic_bracelet", "recipe_relic_ring", "recipe_relic_sword", "recipe_relic_greatsword",
			"recipe_relic_bow", "recipe_relic_staff",
		},
	},
} :: { [string]: MilestoneDef }

Milestones.Ids = {
	"mining_level_3",
	"mining_level_5",
	"woodcutting_level_1",
	"woodcutting_level_3",
	"fishing_level_1",
	"fishing_level_3",
	"smithing_level_2",
	"smithing_level_4",
	"combat_level_2",
	"adventurer_level_3",
	"mining_level_3_extra",
	"mining_level_5_t3",
	"mining_level_8_t4",
	"woodcutting_level_3_extra",
	"woodcutting_level_5_t3",
	"woodcutting_level_8_t4",
	"fishing_level_5_t3",
	"fishing_level_8_t4",
	"smithing_level_3_frontier",
	"smithing_level_5_veteran",
	"smithing_level_8_relic",
} :: { string }

function Milestones.get(id: string): MilestoneDef?
	return Milestones.ById[id]
end

function Milestones.isValid(id: string): boolean
	return Milestones.ById[id] ~= nil
end

return Milestones
