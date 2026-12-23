# Content Migration Map — Forgotten Frontier

**Date:** 2026-12-22  
**Purpose:** Preserve stable IDs and player progress while adopting MVP Content Bible v0.1 names and records.  
**Rule:** Display names may change after owner lock. Live IDs stay unless a versioned migration is approved.  
**Bible status:** v0.1 is proposed, not locked. `[PH]` implementation names are also unlocked.

Do not create a second parallel catalogue. Map first, add only missing records, alias the rest.

---

## 1. Precedence used by this map

1. Owner instruction  
2. Locked decisions / decision register  
3. Game Design Bible, architecture, schema  
4. Content Bible v0.1  
5. Existing implementation IDs  

If a bible name conflicts with a live ID that already stores player progress, **keep the live ID**.

---

## 2. World and region IDs

Prompt 2 live layout (owner-approved compass reorient, 2026-12-22): hub at origin; Greenveil/Softwood west including Silvermere (`lanternmere`); Ironridge/Copperdeep east; Wayfarer’s Rest at `z≈980`; Ruins/Oldwatch central north; Ashenwilds far north; dungeon gate `z≈2900`. Live folder names stay on the old spoke IDs.

Bible layout: Haven south/central; Greenveil west/northwest; Ironridge east; Ruins central north; Ashenwilds far north; Wayfarer’s Rest as wilderness crossroads.

| Live ID / folder | Live display | Bible identity | Migration action |
|------------------|--------------|----------------|------------------|
| `hub` / `Workspace.World.Hub` | Magical Frontier Town / Town Plaza | Frontier Haven | Keep IDs. Display rename only after owner lock. Dress 10 districts on current hub. |
| `softwood` / `Region.SoftwoodVerge` | Softwood Verge | Greenveil Woods (Outerwood/Deepwood start) | Keep `softwood` areaId. Add Greenveil as display/alias. |
| `lanternmere` | Lanternmere | Silvermere Lake | Prompt 2 moved the live lake west with the compass reorient. Keep `lanternmere` IDs. Display rename after owner lock. |
| `copperdeep` / `Region.Copperdeep` | Copperdeep | Ironridge Pass | Keep `copperdeep`. |
| `oldwatch` / `Region.OldwatchRuins` | Oldwatch Ruins | Forgotten Ruins | Keep `oldwatch`. |
| `checkpoint_ashenwilds` / north approach | Ashenwilds | Ashenwilds | Prompt 2 dressed Ashenwilds on the far-north approach. Keep live IDs. |
| `outpost` | Frontier Outpost | Wayfarer’s Rest | Keep `checkpoint_outpost` and `merchant_outpost_01`. |
| `dungeon` / `dungeon_sealed_watch` | The Sealed Watch [PH] | Hollow Sanctum | Keep dungeon ID. Recontent rooms/boss. |
| `checkpoint_hub` … `checkpoint_dungeon` | live names | bible landmarks | Keep checkpoint IDs. |
| `landmark_hub_beacon` | Town Beacon | Old Frontier Tree *or* carved monument | Keep beacon (Decision 116). Bible tree can be a secondary discovery, not a replacement. |
| discovery IDs in `WorldCatalog` | live | bible `collect_*` | Keep live discovery IDs. Add bible IDs only when no equivalent exists; otherwise alias. |

### Shortcut mapping

| Live | Bible |
|------|-------|
| `shortcut_copperdeep` Ore Lift | Old Mine Lift |
| `shortcut_softwood` Rope Bridge | not Rootbound Passage; add Rootbound separately if layout allows |
| `shortcut_lanternmere` | local fishing shortcut; not a bible named route |
| `shortcut_oldwatch` Wall Gap | local ruins shortcut |
| missing | Repaired Bridge, Ancient Seal Gate, Ashenwilds Checkpoint |

---

## 3. NPC mapping

Keep live IDs. Bible names are proposed display names.

