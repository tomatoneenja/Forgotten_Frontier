# Prompt 1 Content Coverage Report

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Status:** Catalogues populated on live engines. Not every record was play-walked.  
**Evidence:** `TEST_EVIDENCE.md#TE-2026-12-22-PROMPT1`  
**Next:** Expansion Pack Prompt 2 using `WORLD_PLACEMENT_MANIFEST.md`

Counts below are Play-authoritative module counts from 2026-12-22 after the first-clear loot gate. Do not use inflated helper dumps.

## Counts

| Catalogue | Live count | Bible target / note |
|-----------|------------|---------------------|
| Items | 149 | Mapped live IDs kept; bible IDs added when no equivalent existed |
| Recipes | 72 | Live 15 kept; refine/tool/gear/consumable/dungeon recipes added |
| Nodes | 25 | Live copper/iron/softwood/oak kept; T1–T4 families and variants added |
| Fishing spots | 15 | Live pond/lake kept; named bible spots added |
| Enemies | 28 | Live slime/boar/bandit/dungeon/boss IDs kept; bible roster mapped or added |
| Loot tables | 26 | Region-appropriate drops; elite/boss first-clear uniques gated |
| Quests | 54 | Live IDs kept; skill/side/dungeon quests added; climax appended |
| NPCs | 25 | 13 named + 12 ambient; live names remain `[PH]` |
| Achievements | 31 | Within 25–35; Cartographer uses the 12 bible landmarks |
| Contracts / commissions | 20 | 10 existing + 10 commission templates |
| Sets | 4 | Copper/Adventurer, Frontier, Veteran, Relic |
| Merchants | 2 | Hub + outpost |
| Discoveries | 49 | Includes 12 bible landmarks, 8 lore entries, shortcuts |
| Checkpoints | 8 | Added `checkpoint_ashenwilds` |

## Play-walked records

These records have Solo Play evidence. All other live IDs are present in registries and covered by unit integrity tests, but were not individually play-walked.

- Gather: `mine_stone_01` / `node_stone_deposit_01` granted `mat_stone`
- Craft: `recipe_heal_salve`
- Talk: `npc_rowan_instructor`, `npc_hobb_quartermaster`
- Merchant: `cons_fishing_bait` at `merchant_frontier_blockout`
- Storage: deposit/withdraw `ore_copper` at `storage_bank_kiosk`
- Marketplace: list/cancel `ore_copper` listing `2940b9c6-c502-4310-8801-ca449defb467`
- Combat: `mob_thornling` kill granted `mat_thorn_fiber`; Muster `enemy_event_raider` kill
- Discovery: haven marker
- Dungeon: ProbeForceEnter, completion iron/shards, Combat XP 36 once, Bound Warden first-clear core skipped on a returning clear
- Event: Lock Surge spawn 520 HP (earlier pass); Muster raider kill + resolve Combat XP +10
- First-clear loot probe: first `loot_grove_guardian` granted `mat_guardian_bark`; second roll did not

## ID lists

### Items (149)

