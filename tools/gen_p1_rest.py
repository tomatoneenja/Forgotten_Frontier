#!/usr/bin/env python3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEF = ROOT / "src" / "shared" / "definitions"


def recipe(id_, name, level, ingredients, output, qty, duration, unlock, refining=False, xp=8):
    ings = ", ".join(f'{{ definitionId = "{i}", quantity = {q} }}' for i, q in ingredients)
    return f'''	{id_} = {{
		id = "{id_}",
		displayName = "{name}",
		stationType = "Forge",
		skillId = "Smithing",
		requiredSkillLevel = {level},
		ingredients = {{ {ings} }},
		outputDefinitionId = "{output}",
		outputQuantity = {qty},
		durationSeconds = {duration},
		requiresUnlock = {"true" if unlock else "false"},
		isRefining = {"true" if refining else "false"},
		xp = {xp},
	}},'''


def write_recipes() -> None:
    live = Path(DEF / "Recipes.luau").read_text(encoding="utf-8")
    # rewrite fully to add xp + new recipes
    recipes = []
    # live 15
    recipes += [
        recipe("recipe_smelt_copper", "Smelt Copper Ingot", 1, [("ore_copper", 3)], "ingot_copper", 1, 1.5, False, True, 8),
        recipe("recipe_copper_bracelet", "Forge Copper Bracelet", 1, [("ingot_copper", 2)], "equip_copper_bracelet", 1, 2, False, False, 8),
        recipe("recipe_smelt_iron", "Smelt Iron Ingot", 3, [("ore_iron", 3)], "ingot_iron", 1, 2, True, True, 10),
        recipe("recipe_iron_pickaxe", "Forge Iron Pickaxe", 3, [("ingot_iron", 4), ("log_softwood", 2)], "tool_iron_pickaxe", 1, 3, True, False, 12),
        recipe("recipe_copper_axe", "Forge Copper Axe", 1, [("ingot_copper", 3), ("log_softwood", 1)], "tool_copper_axe", 1, 2, True, False, 8),
        recipe("recipe_copper_rod", "Forge Copper Rod", 1, [("ingot_copper", 2), ("log_softwood", 2)], "tool_copper_rod", 1, 2, True, False, 8),
        recipe("recipe_copper_sword", "Forge Copper Sword", 2, [("ingot_copper", 4)], "weapon_copper_sword", 1, 2.5, True, False, 10),
        recipe("recipe_copper_greatsword", "Forge Copper Greatsword", 2, [("ingot_copper", 6)], "weapon_copper_greatsword", 1, 3, True, False, 10),
        recipe("recipe_copper_bow", "Forge Copper Bow", 2, [("ingot_copper", 2), ("log_softwood", 3)], "weapon_copper_bow", 1, 2.5, True, False, 10),
        recipe("recipe_copper_staff", "Forge Copper Staff", 2, [("ingot_copper", 3), ("log_softwood", 2)], "weapon_copper_staff", 1, 2.5, True, False, 10),
        recipe("recipe_copper_helmet", "Forge Copper Helmet", 4, [("ingot_copper", 3)], "armour_copper_helmet", 1, 2.5, True, False, 10),
        recipe("recipe_copper_chest", "Forge Copper Chestplate", 4, [("ingot_copper", 6)], "armour_copper_chest", 1, 3, True, False, 12),
        recipe("recipe_copper_legs", "Forge Copper Leggings", 4, [("ingot_copper", 5)], "armour_copper_legs", 1, 3, True, False, 12),
        recipe("recipe_copper_boots", "Forge Copper Boots", 4, [("ingot_copper", 3)], "armour_copper_boots", 1, 2.5, True, False, 10),
        recipe("recipe_copper_ring", "Forge Copper Ring", 1, [("ingot_copper", 1)], "equip_copper_ring", 1, 1.5, False, False, 8),
    ]
    recipes += [
        recipe("recipe_refine_tin", "Refine Tin Component", 3, [("mat_tin_ore", 3), ("mat_coal", 1)], "mat_tin_component", 1, 2, True, True, 10),
        recipe("recipe_refine_steel", "Convert Steel Component", 5, [("ingot_iron", 2), ("mat_coal", 1)], "mat_steel_component", 1, 2.2, True, True, 12),
        recipe("recipe_refine_silver", "Refine Silver Ingot", 5, [("mat_silver_ore", 3), ("mat_coal", 1)], "ingot_silver", 1, 2.2, True, True, 12),
        recipe("recipe_refine_gold", "Refine Gold Component", 5, [("mat_gold_ore", 3), ("mat_coal", 1)], "mat_gold_component", 1, 2.2, True, True, 12),
        recipe("recipe_refine_azure", "Refine Azure Inlay", 5, [("mat_azure_crystal", 2)], "mat_azure_inlay", 1, 2, True, True, 12),
        recipe("recipe_refine_starsteel", "Refine Starsteel Ingot", 8, [("mat_starsteel_ore", 3), ("mat_coal", 2)], "ingot_starsteel", 1, 2.5, True, True, 16),
        recipe("recipe_refine_emberstone", "Refine Emberstone Component", 8, [("mat_emberstone", 2)], "mat_emberstone_component", 1, 2.2, True, True, 16),
        recipe("recipe_refine_ancient", "Refine Ancient Inlay", 8, [("mat_ancient_crystal", 2)], "mat_ancient_inlay", 1, 2.2, True, True, 16),
        recipe("recipe_sanctum_ancient_alloy", "Forge Ancient Alloy", 8, [("ingot_starsteel", 2), ("mat_ancient_alloy_fragment", 2), ("mat_emberstone_component", 1)], "mat_ancient_alloy", 1, 3, True, True, 18),
        recipe("recipe_guardian_core_inlay", "Set Guardian Core Inlay", 8, [("mat_guardian_core", 1), ("mat_ancient_inlay", 1)], "mat_ancient_alloy", 1, 3, True, False, 18),
        recipe("recipe_colossus_bark_component", "Shape Colossus Bark", 8, [("mat_colossus_bark", 1), ("log_heartwood", 2)], "mat_guardian_bark", 1, 2.5, True, False, 16),
        recipe("recipe_steel_pickaxe", "Forge Steel Pickaxe", 5, [("mat_steel_component", 4), ("log_elderwood", 2)], "tool_steel_pickaxe", 1, 3, True, False, 14),
        recipe("recipe_masterwork_pickaxe", "Forge Masterwork Pickaxe", 8, [("ingot_starsteel", 4), ("log_heartwood", 2), ("mat_ancient_inlay", 1)], "tool_masterwork_pickaxe", 1, 3.5, True, False, 18),
        recipe("recipe_iron_axe", "Forge Iron Axe", 3, [("ingot_iron", 3), ("log_birch", 2)], "tool_iron_axe", 1, 3, True, False, 12),
        recipe("recipe_steel_axe", "Forge Steel Axe", 5, [("mat_steel_component", 4), ("log_silverwood", 2)], "tool_steel_axe", 1, 3, True, False, 14),
        recipe("recipe_masterwork_axe", "Forge Masterwork Axe", 8, [("ingot_starsteel", 4), ("log_heartwood", 2), ("mat_emberstone_component", 1)], "tool_masterwork_axe", 1, 3.5, True, False, 18),
        recipe("recipe_iron_rod", "Forge Iron Rod", 3, [("log_birch", 3), ("ingot_iron", 2)], "tool_iron_rod", 1, 3, True, False, 12),
        recipe("recipe_steel_rod", "Forge Steel Rod", 5, [("log_silverwood", 3), ("mat_steel_component", 2), ("mat_azure_inlay", 1)], "tool_steel_rod", 1, 3, True, False, 14),
        recipe("recipe_masterwork_rod", "Forge Masterwork Rod", 8, [("log_heartwood", 3), ("ingot_starsteel", 2), ("mat_ancient_inlay", 1)], "tool_masterwork_rod", 1, 3.5, True, False, 18),
        recipe("recipe_heal_salve", "Mix Healing Salve", 1, [("mat_slime_gel", 2), ("mat_stone", 1)], "consumable_healing_salve", 1, 1.5, False, False, 6),
        recipe("recipe_field_ration", "Pack Field Ration", 1, [("fish_minnow", 1), ("log_softwood", 1)], "cons_field_ration", 1, 1.2, False, False, 6),
        recipe("recipe_gathering_snack", "Prepare Gathering Snack", 2, [("fish_trout", 1), ("mat_stone", 1)], "cons_gathering_snack", 1, 1.2, True, False, 8),
        recipe("recipe_fishing_bait", "Prepare Fishing Bait", 1, [("fish_minnow", 1)], "cons_fishing_bait", 2, 1, False, False, 4),
        recipe("recipe_advanced_bait", "Prepare Advanced Bait", 5, [("fish_moonfish", 1), ("mat_lumen_shard", 1)], "cons_advanced_bait", 2, 1.5, True, False, 10),
        recipe("recipe_dungeon_supply", "Pack Dungeon Supply", 4, [("consumable_healing_salve", 1), ("cons_field_ration", 1)], "cons_dungeon_supply", 1, 1.5, True, False, 10),
        recipe("recipe_relic_warden_chest", "Forge Relic Warden Chest", 8, [("mat_ancient_alloy", 3), ("mat_sanctum_shard", 4), ("ingot_starsteel", 2)], "armour_relic_warden_chest", 1, 3.5, True, False, 20),
        recipe("recipe_relic_explorer_accessory", "Forge Relic Explorer Charm", 8, [("mat_relic_fragment", 2), ("mat_ancient_inlay", 1)], "equip_relic_explorer", 1, 3, True, False, 18),
    ]
    for key, metal_ing, wood, level in [
        ("frontier", [("ingot_iron", 4), ("mat_tin_component", 1)], "log_birch", 3),
        ("veteran", [("mat_steel_component", 3), ("ingot_silver", 1)], "log_elderwood", 5),
        ("relic", [("ingot_starsteel", 3), ("mat_emberstone_component", 1)], "log_heartwood", 8),
    ]:
        recipes.append(recipe(f"recipe_{key}_helmet", f"Forge {key.title()} Helmet", level, metal_ing + [(wood, 1)], f"armour_{key}_helmet", 1, 2.5, True, False, 10 + level))
        recipes.append(recipe(f"recipe_{key}_chest", f"Forge {key.title()} Chestplate", level, metal_ing + [(wood, 2)], f"armour_{key}_chest", 1, 3, True, False, 12 + level))
        recipes.append(recipe(f"recipe_{key}_legs", f"Forge {key.title()} Leggings", level, metal_ing + [(wood, 1)], f"armour_{key}_legs", 1, 3, True, False, 12 + level))
        recipes.append(recipe(f"recipe_{key}_boots", f"Forge {key.title()} Boots", level, metal_ing, f"armour_{key}_boots", 1, 2.5, True, False, 10 + level))
        recipes.append(recipe(f"recipe_{key}_bracelet", f"Forge {key.title()} Bracelet", level, metal_ing, f"equip_{key}_bracelet", 1, 2, True, False, 10 + level))
        recipes.append(recipe(f"recipe_{key}_ring", f"Forge {key.title()} Ring", level, metal_ing[:1], f"equip_{key}_ring", 1, 1.5, True, False, 8 + level))
        recipes.append(recipe(f"recipe_{key}_sword", f"Forge {key.title()} Sword", level, metal_ing + [(wood, 1)], f"weapon_{key}_sword", 1, 2.5, True, False, 12 + level))
        recipes.append(recipe(f"recipe_{key}_greatsword", f"Forge {key.title()} Greatsword", level, metal_ing + [(wood, 2)], f"weapon_{key}_greatsword", 1, 3, True, False, 12 + level))
        recipes.append(recipe(f"recipe_{key}_bow", f"Forge {key.title()} Bow", level, [(wood, 3), metal_ing[0]], f"weapon_{key}_bow", 1, 2.5, True, False, 12 + level))
        recipes.append(recipe(f"recipe_{key}_staff", f"Forge {key.title()} Staff", level, metal_ing + [(wood, 2)], f"weapon_{key}_staff", 1, 2.5, True, False, 12 + level))

    text = '''--!strict
--[[
	Smithing / refining recipes. Batch craft supported. Quality minigame out of Phase 2.
	Existing copper/iron smelts omit coal until owner lock. New refine recipes include coal.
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
	xp: number?,
}

local Recipes = {}

Recipes.ById = {
''' + "\n".join(recipes) + '''
} :: { [string]: RecipeDefinition }

Recipes.Ids = {} :: { string }
for id in pairs(Recipes.ById) do
	table.insert(Recipes.Ids, id)
end
table.sort(Recipes.Ids)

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
'''
    (DEF / "Recipes.luau").write_text(text, encoding="utf-8")
    _ = live