| Live ID | Live display | Proposed bible identity | Action |
|---------|--------------|-------------------------|--------|
| `npc_guide_mara` | Mara Venn [PH] | `npc_elara_steward` Elara Venn | Alias. Do not add a second steward. |
| `npc_smith_brann` | Brann Holt [PH] | `npc_bram_blacksmith` Bram Ironhand | Alias |
| `npc_miner_tess` | Tess Copper [PH] | `npc_nessa_miner` Nessa Flint | Alias |
| `npc_woodcutter_ash` | Ash Rowan [PH] | `npc_tovin_forester` Tovin Reed | Alias |
| `npc_fisher_nel` | Nel Reed [PH] | `npc_mira_angler` Mira Tide | Alias |
| `npc_merchant_lira` | Lira Quill [PH] | `npc_pella_merchant` Pella Moss | Alias. Avoid giving archivist the same Quill surname if both names are used. |
| `npc_archivist_orin` | Orin Vale [PH] | `npc_lyra_archivist` Lyra Quill | Alias |
| `npc_warden_rook` | Warden Rook [PH] | no exact bible match | Keep. Training instructor `npc_rowan_instructor` is missing. |
| `npc_scout_sela` | Scout Sela [PH] | overlaps Sella Thorn **and** Captain Orrin | Split roles: keep Sela/Sella as outpost; add Orrin for dungeon intro. |
| missing | — | `npc_hobb_quartermaster` | Add when storage exists |
| missing | — | `npc_kael_scout` | Add; absent until Ruins beat |
| missing | — | `npc_rowan_instructor` | Add at Training Yard |
| `ambient_*` (4) | ambient | 8–12 ambient | Expand variants; keep existing ambient IDs |

---

## 4. Item ID mapping

**Keep live IDs.** Add bible IDs only for missing content. Where bible uses `mat_` and live uses `ore_` / `log_` / `ingot_`, **do not duplicate**.

| Live ID | Bible ID / name | Action |
|---------|-----------------|--------|
| `ore_copper` | `mat_copper_ore` Copper Ore | Keep live |
| `ore_iron` | `mat_iron_ore` Iron Ore | Keep live |
| `ingot_copper` | Copper Bar | Keep live; display “Copper Bar” only after lock |
| `ingot_iron` | Iron Bar | Keep live |
| `log_softwood` | `mat_softwood` | Keep live |
| `log_oak` | `mat_oak_logs` | Keep live |
| `fish_minnow` | `fish_minnow` | Keep |
| `fish_trout` | `fish_river_trout` River Trout | Keep live |
| `fish_golden` | not in the 12 | Keep collection item. Do not also add an unmapped second golden rare. Golden Perch is a different fish and may still be added. |
| `tool_copper_pickaxe` | `tool_basic_pickaxe` | Keep live |
| `tool_iron_pickaxe` | `tool_reinforced_pickaxe` | Keep live |
| `tool_copper_axe` | `tool_basic_axe` | Keep live |
| `tool_copper_rod` | `tool_basic_rod` | Keep live |
| `consumable_healing_salve` | `cons_small_healing_tonic` | Keep live |
| `quest_watch_seal` | seal fragments | Keep live; add fragment IDs only if quests need distinct items |
| `unique_frontier_charm` | not in bible | Keep; live profiles may own it |
| copper weapons/armour/accessories | Adventurer bracket | Keep live IDs; tag bracket `Adventurer` |
| `armour_copper_boots` | omitted by bible slot list | **Keep.** EquipmentSlots and unit tests include Boots. |

New bible materials, tools II–IV except the iron pickaxe alias, remaining fish, creature drops, refined components except existing ingots, and Frontier/Veteran/Relic gear are **additions**.

Ingredient strings in the bible (`Copper Bars`, `Oak Logs`, `Iron Components`) must be normalised to live IDs before Prompt 1 coding.

---

## 5. Node, spot, recipe mapping

| Live | Bible | Action |
|------|-------|--------|
| `node_copper_vein_01` | Copper Vein | Keep |
| `node_iron_vein_01` | Iron Vein | Keep; retune tier/tool if needed |
| `node_softwood_tree_01` | Softwood Sapling | Keep |
| `node_oak_tree_01` | Oak Tree | Keep ID. **Conflict:** live oak requires Woodcutting 3; bible Oak is Tier I. Do not silently retune; log in Prompt 1. |
| `spot_pond_01` / `spot_lake_deep_01` | Haven/Silvermere spots | Keep; add named bible spots |
| `recipe_smelt_copper` | `recipe_refine_copper` | Keep live. Bible adds Coal. Quantity change is a balance proposal. |
| `recipe_smelt_iron` | `recipe_refine_iron` | Keep live |
| copper gear recipes | Adventurer recipes | Keep |

