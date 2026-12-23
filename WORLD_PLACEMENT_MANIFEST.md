# World Placement Manifest — Prompt 2 live positions

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Place version:** 88 at Prompt 2 handoff save. Rollback copy remains version 72.  
**Rule:** Live IDs and marker names stay. Geometry and Studio positions follow the owner-approved bible compass reorient. Display names stay `[PH]` until owner lock. Studio instances remain the interaction source of truth.

## Layout lock

- Hub / Frontier Haven stays at origin. Spawn `(0, 4.2, -70)`. Decision 116 beacon remains.
- Greenveil / Softwood identity: west–northwest, including Silvermere Lake (`lanternmere` IDs).
- Ironridge / Copperdeep identity: east.
- Wayfarer's Rest: wilderness crossroads at `z≈980`.
- Forgotten Ruins / Oldwatch identity: central north.
- Ashenwilds: far north.
- Hollow Sanctum gate: far-north terminus.
- Event arena: Shattered Basin, not the old Oldwatch-adjacent pad.

Folder names stay `softwood`, `lanternmere`, `copperdeep`, `oldwatch` until a later rename migration.

## Economy kiosks

| Parent | Marker | Position | Interaction | Unlock | Notes | Asset |
|--------|--------|----------|-------------|--------|-------|-------|
| `Workspace.World.Hub` | `BankKioskTalk_PH` | 222, 4.8, 26 | `Storage` / `storage_bank_kiosk` | none | Opens personal storage | Invisible query volume; kit building nearby |
| `Workspace.World.Hub` | `MarketKioskTalk_PH` | 238, 4.8, 16 | `Marketplace` / `marketplace_kiosk` | none | Opens marketplace | Invisible query volume; kit building nearby |
| Runtime NPC | `npc_hobb_quartermaster` | 232, 4, 18 | Talk → storage | none | Quartermaster storage NPC | R15 `NPC_Guard` template |

## Checkpoints

| Parent | Marker | Position | Interaction | Unlock | Discovery / journal | Asset |
|--------|--------|----------|-------------|--------|---------------------|-------|
| `Workspace.World.Checkpoints` | `Checkpoint_Hub` | 0, 6.4, -40 | `checkpoint_hub` | none | Town plaza | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Softwood` | -860, 14.4, 260 | `checkpoint_softwood` | none | Greenveil camp | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Lanternmere` | -1480, 18.4, -20 | `checkpoint_lanternmere` | none | Silvermere pier | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Copperdeep` | 1120, 16.1, 40 | `checkpoint_copperdeep` | none | Ironridge camp | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Oldwatch` | 0, 18.4, 1180 | `checkpoint_oldwatch` | none | Ruins gate | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Outpost` | 0, 4.4, 980 | `checkpoint_outpost` | none | Wayfarer's Rest | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Ashenwilds` | 70, 15.8, 2320 | `checkpoint_ashenwilds` | none | Ashenwilds approach | Slate pad PLACEHOLDER |
| `Workspace.World.Checkpoints` | `Checkpoint_Dungeon` | 0, 18.4, 2860 | `checkpoint_dungeon` | none | Sanctum threshold | Slate pad PLACEHOLDER |

## Mining nodes (`Workspace.World.ResourceNodes`)