`armour_copper_boots`, `armour_copper_chest`, `armour_copper_helmet`, `armour_copper_legs`, `armour_frontier_boots`, `armour_frontier_chest`, `armour_frontier_helmet`, `armour_frontier_legs`, `armour_relic_boots`, `armour_relic_chest`, `armour_relic_helmet`, `armour_relic_legs`, `armour_relic_warden_chest`, `armour_veteran_boots`, `armour_veteran_chest`, `armour_veteran_helmet`, `armour_veteran_legs`, `cons_advanced_bait`, `cons_dungeon_supply`, `cons_field_ration`, `cons_fishing_bait`, `cons_gathering_snack`, `consumable_healing_salve`, `equip_copper_bracelet`, `equip_copper_ring`, `equip_frontier_bracelet`, `equip_frontier_ring`, `equip_relic_bracelet`, `equip_relic_explorer`, `equip_relic_ring`, `equip_veteran_bracelet`, `equip_veteran_ring`, `fish_ancient_sturgeon`, `fish_bluegill`, `fish_common_carp`, `fish_crystal_koi`, `fish_deepwater_eel`, `fish_emberfin`, `fish_golden`, `fish_golden_perch`, `fish_minnow`, `fish_moonfish`, `fish_silverfin`, `fish_starwater`, `fish_trout`, `ingot_copper`, `ingot_iron`, `ingot_silver`, `ingot_starsteel`, `log_birch`, `log_elderwood`, `log_emberwood`, `log_heartwood`, `log_oak`, `log_silverwood`, `log_softwood`, `mat_ancient_alloy`, `mat_ancient_alloy_fragment`, `mat_ancient_core`, `mat_ancient_crystal`, `mat_ancient_dust`, `mat_ancient_inlay`, `mat_azure_crystal`, `mat_azure_inlay`, `mat_beast_claw`, `mat_boar_tusk`, `mat_brute_hide`, `mat_cave_dust`, `mat_champion_mark`, `mat_coal`, `mat_colossus_bark`, `mat_colossus_core`, `mat_corrupted_essence`, `mat_corrupted_hide`, `mat_crawler_chitin`, `mat_ember_essence`, `mat_ember_fragment`, `mat_emberstone`, `mat_emberstone_component`, `mat_faded_memory`, `mat_gold_component`, `mat_gold_ore`, `mat_golem_fragment`, `mat_grove_sigil`, `mat_guardian_bark`, `mat_guardian_core`, `mat_guardian_fragment`, `mat_hardened_bark`, `mat_ironridge_sigil`, `mat_keeper_sigil`, `mat_lumen_shard`, `mat_mountain_pelt`, `mat_relic_fragment`, `mat_ruin_fragment`, `mat_sanctum_shard`, `mat_scout_token`, `mat_sentinel_plate`, `mat_silver_ore`, `mat_slime_gel`, `mat_starsteel_ore`, `mat_steel_component`, `mat_stone`, `mat_stone_core`, `mat_tarnished_token`, `mat_thorn_fiber`, `mat_tin_component`, `mat_tin_ore`, `mat_tough_hide`, `mat_verdant_essence`, `mat_warden_core`, `mat_wolf_fang`, `mat_wolf_pelt`, `mat_worn_supply_pouch`, `mat_wraith_essence`, `mat_wraith_memory`, `ore_copper`, `ore_iron`, `quest_recipe_fragment`, `quest_watch_seal`, `tool_copper_axe`, `tool_copper_pickaxe`, `tool_copper_rod`, `tool_iron_axe`, `tool_iron_pickaxe`, `tool_iron_rod`, `tool_masterwork_axe`, `tool_masterwork_pickaxe`, `tool_masterwork_rod`, `tool_smithing_hammer`, `tool_steel_axe`, `tool_steel_pickaxe`, `tool_steel_rod`, `unique_frontier_charm`, `weapon_copper_bow`, `weapon_copper_greatsword`, `weapon_copper_staff`, `weapon_copper_sword`, `weapon_frontier_bow`, `weapon_frontier_greatsword`, `weapon_frontier_staff`, `weapon_frontier_sword`, `weapon_relic_bow`, `weapon_relic_greatsword`, `weapon_relic_staff`, `weapon_relic_sword`, `weapon_veteran_bow`, `weapon_veteran_greatsword`, `weapon_veteran_staff`, `weapon_veteran_sword`

Live aliases: `ore_copper`/`ore_iron`/`log_oak`/`log_softwood`/`fish_trout`/`tool_copper_*`/`tool_iron_*`/`consumable_healing_salve` keep the original IDs.

### Recipes (72)

`recipe_advanced_bait`, `recipe_colossus_bark_component`, `recipe_copper_axe`, `recipe_copper_boots`, `recipe_copper_bow`, `recipe_copper_bracelet`, `recipe_copper_chest`, `recipe_copper_greatsword`, `recipe_copper_helmet`, `recipe_copper_legs`, `recipe_copper_ring`, `recipe_copper_rod`, `recipe_copper_staff`, `recipe_copper_sword`, `recipe_dungeon_supply`, `recipe_field_ration`, `recipe_fishing_bait`, `recipe_frontier_boots`, `recipe_frontier_bow`, `recipe_frontier_bracelet`, `recipe_frontier_chest`, `recipe_frontier_greatsword`, `recipe_frontier_helmet`, `recipe_frontier_legs`, `recipe_frontier_ring`, `recipe_frontier_staff`, `recipe_frontier_sword`, `recipe_gathering_snack`, `recipe_guardian_core_inlay`, `recipe_heal_salve`, `recipe_iron_axe`, `recipe_iron_pickaxe`, `recipe_iron_rod`, `recipe_masterwork_axe`, `recipe_masterwork_pickaxe`, `recipe_masterwork_rod`, `recipe_refine_ancient`, `recipe_refine_azure`, `recipe_refine_emberstone`, `recipe_refine_gold`, `recipe_refine_silver`, `recipe_refine_starsteel`, `recipe_refine_steel`, `recipe_refine_tin`, `recipe_relic_boots`, `recipe_relic_bow`, `recipe_relic_bracelet`, `recipe_relic_chest`, `recipe_relic_explorer_accessory`, `recipe_relic_greatsword`, `recipe_relic_helmet`, `recipe_relic_legs`, `recipe_relic_ring`, `recipe_relic_staff`, `recipe_relic_sword`, `recipe_relic_warden_chest`, `recipe_sanctum_ancient_alloy`, `recipe_smelt_copper`, `recipe_smelt_iron`, `recipe_steel_axe`, `recipe_steel_pickaxe`, `recipe_steel_rod`, `recipe_veteran_boots`, `recipe_veteran_bow`, `recipe_veteran_bracelet`, `recipe_veteran_chest`, `recipe_veteran_greatsword`, `recipe_veteran_helmet`, `recipe_veteran_legs`, `recipe_veteran_ring`, `recipe_veteran_staff`, `recipe_veteran_sword`

