--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Shared = ReplicatedStorage:WaitForChild("Shared")
	local definitions = Shared:WaitForChild("definitions")
	local expect = t.expect

	t.test("WeaponCategories has four locked categories", function()
		local WeaponCategories = require(definitions.WeaponCategories)
		expect.equal(WeaponCategories.isValid("Melee"), true)
		expect.equal(WeaponCategories.isValid("Heavy"), true)
		expect.equal(WeaponCategories.isValid("Ranged"), true)
		expect.equal(WeaponCategories.isValid("Mage"), true)
		expect.equal(#WeaponCategories.IDS, 4)
	end)

	t.test("Rarity includes Mythic", function()
		local Rarity = require(definitions.Rarity)
		expect.equal(Rarity.isValid("Mythic"), true)
		expect.equal(Rarity.Order.Mythic, 6)
	end)

	t.test("EquipmentSlots includes Boots", function()
		local EquipmentSlots = require(definitions.EquipmentSlots)
		expect.equal(EquipmentSlots.isValid("Boots"), true)
	end)

	t.test("Specializations are two per skill", function()
		local Specializations = require(definitions.Specializations)
		local Skills = require(definitions.Skills)
		for _, skillId in ipairs(Skills.IDS) do
			local paths = Specializations.forSkill(skillId)
			expect.equal(#paths, 2)
			expect.truthy(paths[1].modifiers ~= nil)
			expect.truthy(paths[2].modifiers ~= nil)
		end
	end)

	t.test("Sets compute copper 2pc bonus", function()
		local Sets = require(definitions.Sets)
		local bonuses = Sets.computeBonuses({
			"armour_copper_helmet",
			"armour_copper_chest",
		})
		expect.truthy((bonuses.defense or 0) >= 2)
	end)

	t.test("Enemies and loot tables resolve", function()
		local Enemies = require(definitions.Enemies)
		local LootTables = require(definitions.LootTables)
		local slime = Enemies.get("enemy_slime_basic")
		expect.truthy(slime ~= nil)
		expect.equal(LootTables.isValid(slime.lootTableId), true)
	end)

	t.test("Fishing spots and contracts exist", function()
		local FishingSpots = require(definitions.FishingSpots)
		local Contracts = require(definitions.Contracts)
		expect.equal(FishingSpots.isValid("spot_pond_01"), true)
		expect.equal(Contracts.isValid("contract_mine_copper_10"), true)
	end)

	t.test("Items catalogue includes weapons and boots armour", function()
		local Items = require(definitions.Items)
		expect.equal(Items.isValid("weapon_copper_sword"), true)
		expect.equal(Items.isValid("armour_copper_boots"), true)
		expect.equal(Items.isValid("tool_copper_axe"), true)
		expect.equal(Items.isValid("tool_copper_rod"), true)
	end)

	t.test("Nodes include mining and woodcutting", function()
		local Nodes = require(definitions.Nodes)
		expect.equal(Nodes.isValid("node_iron_vein_01"), true)
		expect.equal(Nodes.isValid("node_softwood_tree_01"), true)
		local def = Nodes.get("node_copper_vein_01")
		expect.truthy(Nodes.getSkillXP(def) > 0)
	end)
end