| Marker | DefinitionId | InteractId | Position | Skill/tool gate | Asset |
|--------|--------------|------------|----------|-----------------|-------|
| `CopperVein_PH` | `node_copper_vein_01` | `mine_copper_vein_01` | -28, 7.8, 18 | Mining 1 / pick T1 | Restyled ore cluster PLACEHOLDER |
| `CopperVein_HubApproach_PH` | `node_copper_vein_01` | `mine_copper_vein_02` | 860, 23.4, 40 | Mining 1 / pick T1 | Restyled ore cluster PLACEHOLDER |
| `CopperVein_Deep_PH` | `node_copper_vein_01` | `mine_copper_vein_03` | 1480, 18.7, 120 | Mining 1 / pick T1 | Restyled ore cluster PLACEHOLDER |
| `CopperVein_Rare_PH` | `node_copper_vein_rare` | `mine_copper_rare_01` | 1760, 18.8, 160 | Mining / rare | Restyled ore cluster PLACEHOLDER |
| `StoneDeposit_PH` | `node_stone_deposit_01` | `mine_stone_01` | -760, 15.8, 180 | Mining 1 / pick T1 | Restyled rock PLACEHOLDER |
| `CoalSeam_PH` | `node_coal_seam_01` | `mine_coal_01` | -800, 15.8, 160 | Mining 1 / pick T1 | Restyled rock PLACEHOLDER |
| `IronVein_PH` | `node_iron_vein_01` | `node_iron_vein_blockout` | 1540, 17.9, 140 | Mining / iron | Restyled ore cluster PLACEHOLDER |
| `IronVein_Deep_PH` | `node_iron_vein_01` | `mine_iron_vein_02` | 1600, 18.3, 180 | Mining / iron | Restyled ore cluster PLACEHOLDER |
| `TinVein_PH` | `node_tin_vein_01` | `mine_tin_01` | 1500, 18.7, 100 | Mining 3 / pick T2 | Restyled ore cluster PLACEHOLDER |
| `LumenCluster_PH` | `node_lumen_cluster_01` | `mine_lumen_01` | 1460, 17.4, 80 | Mining 3 / pick T2 | Restyled ore cluster PLACEHOLDER |
| `SilverVein_PH` | `node_silver_vein_01` | `mine_silver_01` | 1880, 17.3, 260 | Mining 5 / pick T3 proposed | Restyled ore cluster PLACEHOLDER |
| `GoldVein_PH` | `node_gold_vein_01` | `mine_gold_01` | 1940, 34.7, 300 | Mining 5 / pick T3 proposed | Restyled ore cluster PLACEHOLDER; sits on overlook rise |
| `AzureCluster_PH` | `node_azure_cluster_01` | `mine_azure_01` | 2000, 17.8, 340 | Mining 5 / pick T3 proposed | Restyled ore cluster PLACEHOLDER |
| `StarsteelVein_PH` | `node_starsteel_vein_01` | `mine_starsteel_01` | 120, 16.4, 2380 | Mining 8 / pick T4 proposed | Restyled ore cluster PLACEHOLDER |
| `EmberstoneDeposit_PH` | `node_emberstone_deposit_01` | `mine_emberstone_01` | 40, 17.2, 2360 | Mining 8 / pick T4 proposed | Restyled ore cluster PLACEHOLDER |
| `AncientCrystal_PH` | `node_ancient_crystal_01` | `mine_ancient_01` | 160, 16.4, 2420 | Mining 8 / pick T4 proposed | Restyled ore cluster PLACEHOLDER |

Stone and coal remain in Outerwood, matching Content Bible Outerwood resources. Copperdeep underground rooms now sit east of the Ironridge camp (`x≈1336` to `2858`).

## Woodcutting nodes