### Nodes (25)

`node_ancient_crystal_01`, `node_ancient_tree_01`, `node_azure_cluster_01`, `node_bark_tree_01`, `node_birch_tree_01`, `node_blessed_tree_01`, `node_coal_seam_01`, `node_copper_vein_01`, `node_copper_vein_rare`, `node_corrupted_tree_01`, `node_elderwood_tree_01`, `node_emberstone_deposit_01`, `node_emberwood_tree_01`, `node_gold_vein_01`, `node_heartwood_tree_01`, `node_hollow_tree_01`, `node_iron_vein_01`, `node_lumen_cluster_01`, `node_oak_tree_01`, `node_silver_vein_01`, `node_silverwood_tree_01`, `node_softwood_tree_01`, `node_starsteel_vein_01`, `node_stone_deposit_01`, `node_tin_vein_01`

### Fishing spots (15)

`spot_ashen_lake`, `spot_basin_inlet`, `spot_greenveil_stream`, `spot_haven_dock`, `spot_hollow_depths`, `spot_ironridge_river`, `spot_island_pool`, `spot_lake_deep_01`, `spot_library_pool`, `spot_pond_01`, `spot_reed_bank`, `spot_ruins_hidden`, `spot_silvermere_dock`, `spot_starwater_pool`, `spot_waterfall_inlet`

### Enemies (28)

`boss_bound_warden`, `boss_lock_surge`, `enemy_bandit_basic`, `enemy_dungeon_bandit`, `enemy_dungeon_boar`, `enemy_dungeon_slime`, `enemy_event_raider`, `enemy_slime_basic`, `enemy_slime_elite`, `enemy_wildlife_basic`, `mob_ancient_champion`, `mob_ancient_sentinel`, `mob_ashen_brute`, `mob_cave_crawler`, `mob_corrupted_acolyte`, `mob_corrupted_beast`, `mob_corrupted_guardian`, `mob_ember_wraith`, `mob_forest_wolf`, `mob_grove_guardian`, `mob_hollow_wraith`, `mob_mine_warden`, `mob_mountain_wolf`, `mob_rock_golem`, `mob_ruin_keeper`, `mob_ruin_stalker`, `mob_sanctum_warden`, `mob_thornling`

### Loot tables (26)

`loot_ashen_brute`, `loot_bandit_basic`, `loot_boss_bound_warden`, `loot_boss_placeholder`, `loot_champion`, `loot_corrupted_beast`, `loot_corrupted_guardian`, `loot_crawler`, `loot_dungeon_trash`, `loot_ember_wraith`, `loot_event_lock_surge`, `loot_event_muster`, `loot_golem`, `loot_grove_guardian`, `loot_mine_warden`, `loot_mountain_wolf`, `loot_ruin_keeper`, `loot_ruin_stalker`, `loot_sanctum_warden`, `loot_sentinel`, `loot_slime_basic`, `loot_slime_elite`, `loot_thornling`, `loot_wildlife_basic`, `loot_wolf`, `loot_wraith`

### Quests (54)

Main order: `quest_main_arrival` → `quest_intro_first_ore` → `quest_main_first_craft` → `quest_main_skill_tour` → `quest_main_missing_patrol` → `quest_main_recover_seals` → `quest_main_sealed_gate` → `quest_main_resolution` → `quest_main_hollow_sanctum`

All live IDs: `quest_combat_001`, `quest_combat_002`, `quest_combat_003`, `quest_combat_004`, `quest_dungeon_beneath`, `quest_dungeon_forge`, `quest_dungeon_intro`, `quest_fish_001`, `quest_fish_002`, `quest_fish_003`, `quest_fish_004`, `quest_intro_first_ore`, `quest_main_arrival`, `quest_main_first_craft`, `quest_main_hollow_sanctum`, `quest_main_missing_patrol`, `quest_main_recover_seals`, `quest_main_resolution`, `quest_main_sealed_gate`, `quest_main_skill_tour`, `quest_mining_001`, `quest_mining_002`, `quest_mining_003`, `quest_mining_004`, `quest_repeat_frontier_muster`, `quest_side_angler_request`, `quest_side_bandit_watch`, `quest_side_boar_trouble`, `quest_side_bracelet_commission`, `quest_side_broken_bridge`, `quest_side_colossus_warning`, `quest_side_copper_samples`, `quest_side_dungeon_interior`, `quest_side_expedition_supplies`, `quest_side_hollow_tree`, `quest_side_inscription`, `quest_side_journal_circuit`, `quest_side_lantern_catch`, `quest_side_miner_ledger`, `quest_side_orin_lore`, `quest_side_outpost_delivery`, `quest_side_overlook`, `quest_side_sealed_chamber`, `quest_side_slime_sweep`, `quest_side_softwood_timber`, `quest_side_stand_together`, `quest_smith_001`, `quest_smith_002`, `quest_smith_003`, `quest_smith_004`, `quest_wood_001`, `quest_wood_002`, `quest_wood_003`, `quest_wood_004`