def enemy(id_, name, family, tier, hp, speed, rng, wind, rec, cd, dmg, defense, xp, loot, respawn, aggro, leash, navr, navh, elite=False, boss=False, norespawn=False):
    flags = ""
    if elite:
        flags += "\n\t\telite = true,"
    if boss:
        flags += "\n\t\tboss = true,"
    if norespawn:
        flags += "\n\t\tnoRespawn = true,"
    return f'''	{id_} = {{
		id = "{id_}",
		displayName = "{name}",
		family = "{family}",
		tier = {tier},
		maxHealth = {hp},
		moveSpeed = {speed},
		attackRange = {rng},
		attackWindup = {wind},
		attackRecovery = {rec},
		attackCooldown = {cd},
		damage = {dmg},
		defense = {defense},
		combatXP = {xp},
		lootTableId = "{loot}",
		respawnSeconds = {respawn},
		aggroRadius = {aggro},
		leashRadius = {leash},
		navAgentRadius = {navr},
		navAgentHeight = {navh},{flags}
		avRefs = baseAv("{family.lower()}"),
	}},'''


def write_enemies() -> None:
    rows = [
        enemy("enemy_slime_basic", "Slime", "Slime", 1, 40, 8, 6, 0.45, 0.35, 1.4, 6, 0, 18, "loot_slime_basic", 20, 28, 60, 2, 4),
        enemy("enemy_slime_elite", "Elite Slime", "Slime", 2, 90, 9, 7, 0.4, 0.3, 1.2, 10, 2, 40, "loot_slime_elite", 35, 32, 70, 2.5, 5, True),
        enemy("enemy_bandit_basic", "Bandit", "Bandit", 1, 70, 12, 8, 0.35, 0.4, 1.1, 10, 2, 28, "loot_bandit_basic", 25, 35, 80, 2, 5),
        enemy("enemy_wildlife_basic", "Wild Boar", "Wildlife", 1, 55, 14, 7, 0.3, 0.35, 1.0, 8, 1, 22, "loot_wildlife_basic", 22, 24, 55, 2.2, 4),
        enemy("enemy_dungeon_slime", "Sanctum Sentinel [PH]", "Slime", 2, 55, 8, 6, 0.5, 0.4, 1.35, 8, 1, 16, "loot_dungeon_trash", 9999, 30, 48, 2, 4, False, False, True),
        enemy("enemy_dungeon_bandit", "Hollow Stalker [PH]", "Bandit", 2, 80, 12, 8, 0.4, 0.4, 1.15, 11, 2, 20, "loot_dungeon_trash", 9999, 34, 52, 2, 5, False, False, True),
        enemy("enemy_dungeon_boar", "Ancient Defender [PH]", "Wildlife", 2, 70, 15, 7, 0.35, 0.4, 1.05, 10, 1, 18, "loot_dungeon_trash", 9999, 28, 50, 2.2, 4, False, False, True),
        enemy("enemy_event_raider", "Muster Raider [PH]", "Bandit", 2, 75, 12, 8, 0.38, 0.38, 1.1, 10, 2, 18, "loot_dungeon_trash", 9999, 36, 70, 2, 5, False, False, True),
        enemy("boss_bound_warden", "The Bound Warden [PH]", "Boss", 3, 420, 9, 11, 1.1, 1.4, 2.4, 16, 4, 80, "loot_boss_bound_warden", 9999, 48, 70, 4, 8, True, True, True),
        enemy("boss_lock_surge", "Lock Surge Warden [PH]", "Boss", 3, 520, 9, 12, 1.15, 1.35, 2.3, 15, 4, 70, "loot_event_lock_surge", 9999, 52, 80, 4, 8, True, True, True),
        enemy("mob_thornling", "Thornling", "Wildlife", 1, 48, 10, 6, 0.4, 0.35, 1.2, 7, 1, 20, "loot_thornling", 22, 26, 55, 2, 4),
        enemy("mob_forest_wolf", "Forest Wolf", "Wildlife", 1, 62, 15, 7, 0.28, 0.32, 0.95, 9, 1, 24, "loot_wolf", 22, 30, 60, 2.1, 4),
        enemy("mob_cave_crawler", "Cave Crawler", "Wildlife", 2, 68, 11, 6, 0.35, 0.35, 1.1, 9, 2, 26, "loot_crawler", 24, 26, 55, 2, 3.5),
        enemy("mob_mountain_wolf", "Mountain Wolf", "Wildlife", 2, 78, 15, 7, 0.28, 0.32, 0.95, 11, 2, 30, "loot_mountain_wolf", 24, 32, 64, 2.1, 4),
        enemy("mob_rock_golem", "Rock Golem", "Wildlife", 2, 120, 7, 8, 0.7, 0.55, 1.6, 13, 5, 36, "loot_golem", 30, 28, 60, 2.8, 6),
        enemy("mob_ruin_stalker", "Ruin Stalker", "Bandit", 3, 95, 13, 8, 0.32, 0.35, 1.05, 12, 3, 34, "loot_ruin_stalker", 26, 34, 70, 2, 5),
        enemy("mob_ancient_sentinel", "Ancient Sentinel", "Bandit", 3, 140, 8, 9, 0.65, 0.5, 1.5, 14, 6, 40, "loot_sentinel", 32, 30, 64, 2.6, 6),
        enemy("mob_corrupted_guardian", "Corrupted Guardian", "Bandit", 3, 160, 9, 9, 0.6, 0.5, 1.45, 15, 6, 44, "loot_corrupted_guardian", 34, 32, 66, 2.6, 6),
        enemy("mob_hollow_wraith", "Hollow Wraith", "Slime", 3, 88, 11, 10, 0.5, 0.4, 1.3, 13, 2, 36, "loot_wraith", 28, 34, 70, 2, 5),
        enemy("mob_ashen_brute", "Ashen Brute", "Wildlife", 4, 180, 8, 8, 0.7, 0.55, 1.55, 16, 6, 48, "loot_ashen_brute", 34, 30, 64, 2.8, 6),
        enemy("mob_ember_wraith", "Ember Wraith", "Slime", 4, 110, 11, 11, 0.48, 0.4, 1.25, 15, 3, 46, "loot_ember_wraith", 30, 34, 70, 2, 5),
        enemy("mob_corrupted_beast", "Corrupted Beast", "Wildlife", 4, 150, 14, 8, 0.32, 0.35, 1.0, 16, 4, 50, "loot_corrupted_beast", 32, 32, 66, 2.4, 5),
        enemy("mob_ancient_champion", "Ancient Champion", "Bandit", 4, 200, 9, 10, 0.55, 0.5, 1.4, 17, 7, 56, "loot_champion", 40, 34, 72, 2.8, 6, True),
        enemy("mob_grove_guardian", "Grove Guardian", "Wildlife", 3, 220, 8, 10, 0.75, 0.6, 1.7, 16, 6, 60, "loot_grove_guardian", 90, 36, 70, 3, 7, True),
        enemy("mob_mine_warden", "Mine Warden", "Wildlife", 3, 240, 8, 10, 0.75, 0.6, 1.7, 17, 7, 64, "loot_mine_warden", 90, 36, 70, 3, 7, True),
        enemy("mob_ruin_keeper", "Ruin Keeper", "Bandit", 3, 250, 8, 11, 0.7, 0.55, 1.6, 17, 7, 66, "loot_ruin_keeper", 90, 38, 72, 3, 7, True),
        enemy("mob_corrupted_acolyte", "Corrupted Acolyte [PH]", "Bandit", 3, 90, 10, 18, 0.55, 0.45, 1.4, 12, 2, 22, "loot_dungeon_trash", 9999, 36, 52, 2, 5, False, False, True),
        enemy("mob_sanctum_warden", "Sanctum Warden [PH]", "Boss", 3, 280, 8, 10, 0.9, 0.8, 1.9, 15, 5, 50, "loot_sanctum_warden", 9999, 40, 60, 3.2, 7, True, True, True),
    ]
    ids = [r.split("=")[0].strip() for r in rows]
    id_list = ",\n\t".join(f'"{i}"' for i in ids)
    text = f'''--!strict
--[[
	Data-driven enemy templates for first-region pacing.
	Audiovisual refs are PLACEHOLDER until polish.
]]

export type EnemyDefinition = {{
	id: string,
	displayName: string,
	family: string,
	tier: number,
	maxHealth: number,
	moveSpeed: number,
	attackRange: number,
	attackWindup: number,
	attackRecovery: number,
	attackCooldown: number,
	damage: number,
	defense: number,
	combatXP: number,
	lootTableId: string,
	respawnSeconds: number,
	aggroRadius: number,
	leashRadius: number,
	navAgentRadius: number,
	navAgentHeight: number,
	elite: boolean?,
	boss: boolean?,
	noRespawn: boolean?,
	avRefs: {{
		meshKey: string,
		idleAnim: string,
		moveAnim: string,
		alertAnim: string,
		attackAnim: string,
		hitAnim: string,
		defeatAnim: string,
		attackVfx: string,
		alertSfx: string,
		defeatSfx: string,
	}},
}}

local Enemies = {{}}

local function baseAv(family: string)
	return {{
		meshKey = "PLACEHOLDER_enemy_" .. family,
		idleAnim = "PLACEHOLDER_anim_" .. family .. "_idle",
		moveAnim = "PLACEHOLDER_anim_" .. family .. "_move",
		alertAnim = "PLACEHOLDER_anim_" .. family .. "_alert",
		attackAnim = "PLACEHOLDER_anim_" .. family .. "_attack",
		hitAnim = "PLACEHOLDER_anim_" .. family .. "_hit",
		defeatAnim = "PLACEHOLDER_anim_" .. family .. "_defeat",
		attackVfx = "PLACEHOLDER_vfx_" .. family .. "_attack",
		alertSfx = "PLACEHOLDER_sfx_" .. family .. "_alert",
		defeatSfx = "PLACEHOLDER_sfx_" .. family .. "_defeat",
	}}
end

Enemies.ById = {{
{chr(10).join(rows)}
}} :: {{ [string]: EnemyDefinition }}

Enemies.Ids = {{
	{id_list},
}} :: {{ string }}

function Enemies.get(id: string): EnemyDefinition?
	return Enemies.ById[id]
end

function Enemies.isValid(id: string): boolean
	return Enemies.ById[id] ~= nil
end

return Enemies
'''
    (DEF / "Enemies.luau").write_text(text, encoding="utf-8")


