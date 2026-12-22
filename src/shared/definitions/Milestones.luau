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
} :: { string }

function Milestones.get(id: string): MilestoneDef?
	return Milestones.ById[id]
end

function Milestones.isValid(id: string): boolean
	return Milestones.ById[id] ~= nil
end

return Milestones
