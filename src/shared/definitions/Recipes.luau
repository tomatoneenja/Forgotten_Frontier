--!strict
--[[
	Smithing / refining recipes. Batch craft supported. Quality minigame out of Phase 2.
]]

export type Ingredient = {
	definitionId: string,
	quantity: number,
}

export type RecipeDefinition = {
	id: string,
	displayName: string,
	stationType: string,
	skillId: string,
	requiredSkillLevel: number,
	ingredients: { Ingredient },
	outputDefinitionId: string,
	outputQuantity: number,
	durationSeconds: number,
	requiresUnlock: boolean?,
	isRefining: boolean?,
}

local Recipes = {}

Recipes.ById = {
	recipe_smelt_copper = {
		id = "recipe_smelt_copper",
		displayName = "Smelt Copper Ingot",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 1,
		ingredients = { { definitionId = "ore_copper", quantity = 3 } },
		outputDefinitionId = "ingot_copper",
		outputQuantity = 1,
		durationSeconds = 1.5,
		requiresUnlock = false,
		isRefining = true,
	},
	recipe_copper_bracelet = {
		id = "recipe_copper_bracelet",
		displayName = "Forge Copper Bracelet",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 1,
		ingredients = { { definitionId = "ingot_copper", quantity = 2 } },
		outputDefinitionId = "equip_copper_bracelet",
		outputQuantity = 1,
		durationSeconds = 2,
		requiresUnlock = false,
		isRefining = false,
	},
	recipe_smelt_iron = {
		id = "recipe_smelt_iron",
		displayName = "Smelt Iron Ingot",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 3,
		ingredients = { { definitionId = "ore_iron", quantity = 3 } },
		outputDefinitionId = "ingot_iron",
		outputQuantity = 1,
		durationSeconds = 2,
		requiresUnlock = true,
		isRefining = true,
	},
	recipe_iron_pickaxe = {
		id = "recipe_iron_pickaxe",
		displayName = "Forge Iron Pickaxe",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 3,
		ingredients = { { definitionId = "ingot_iron", quantity = 4 }, { definitionId = "log_softwood", quantity = 2 } },
		outputDefinitionId = "tool_iron_pickaxe",
		outputQuantity = 1,
		durationSeconds = 3,
		requiresUnlock = true,
	},
	recipe_copper_axe = {
		id = "recipe_copper_axe",
		displayName = "Forge Copper Axe",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 1,
		ingredients = { { definitionId = "ingot_copper", quantity = 3 }, { definitionId = "log_softwood", quantity = 1 } },
		outputDefinitionId = "tool_copper_axe",
		outputQuantity = 1,
		durationSeconds = 2,
		requiresUnlock = true,
	},
	recipe_copper_rod = {
		id = "recipe_copper_rod",
		displayName = "Forge Copper Rod",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 1,
		ingredients = { { definitionId = "ingot_copper", quantity = 2 }, { definitionId = "log_softwood", quantity = 2 } },
		outputDefinitionId = "tool_copper_rod",
		outputQuantity = 1,
		durationSeconds = 2,
		requiresUnlock = true,
	},
	recipe_copper_sword = {
		id = "recipe_copper_sword",
		displayName = "Forge Copper Sword",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 2,
		ingredients = { { definitionId = "ingot_copper", quantity = 4 } },
		outputDefinitionId = "weapon_copper_sword",
		outputQuantity = 1,
		durationSeconds = 2.5,
		requiresUnlock = true,
	},
	recipe_copper_greatsword = {
		id = "recipe_copper_greatsword",
		displayName = "Forge Copper Greatsword",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 2,
		ingredients = { { definitionId = "ingot_copper", quantity = 6 } },
		outputDefinitionId = "weapon_copper_greatsword",
		outputQuantity = 1,
		durationSeconds = 3,
		requiresUnlock = true,
	},
	recipe_copper_bow = {
		id = "recipe_copper_bow",
		displayName = "Forge Copper Bow",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 2,
		ingredients = { { definitionId = "ingot_copper", quantity = 2 }, { definitionId = "log_softwood", quantity = 3 } },
		outputDefinitionId = "weapon_copper_bow",
		outputQuantity = 1,
		durationSeconds = 2.5,
		requiresUnlock = true,
	},
	recipe_copper_staff = {
		id = "recipe_copper_staff",
		displayName = "Forge Copper Staff",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 2,
		ingredients = { { definitionId = "ingot_copper", quantity = 3 }, { definitionId = "log_softwood", quantity = 2 } },
		outputDefinitionId = "weapon_copper_staff",
		outputQuantity = 1,
		durationSeconds = 2.5,
		requiresUnlock = true,
	},
	recipe_copper_helmet = {
		id = "recipe_copper_helmet",
		displayName = "Forge Copper Helmet",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 4,
		ingredients = { { definitionId = "ingot_copper", quantity = 3 } },
		outputDefinitionId = "armour_copper_helmet",
		outputQuantity = 1,
		durationSeconds = 2.5,
		requiresUnlock = true,
	},
	recipe_copper_chest = {
		id = "recipe_copper_chest",
		displayName = "Forge Copper Chestplate",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 4,
		ingredients = { { definitionId = "ingot_copper", quantity = 6 } },
		outputDefinitionId = "armour_copper_chest",
		outputQuantity = 1,
		durationSeconds = 3,
		requiresUnlock = true,
	},
	recipe_copper_legs = {
		id = "recipe_copper_legs",
		displayName = "Forge Copper Leggings",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 4,
		ingredients = { { definitionId = "ingot_copper", quantity = 5 } },
		outputDefinitionId = "armour_copper_legs",
		outputQuantity = 1,
		durationSeconds = 3,
		requiresUnlock = true,
	},
	recipe_copper_boots = {
		id = "recipe_copper_boots",
		displayName = "Forge Copper Boots",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 4,
		ingredients = { { definitionId = "ingot_copper", quantity = 3 } },
		outputDefinitionId = "armour_copper_boots",
		outputQuantity = 1,
		durationSeconds = 2.5,
		requiresUnlock = true,
	},
	recipe_copper_ring = {
		id = "recipe_copper_ring",
		displayName = "Forge Copper Ring",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = 1,
		ingredients = { { definitionId = "ingot_copper", quantity = 1 } },
		outputDefinitionId = "equip_copper_ring",
		outputQuantity = 1,
		durationSeconds = 1.5,
		requiresUnlock = false,
	},
} :: { [string]: RecipeDefinition }

Recipes.Ids = {
	"recipe_smelt_copper",
	"recipe_copper_bracelet",
	"recipe_copper_ring",
	"recipe_smelt_iron",
	"recipe_iron_pickaxe",
	"recipe_copper_axe",
	"recipe_copper_rod",
	"recipe_copper_sword",
	"recipe_copper_greatsword",
	"recipe_copper_bow",
	"recipe_copper_staff",
	"recipe_copper_helmet",
	"recipe_copper_chest",
	"recipe_copper_legs",
	"recipe_copper_boots",
} :: { string }

function Recipes.get(recipeId: string): RecipeDefinition?
	return Recipes.ById[recipeId]
end

function Recipes.isValid(recipeId: string): boolean
	return Recipes.ById[recipeId] ~= nil
end

function Recipes.forStation(stationType: string): { RecipeDefinition }
	local list = {}
	for _, id in ipairs(Recipes.Ids) do
		local recipe = Recipes.ById[id]
		if recipe and recipe.stationType == stationType then
			table.insert(list, recipe)
		end
	end
	return list
end

return Recipes