---

## 6. Enemy, boss, event, dungeon mapping

| Live ID | Bible identity | Action |
|---------|----------------|--------|
| `enemy_slime_basic` | Forest Slime | Keep ID; retitle/retune; add gel drop |
| `enemy_wildlife_basic` | Wild Boar | Keep ID |
| `enemy_bandit_basic` | Bandit Scout | Keep ID |
| `enemy_slime_elite` | no bible equivalent | Keep until regional elites exist; then decide whether it remains a local elite |
| `enemy_dungeon_slime` | Sanctum Sentinel | Keep ID; recontent |
| `enemy_dungeon_bandit` | Hollow Stalker | Keep ID; recontent |
| `enemy_dungeon_boar` | Ancient Defender | Keep ID; recontent |
| `boss_bound_warden` | Hollow Guardian | Keep ID; recontent phases if needed |
| `boss_lock_surge` | Blightwood Colossus | Keep ID; recontent |
| `event_lock_surge` | `event_blightwood_colossus` | Keep ID |
| `event_frontier_muster` | not in bible | Keep unless owner retires it |
| `dungeon_sealed_watch` | Hollow Sanctum | Keep ID |
| missing | thornling, wolves, crawler, golem, ruin roster, ashen roster, 3 remaining elites, sanctum acolyte, sanctum warden | Add new IDs using bible `mob_` names |

---

## 7. Quest mapping

**Never delete or rename completed live quest IDs.** Returning development profiles already store them.

### Main story

| Live ID | Live title | Closest bible beat | Action |
|---------|------------|--------------------|--------|
| `quest_main_arrival` | A Town That Remembers | `quest_main_001` A New Arrival | Keep live ID; rewrite copy toward bible beat if owner accepts bible story |
| `quest_intro_first_ore` | First Strike | mining intro | Keep |
| `quest_main_first_craft` | Heat and Hammer | smithing intro | Keep |
| `quest_main_skill_tour` | Four Roads Out | `quest_main_002` | Keep |
| `quest_main_missing_patrol` | The Missing Patrol | no exact bible title | Keep |
| `quest_main_recover_seals` | Seals in the Deep | seal recovery | Keep |
| `quest_main_sealed_gate` | The Cracked Ward | gate | Keep |
| `quest_main_resolution` | What the Gate Remembers | current ending | Keep. Bible `quest_main_010` is a later dungeon climax. Extending the arc must append new IDs, not rewrite this completion. |
| `quest_dungeon_intro` | The Sealed Gate | `quest_dungeon_001` | Keep |
| `quest_side_dungeon_interior` | Beyond the Seal | dungeon follow-up | Keep |

Bible skill quests `quest_mining_00x` etc. may be **added** as new IDs if they are not duplicates of existing sides (`quest_side_copper_samples`, `quest_side_softwood_timber`, `quest_side_lantern_catch`). Prefer extending existing sides when the objective is the same.

Bible side IDs `quest_side_001`…`008` must not collide with live `quest_side_*` names. Use the bible IDs only for genuinely new sides, or map onto existing sides.

### Commissions

Keep `Contracts.luau` IDs. Add the 10 bible templates as new contract IDs. Daily/weekly rotations may remain; they must not become attendance punishments.

---

## 8. UI and profile

| Live | Action |
|------|--------|
| Profile schema v1 fields | Additive only: `bank` / storage, achievement grants, bestiary already partially represented by `collections` |
| `FF_*` ScreenGuis | Keep names; restyle in Prompt 3 |
| Theme Gotham | Replace with Builder Sans in Prompt 3 |
| Party cap 4 `[PH]` | Do not lock without owner |

---

## 9. What Prompt 1 must not do

- Rename live IDs to bible IDs in place  
- Delete copper boots, Weapon2, specializations, or existing quests  
- Insert a second main-story chain beside the live one  
- Rebuild ProfileService, QuestService, DungeonService, or combat  
- Implement marketplace/trade while owner deferral stands  
- Physically rotate the map again without a new owner decision. Prompt 2 already applied the approved compass reorient.  
