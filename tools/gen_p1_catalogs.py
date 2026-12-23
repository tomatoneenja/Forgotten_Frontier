#!/usr/bin/env python3
"""Generate Prompt 1 catalogue Luau files. Live IDs are preserved."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEF = ROOT / "src" / "shared" / "definitions"

ITEMS_HEADER = r'''--!strict
--[[
	Item definitions for the MVP catalogue.
	Live IDs from Phase 2 stay canonical. Bible aliases are not duplicated.
]]

local Rarity = require(script.Parent.Rarity)
local EquipmentSlots = require(script.Parent.EquipmentSlots)
local WeaponCategories = require(script.Parent.WeaponCategories)
local DamageTypes = require(script.Parent.DamageTypes)

export type ItemDefinition = {
	id: string,
	category: string,
	displayName: string,
	description: string,
	iconKey: string,
	rarity: string,
	stackLimit: number,
	tradable: boolean,
	sellable: boolean,
	dismantleEligible: boolean,
	equipSlot: string?,
	stats: { [string]: number }?,
	toolType: string?,
	minSkillLevel: number?,
	weaponCategory: string?,
	damageType: string?,
	attackRange: number?,
	attackAngleDeg: number?,
	attackCooldown: number?,
	baseDamage: number?,
	setId: string?,
	appearanceId: string?,
	transmogEligible: boolean?,
	isUnique: boolean?,
	bindOnPickup: boolean?,
	sellValue: number?,
	bracket: string?,
	useEffect: string?,
	requirements: { adventurerLevel: number?, skillId: string?, skillLevel: number?, masteryCategory: string?, masteryLevel: number? }?,
}

local function tool(def: ItemDefinition): ItemDefinition
	return def
end

local function mat(id: string, name: string, desc: string, rarity: string, sell: number, stack: number?): ItemDefinition
	return {
		id = id,
		category = "Material",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = rarity,
		stackLimit = stack or 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = sell,
	}
end

local function boundMat(id: string, name: string, desc: string, rarity: string): ItemDefinition
	return {
		id = id,
		category = "Material",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = rarity,
		stackLimit = 20,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		bindOnPickup = true,
		sellValue = 0,
	}
end

local function fish(id: string, name: string, desc: string, rarity: string, sell: number): ItemDefinition
	return {
		id = id,
		category = "Material",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = rarity,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = sell,
	}
end

local function cons(id: string, name: string, desc: string, stats: { [string]: number }?, useEffect: string, sell: number): ItemDefinition
	return {
		id = id,
		category = "Consumable",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = Rarity.Common,
		stackLimit = 20,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		stats = stats,
		useEffect = useEffect,
		sellValue = sell,
	}
end

local function gatherTool(id: string, name: string, desc: string, toolType: string, minLevel: number, powerKey: string, power: number, rarity: string, sell: number): ItemDefinition
	local stats = {}
	stats[powerKey] = power
	return {
		id = id,
		category = "Tool",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = rarity,
		stackLimit = 1,
		tradable = false,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Tool,
		stats = stats,
		toolType = toolType,
		minSkillLevel = minLevel,
		appearanceId = "app_" .. id,
		sellValue = sell,
	}
end

local function weapon(id: string, name: string, desc: string, family: string, damageType: string, attack: number, range: number, angle: number, cooldown: number, rarity: string, sell: number, reqLevel: number, bracket: string): ItemDefinition
	return {
		id = id,
		category = "Weapon",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = rarity,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Weapon1,
		stats = { attack = attack },
		weaponCategory = family,
		damageType = damageType,
		attackRange = range,
		attackAngleDeg = angle,
		attackCooldown = cooldown,
		baseDamage = attack,
		appearanceId = "app_" .. id,
		transmogEligible = true,
		sellValue = sell,
		bracket = bracket,
		requirements = { adventurerLevel = 1, masteryCategory = family, masteryLevel = 1, skillId = "Combat", skillLevel = reqLevel },
	}
end

local function armour(id: string, name: string, desc: string, slot: string, defense: number, extra: { [string]: number }?, rarity: string, sell: number, setId: string, bracket: string): ItemDefinition
	local stats = extra or {}
	stats.defense = defense
	return {
		id = id,
		category = if slot == EquipmentSlots.Accessory1 or slot == EquipmentSlots.Accessory2 then "Equipment" else "Armour",
		displayName = name,
		description = desc,
		iconKey = "icon_" .. id,
		rarity = rarity,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = slot,
		stats = stats,
		setId = setId,
		appearanceId = "app_" .. id,
		transmogEligible = true,
		sellValue = sell,
		bracket = bracket,
	}
end

local Items = {}

Items.ById = {
'''

# Existing live items kept verbatim-equivalent
LIVE_ITEMS = r'''
	tool_copper_pickaxe = tool({
		id = "tool_copper_pickaxe",
		category = "Tool",
		displayName = "Copper Pickaxe",
		description = "A sturdy starter pickaxe for soft copper veins.",
		iconKey = "icon_tool_copper_pickaxe",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		equipSlot = EquipmentSlots.Tool,
		stats = { miningPower = 1 },
		toolType = "Pickaxe",
		minSkillLevel = 1,
		appearanceId = "app_tool_copper_pickaxe",
		transmogEligible = false,
		sellValue = 5,
	}),
	tool_iron_pickaxe = {
		id = "tool_iron_pickaxe",
		category = "Tool",
		displayName = "Iron Pickaxe",
		description = "Stronger pickaxe for iron veins.",
		iconKey = "icon_tool_iron_pickaxe",
		rarity = Rarity.Uncommon,
		stackLimit = 1,
		tradable = false,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Tool,
		stats = { miningPower = 2 },
		toolType = "Pickaxe",
		minSkillLevel = 3,
		appearanceId = "app_tool_iron_pickaxe",
		sellValue = 40,
	},
	tool_copper_axe = {
		id = "tool_copper_axe",
		category = "Tool",
		displayName = "Copper Axe",
		description = "Starter axe for softwood trees.",
		iconKey = "icon_tool_copper_axe",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		equipSlot = EquipmentSlots.Tool,
		stats = { woodcuttingPower = 1 },
		toolType = "Axe",
		minSkillLevel = 1,
		appearanceId = "app_tool_copper_axe",
		sellValue = 5,
	},
	tool_copper_rod = {
		id = "tool_copper_rod",
		category = "Tool",
		displayName = "Copper Fishing Rod",
		description = "A basic rod for nearby fishing spots.",
		iconKey = "icon_tool_copper_rod",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		equipSlot = EquipmentSlots.Tool,
		stats = { fishingPower = 1 },
		toolType = "Rod",
		minSkillLevel = 1,
		appearanceId = "app_tool_copper_rod",
		sellValue = 5,
	},
	tool_smithing_hammer = {
		id = "tool_smithing_hammer",
		category = "Tool",
		displayName = "Smithing Hammer",
		description = "PLACEHOLDER visual for forge work.",
		iconKey = "icon_tool_smithing_hammer",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		equipSlot = nil,
		stats = nil,
		toolType = "Hammer",
		minSkillLevel = 1,
		appearanceId = "app_tool_smithing_hammer",
		sellValue = 1,
	},
	ore_copper = {
		id = "ore_copper",
		category = "Material",
		displayName = "Copper Ore",
		description = "Raw copper ore ready for the forge.",
		iconKey = "icon_ore_copper",
		rarity = Rarity.Common,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 2,
	},
	ore_iron = {
		id = "ore_iron",
		category = "Material",
		displayName = "Iron Ore",
		description = "Harder ore for iron tools and gear.",
		iconKey = "icon_ore_iron",
		rarity = Rarity.Uncommon,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 5,
	},
	ingot_copper = {
		id = "ingot_copper",
		category = "Material",
		displayName = "Copper Ingot",
		description = "Refined copper ready for smithing.",
		iconKey = "icon_ingot_copper",
		rarity = Rarity.Common,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 8,
	},
	ingot_iron = {
		id = "ingot_iron",
		category = "Material",
		displayName = "Iron Ingot",
		description = "Refined iron for stronger crafts.",
		iconKey = "icon_ingot_iron",
		rarity = Rarity.Uncommon,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 15,
	},
	log_softwood = {
		id = "log_softwood",
		category = "Material",
		displayName = "Softwood Log",
		description = "Common wood from softwood trees.",
		iconKey = "icon_log_softwood",
		rarity = Rarity.Common,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 2,
	},
	log_oak = {
		id = "log_oak",
		category = "Material",
		displayName = "Oak Log",
		description = "Sturdier oak timber.",
		iconKey = "icon_log_oak",
		rarity = Rarity.Uncommon,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 5,
	},
	fish_minnow = {
		id = "fish_minnow",
		category = "Material",
		displayName = "Minnow",
		description = "A common small fish.",
		iconKey = "icon_fish_minnow",
		rarity = Rarity.Common,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 3,
	},
	fish_trout = {
		id = "fish_trout",
		category = "Material",
		displayName = "Trout",
		description = "A solid lake catch.",
		iconKey = "icon_fish_trout",
		rarity = Rarity.Uncommon,
		stackLimit = 99,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 8,
	},
	fish_golden = {
		id = "fish_golden",
		category = "Collectible",
		displayName = "Golden Fish",
		description = "Rare shimmering catch. Collection tracked.",
		iconKey = "icon_fish_golden",
		rarity = Rarity.Rare,
		stackLimit = 10,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		sellValue = 50,
	},
	equip_copper_bracelet = {
		id = "equip_copper_bracelet",
		category = "Equipment",
		displayName = "Copper Bracelet",
		description = "A simple bracelet that slightly aids mining.",
		iconKey = "icon_equip_copper_bracelet",
		rarity = Rarity.Uncommon,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Accessory1,
		stats = { miningPower = 1, defense = 1 },
		minSkillLevel = 1,
		setId = "set_copper",
		appearanceId = "app_equip_copper_bracelet",
		transmogEligible = true,
		sellValue = 25,
		bracket = "Adventurer",
	},
	equip_copper_ring = {
		id = "equip_copper_ring",
		category = "Equipment",
		displayName = "Copper Ring",
		description = "A modest ring with a touch of vitality.",
		iconKey = "icon_equip_copper_ring",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Accessory2,
		stats = { maxHealth = 5 },
		setId = "set_copper",
		appearanceId = "app_equip_copper_ring",
		transmogEligible = true,
		sellValue = 20,
		bracket = "Adventurer",
	},
	weapon_copper_sword = {
		id = "weapon_copper_sword",
		category = "Weapon",
		displayName = "Copper Sword",
		description = "Starter Melee weapon.",
		iconKey = "icon_weapon_copper_sword",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Weapon1,
		stats = { attack = 8 },
		weaponCategory = WeaponCategories.Melee,
		damageType = DamageTypes.Physical,
		attackRange = 8,
		attackAngleDeg = 90,
		attackCooldown = 0.55,
		baseDamage = 8,
		appearanceId = "app_weapon_copper_sword",
		transmogEligible = true,
		sellValue = 30,
		bracket = "Adventurer",
		requirements = { adventurerLevel = 1, masteryCategory = "Melee", masteryLevel = 1 },
	},
	weapon_copper_greatsword = {
		id = "weapon_copper_greatsword",
		category = "Weapon",
		displayName = "Copper Greatsword",
		description = "Starter Heavy weapon.",
		iconKey = "icon_weapon_copper_greatsword",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Weapon1,
		stats = { attack = 12 },
		weaponCategory = WeaponCategories.Heavy,
		damageType = DamageTypes.Physical,
		attackRange = 10,
		attackAngleDeg = 110,
		attackCooldown = 0.9,
		baseDamage = 14,
		appearanceId = "app_weapon_copper_greatsword",
		transmogEligible = true,
		sellValue = 35,
		bracket = "Adventurer",
		requirements = { adventurerLevel = 1, masteryCategory = "Heavy", masteryLevel = 1 },
	},
	weapon_copper_bow = {
		id = "weapon_copper_bow",
		category = "Weapon",
		displayName = "Copper Bow",
		description = "Starter Ranged weapon.",
		iconKey = "icon_weapon_copper_bow",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Weapon1,
		stats = { attack = 7 },
		weaponCategory = WeaponCategories.Ranged,
		damageType = DamageTypes.Physical,
		attackRange = 40,
		attackAngleDeg = 18,
		attackCooldown = 0.7,
		baseDamage = 7,
		appearanceId = "app_weapon_copper_bow",
		transmogEligible = true,
		sellValue = 30,
		bracket = "Adventurer",
		requirements = { adventurerLevel = 1, masteryCategory = "Ranged", masteryLevel = 1 },
	},
	weapon_copper_staff = {
		id = "weapon_copper_staff",
		category = "Weapon",
		displayName = "Copper Staff",
		description = "Starter Mage weapon.",
		iconKey = "icon_weapon_copper_staff",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Weapon1,
		stats = { attack = 9 },
		weaponCategory = WeaponCategories.Mage,
		damageType = DamageTypes.Magic,
		attackRange = 32,
		attackAngleDeg = 22,
		attackCooldown = 0.75,
		baseDamage = 9,
		appearanceId = "app_weapon_copper_staff",
		transmogEligible = true,
		sellValue = 30,
		bracket = "Adventurer",
		requirements = { adventurerLevel = 1, masteryCategory = "Mage", masteryLevel = 1 },
	},
	armour_copper_helmet = {
		id = "armour_copper_helmet",
		category = "Armour",
		displayName = "Copper Helmet",
		description = "Light copper head protection.",
		iconKey = "icon_armour_copper_helmet",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Helmet,
		stats = { defense = 2 },
		setId = "set_copper",
		appearanceId = "app_armour_copper_helmet",
		transmogEligible = true,
		sellValue = 20,
		bracket = "Adventurer",
	},
	armour_copper_chest = {
		id = "armour_copper_chest",
		category = "Armour",
		displayName = "Copper Chestplate",
		description = "Light copper chest armour.",
		iconKey = "icon_armour_copper_chest",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Chest,
		stats = { defense = 4 },
		setId = "set_copper",
		appearanceId = "app_armour_copper_chest",
		transmogEligible = true,
		sellValue = 35,
		bracket = "Adventurer",
	},
	armour_copper_legs = {
		id = "armour_copper_legs",
		category = "Armour",
		displayName = "Copper Leggings",
		description = "Light copper leg armour.",
		iconKey = "icon_armour_copper_legs",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Legs,
		stats = { defense = 3 },
		setId = "set_copper",
		appearanceId = "app_armour_copper_legs",
		transmogEligible = true,
		sellValue = 28,
		bracket = "Adventurer",
	},
	armour_copper_boots = {
		id = "armour_copper_boots",
		category = "Armour",
		displayName = "Copper Boots",
		description = "Light copper boots.",
		iconKey = "icon_armour_copper_boots",
		rarity = Rarity.Common,
		stackLimit = 1,
		tradable = true,
		sellable = true,
		dismantleEligible = true,
		equipSlot = EquipmentSlots.Boots,
		stats = { defense = 2 },
		setId = "set_copper",
		appearanceId = "app_armour_copper_boots",
		transmogEligible = true,
		sellValue = 18,
		bracket = "Adventurer",
	},
	unique_frontier_charm = {
		id = "unique_frontier_charm",
		category = "Equipment",
		displayName = "Frontier Charm",
		description = "Named unique starter keep-sake. PLACEHOLDER mesh.",
		iconKey = "icon_unique_frontier_charm",
		rarity = Rarity.Legendary,
		stackLimit = 1,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		equipSlot = EquipmentSlots.Accessory1,
		stats = { defense = 2, maxHealth = 10, attack = 2 },
		appearanceId = "app_unique_frontier_charm",
		transmogEligible = true,
		isUnique = true,
		bindOnPickup = true,
		sellValue = 0,
	},
	quest_watch_seal = {
		id = "quest_watch_seal",
		category = "Quest",
		displayName = "Watch Seal [PH]",
		description = "A cracked Oldwatch ward seal. Quest item. PLACEHOLDER icon.",
		iconKey = "icon_quest_watch_seal",
		rarity = Rarity.Uncommon,
		stackLimit = 5,
		tradable = false,
		sellable = false,
		dismantleEligible = false,
		bindOnPickup = true,
		sellValue = 0,
	},
	consumable_healing_salve = {
		id = "consumable_healing_salve",
		category = "Consumable",
		displayName = "Healing Salve",
		description = "Restores a small amount of health. Alias of the small healing tonic.",
		iconKey = "icon_consumable_healing_salve",
		rarity = Rarity.Common,
		stackLimit = 20,
		tradable = true,
		sellable = true,
		dismantleEligible = false,
		stats = { heal = 25 },
		useEffect = "heal",
		sellValue = 10,
	},
'''

NEW_ITEM_LINES = []

def add(line: str) -> None:
    NEW_ITEM_LINES.append("\t" + line)

# mining/wood
for args in [
    ('mat_stone', 'Stone', 'Common rock used in basic components.', 'Rarity.Common', 1),
    ('mat_coal', 'Coal', 'Fuel for later refine recipes. Existing copper/iron smelts still omit coal pending owner lock.', 'Rarity.Common', 2),
    ('mat_tin_ore', 'Tin Ore', 'Soft ore for tin components.', 'Rarity.Uncommon', 4),
    ('mat_lumen_shard', 'Lumen Shard', 'Glowing mine crystal for special components.', 'Rarity.Uncommon', 8),
    ('mat_silver_ore', 'Silver Ore', 'Bright ore from the upper ridge.', 'Rarity.Rare', 10),
    ('mat_gold_ore', 'Gold Ore', 'Dense ore from deep veins.', 'Rarity.Rare', 12),
    ('mat_azure_crystal', 'Azure Crystal', 'Ridge and ruin crystal for inlays.', 'Rarity.Rare', 14),
    ('mat_starsteel_ore', 'Starsteel Ore', 'Tier IV ore from ember caves.', 'Rarity.Epic', 18),
    ('mat_emberstone', 'Emberstone', 'Heat-hardened stone from ember caves.', 'Rarity.Epic', 16),
    ('mat_ancient_crystal', 'Ancient Crystal', 'Old crystal used for ancient inlays.', 'Rarity.Epic', 20),
    ('log_birch', 'Birch Log', 'Deepwood timber. Live prefix kept with other logs.', 'Rarity.Uncommon', 4),
    ('mat_hardened_bark', 'Hardened Bark', 'Tough bark from deepwood bark trees.', 'Rarity.Uncommon', 5),
    ('log_elderwood', 'Elderwood Log', 'Ancient grove timber.', 'Rarity.Rare', 8),
    ('log_silverwood', 'Silverwood Log', 'Pale grove timber.', 'Rarity.Rare', 9),
    ('log_heartwood', 'Heartwood Log', 'Dense cindered-grove timber.', 'Rarity.Epic', 12),
    ('log_emberwood', 'Emberwood Log', 'Heat-darkened ashen timber.', 'Rarity.Epic', 12),
]:
    add(f'{args[0]} = mat("{args[0]}", "{args[1]}", "{args[2]}", {args[3]}, {args[4]}),')

creature = [
    ('mat_slime_gel', 'Slime Gel', 'Forest slime residue.', 'Rarity.Common', 2),
    ('mat_boar_tusk', 'Boar Tusk', 'Wild boar tusk.', 'Rarity.Common', 3),
    ('mat_tough_hide', 'Tough Hide', 'Boar hide for basic equipment.', 'Rarity.Common', 4),
    ('mat_thorn_fiber', 'Thorn Fiber', 'Fibrous thornling growth.', 'Rarity.Common', 3),
    ('mat_verdant_essence', 'Verdant Essence', 'Greenveil magical residue.', 'Rarity.Uncommon', 6),
    ('mat_wolf_pelt', 'Wolf Pelt', 'Forest or mountain wolf pelt.', 'Rarity.Uncommon', 5),
    ('mat_wolf_fang', 'Wolf Fang', 'Wolf fang component.', 'Rarity.Common', 3),
    ('mat_mountain_pelt', 'Mountain Pelt', 'Ironridge wolf pelt.', 'Rarity.Uncommon', 6),
    ('mat_crawler_chitin', 'Crawler Chitin', 'Cave crawler shell.', 'Rarity.Uncommon', 5),
    ('mat_cave_dust', 'Cave Dust', 'Fine mine dust for refining.', 'Rarity.Common', 2),
    ('mat_scout_token', 'Scout Token', 'Bandit scout token.', 'Rarity.Common', 4),
    ('mat_worn_supply_pouch', 'Worn Supply Pouch', 'Bounded ordinary supplies.', 'Rarity.Common', 5),
    ('mat_golem_fragment', 'Golem Fragment', 'Rock golem smithing chip.', 'Rarity.Uncommon', 7),
    ('mat_stone_core', 'Stone Core', 'Reinforced golem core.', 'Rarity.Rare', 12),
    ('mat_ruin_fragment', 'Ruin Fragment', 'Ancient ruin shard.', 'Rarity.Uncommon', 6),
    ('mat_tarnished_token', 'Tarnished Token', 'Ruin collection token.', 'Rarity.Uncommon', 5),
    ('mat_sentinel_plate', 'Sentinel Plate', 'Armoured guardian plate.', 'Rarity.Rare', 10),
    ('mat_ancient_dust', 'Ancient Dust', 'Sentinel refining dust.', 'Rarity.Uncommon', 6),
    ('mat_corrupted_essence', 'Corrupted Essence', 'Corrupted guardian residue.', 'Rarity.Rare', 12),
    ('mat_guardian_fragment', 'Guardian Fragment', 'Broken guardian piece.', 'Rarity.Rare', 10),
    ('mat_wraith_essence', 'Wraith Essence', 'Hollow wraith residue.', 'Rarity.Rare', 11),
    ('mat_faded_memory', 'Faded Memory', 'Lore-tied wraith fragment.', 'Rarity.Rare', 8),
    ('mat_brute_hide', 'Brute Hide', 'Ashen brute hide.', 'Rarity.Epic', 14),
    ('mat_ember_fragment', 'Ember Fragment', 'Ashen refining chip.', 'Rarity.Rare', 10),
    ('mat_ember_essence', 'Ember Essence', 'Ember wraith residue.', 'Rarity.Epic', 14),
    ('mat_wraith_memory', 'Wraith Memory', 'Relic wraith memory.', 'Rarity.Epic', 12),
    ('mat_corrupted_hide', 'Corrupted Hide', 'Corrupted beast hide.', 'Rarity.Epic', 14),
    ('mat_beast_claw', 'Beast Claw', 'Corrupted beast claw.', 'Rarity.Rare', 10),
    ('mat_champion_mark', 'Champion Mark', 'Ancient champion token.', 'Rarity.Epic', 16),
    ('mat_ancient_alloy_fragment', 'Ancient Alloy Fragment', 'Dungeon and champion upgrade chip.', 'Rarity.Epic', 18),
    ('mat_guardian_bark', 'Guardian Bark', 'Grove guardian bark.', 'Rarity.Rare', 14),
    ('mat_warden_core', 'Warden Core', 'Mine warden core.', 'Rarity.Rare', 14),
    ('mat_keeper_sigil', 'Keeper Sigil', 'Ruin keeper sigil.', 'Rarity.Epic', 16),
    ('mat_sanctum_shard', 'Sanctum Shard', 'Dungeon crafting shard.', 'Rarity.Rare', 10),
    ('mat_relic_fragment', 'Relic Fragment', 'Dungeon and exploration relic piece.', 'Rarity.Epic', 20),
    ('mat_ancient_alloy', 'Ancient Alloy', 'Dungeon-crafted alloy.', 'Rarity.Epic', 28),
]
for args in creature:
    add(f'{args[0]} = mat("{args[0]}", "{args[1]}", "{args[2]}", {args[3]}, {args[4]}),')

for args in [
    ('mat_colossus_bark', 'Colossus Bark', 'Regional boss woodcraft material.'),
    ('mat_colossus_core', 'Colossus Core', 'Regional boss rare core.'),
    ('mat_guardian_core', 'Guardian Core', 'First-clear dungeon boss core.'),
]:
    add(f'{args[0]} = boundMat("{args[0]}", "{args[1]}", "{args[2]}", Rarity.Legendary),')

refined = [
    ('mat_tin_component', 'Tin Component', 'Refined tin for frontier crafts.', 'Rarity.Uncommon', 12),
    ('mat_steel_component', 'Steel Component', 'Converted from iron and coal. No steel ore exists.', 'Rarity.Rare', 22),
    ('ingot_silver', 'Silver Ingot', 'Refined silver bar.', 'Rarity.Rare', 28),
    ('mat_gold_component', 'Gold Component', 'Refined gold component.', 'Rarity.Rare', 32),
    ('mat_azure_inlay', 'Azure Inlay', 'Processed azure crystal.', 'Rarity.Rare', 30),
    ('ingot_starsteel', 'Starsteel Ingot', 'Refined starsteel bar.', 'Rarity.Epic', 40),
    ('mat_emberstone_component', 'Emberstone Component', 'Processed emberstone.', 'Rarity.Epic', 36),
    ('mat_ancient_inlay', 'Ancient Inlay', 'Processed ancient crystal.', 'Rarity.Epic', 42),
]
for args in refined:
    add(f'{args[0]} = mat("{args[0]}", "{args[1]}", "{args[2]}", {args[3]}, {args[4]}),')

fishes = [
    ('fish_common_carp', 'Common Carp', 'Tier I dock fish.', 'Rarity.Common', 6),
    ('fish_silverfin', 'Silverfin', 'Reed-bank fish.', 'Rarity.Uncommon', 12),
    ('fish_golden_perch', 'Golden Perch', 'Waterfall inlet fish. Distinct from Golden Fish.', 'Rarity.Uncommon', 14),
    ('fish_bluegill', 'Bluegill', 'Ironridge river fish.', 'Rarity.Uncommon', 11),
    ('fish_moonfish', 'Moonfish', 'Ruins pool fish.', 'Rarity.Rare', 22),
    ('fish_crystal_koi', 'Crystal Koi', 'Library pool fish.', 'Rarity.Rare', 24),
    ('fish_deepwater_eel', 'Deepwater Eel', 'Hollow depths catch.', 'Rarity.Rare', 26),
    ('fish_emberfin', 'Emberfin', 'Ashen lake fish.', 'Rarity.Epic', 32),
    ('fish_ancient_sturgeon', 'Ancient Sturgeon', 'Basin inlet catch.', 'Rarity.Epic', 36),
    ('fish_starwater', 'Starwater Fish', 'Rare starwater collection fish.', 'Rarity.Legendary', 60),
]
for args in fishes:
    add(f'{args[0]} = fish("{args[0]}", "{args[1]}", "{args[2]}", {args[3]}, {args[4]}),')

tools = [
    ('tool_steel_pickaxe', 'Steel Pickaxe', 'Tier III mining pick.', 'Pickaxe', 5, 'miningPower', 3, 'Rarity.Rare', 90),
    ('tool_masterwork_pickaxe', 'Masterwork Pickaxe', 'Tier IV mining pick.', 'Pickaxe', 8, 'miningPower', 4, 'Rarity.Epic', 160),
    ('tool_iron_axe', 'Iron Axe', 'Reinforced woodcutting axe. Live iron-tool prefix.', 'Axe', 3, 'woodcuttingPower', 2, 'Rarity.Uncommon', 40),
    ('tool_steel_axe', 'Steel Axe', 'Tier III woodcutting axe.', 'Axe', 5, 'woodcuttingPower', 3, 'Rarity.Rare', 90),
    ('tool_masterwork_axe', 'Masterwork Axe', 'Tier IV woodcutting axe.', 'Axe', 8, 'woodcuttingPower', 4, 'Rarity.Epic', 160),
    ('tool_iron_rod', 'Iron Fishing Rod', 'Reinforced rod for later waters.', 'Rod', 3, 'fishingPower', 2, 'Rarity.Uncommon', 40),
    ('tool_steel_rod', 'Steel Fishing Rod', 'Tier III fishing rod.', 'Rod', 5, 'fishingPower', 3, 'Rarity.Rare', 90),
    ('tool_masterwork_rod', 'Masterwork Fishing Rod', 'Tier IV fishing rod.', 'Rod', 8, 'fishingPower', 4, 'Rarity.Epic', 160),
]
for t in tools:
    add(f'{t[0]} = gatherTool("{t[0]}", "{t[1]}", "{t[2]}", "{t[3]}", {t[4]}, "{t[5]}", {t[6]}, {t[7]}, {t[8]}),')

add('cons_field_ration = cons("cons_field_ration", "Field Ration", "Small recovery snack. Optional.", { heal = 8 }, "heal", 6),')
add('cons_gathering_snack = cons("cons_gathering_snack", "Gathering Snack", "Modest optional gathering convenience. Not required.", { gatherBonus = 1 }, "gather", 8),')
add('cons_fishing_bait = cons("cons_fishing_bait", "Fishing Bait", "Basic bait sold by merchants.", nil, "bait", 4),')
add('cons_advanced_bait = cons("cons_advanced_bait", "Advanced Bait", "Modest designated-spot bonus.", nil, "bait", 12),')
add('cons_dungeon_supply = cons("cons_dungeon_supply", "Dungeon Supply", "Bounded dungeon preparation kit.", { heal = 12 }, "heal", 14),')
add('quest_recipe_fragment = boundMat("quest_recipe_fragment", "Recipe Fragment [PH]", "Bound schematic fragment.", Rarity.Uncommon),')

brackets = [
    ("frontier", "Frontier", "iron", 3, "Rarity.Uncommon", 2),
    ("veteran", "Veteran", "steel", 5, "Rarity.Rare", 3),
    ("relic", "Relic", "starsteel", 8, "Rarity.Epic", 4),
]
for key, bracket, metal, req, rarity, tier in brackets:
    add(f'armour_{key}_helmet = armour("armour_{key}_helmet", "{bracket} Helmet", "{bracket} head armour.", EquipmentSlots.Helmet, {2 + tier * 2}, nil, {rarity}, {20 + tier * 15}, "set_{key}", "{bracket}"),')
    add(f'armour_{key}_chest = armour("armour_{key}_chest", "{bracket} Chestplate", "{bracket} chest armour.", EquipmentSlots.Chest, {4 + tier * 3}, nil, {rarity}, {35 + tier * 18}, "set_{key}", "{bracket}"),')
    add(f'armour_{key}_legs = armour("armour_{key}_legs", "{bracket} Leggings", "{bracket} leg armour.", EquipmentSlots.Legs, {3 + tier * 2}, nil, {rarity}, {28 + tier * 16}, "set_{key}", "{bracket}"),')
    add(f'armour_{key}_boots = armour("armour_{key}_boots", "{bracket} Boots", "{bracket} boots.", EquipmentSlots.Boots, {2 + tier * 2}, nil, {rarity}, {18 + tier * 14}, "set_{key}", "{bracket}"),')
    add(f'equip_{key}_bracelet = armour("equip_{key}_bracelet", "{bracket} Bracelet", "{bracket} gathering bracelet.", EquipmentSlots.Accessory1, {tier}, {{ miningPower = {tier} }}, {rarity}, {25 + tier * 12}, "set_{key}", "{bracket}"),')
    add(f'equip_{key}_ring = armour("equip_{key}_ring", "{bracket} Ring", "{bracket} vitality ring.", EquipmentSlots.Accessory2, {max(1, tier - 1)}, {{ maxHealth = {5 + tier * 4} }}, {rarity}, {20 + tier * 12}, "set_{key}", "{bracket}"),')
    add(f'weapon_{key}_sword = weapon("weapon_{key}_sword", "{bracket} Sword", "{bracket} Melee weapon.", WeaponCategories.Melee, DamageTypes.Physical, {8 + tier * 4}, 8, 90, 0.55, {rarity}, {30 + tier * 16}, {req}, "{bracket}"),')
    add(f'weapon_{key}_greatsword = weapon("weapon_{key}_greatsword", "{bracket} Greatsword", "{bracket} Heavy weapon.", WeaponCategories.Heavy, DamageTypes.Physical, {14 + tier * 5}, 10, 110, 0.9, {rarity}, {35 + tier * 16}, {req}, "{bracket}"),')
    add(f'weapon_{key}_bow = weapon("weapon_{key}_bow", "{bracket} Bow", "{bracket} Ranged weapon.", WeaponCategories.Ranged, DamageTypes.Physical, {7 + tier * 4}, 40, 18, 0.7, {rarity}, {30 + tier * 16}, {req}, "{bracket}"),')
    add(f'weapon_{key}_staff = weapon("weapon_{key}_staff", "{bracket} Staff", "{bracket} Mage weapon.", WeaponCategories.Mage, DamageTypes.Magic, {9 + tier * 4}, 32, 22, 0.75, {rarity}, {30 + tier * 16}, {req}, "{bracket}"),')

# dungeon relic variants
add('armour_relic_warden_chest = armour("armour_relic_warden_chest", "Relic Warden Chest", "Dungeon schematic chest variant.", EquipmentSlots.Chest, 16, { maxHealth = 12 }, Rarity.Legendary, 0, "set_relic", "Relic"),')
add('equip_relic_explorer = armour("equip_relic_explorer", "Relic Explorer Charm", "Optional dungeon accessory.", EquipmentSlots.Accessory1, 3, { maxHealth = 16, attack = 2 }, Rarity.Epic, 0, "set_relic", "Relic"),')

ITEMS_FOOTER = r'''
} :: { [string]: ItemDefinition }

Items.Ids = {} :: { string }
for id in pairs(Items.ById) do
	table.insert(Items.Ids, id)
end
table.sort(Items.Ids)

function Items.get(definitionId: string): ItemDefinition?
	return Items.ById[definitionId]
end

function Items.isValid(definitionId: string): boolean
	return Items.ById[definitionId] ~= nil
end

return Items
'''

def write_items() -> None:
    text = ITEMS_HEADER + LIVE_ITEMS + "\n".join(NEW_ITEM_LINES) + ITEMS_FOOTER
    (DEF / "Items.luau").write_text(text, encoding="utf-8")


def node(id_, name, skill, tool, level, health, respawn, xp, drop, visual, rare=None, rare_chance=None, discovery=None):
    drop_s = ", ".join(
        f'{{ definitionId = "{d[0]}", minQuantity = {d[1]}, maxQuantity = {d[2]} }}' for d in drop
    )
    extra = ""
    if rare:
        extra += f'\n\t\trareDrop = {{ definitionId = "{rare[0]}", minQuantity = {rare[1]}, maxQuantity = {rare[2]} }},\n\t\trareChance = {rare_chance},'
    if discovery:
        extra += f'\n\t\tdiscoveryId = "{discovery}",'
    mining = f"\n\t\tminingXP = {xp}," if skill == "Mining" else ""
    return f'''	{id_} = {{
		id = "{id_}",
		displayName = "{name}",
		skillId = "{skill}",
		requiredToolType = "{tool}",
		requiredSkillLevel = {level},
		requiredToolLevel = {level},
		maxHealth = {health},
		interactionRadius = 10,
		respawnSeconds = {respawn},
		skillXP = {xp},{mining}
		dropTable = {{
			{drop_s}
		}},{extra}
		visualFamily = "{visual}",
	}},'''


def write_nodes() -> None:
    nodes = [
        node("node_copper_vein_01", "Copper Vein", "Mining", "Pickaxe", 1, 3, 12, 15, [("ore_copper", 1, 2)], "ore_copper", ("ore_copper", 2, 3), 0.05),
        node("node_copper_vein_rare", "Rich Copper Vein", "Mining", "Pickaxe", 5, 5, 45, 35, [("ore_copper", 3, 5)], "ore_copper_rare", discovery="discovery_rare_copper_vein"),
        node("node_iron_vein_01", "Iron Vein", "Mining", "Pickaxe", 3, 5, 18, 28, [("ore_iron", 1, 2)], "ore_iron"),
        node("node_softwood_tree_01", "Softwood Tree", "Woodcutting", "Axe", 1, 4, 14, 14, [("log_softwood", 1, 3)], "tree_softwood"),
        node("node_oak_tree_01", "Oak Tree", "Woodcutting", "Axe", 3, 6, 20, 26, [("log_oak", 1, 3)], "tree_oak"),
        node("node_stone_deposit_01", "Stone Deposit", "Mining", "Pickaxe", 1, 3, 12, 12, [("mat_stone", 1, 2)], "ore_stone"),
        node("node_coal_seam_01", "Coal Seam", "Mining", "Pickaxe", 1, 3, 14, 14, [("mat_coal", 1, 2)], "ore_coal"),
        node("node_tin_vein_01", "Tin Vein", "Mining", "Pickaxe", 3, 5, 18, 26, [("mat_tin_ore", 1, 2)], "ore_tin"),
        node("node_lumen_cluster_01", "Lumen Cluster", "Mining", "Pickaxe", 3, 5, 22, 30, [("mat_lumen_shard", 1, 2)], "ore_lumen"),
        node("node_silver_vein_01", "Silver Vein", "Mining", "Pickaxe", 5, 6, 22, 36, [("mat_silver_ore", 1, 2)], "ore_silver"),
        node("node_gold_vein_01", "Gold Vein", "Mining", "Pickaxe", 5, 6, 24, 38, [("mat_gold_ore", 1, 2)], "ore_gold"),
        node("node_azure_cluster_01", "Azure Cluster", "Mining", "Pickaxe", 5, 6, 26, 40, [("mat_azure_crystal", 1, 2)], "ore_azure"),
        node("node_starsteel_vein_01", "Starsteel Vein", "Mining", "Pickaxe", 8, 7, 28, 48, [("mat_starsteel_ore", 1, 2)], "ore_starsteel"),
        node("node_emberstone_deposit_01", "Emberstone Deposit", "Mining", "Pickaxe", 8, 7, 28, 46, [("mat_emberstone", 1, 2)], "ore_emberstone"),
        node("node_ancient_crystal_01", "Ancient Crystal", "Mining", "Pickaxe", 8, 7, 32, 50, [("mat_ancient_crystal", 1, 1)], "ore_ancient"),
        node("node_birch_tree_01", "Birch Tree", "Woodcutting", "Axe", 3, 5, 18, 24, [("log_birch", 1, 3)], "tree_birch"),
        node("node_bark_tree_01", "Bark Tree", "Woodcutting", "Axe", 3, 5, 18, 22, [("mat_hardened_bark", 1, 2)], "tree_bark"),
        node("node_elderwood_tree_01", "Elderwood Tree", "Woodcutting", "Axe", 5, 7, 24, 36, [("log_elderwood", 1, 2)], "tree_elderwood"),
        node("node_silverwood_tree_01", "Silverwood Tree", "Woodcutting", "Axe", 5, 7, 24, 38, [("log_silverwood", 1, 2)], "tree_silverwood"),
        node("node_heartwood_tree_01", "Heartwood Tree", "Woodcutting", "Axe", 8, 8, 28, 46, [("log_heartwood", 1, 2)], "tree_heartwood"),
        node("node_emberwood_tree_01", "Emberwood Tree", "Woodcutting", "Axe", 8, 8, 28, 46, [("log_emberwood", 1, 2)], "tree_emberwood"),
        node("node_ancient_tree_01", "Ancient Tree", "Woodcutting", "Axe", 5, 8, 60, 42, [("log_elderwood", 1, 2)], "tree_ancient", ("log_heartwood", 1, 1), 0.08, "collect_greenveil_shrine"),
        node("node_hollow_tree_01", "Hollow Tree", "Woodcutting", "Axe", 3, 6, 40, 20, [("log_birch", 1, 2)], "tree_hollow", ("mat_relic_fragment", 1, 1), 0.04, "quest_side_hollow_tree"),
        node("node_corrupted_tree_01", "Corrupted Tree", "Woodcutting", "Axe", 5, 8, 36, 34, [("log_silverwood", 1, 2)], "tree_corrupted"),
        node("node_blessed_tree_01", "Blessed Tree", "Woodcutting", "Axe", 5, 6, 50, 32, [("log_elderwood", 1, 2)], "tree_blessed"),
    ]
    text = '''--!strict
--[[
	Resource node definitions: mining veins + woodcutting trees.
	T2 maps to current unlocks (level 3). T3=5 and T4=8 are proposed.
]]

export type DropEntry = {
	definitionId: string,
	minQuantity: number,
	maxQuantity: number,
	weight: number?,
}

export type NodeDefinition = {
	id: string,
	displayName: string,
	skillId: string,
	requiredToolType: string,
	requiredSkillLevel: number,
	requiredToolLevel: number?,
	maxHealth: number,
	interactionRadius: number,
	respawnSeconds: number,
	skillXP: number,
	dropTable: { DropEntry },
	rareDrop: DropEntry?,
	rareChance: number?,
	discoveryId: string?,
	visualFamily: string,
	miningXP: number?,
}

local Nodes = {}

Nodes.ById = {
''' + "\n".join(nodes) + '''
} :: { [string]: NodeDefinition }

function Nodes.get(nodeDefId: string): NodeDefinition?
	return Nodes.ById[nodeDefId]
end

function Nodes.isValid(nodeDefId: string): boolean
	return Nodes.ById[nodeDefId] ~= nil
end

function Nodes.getSkillXP(def: NodeDefinition): number
	return def.skillXP or def.miningXP or 0
end

return Nodes
'''
    (DEF / "Nodes.luau").write_text(text, encoding="utf-8")


def spot(id_, name, level, catches, visual):
    rows = []
    for c in catches:
        rare = ", rare = true, collectionId = \"collect_" + c[0] + "\"" if c[4] else ""
        rows.append(f'\t\t\t{{ definitionId = "{c[0]}", weight = {c[1]}, minQuantity = 1, maxQuantity = {c[2]}, xp = {c[3]}{rare} }},')
    return f'''	{id_} = {{
		id = "{id_}",
		displayName = "{name}",
		requiredSkillLevel = {level},
		requiredToolType = "Rod",
		requiredToolLevel = {level},
		interactionRadius = 12,
		catchTable = {{
{chr(10).join(rows)}
		}},
		visualFamily = "{visual}",
	}},'''


def write_spots() -> None:
    spots = [
        spot("spot_pond_01", "Quiet Pond", 1, [("fish_minnow", 70, 2, 12, False), ("fish_trout", 25, 1, 20, False), ("fish_golden", 5, 1, 45, True)], "fish_pond"),
        spot("spot_lake_deep_01", "Deep Lake", 3, [("fish_trout", 55, 2, 24, False), ("fish_minnow", 30, 2, 14, False), ("fish_golden", 15, 1, 55, True)], "fish_lake"),
        spot("spot_haven_dock", "Haven Dock", 1, [("fish_minnow", 55, 2, 12, False), ("fish_trout", 25, 1, 18, False), ("fish_common_carp", 20, 1, 16, False)], "fish_dock"),
        spot("spot_greenveil_stream", "Greenveil Stream", 1, [("fish_trout", 50, 1, 18, False), ("fish_minnow", 35, 2, 12, False), ("fish_common_carp", 15, 1, 16, False)], "fish_stream"),
        spot("spot_silvermere_dock", "Silvermere Dock", 1, [("fish_common_carp", 45, 1, 16, False), ("fish_trout", 35, 1, 18, False), ("fish_minnow", 20, 2, 12, False)], "fish_dock"),
        spot("spot_reed_bank", "Reed Bank", 3, [("fish_silverfin", 50, 1, 26, False), ("fish_trout", 30, 1, 20, False), ("fish_bluegill", 20, 1, 24, False)], "fish_reed"),
        spot("spot_waterfall_inlet", "Waterfall Inlet", 3, [("fish_golden_perch", 40, 1, 28, False), ("fish_silverfin", 35, 1, 26, False), ("fish_trout", 25, 1, 20, False)], "fish_falls"),
        spot("spot_ironridge_river", "Ironridge River", 3, [("fish_bluegill", 50, 1, 24, False), ("fish_silverfin", 30, 1, 26, False), ("fish_golden_perch", 20, 1, 28, False)], "fish_river"),
        spot("spot_island_pool", "Island Pool", 3, [("fish_silverfin", 40, 1, 26, False), ("fish_golden_perch", 35, 1, 28, False), ("fish_bluegill", 25, 1, 24, False)], "fish_pool"),
        spot("spot_library_pool", "Library Pool", 5, [("fish_crystal_koi", 45, 1, 36, False), ("fish_moonfish", 35, 1, 34, False), ("fish_deepwater_eel", 20, 1, 38, False)], "fish_library"),
        spot("spot_hollow_depths", "Hollow Depths", 5, [("fish_deepwater_eel", 50, 1, 38, False), ("fish_moonfish", 30, 1, 34, False), ("fish_crystal_koi", 20, 1, 36, False)], "fish_depths"),
        spot("spot_ruins_hidden", "Hidden Ruins Water", 5, [("fish_moonfish", 50, 1, 34, False), ("fish_crystal_koi", 30, 1, 36, False), ("fish_deepwater_eel", 20, 1, 38, False)], "fish_ruins"),
        spot("spot_ashen_lake", "Ashen Lake", 8, [("fish_emberfin", 55, 1, 44, False), ("fish_ancient_sturgeon", 30, 1, 48, False), ("fish_starwater", 15, 1, 60, True)], "fish_ashen"),
        spot("spot_basin_inlet", "Basin Inlet", 8, [("fish_ancient_sturgeon", 50, 1, 48, False), ("fish_emberfin", 35, 1, 44, False), ("fish_starwater", 15, 1, 60, True)], "fish_basin"),
        spot("spot_starwater_pool", "Starwater Pool", 8, [("fish_starwater", 25, 1, 70, True), ("fish_emberfin", 40, 1, 44, False), ("fish_ancient_sturgeon", 35, 1, 48, False)], "fish_star"),
    ]
    text = '''--!strict
--[[
	Fishing spot definitions and catch tables.
]]

export type CatchEntry = {
	definitionId: string,
	weight: number,
	minQuantity: number,
	maxQuantity: number,
	xp: number,
	rare: boolean?,
	collectionId: string?,
}

export type FishingSpotDefinition = {
	id: string,
	displayName: string,
	requiredSkillLevel: number,
	requiredToolType: string,
	requiredToolLevel: number?,
	interactionRadius: number,
	waitMin: number?,
	waitMax: number?,
	reelWindow: number?,
	catchTable: { CatchEntry },
	visualFamily: string,
}

local FishingSpots = {}

FishingSpots.ById = {
''' + "\n".join(spots) + '''
} :: { [string]: FishingSpotDefinition }

function FishingSpots.get(id: string): FishingSpotDefinition?
	return FishingSpots.ById[id]
end

function FishingSpots.isValid(id: string): boolean
	return FishingSpots.ById[id] ~= nil
end

return FishingSpots
'''
    (DEF / "FishingSpots.luau").write_text(text, encoding="utf-8")


if __name__ == "__main__":
    write_items()
    write_nodes()
    write_spots()
    print("wrote items, nodes, spots")
