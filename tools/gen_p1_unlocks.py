from pathlib import Path

p = Path(r"D:\Forgotten_Frontier\src\shared\definitions\Unlocks.luau")
text = p.read_text(encoding="utf-8")
recipes = [
    "recipe_refine_tin", "recipe_refine_steel", "recipe_refine_silver", "recipe_refine_gold", "recipe_refine_azure",
    "recipe_refine_starsteel", "recipe_refine_emberstone", "recipe_refine_ancient", "recipe_sanctum_ancient_alloy",
    "recipe_guardian_core_inlay", "recipe_colossus_bark_component", "recipe_steel_pickaxe", "recipe_masterwork_pickaxe",
    "recipe_iron_axe", "recipe_steel_axe", "recipe_masterwork_axe", "recipe_iron_rod", "recipe_steel_rod", "recipe_masterwork_rod",
    "recipe_gathering_snack", "recipe_advanced_bait", "recipe_dungeon_supply", "recipe_relic_warden_chest", "recipe_relic_explorer_accessory",
]
for key in ("frontier", "veteran", "relic"):
    for piece in ("helmet", "chest", "legs", "boots", "bracelet", "ring", "sword", "greatsword", "bow", "staff"):
        recipes.append(f"recipe_{key}_{piece}")
nodes = [
    "node_stone_deposit_01", "node_coal_seam_01", "node_tin_vein_01", "node_lumen_cluster_01", "node_silver_vein_01",
    "node_gold_vein_01", "node_azure_cluster_01", "node_starsteel_vein_01", "node_emberstone_deposit_01", "node_ancient_crystal_01",
    "node_birch_tree_01", "node_bark_tree_01", "node_elderwood_tree_01", "node_silverwood_tree_01", "node_heartwood_tree_01", "node_emberwood_tree_01",
]
spots = [
    "spot_haven_dock", "spot_reed_bank", "spot_library_pool", "spot_ashen_lake", "spot_starwater_pool",
]
lines = []
for rid in recipes:
    lines.append(f'\t{rid} = {{ id = "{rid}", displayName = "{rid}", kind = "Recipe", targetId = "{rid}" }},')
for nid in nodes:
    lines.append(f'\t{nid} = {{ id = "{nid}", displayName = "{nid}", kind = "Node", targetId = "{nid}" }},')
for sid in spots:
    lines.append(f'\t{sid} = {{ id = "{sid}", displayName = "{sid}", kind = "Spot", targetId = "{sid}" }},')
needle = '\tunlock_smith_refining_badge = { id = "unlock_smith_refining_badge", displayName = "Refining", kind = "Flag", targetId = nil },\n} :: { [string]: UnlockDef }'
insert = '\tunlock_smith_refining_badge = { id = "unlock_smith_refining_badge", displayName = "Refining", kind = "Flag", targetId = nil },\n' + "\n".join(lines) + "\n} :: { [string]: UnlockDef }"
if needle not in text:
    raise SystemExit("unlock needle missing")
p.write_text(text.replace(needle, insert), encoding="utf-8")
print("unlocks", len(recipes) + len(nodes) + len(spots))