Unit walk: every quest is reachable from a synthetic default profile once prerequisite quests complete.

### NPCs (25)

Named: `npc_archivist_orin`, `npc_captain_orrin`, `npc_fisher_nel`, `npc_guide_mara`, `npc_hobb_quartermaster`, `npc_kael_scout`, `npc_merchant_lira`, `npc_miner_tess`, `npc_rowan_instructor`, `npc_scout_sela`, `npc_smith_brann`, `npc_warden_rook`, `npc_woodcutter_ash`

Ambient: `ambient_child_placeholder`, `ambient_fisher`, `ambient_guard`, `ambient_miner`, `ambient_outpost`, `ambient_ridge_miner`, `ambient_scholar`, `ambient_smith_apprentice`, `ambient_town_a`, `ambient_town_b`, `ambient_traveler`, `ambient_woodcutter`

`npc_kael_scout` stays hidden until `quest_main_recover_seals`.

### Achievements (31)

`ach_bestiary_beginner`, `ach_bestiary_keeper`, `ach_beyond_frontier`, `ach_cartographer`, `ach_colossus_challenger`, `ach_echoes_past`, `ach_first_catch`, `ach_first_craft`, `ach_first_expedition`, `ach_first_refinement`, `ach_first_steps`, `ach_first_victory`, `ach_forester`, `ach_forge_restored`, `ach_frontier_defender`, `ach_frontier_merchant`, `ach_guardians_challenge`, `ach_helpful_adventurer`, `ach_hidden_places`, `ach_into_mountains`, `ach_into_sanctum`, `ach_master_angler`, `ach_master_forester`, `ach_master_mineralist`, `ach_master_smith`, `ach_novice_miner`, `ach_party_explorers`, `ach_relic_seeker`, `ach_repeat_explorer`, `ach_seal_guardian`, `ach_skilled_smith`

Cartographer landmarks: `collect_haven_old_tree`, `collect_greenveil_camp`, `collect_greenveil_shrine`, `collect_silvermere_marker`, `collect_ironridge_ledger`, `collect_ironridge_overlook`, `collect_ironridge_vein`, `collect_ruins_causeway`, `collect_ruins_library`, `collect_ruins_temple`, `collect_ashen_expedition`, `collect_ashen_basin`

### Contracts (20)

Permanent/original: `contract_mine_copper_10`, `contract_chop_softwood_8`, `contract_catch_minnow_6`, `contract_smelt_copper_5`, `contract_defeat_slime_5`, `contract_daily_iron_4`, `contract_daily_oak_4`, `contract_daily_trout_3`, `contract_daily_bandit_3`, `contract_weekly_elite_1`

Commissions: `commission_wood_bundle`, `commission_ore_bundle`, `commission_fish_delivery`, `commission_refine_bars`, `commission_defeat_family`, `commission_defeat_elite`, `commission_discover_landmark`, `commission_event`, `commission_dungeon`, `commission_mixed_bundle`

### World

Checkpoints: `checkpoint_hub`, `checkpoint_softwood`, `checkpoint_lanternmere`, `checkpoint_copperdeep`, `checkpoint_oldwatch`, `checkpoint_outpost`, `checkpoint_dungeon`, `checkpoint_ashenwilds`

Lore: `lore_sanctum_purpose`, `lore_ancient_seal`, `lore_first_settlement`, `lore_lost_expedition`, `lore_ashen_change`, `lore_regional_guardian`, `lore_ruins_dungeon`, `lore_old_outpost`

Bible shortcuts added as discoveries: `shortcut_rootbound`, `shortcut_repaired_bridge`, `shortcut_ancient_seal`. Physical gate art remains Prompt 2.

## Not claimed complete

- Two-client marketplace buy and direct trade
- Live mute/block trade denial
- Reserved-hop leftovers
- Natural event timer
- Every T2–T4 gather/fish loop
- Elite first-clear from an actual elite kill, as opposed to the loot-roll probe
- Collection/settings/group-finder screens (Prompt 3)
- Named district buildings, routes, and Ashenwilds dressing (Prompt 2)