def loot(id_, guaranteed, entries):
    def rows(items, valuable=False):
        out = []
        for d, w, mn, mx in items:
            extra = ", valuable = true" if valuable else ""
            out.append(f'\t\t\t{{ definitionId = "{d}", weight = {w}, minQuantity = {mn}, maxQuantity = {mx}{extra} }},')
        return "\n".join(out)
    g = ""
    if guaranteed:
        g = "\n\t\tguaranteed = {\n" + rows(guaranteed) + "\n\t\t},"
    return f'''	{id_} = {{
		id = "{id_}",{g}
		entries = {{
{rows(entries, True)}
		}},
	}},'''


def write_loot() -> None:
    tables = [
        loot("loot_slime_basic", [("mat_slime_gel", 1, 1, 2)], [("consumable_healing_salve", 12, 1, 1), ("ore_copper", 8, 1, 1)]),
        loot("loot_slime_elite", [("mat_slime_gel", 1, 2, 3)], [("ingot_copper", 10, 1, 1), ("unique_frontier_charm", 1, 1, 1)]),
        loot("loot_bandit_basic", [("mat_scout_token", 1, 1, 1)], [("mat_worn_supply_pouch", 16, 1, 1), ("ingot_copper", 8, 1, 1), ("weapon_copper_sword", 2, 1, 1), ("unique_frontier_charm", 1, 1, 1)]),
        loot("loot_wildlife_basic", [("mat_tough_hide", 1, 1, 1)], [("mat_boar_tusk", 20, 1, 1), ("log_softwood", 8, 1, 2)]),
        loot("loot_thornling", [("mat_thorn_fiber", 1, 1, 2)], [("mat_verdant_essence", 10, 1, 1)]),
        loot("loot_wolf", [("mat_wolf_pelt", 1, 1, 1)], [("mat_wolf_fang", 18, 1, 1)]),
        loot("loot_crawler", [("mat_crawler_chitin", 1, 1, 1)], [("mat_cave_dust", 20, 1, 2)]),
        loot("loot_mountain_wolf", [("mat_mountain_pelt", 1, 1, 1)], [("mat_wolf_fang", 18, 1, 1)]),
        loot("loot_golem", [("mat_golem_fragment", 1, 1, 2)], [("mat_stone_core", 8, 1, 1)]),
        loot("loot_ruin_stalker", [("mat_ruin_fragment", 1, 1, 1)], [("mat_tarnished_token", 16, 1, 1)]),
        loot("loot_sentinel", [("mat_sentinel_plate", 1, 1, 1)], [("mat_ancient_dust", 16, 1, 1)]),
        loot("loot_corrupted_guardian", [("mat_corrupted_essence", 1, 1, 1)], [("mat_guardian_fragment", 14, 1, 1)]),
        loot("loot_wraith", [("mat_wraith_essence", 1, 1, 1)], [("mat_faded_memory", 12, 1, 1)]),
        loot("loot_ashen_brute", [("mat_brute_hide", 1, 1, 1)], [("mat_ember_fragment", 16, 1, 1)]),
        loot("loot_ember_wraith", [("mat_ember_essence", 1, 1, 1)], [("mat_wraith_memory", 12, 1, 1)]),
        loot("loot_corrupted_beast", [("mat_corrupted_hide", 1, 1, 1)], [("mat_beast_claw", 16, 1, 1)]),
        loot("loot_champion", [("mat_champion_mark", 1, 1, 1)], [("mat_ancient_alloy_fragment", 12, 1, 1)]),
        loot("loot_grove_guardian", [("mat_guardian_bark", 1, 1, 1)], [("log_elderwood", 10, 1, 2)]),
        loot("loot_mine_warden", [("mat_warden_core", 1, 1, 1)], [("ore_iron", 10, 1, 2)]),
        loot("loot_ruin_keeper", [("mat_keeper_sigil", 1, 1, 1)], [("mat_relic_fragment", 8, 1, 1)]),
        loot("loot_sanctum_warden", [("mat_sanctum_shard", 1, 2, 3), ("mat_ancient_alloy_fragment", 1, 1, 1)], [("quest_recipe_fragment", 10, 1, 1)]),
        loot("loot_boss_placeholder", [("ingot_iron", 1, 2, 3)], [("unique_frontier_charm", 5, 1, 1), ("armour_copper_chest", 10, 1, 1)]),
        loot("loot_dungeon_trash", [("mat_sanctum_shard", 1, 1, 1)], [("consumable_healing_salve", 12, 1, 1), ("mat_relic_fragment", 3, 1, 1)]),
        loot("loot_boss_bound_warden", [("ingot_iron", 1, 2, 3), ("mat_guardian_core", 1, 1, 1), ("mat_sanctum_shard", 1, 2, 4)], [("quest_recipe_fragment", 8, 1, 1), ("unique_frontier_charm", 4, 1, 1)]),
        loot("loot_event_muster", [], [("consumable_healing_salve", 16, 1, 2), ("ingot_iron", 4, 1, 1), ("unique_frontier_charm", 2, 1, 1)]),
        loot("loot_event_lock_surge", [("ingot_iron", 1, 1, 1), ("mat_colossus_bark", 1, 1, 1)], [("mat_colossus_core", 6, 1, 1), ("unique_frontier_charm", 3, 1, 1)]),
    ]
    text = '''--!strict
--[[
	Server-side loot tables. Clients never roll these.
]]

export type LootEntry = {
	definitionId: string,
	weight: number,
	minQuantity: number,
	maxQuantity: number,
	rarity: string?,
	valuable: boolean?,
	collectionId: string?,
	pityKey: string?,
	pityThreshold: number?,
}

export type LootTable = {
	id: string,
	entries: { LootEntry },
	guaranteed: { LootEntry }?,
}

local LootTables = {}

LootTables.ById = {
''' + "\n".join(tables) + '''
} :: { [string]: LootTable }

function LootTables.get(id: string): LootTable?
	return LootTables.ById[id]
end

function LootTables.isValid(id: string): boolean
	return LootTables.ById[id] ~= nil
end

return LootTables
'''
    (DEF / "LootTables.luau").write_text(text, encoding="utf-8")


if __name__ == "__main__":
    write_recipes()
    write_enemies()
    write_loot()
    print("wrote recipes, enemies, loot")
