"""Write Prompt 1 geography plan image and location manifest.

Planning drawing only. Does not touch Roblox Studio.
"""

from __future__ import annotations

import csv
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(r"D:\Forgotten_Frontier")
PLAN_PNG = ROOT / "docs" / "terrain-screenshots" / "geography_plan_prompt1.png"
MANIFEST = ROOT / "WORLD_LOCATION_MANIFEST.csv"

X0, X1 = -2100, 2100
Z0, Z1 = -900, 4300
SCALE = 0.22
PAD = 78

W = int((X1 - X0) * SCALE) + PAD * 2
H = int((Z1 - Z0) * SCALE) + PAD * 2 + 48


def xz(x: float, z: float) -> tuple[int, int]:
    px = PAD + int((x - X0) * SCALE)
    py = PAD + int((Z1 - z) * SCALE)
    return px, py


def poly(draw: ImageDraw.ImageDraw, pts: list[tuple[float, float]], fill, outline=None, width=2):
    pix = [xz(x, z) for x, z in pts]
    draw.polygon(pix, fill=fill, outline=outline)
    if outline:
        draw.line(pix + [pix[0]], fill=outline, width=width)


def dist(a: tuple[float, float], b: tuple[float, float]) -> float:
    return ((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2) ** 0.5


def path_len(pts: list[tuple[float, float]]) -> float:
    return sum(dist(pts[i], pts[i + 1]) for i in range(len(pts) - 1))


LAND = [
    (-180, -620),
    (-620, -540),
    (-1080, -360),
    (-1420, -80),
    (-1580, 280),
    (-1520, 640),
    (-1280, 980),
    (-980, 1280),
    (-760, 1560),
    (-620, 1880),
    (-560, 2280),
    (-520, 2680),
    (-500, 3080),
    (-460, 3400),
    (-280, 3680),
    (-80, 3860),
    (80, 3920),
    (260, 3780),
    (420, 3480),
    (500, 3120),
    (540, 2720),
    (580, 2320),
    (640, 1920),
    (760, 1520),
    (980, 1180),
    (1280, 860),
    (1480, 480),
    (1540, 160),
    (1460, -120),
    (1120, -380),
    (680, -520),
    (240, -600),
]

WATERS = [
    (
        [(-70, -430), (50, -445), (110, -360), (40, -290), (-80, -310), (-130, -380)],
        (70, 120, 150),
    ),
    (
        [
            (-1080, -80),
            (-980, -180),
            (-820, -210),
            (-660, -140),
            (-620, -20),
            (-700, 90),
            (-860, 110),
            (-1020, 40),
        ],
        (70, 120, 150),
    ),
    ([(560, 20), (640, 80), (700, 180), (660, 280), (600, 220), (540, 120)], (70, 130, 160)),
    ([(180, 2320), (250, 2300), (290, 2360), (230, 2420), (170, 2380)], (80, 130, 145)),
    ([(-80, 3360), (40, 3340), (140, 3440), (80, 3560), (-60, 3580), (-160, 3480)], (60, 90, 110)),
]

ROUTES = {
    "haven_greenveil": [(0, 0), (-180, 70), (-360, 120), (-460, 140)],
    "haven_ironridge": [(0, 0), (40, -50), (160, -10), (280, 50), (380, 80), (460, 100)],
    "greenveil_wayfarer": [
        (-460, 140),
        (-620, 280),
        (-780, 420),
        (-640, 780),
        (-280, 1180),
        (-40, 1460),
        (60, 1680),
    ],
    "ironridge_wayfarer": [
        (460, 100),
        (620, 240),
        (780, 420),
        (640, 780),
        (360, 1180),
        (180, 1460),
        (60, 1680),
    ],
    "wayfarer_ruins": [(60, 1680), (20, 1760), (90, 1860), (20, 1980), (0, 2140)],
    "rootbound": [(-1040, 680), (-860, 980), (-620, 1420), (-420, 1880), (-240, 2280)],
    "repaired_bridge": [(980, 520), (860, 980), (640, 1480), (420, 1960), (260, 2380)],
    "ruins_loop": [(0, 2140), (-240, 2340), (0, 2620), (260, 2380), (20, 2140)],
    "ruins_ashen": [(0, 2620), (10, 2780), (20, 2920)],
    "ashen_dungeon": [(20, 2920), (-80, 3120), (40, 3300), (0, 3460), (40, 3600), (20, 3720)],
}

# Planned placements: id, kind, region, subarea, x, y, z, live_x, live_y, live_z, notes
ROWS: list[tuple] = []


def add(stable_id, kind, region, subarea, x, y, z, live, notes=""):
    lx = ly = lz = ""
    if live:
        lx, ly, lz = live
    ROWS.append((stable_id, kind, region, subarea, x, y, z, lx, ly, lz, "migrate", notes))


def build_rows() -> None:
    add("spawn_hub", "spawn", "hub", "arrival", 0, 18.4, -80, (0, 19.2, -70), "Keep one SpawnLocation")
    add("checkpoint_hub", "checkpoint", "hub", "plaza", 0, 18.4, -40, (0, 19.4, -40))
    add("checkpoint_softwood", "checkpoint", "greenveil", "outerwood", -460, 18.6, 140, (-520, 21.9, 180), "Display Softwood Verge / Outerwood")
    add("checkpoint_lanternmere", "checkpoint", "greenveil", "silvermere", -700, 12.4, -20, (-732, 14.2, -40), "Display Lanternmere Pier / Silvermere")
    add("checkpoint_copperdeep", "checkpoint", "ironridge", "lower_pass", 460, 20.4, 100, (464.2, 26.5, 80), "Display Copperdeep Camp / Lower Pass")
    add("checkpoint_outpost", "checkpoint", "outpost", "wayfarer", 60, 22.4, 1680, (20, 19.4, 1220))
    add("checkpoint_oldwatch", "checkpoint", "ruins", "causeway", 20, 20.4, 2140, (0, 24.2, 2183.7), "Display Oldwatch Gate / Broken Causeway")
    add("checkpoint_ashenwilds", "checkpoint", "ashenwilds", "ashen_trail", 20, 18.4, 2920, (126, 14.3, 3385.7))
    add("checkpoint_dungeon", "checkpoint", "dungeon", "gate", 20, 18.6, 3720, (0, 22.5, 4020))

    add("craft_forge_01", "interact", "hub", "blacksmith", -190, 18.2, -16, (-200, 23.3, -8), "Keep Anvil child")
    add("merchant_frontier_blockout", "interact", "hub", "market", 188, 18.2, -8, None, "DefinitionId merchant_frontier_01")
    add("storage_bank_kiosk", "interact", "hub", "storage", 208, 18.2, 28, None)
    add("marketplace_kiosk", "interact", "hub", "market", 168, 18.2, 18, None)
    add("quest_board", "interact", "hub", "hall", -48, 18.2, 32, None)
    add("contract_board", "interact", "hub", "hall", -28, 18.2, 32, None)
    add("landmark_hub_beacon", "landmark", "hub", "plaza", 0, 18.6, 6, (0, 19.9, 6), "Keep TownBeacon_PH name")
    add("RegionGateMarker", "marker", "hub", "north_exit", 0, 18.4, 168, None, "WorldController compass fallback")
    add("craft_forge_oldwatch", "interact", "ruins", "library", 248, 22.2, 2368, None)
    add("merchant_outpost_stall", "interact", "outpost", "wayfarer", 78, 22.2, 1692, None)
    add("dungeon_gate", "interact", "dungeon", "gate", 20, 22.4, 3720, (0, 27.2, 4020), "Keep DungeonGateTalk_PH and TalkId")

    add("shortcut_softwood", "shortcut", "greenveil", "deepwood", -700, 22.4, 520, (-640, 23.3, 520), "Keep ShortcutId and matching DiscoverId stone")
    add("shortcut_lanternmere", "shortcut", "greenveil", "silvermere", -860, 12.2, -20, (-820, 12.4, -40), "Keep ShortcutId and matching DiscoverId stone")
    add("shortcut_copperdeep", "shortcut", "ironridge", "old_mines", 720, 16.4, 200, (762, 12.6, 160), "Old Mine Lift terrain approach; keep DiscoverId stone")
    add("shortcut_oldwatch", "shortcut", "ruins", "depths", 0, 16.4, 2580, (0, 30.1, 2764), "Keep ShortcutId and matching DiscoverId stone")
    add("shortcut_rootbound", "discovery", "greenveil", "grove", -980, 20.4, 760, (-820, 24.1, 680), "Hidden passage terrain only")
    add("shortcut_repaired_bridge", "discovery", "ironridge", "upper_ridge", 860, 36.4, 980, (780, 23.4, 1760), "Future bridge; terrain approaches only")
    add("shortcut_ancient_seal", "discovery", "ruins", "depths", 10, 16.4, 2760, (20, 21.5, 2960))

    nodes = [
        ("mine_copper_vein_01", "node_copper_vein_01", "hub", "approach", -28, 18.4, 24, (-28, 19.9, 18)),
        ("mine_copper_vein_02", "node_copper_vein_01", "ironridge", "lower_pass", 340, 20.4, 90, (280, 25.9, 80)),
        ("mine_copper_vein_03", "node_copper_vein_01", "ironridge", "old_mines", 680, 16.4, 210, (719, 10.3, 160)),
        ("mine_copper_rare_01", "node_copper_vein_rare", "ironridge", "upper_ridge", 940, 48.4, 460, (918, 51.6, 200)),
        ("mine_stone_01", "node_stone_deposit_01", "greenveil", "outerwood", -500, 18.6, 120, (-560, 23.8, 140)),
        ("mine_coal_01", "node_coal_seam_01", "greenveil", "outerwood", -540, 18.8, 160, (-600, 25, 120)),
        ("node_iron_vein_blockout", "node_iron_vein_01", "ironridge", "old_mines", 720, 16.2, 230, (762, 10.6, 180)),
        ("mine_iron_vein_02", "node_iron_vein_01", "ironridge", "old_mines", 760, 14.4, 260, (804, 6.6, 220)),
        ("mine_tin_01", "node_tin_vein_01", "ironridge", "old_mines", 700, 15.4, 190, (733, 7.9, 140)),
        ("mine_lumen_01", "node_lumen_cluster_01", "ironridge", "old_mines", 740, 14.8, 180, (705, 7.8, 120)),
        ("mine_silver_01", "node_silver_vein_01", "ironridge", "upper_ridge", 1020, 54.4, 540, (1003, 54.8, 300)),
        ("mine_gold_01", "node_gold_vein_01", "ironridge", "upper_ridge", 1060, 52.4, 580, (1045, 53.2, 340)),
        ("mine_azure_01", "node_azure_cluster_01", "ironridge", "deep_veins", 860, 12.4, 40, (1088, 51.1, 380)),
        ("mine_starsteel_01", "node_starsteel_vein_01", "ashenwilds", "ember_caves", -200, 12.4, 3160, (200, 7.6, 3520)),
        ("mine_emberstone_01", "node_emberstone_deposit_01", "ashenwilds", "ember_caves", -240, 12.2, 3200, (40, 7.6, 3480)),
        ("mine_ancient_01", "node_ancient_crystal_01", "ashenwilds", "ember_caves", -180, 12.6, 3220, (288, 11.2, 3600)),
        ("node_softwood_blockout", "node_softwood_tree_01", "greenveil", "outerwood", -400, 18.6, 120, (-440, 24.6, 140)),
        ("chop_softwood_02", "node_softwood_tree_01", "greenveil", "outerwood", -440, 18.8, 170, (-500, 25.2, 220)),
        ("chop_softwood_03", "node_softwood_tree_01", "greenveil", "outerwood", -500, 19.0, 210, (-560, 25.9, 300)),
        ("node_oak_blockout", "node_oak_tree_01", "greenveil", "deepwood", -640, 21.4, 340, (-640, 27, 360)),
        ("chop_oak_02", "node_oak_tree_01", "greenveil", "deepwood", -700, 22.0, 380, (-700, 27.3, 400)),
        ("chop_birch_01", "node_birch_tree_01", "greenveil", "deepwood", -760, 22.4, 430, (-730, 25.3, 420)),
        ("chop_bark_01", "node_bark_tree_01", "greenveil", "deepwood", -800, 22.2, 470, (-780, 24.8, 450)),
        ("chop_hollow_01", "node_hollow_tree_01", "greenveil", "deepwood", -780, 21.8, 500, (-760, 24.4, 440)),
        ("chop_blessed_01", "node_blessed_tree_01", "greenveil", "grove", -960, 20.6, 640, (-860, 28.3, 480)),
        ("chop_ancient_01", "node_ancient_tree_01", "greenveil", "grove", -1040, 20.4, 680, (-900, 29.5, 520)),
        ("chop_elderwood_01", "node_elderwood_tree_01", "greenveil", "grove", -1080, 21.0, 720, (-940, 37.9, 560)),
        ("chop_silverwood_01", "node_silverwood_tree_01", "greenveil", "grove", -1120, 21.4, 760, (-1000, 32.6, 620)),
        ("chop_corrupted_01", "node_corrupted_tree_01", "greenveil", "grove", -1100, 20.8, 800, (-1020, 29.7, 650)),
        ("chop_heartwood_01", "node_heartwood_tree_01", "ashenwilds", "cindered_grove", 240, 16.4, 3220, (-1040, 29, 680)),
        ("chop_emberwood_01", "node_emberwood_tree_01", "ashenwilds", "ashen_trail", -40, 18.2, 3000, (-40, 27.9, 3320)),
        ("fish_haven_01", "spot_haven_dock", "hub", "cove", 18, 8.4, -360, (16, 6.8, -430)),
        ("spot_pond_blockout", "spot_pond_01", "greenveil", "silvermere", -760, 8.6, -40, (-748, 10.5, -72)),
        ("fish_pond_02", "spot_pond_01", "greenveil", "silvermere", -840, 8.4, -60, (-820, 6.4, -90)),
        ("fish_greenveil_01", "spot_greenveil_stream", "greenveil", "outerwood", -560, 12.4, 80, (-610, 24.3, 80)),
        ("fish_silvermere_01", "spot_silvermere_dock", "greenveil", "silvermere", -700, 10.4, -8, (-732, 12.1, -48)),
        ("spot_lake_blockout", "spot_lake_deep_01", "greenveil", "silvermere", -860, 8.2, 20, (-800, 6.4, 20)),
        ("fish_lake_02", "spot_lake_deep_01", "greenveil", "silvermere", -900, 8.2, 40, (-840, 7.7, 40)),
        ("fish_reed_01", "spot_reed_bank", "greenveil", "silvermere", -680, 9.2, 20, (-700, 9.5, 20)),
        ("fish_waterfall_01", "spot_waterfall_inlet", "greenveil", "silvermere", -920, 10.4, -80, (-860, 6.4, 40)),
        ("fish_island_01", "spot_island_pool", "greenveil", "silvermere", -800, 8.4, 10, (-760, 6.4, 0)),
        ("fish_ironridge_01", "spot_ironridge_river", "ironridge", "lower_pass", 620, 10.4, 140, (680, 6.9, 40)),
        ("fish_library_01", "spot_library_pool", "ruins", "library", 230, 16.4, 2360, (176, 24.8, 2524)),
        ("fish_hollow_01", "spot_hollow_depths", "ruins", "depths", 0, 8.4, 2620, (0, 39.3, 2780)),
        ("fish_ruins_01", "spot_ruins_hidden", "ruins", "temple", 90, 12.4, 2480, (90, 20.5, 2720)),
        ("fish_ashen_01", "spot_ashen_lake", "ashenwilds", "basin", 0, 8.4, 3460, (0, 6.6, 3600)),
        ("fish_basin_01", "spot_basin_inlet", "ashenwilds", "basin", -70, 8.4, 3440, (-70, 6.6, 3580)),
        ("fish_starwater_01", "spot_starwater_pool", "ashenwilds", "basin", 90, 8.4, 3480, (90, 6.6, 3620)),
    ]
    for interact_id, def_id, region, sub, x, y, z, live in nodes:
        add(interact_id, "resource", region, sub, x, y, z, live, f"DefinitionId={def_id}; keep Body/Anvil/Foliage children")

    enemies = [
        ("Spawn_Softwood_Boar_A", "enemy_wildlife_basic", "greenveil", "outerwood", -480, 18.6, 200, (-500, 21.7, 240)),
        ("Spawn_Softwood_Boar_B", "enemy_wildlife_basic", "greenveil", "deepwood", -740, 22.0, 400, (-700, 23.5, 400)),
        ("Spawn_Softwood_Boar_C", "enemy_wildlife_basic", "greenveil", "grove", -1080, 20.8, 740, (-980, 28.1, 640)),
        ("Spawn_Softwood_Thornling", "mob_thornling", "greenveil", "deepwood", -720, 22.0, 390, (-680, 24.6, 380)),
        ("Spawn_Softwood_Wolf", "mob_forest_wolf", "greenveil", "deepwood", -840, 22.4, 500, (-820, 24.5, 480)),
        ("Spawn_Softwood_GroveGuardian", "mob_grove_guardian", "greenveil", "grove", -1040, 20.6, 700, (-1000, 27.4, 640)),
        ("Spawn_Lantern_Slime_A", "enemy_slime_basic", "greenveil", "silvermere", -860, 12.2, 40, (-800, 6.4, 20)),
        ("Spawn_Lantern_Slime_B", "enemy_slime_basic", "greenveil", "silvermere", -920, 12.0, 60, (-860, 6.4, 40)),
        ("Spawn_Copper_Slime_A", "enemy_slime_basic", "ironridge", "lower_pass", 560, 22.0, 140, (620, 47.8, 100)),
        ("Spawn_Copper_Slime_B", "enemy_slime_basic", "ironridge", "old_mines", 740, 16.0, 220, (780, 13.4, 160)),
        ("Spawn_Copper_Crawler", "mob_cave_crawler", "ironridge", "old_mines", 760, 14.4, 200, (740, 6.9, 140)),
        ("Spawn_Copper_MountainWolf", "mob_mountain_wolf", "ironridge", "upper_ridge", 940, 48.4, 480, (900, 54.6, 220)),
        ("Spawn_Copper_Golem", "mob_rock_golem", "ironridge", "deep_veins", 880, 12.4, 20, (980, 53.8, 280)),
        ("Spawn_Copper_Elite", "enemy_slime_elite", "ironridge", "upper_ridge", 1040, 52.0, 560, (1040, 52.3, 320)),
        ("Spawn_Copper_MineWarden", "mob_mine_warden", "ironridge", "upper_ridge", 1100, 50.4, 620, (1120, 46, 380)),
        ("Spawn_Oldwatch_Boar", "enemy_wildlife_basic", "ruins", "causeway", 80, 20.0, 2200, (64, 22, 2246)),
        ("Spawn_Oldwatch_Stalker", "mob_ruin_stalker", "ruins", "causeway", 60, 20.0, 2220, (64, 22, 2246)),
        ("Spawn_Oldwatch_Bandit_A", "enemy_bandit_basic", "ruins", "temple", -160, 14.0, 2360, (128, 21.9, 2360)),
        ("Spawn_Oldwatch_Bandit_C", "enemy_bandit_basic", "ruins", "temple", -200, 13.6, 2400, (192, 21.7, 2391)),
        ("Spawn_Oldwatch_Wraith", "mob_hollow_wraith", "ruins", "library", 180, 22.0, 2420, (-96, 12.1, 2474)),
        ("Spawn_Oldwatch_Bandit_B", "enemy_bandit_basic", "ruins", "temple", -120, 12.4, 2440, (-160, 5.8, 2515)),
        ("Spawn_Oldwatch_Sentinel", "mob_ancient_sentinel", "ruins", "library", 220, 22.2, 2460, (160, 22.9, 2619)),
        ("Spawn_Oldwatch_Guardian", "mob_corrupted_guardian", "ruins", "depths", -80, 10.4, 2600, (-128, 21.8, 2723)),
        ("Spawn_Oldwatch_RuinKeeper", "mob_ruin_keeper", "ruins", "depths", 40, 10.2, 2660, (96, 20.9, 2860)),
        ("Spawn_Ashen_Brute", "mob_ashen_brute", "ashenwilds", "ashen_trail", 40, 18.0, 3040, (40, 13.3, 3380)),
        ("Spawn_Ashen_Beast", "mob_corrupted_beast", "ashenwilds", "cindered_grove", 200, 16.4, 3180, (80, 8.8, 3440)),
        ("Spawn_Ashen_EmberWraith", "mob_ember_wraith", "ashenwilds", "ember_caves", -180, 12.2, 3180, (-40, 6.6, 3480)),
        ("Spawn_Ashen_Champion", "mob_ancient_champion", "ashenwilds", "basin", 20, 12.4, 3500, (27, 6.6, 3665)),
        ("Spawn_DungeonApproach_Acolyte", "mob_corrupted_acolyte", "dungeon", "approach", 50, 18.4, 3660, (50, 19.9, 3940)),
        ("Spawn_DungeonApproach_Warden", "mob_sanctum_warden", "dungeon", "approach", -40, 18.4, 3660, (-50, 20.5, 3940)),
    ]
    for name, def_id, region, sub, x, y, z, live in enemies:
        add(name, "enemy_spawn", region, sub, x, y, z, live, f"EnemyDefinitionId={def_id}; reseat Y after sculpt")

    discoveries = [
        ("collect_haven_old_tree", "hub", "plaza", 18, 18.4, 14, (18, 19.6, 14)),
        ("lore_first_settlement", "hub", "plaza", -16, 18.4, 8, (-16, 19.9, 8)),
        ("region_forgotten_frontier", "hub", "north_exit", 0, 18.8, 180, (0, 24.8, 200)),
        ("secret_region_overlook", "hub", "shoulder", 40, 22.4, 200, (0, 24.1, 240)),
        ("journal_softwood_1", "greenveil", "outerwood", -500, 18.8, 180, (-540, 23.3, 200)),
        ("collect_softwood_charm", "greenveil", "deepwood", -660, 21.6, 360, (-640, 24.2, 360)),
        ("collect_greenveil_camp", "greenveil", "outerwood", -460, 18.6, 160, (-520, 22.8, 180)),
        ("quest_side_hollow_tree", "greenveil", "deepwood", -780, 21.8, 500, (-760, 21.6, 440)),
        ("collect_greenveil_shrine", "greenveil", "grove", -1020, 20.4, 660, (-900, 26.7, 520)),
        ("landmark_softwood_twins", "greenveil", "grove", -1080, 21.0, 740, (-980, 29.1, 640)),
        ("chest_softwood_hidden", "greenveil", "grove", -1120, 20.8, 780, (-1020, 26.3, 660)),
        ("journal_lanternmere_1", "greenveil", "silvermere", -700, 12.6, 0, (-732, 17.1, -20)),
        ("collect_silvermere_marker", "greenveil", "silvermere", -700, 12.4, -20, (-732, 15.1, -40)),
        ("landmark_lantern_pier", "greenveil", "silvermere", -700, 12.4, -20, (-732, 15.1, -40)),
        ("collect_lanternmere_shell", "greenveil", "silvermere", -900, 10.4, 40, (-840, 8.7, 40)),
        ("chest_lanternmere_hidden", "greenveil", "silvermere", -940, 10.2, 20, (-860, 7.4, 10)),
        ("journal_copperdeep_1", "ironridge", "lower_pass", 480, 20.6, 110, (480, 28.1, 90)),
        ("collect_ironridge_ledger", "ironridge", "lower_pass", 450, 20.4, 100, (450, 26.1, 80)),
        ("landmark_copper_shaft", "ironridge", "old_mines", 700, 16.4, 220, (720, 26.8, 180)),
        ("chest_copperdeep_hidden", "ironridge", "upper_ridge", 940, 48.4, 460, (918, 51.6, 200)),
        ("collect_copperdeep_crystal", "ironridge", "deep_veins", 860, 12.4, 40, (1088, 51.1, 380)),
        ("collect_ironridge_overlook", "ironridge", "upper_ridge", 980, 58.4, 560, (920, 55.1, 520)),
        ("collect_ironridge_vein", "ironridge", "upper_ridge", 1080, 50.4, 600, (1100, 48.3, 360)),
        ("landmark_outpost", "outpost", "wayfarer", 60, 22.4, 1680, (20, 20.3, 1220)),
        ("lore_old_outpost", "outpost", "wayfarer", 44, 22.4, 1668, (4, 20.8, 1200)),
        ("lore_ancient_seal", "ruins", "causeway", 20, 20.4, 2060, (0, 23.7, 2080)),
        ("collect_ruins_causeway", "ruins", "causeway", 20, 20.4, 2140, (0, 25, 2140)),
        ("lore_regional_guardian", "ruins", "temple", -40, 16.4, 2280, (0, 22.9, 2300)),
        ("journal_oldwatch_1", "ruins", "temple", -180, 14.4, 2340, (20, 20, 2400)),
        ("collect_ruins_library", "ruins", "library", 250, 22.4, 2380, (176, 25.8, 2524)),
        ("collect_oldwatch_seal", "ruins", "temple", -220, 12.4, 2360, (128, 20.6, 2515)),
        ("collect_ruins_temple", "ruins", "temple", -240, 12.4, 2340, (-180, 6.7, 2500)),
        ("landmark_oldwatch_tower", "ruins", "depths", 20, 16.4, 2540, (40, 17.3, 2680)),
        ("chest_oldwatch_hidden", "ruins", "depths", 50, 10.4, 2640, (70, 21, 2800)),
        ("lore_lost_expedition", "ashenwilds", "ashen_trail", 20, 18.4, 3000, (20, 23.1, 3280)),
        ("collect_ashen_expedition", "ashenwilds", "ashen_trail", 48, 18.2, 2980, (72, 20.9, 3257)),
        ("lore_ashen_change", "ashenwilds", "cindered_grove", 220, 16.4, 3200, (60, 11.7, 3400)),
        ("collect_ashen_basin", "ashenwilds", "basin", -20, 10.4, 3460, (-20, 7.6, 3600)),
        ("lore_ruins_dungeon", "dungeon", "approach", 20, 18.4, 3600, (20, 22, 3860)),
        ("dungeon_oldwatch_entrance", "dungeon", "gate", 20, 18.6, 3720, (0, 23.4, 4020)),
        ("lore_sanctum_purpose", "dungeon", "gate", 32, 18.6, 3736, (10, 24.3, 4040)),
    ]
    for discover_id, region, sub, x, y, z, live in discoveries:
        add(discover_id, "discovery", region, sub, x, y, z, live, "Keep DiscoverId; not DiscoveryId")

    npcs = [
        ("npc_guide_mara", "hub", "plaza", 8, 18.4, -8, (8, 4, -8)),
        ("npc_smith_brann", "hub", "blacksmith", -186, 18.2, -12, (-210, 4, -10)),
        ("npc_merchant_lira", "hub", "market", 186, 18.2, -10, (210, 4, -10)),
        ("npc_warden_rook", "hub", "north_exit", 0, 18.4, 48, (0, 4, 42)),
        ("npc_miner_tess", "ironridge", "lower_pass", 472, 20.4, 112, (468, 16, 88)),
        ("npc_woodcutter_ash", "greenveil", "outerwood", -468, 18.6, 156, (-520, 16, 192)),
        ("npc_fisher_nel", "greenveil", "silvermere", -708, 12.4, -12, (-764, 10, -40)),
        ("npc_scout_sela", "outpost", "wayfarer", 48, 22.4, 1688, (32, 14, 1220)),
        ("npc_archivist_orin", "hub", "hall", -52, 18.4, 24, (-48, 4, 24)),
        ("ambient_town_a", "hub", "plaza", 18, 18.4, 8, (18, 4, 8)),
        ("ambient_town_b", "hub", "market", 176, 18.2, 8, (196, 4, 6)),
        ("ambient_miner", "ironridge", "lower_pass", 448, 20.2, 88, (452, 16, 68)),
        ("ambient_guard", "hub", "north_exit", 10, 18.4, 56, (10, 4, 52)),
        ("npc_rowan_instructor", "hub", "training", -28, 18.4, 36, (-24, 4, 28)),
        ("npc_captain_orrin", "outpost", "wayfarer", 72, 22.4, 1696, (12, 14, 1232)),
        ("npc_hobb_quartermaster", "hub", "storage", 212, 18.2, 22, (232, 4, 18)),
        ("npc_kael_scout", "ruins", "causeway", 36, 20.2, 2088, (24, 16, 2320),),
        ("ambient_fisher", "greenveil", "silvermere", -724, 12.2, -28, (-756, 10, -56)),
        ("ambient_woodcutter", "greenveil", "outerwood", -448, 18.6, 132, (-508, 16, 168)),
        ("ambient_smith_apprentice", "hub", "blacksmith", -174, 18.2, 0, (-198, 4, 4)),
        ("ambient_scholar", "hub", "hall", -36, 18.4, 18, (-36, 4, 18)),
        ("ambient_outpost", "outpost", "wayfarer", 40, 22.4, 1664, (24, 14, 1208)),
        ("ambient_traveler", "hub", "plaza", 22, 18.4, -4, (22, 4, -4)),
        ("ambient_child_placeholder", "hub", "plaza", -6, 18.4, 14, (-6, 4, 14)),
        ("ambient_ridge_miner", "ironridge", "lower_pass", 492, 20.6, 120, (488, 16, 96)),
    ]
    for npc_id, region, sub, x, y, z, live in npcs:
        add(npc_id, "npc", region, sub, x, y, z, live, "Update Npcs.luau x/y/z; quest visits use catalog Y")

    add("SafeZone_Hub", "safe_zone", "hub", "haven", 0, 28, -20, None, "Planned size ~420 x 70 x 480; must not swallow Outerwood")
    add("SafeZone_Outpost", "safe_zone", "outpost", "wayfarer", 60, 30, 1680, None, "Compact pad, not a region-wide suppress")
    add("EventMarker_PH", "event", "ashenwilds", "basin", 0, 12.4, 3460, (420, 14, 2100), "Replace EventService hardcoded coords")
    add("dungeon_interior_origin", "instance", "dungeon", "sanctum", 0, 80, 8200, (0, 80, 8200), "Keep isolated from overworld; rebuild interior to 500x700")


def write_manifest() -> None:
    build_rows()
    MANIFEST.parent.mkdir(parents=True, exist_ok=True)
    with MANIFEST.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.writer(fh)
        writer.writerow(
            [
                "stable_id",
                "kind",
                "region",
                "subarea",
                "planned_x",
                "planned_y",
                "planned_z",
                "live_x",
                "live_y",
                "live_z",
                "disposition",
                "notes",
            ]
        )
        writer.writerows(ROWS)
    docs_copy = ROOT / "docs" / "WORLD_LOCATION_MANIFEST.csv"
    docs_copy.write_text(MANIFEST.read_text(encoding="utf-8"), encoding="utf-8")
    print(f"wrote {MANIFEST} rows={len(ROWS)}")


def write_plan() -> None:
    img = Image.new("RGB", (W, H), (236, 232, 220))
    draw = ImageDraw.Draw(img)
    poly(draw, LAND, fill=(168, 176, 142), outline=(70, 78, 62), width=3)
    for pts, color in WATERS:
        poly(draw, pts, fill=color, outline=(30, 60, 80), width=1)

    labels = [
        (0, -80, "FRONTIER HAVEN"),
        (-980, 240, "GREENVEIL WOODS"),
        (980, 280, "IRONRIDGE PASS"),
        (140, 1680, "WAYFARER'S REST"),
        (-80, 2200, "FORGOTTEN RUINS"),
        (-40, 3080, "ASHENWILDS"),
        (80, 3780, "DUNGEON GATE"),
        (-980, -40, "Silvermere"),
        (-1180, 700, "Ancient Grove"),
        (1120, 540, "Upper Ridge"),
        (-360, 2380, "Sunken Temple"),
        (340, 2420, "Library"),
        (-360, 3200, "Ember Caves"),
        (300, 3260, "Cindered Grove"),
        (80, 3480, "Shattered Basin"),
    ]
    for x, z, name in labels:
        px, py = xz(x, z)
        draw.ellipse((px - 4, py - 4, px + 4, py + 4), fill=(40, 40, 40))
        draw.text((px + 8, py - 8), name, fill=(20, 20, 20))

    for route in ROUTES.values():
        draw.line([xz(x, z) for x, z in route], fill=(120, 70, 30), width=2)

    sx, sy = xz(-1900, -820)
    draw.line([(sx, sy), (sx + int(500 * SCALE), sy)], fill=(0, 0, 0), width=3)
    draw.text((sx, sy + 6), "500 studs", fill=(0, 0, 0))

    nx, ny = xz(1900, 4000)
    draw.polygon([(nx, ny - 18), (nx - 8, ny + 10), (nx + 8, ny + 10)], fill=(0, 0, 0))
    draw.text((nx - 6, ny + 14), "N", fill=(0, 0, 0))

    draw.text((PAD, 16), "Forgotten Frontier Prompt 1 geography plan  |  +X east  +Z north  |  planning drawing, not a Studio capture", fill=(0, 0, 0))
    draw.text((PAD, H - 28), "Irregular landmass. Haven south/central. Greenveil west. Ironridge east. Wayfarer saddle. Ruins 800x850. Ashen north. Sanctum instance separate at z=8200.", fill=(40, 40, 40))

    PLAN_PNG.parent.mkdir(parents=True, exist_ok=True)
    img.save(PLAN_PNG)
    print(f"wrote {PLAN_PNG}")
    for name, pts in ROUTES.items():
        length = path_len(pts)
        print(f"route {name}: {length:.0f} studs / {length / 16:.1f}s")


if __name__ == "__main__":
    write_manifest()
    write_plan()