| Marker | DefinitionId | InteractId | Position | Skill/tool gate | Asset |
|--------|--------------|------------|----------|-----------------|-------|
| `SoftwoodTree_PH` | `node_softwood_tree_01` | `node_softwood_blockout` | -780, 20.3, 220 | Woodcutting 1 / axe T1 | Cylinder+canopy PLACEHOLDER |
| `SoftwoodTree_B_PH` | `node_softwood_tree_01` | `chop_softwood_02` | -840, 15.8, 300 | Woodcutting 1 / axe T1 | Cylinder+canopy PLACEHOLDER |
| `SoftwoodTree_C_PH` | `node_softwood_tree_01` | `chop_softwood_03` | -900, 15.8, 360 | Woodcutting 1 / axe T1 | Cylinder+canopy PLACEHOLDER |
| `OakTree_PH` | `node_oak_tree_01` | `node_oak_blockout` | -980, 15.8, 430 | Woodcutting / oak | Cylinder+canopy PLACEHOLDER |
| `OakTree_B_PH` | `node_oak_tree_01` | `chop_oak_02` | -1040, 15.8, 520 | Woodcutting / oak | Cylinder+canopy PLACEHOLDER |
| `BirchTree_PH` | `node_birch_tree_01` | `chop_birch_01` | -1120, 15.8, 500 | Woodcutting 3 / axe T2 | Cylinder+canopy PLACEHOLDER |
| `BarkTree_PH` | `node_bark_tree_01` | `chop_bark_01` | -1180, 15.8, 560 | Woodcutting 3 / axe T2 | Cylinder+canopy PLACEHOLDER |
| `HollowTree_PH` | `node_hollow_tree_01` | `chop_hollow_01` | -1220, 15.8, 620 | Woodcutting 3 / axe T2 | Cylinder+canopy PLACEHOLDER |
| `BlessedTree_PH` | `node_blessed_tree_01` | `chop_blessed_01` | -1320, 15.8, 660 | Woodcutting 5 / axe T3 proposed | Cylinder+canopy PLACEHOLDER |
| `AncientTree_PH` | `node_ancient_tree_01` | `chop_ancient_01` | -1360, 15.8, 700 | Woodcutting 5 / axe T3 proposed | Cylinder+canopy PLACEHOLDER |
| `ElderwoodTree_PH` | `node_elderwood_tree_01` | `chop_elderwood_01` | -1400, 15.8, 740 | Woodcutting 5 / axe T3 proposed | Cylinder+canopy PLACEHOLDER |
| `SilverwoodTree_PH` | `node_silverwood_tree_01` | `chop_silverwood_01` | -1460, 15.8, 800 | Woodcutting 5 / axe T3 proposed | Cylinder+canopy PLACEHOLDER |
| `CorruptedTree_PH` | `node_corrupted_tree_01` | `chop_corrupted_01` | -1520, 15.8, 860 | Woodcutting 5 / axe T3 proposed | Cylinder+canopy PLACEHOLDER |
| `HeartwoodTree_PH` | `node_heartwood_tree_01` | `chop_heartwood_01` | -1580, 15.8, 920 | Woodcutting 8 / axe T4 proposed | Cylinder+canopy PLACEHOLDER |
| `EmberwoodTree_PH` | `node_emberwood_tree_01` | `chop_emberwood_01` | -40, 16.6, 2280 | Woodcutting 8 / axe T4 proposed | Cylinder+canopy PLACEHOLDER |

## Fishing spots

| Marker | DefinitionId | InteractId | Position | Skill/tool gate | Asset |
|--------|--------------|------------|----------|-----------------|-------|
| `HavenDock_PH` | `spot_haven_dock` | `fish_haven_01` | 16, 11.4, -330 | Fishing 1 / rod T1 | Glass disc PLACEHOLDER on south water |
| `FishingPond_PH` | `spot_pond_01` | `spot_pond_blockout` | -1400, 15.8, -60 | Fishing 1 / rod T1 | Restyled pond PLACEHOLDER |
| `FishingPond_B_PH` | `spot_pond_01` | `fish_pond_02` | -1560, 15.8, -90 | Fishing 1 / rod T1 | Restyled pond PLACEHOLDER |
| `GreenveilStream_PH` | `spot_greenveil_stream` | `fish_greenveil_01` | -1020, 11.4, 200 | Fishing 1 / rod T1 | Glass disc PLACEHOLDER |
| `SilvermereDock_PH` | `spot_silvermere_dock` | `fish_silvermere_01` | -1480, 19.4, -20 | Fishing 1 / rod T1 | Glass disc PLACEHOLDER; sand shore at z=-36 |
| `FishingLake_PH` | `spot_lake_deep_01` | `spot_lake_blockout` | -1700, 11.4, 40 | Fishing / lake | Glass disc PLACEHOLDER |
| `FishingLake_B_PH` | `spot_lake_deep_01` | `fish_lake_02` | -1860, 11.4, 80 | Fishing / lake | Glass disc PLACEHOLDER |
| `ReedBank_PH` | `spot_reed_bank` | `fish_reed_01` | -1640, 11.4, 20 | Fishing 3 / rod T2 | Glass disc PLACEHOLDER |
| `WaterfallInlet_PH` | `spot_waterfall_inlet` | `fish_waterfall_01` | -1800, 11.4, 70 | Fishing 3 / rod T2 | Glass disc PLACEHOLDER |
| `IslandPool_PH` | `spot_island_pool` | `fish_island_01` | -1960, 11.4, 10 | Fishing 3 / rod T2 | Glass disc PLACEHOLDER |
| `IronridgeRiver_PH` | `spot_ironridge_river` | `fish_ironridge_01` | 1280, 11.4, -20 | Fishing 3 / rod T2 | Glass disc PLACEHOLDER |
| `LibraryPool_PH` | `spot_library_pool` | `fish_library_01` | -80, 11.4, 1420 | Fishing 5 / rod T3 proposed | Glass disc PLACEHOLDER |
| `HollowDepths_PH` | `spot_hollow_depths` | `fish_hollow_01` | 60, 11.4, 1760 | Fishing 5 / rod T3 proposed | Glass disc PLACEHOLDER |
| `RuinsHidden_PH` | `spot_ruins_hidden` | `fish_ruins_01` | 90, 11.4, 1840 | Fishing 5 / rod T3 proposed | Glass disc PLACEHOLDER |
| `AshenLake_PH` | `spot_ashen_lake` | `fish_ashen_01` | 20, 11.4, 2460 | Fishing 8 / rod T4 proposed | Glass disc PLACEHOLDER |
| `BasinInlet_PH` | `spot_basin_inlet` | `fish_basin_01` | -70, 11.4, 2500 | Fishing 8 / rod T4 proposed | Glass disc PLACEHOLDER |
| `StarwaterPool_PH` | `spot_starwater_pool` | `fish_starwater_01` | 90, 11.4, 2520 | Fishing 8 / rod T4 proposed | Glass disc PLACEHOLDER |

