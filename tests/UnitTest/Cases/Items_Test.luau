--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Items = require(ReplicatedStorage.Shared.definitions.Items)
	local Recipes = require(ReplicatedStorage.Shared.definitions.Recipes)
	local Nodes = require(ReplicatedStorage.Shared.definitions.Nodes)
	local ProgressionCurves = require(ReplicatedStorage.Shared.definitions.ProgressionCurves)
	local expect = t.expect

	t.test("prototype item ids exist", function()
		expect.truthy(Items.isValid("tool_copper_pickaxe"))
		expect.truthy(Items.isValid("ore_copper"))
		expect.truthy(Items.isValid("ingot_copper"))
		expect.truthy(Items.isValid("equip_copper_bracelet"))
		expect.falsy(Items.isValid("not_a_real_item"))
	end)

	t.test("malformed item id rejected", function()
		expect.falsy(Items.isValid(""))
		expect.falsy(Items.isValid("ORE_COPPER"))
	end)

	t.test("stack limits are positive", function()
		local ore = Items.get("ore_copper")
		expect.truthy(ore ~= nil and ore.stackLimit >= 1)
		local pick = Items.get("tool_copper_pickaxe")
		expect.equal(pick.stackLimit, 1)
	end)

	t.test("recipes reference valid items", function()
		for _, id in ipairs(Recipes.Ids) do
			local recipe = Recipes.get(id)
			expect.truthy(recipe ~= nil)
			expect.truthy(Items.isValid(recipe.outputDefinitionId))
			for _, ing in ipairs(recipe.ingredients) do
				expect.truthy(Items.isValid(ing.definitionId))
				expect.truthy(ing.quantity >= 1)
			end
		end
	end)

	t.test("copper node drop table valid", function()
		local node = Nodes.get("node_copper_vein_01")
		expect.truthy(node ~= nil)
		expect.equal(node.skillId, "Mining")
		for _, drop in ipairs(node.dropTable) do
			expect.truthy(Items.isValid(drop.definitionId))
			expect.truthy(drop.minQuantity >= 1)
			expect.truthy(drop.maxQuantity >= drop.minQuantity)
		end
	end)

	t.test("xp curve and adventurer ratio", function()
		expect.equal(ProgressionCurves.xpToNext(1), 100)
		expect.equal(ProgressionCurves.xpToNext(2), 200)
		expect.equal(ProgressionCurves.adventurerXPFromSkillXP(15), 3)
		expect.equal(ProgressionCurves.clampXP(-5), 0)
		expect.equal(ProgressionCurves.clampLevel(0), 1)
	end)

	t.test("invalid recipe id", function()
		expect.falsy(Recipes.isValid("recipe_does_not_exist"))
	end)
end