## Enemy spawns (`Workspace.World.EnemySpawns`)

| Marker | EnemyDefinitionId | Position | Region mapping | Asset |
|--------|-------------------|----------|----------------|-------|
| `Spawn_Softwood_Boar_A` | `enemy_wildlife_basic` | -820, 15.4, 280 | Greenveil | Spawn part; runtime template |
| `Spawn_Softwood_Boar_B` | `enemy_wildlife_basic` | -1200, 15.4, 540 | Greenveil | Spawn part; runtime template |
| `Spawn_Softwood_Boar_C` | `enemy_wildlife_basic` | -1500, 15.4, 860 | Greenveil | Spawn part; runtime template |
| `Spawn_Softwood_Thornling` | `mob_thornling` | -1100, 15.4, 460 | Greenveil | Spawn part; runtime template |
| `Spawn_Softwood_Wolf` | `mob_forest_wolf` | -1280, 15.4, 640 | Greenveil | Spawn part; runtime template |
| `Spawn_Softwood_GroveGuardian` | `mob_grove_guardian` | -1540, 15.4, 900 | Greenveil elite | Spawn part; runtime template |
| `Spawn_Lantern_Slime_A` | `enemy_slime_basic` | -1600, 11.4, 40 | Silvermere | Spawn part; runtime template |
| `Spawn_Lantern_Slime_B` | `enemy_slime_basic` | -1880, 14.1, 60 | Silvermere | Spawn part; runtime template |
| `Spawn_Copper_Slime_A` | `enemy_slime_basic` | 1400, 17.2, 80 | Ironridge | Spawn part; runtime template |
| `Spawn_Copper_Slime_B` | `enemy_slime_basic` | 1580, 16.7, 140 | Ironridge | Spawn part; runtime template |
| `Spawn_Copper_Crawler` | `mob_cave_crawler` | 1520, 18.2, 110 | Ironridge | Spawn part; runtime template |
| `Spawn_Copper_MountainWolf` | `mob_mountain_wolf` | 1700, 17.7, 200 | Ironridge | Spawn part; runtime template |
| `Spawn_Copper_Golem` | `mob_rock_golem` | 1840, 17.2, 250 | Ironridge | Spawn part; runtime template |
| `Spawn_Copper_Elite` | `enemy_slime_elite` | 1900, 16.8, 280 | Ironridge elite | Spawn part; runtime template |
| `Spawn_Copper_MineWarden` | `mob_mine_warden` | 2060, 17.4, 360 | Ironridge elite | Spawn part; runtime template |
| `Spawn_Oldwatch_Boar` | `enemy_wildlife_basic` | -40, 19.4, 1120 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Stalker` | `mob_ruin_stalker` | 20, 19.4, 1240 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Bandit_A` | `enemy_bandit_basic` | 40, 19.4, 1280 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Bandit_C` | `enemy_bandit_basic` | 60, 19.4, 1380 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Wraith` | `mob_hollow_wraith` | -30, 19.4, 1460 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Bandit_B` | `enemy_bandit_basic` | -50, 19.4, 1500 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Sentinel` | `mob_ancient_sentinel` | 50, 19.4, 1600 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_Guardian` | `mob_corrupted_guardian` | -40, 19.4, 1700 | Ruins | Spawn part; runtime template |
| `Spawn_Oldwatch_RuinKeeper` | `mob_ruin_keeper` | 30, 19.4, 1860 | Ruins elite | Spawn part; runtime template |
| `Spawn_Ashen_Brute` | `mob_ashen_brute` | 30, 16.9, 2280 | Ashenwilds | Spawn part; runtime template |
| `Spawn_Ashen_Beast` | `mob_corrupted_beast` | 80, 15.9, 2320 | Ashenwilds | Spawn part; runtime template |
| `Spawn_Ashen_EmberWraith` | `mob_ember_wraith` | -40, 16.3, 2360 | Ashenwilds | Spawn part; runtime template |
| `Spawn_Ashen_Champion` | `mob_ancient_champion` | 10, 14.9, 2440 | Ashenwilds elite | Spawn part; runtime template |
| `Spawn_DungeonApproach_Acolyte` | `mob_corrupted_acolyte` | 50, 19.3, 2780 | Dungeon approach | Spawn part; runtime template |
| `Spawn_DungeonApproach_Warden` | `mob_sanctum_warden` | -50, 19.4, 2780 | Dungeon approach miniboss | Spawn part; runtime template |

## Discoveries (`Workspace.World.Discoverables`)

Radius 12. InteractType `Discover`. Prompt 2 restyled markers to limestone stones; they remain PLACEHOLDER props. IDs unchanged.

| Marker | DiscoverId | Position |
|--------|------------|----------|
| `Discover_HubBeacon` | `landmark_hub_beacon` | 0, 7.4, 6 |
| `Discover_collect_haven_old_tree` | `collect_haven_old_tree` | 18, 7.4, 14 |
| `Discover_lore_first_settlement` | `lore_first_settlement` | -16, 7.4, 8 |
| `Discover_region_forgotten_frontier` | `region_forgotten_frontier` | 0, 7.4, 378 |
| `Discover_secret_region_overlook` | `secret_region_overlook` | 0, 7.4, 410 |
| `Discover_journal_softwood_1` | `journal_softwood_1` | -900, 15.4, 360 |
| `Discover_collect_softwood_charm` | `collect_softwood_charm` | -980, 15.4, 430 |
| `Discover_collect_greenveil_camp` | `collect_greenveil_camp` | -900, 15.4, 340 |
| `Discover_shortcut_softwood` | `shortcut_softwood` | -1100, 15.4, 700 |
| `Discover_quest_side_hollow_tree` | `quest_side_hollow_tree` | -1220, 15.4, 620 |
| `Discover_collect_greenveil_shrine` | `collect_greenveil_shrine` | -1360, 15.4, 700 |
| `Discover_shortcut_rootbound` | `shortcut_rootbound` | -1280, 15.4, 860 |
| `Discover_landmark_softwood_twins` | `landmark_softwood_twins` | -1500, 15.4, 880 |
| `Discover_chest_softwood_hidden` | `chest_softwood_hidden` | -1560, 15.4, 900 |
| `Discover_journal_lanternmere_1` | `journal_lanternmere_1` | -1480, 11.4, 10 |
| `Discover_collect_silvermere_marker` | `collect_silvermere_marker` | -1480, 11.4, -10 |
| `Discover_landmark_lantern_pier` | `landmark_lantern_pier` | -1480, 19.4, -20 |
| `Discover_collect_lanternmere_shell` | `collect_lanternmere_shell` | -1860, 11.4, 70 |
| `Discover_shortcut_lanternmere` | `shortcut_lanternmere` | -1800, 11.4, 80 |
| `Discover_chest_lanternmere_hidden` | `chest_lanternmere_hidden` | -1960, 15.4, 40 |
| `Discover_journal_copperdeep_1` | `journal_copperdeep_1` | 1200, 18.1, 50 |
| `Discover_collect_ironridge_ledger` | `collect_ironridge_ledger` | 1160, 17.2, 40 |
| `Discover_landmark_copper_shaft` | `landmark_copper_shaft` | 1520, 17.8, 90 |
| `Discover_shortcut_copperdeep` | `shortcut_copperdeep` | 1540, 16.3, 120 |
| `Discover_chest_copperdeep_hidden` | `chest_copperdeep_hidden` | 1760, 18.4, 160 |
| `Discover_collect_copperdeep_crystal` | `collect_copperdeep_crystal` | 2000, 18.1, 200 |
| `Discover_collect_ironridge_overlook` | `collect_ironridge_overlook` | 1980, 33.7, 300 |
| `Discover_collect_ironridge_vein` | `collect_ironridge_vein` | 2040, 17.4, 340 |
| `Discover_shortcut_repaired_bridge` | `shortcut_repaired_bridge` | 1680, 34.2, 520 |
| `Discover_landmark_outpost` | `landmark_outpost` | 0, 5.4, 980 |
| `Discover_lore_old_outpost` | `lore_old_outpost` | -16, 5.4, 960 |
| `Discover_lore_ancient_seal` | `lore_ancient_seal` | 0, 19.4, 1080 |
| `Discover_collect_ruins_causeway` | `collect_ruins_causeway` | 0, 19.4, 1120 |
| `Discover_lore_regional_guardian` | `lore_regional_guardian` | 0, 19.4, 1200 |
| `Discover_journal_oldwatch_1` | `journal_oldwatch_1` | 20, 19.4, 1300 |
| `Discover_collect_ruins_library` | `collect_ruins_library` | -70, 11.4, 1420 |
| `Discover_collect_oldwatch_seal` | `collect_oldwatch_seal` | 40, 19.4, 1500 |
| `Discover_collect_ruins_temple` | `collect_ruins_temple` | 50, 19.4, 1620 |
| `Discover_landmark_oldwatch_tower` | `landmark_oldwatch_tower` | 40, 19.4, 1680 |
| `Discover_shortcut_oldwatch` | `shortcut_oldwatch` | 0, 19.4, 1740 |
| `Discover_chest_oldwatch_hidden` | `chest_oldwatch_hidden` | 70, 19.4, 1800 |
| `Discover_shortcut_ancient_seal` | `shortcut_ancient_seal` | 20, 15.9, 1960 |
| `Discover_lore_lost_expedition` | `lore_lost_expedition` | 20, 16.0, 2220 |
| `Discover_collect_ashen_expedition` | `collect_ashen_expedition` | 40, 15.9, 2260 |
| `Discover_lore_ashen_change` | `lore_ashen_change` | 60, 16.0, 2340 |
| `Discover_collect_ashen_basin` | `collect_ashen_basin` | -20, 17.0, 2480 |
| `Discover_lore_ruins_dungeon` | `lore_ruins_dungeon` | 20, 16.1, 2700 |
| `Discover_dungeon_oldwatch_entrance` | `dungeon_oldwatch_entrance` | 0, 19.4, 2900 |
| `Discover_lore_sanctum_purpose` | `lore_sanctum_purpose` | 10, 19.4, 2880 |

## Runtime NPCs

NpcService snaps spawns to Terrain. Wilderness coordinates below are definition values after the compass move.

| NPC ID | Spawn | Gate |
|--------|-------|------|
| `npc_miner_tess` | 1120, 12, 48 | none |
| `npc_woodcutter_ash` | -860, 12, 272 | none |
| `npc_fisher_nel` | -1472, 12, -36 | none; moved onto Silvermere sand shore |
| `npc_scout_sela` | 12, 12, 980 | none |
| `npc_captain_orrin` | -8, 12, 992 | none |
| `npc_kael_scout` | 24, 14, 1320 | `hiddenUntilQuest = quest_main_recover_seals` |
| Hub NPCs | unchanged from Prompt 1 | none |

## Prompt 3 handoff notes

- Keep every live ID and these marker names unless a documented rename is approved.
- Compass reorient is done. Folder names stay on the old spoke IDs.
- Replace remaining PLACEHOLDER kit Parts, discovery stones, checkpoint pads, node silhouettes, and dungeon interior.
- Prompt 3 owns UI restyle, collection screens, and remaining UI motion. Seven world ambience beds exist; gameplay SFX remain Prompt 3.
- `[PH]` display names stay until owner lock.
- Ruins-to-Ashenwilds repair near `z=1940` is walkable and still reads as a raised mound.
