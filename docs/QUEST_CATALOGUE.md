# Quest Catalogue — Forgotten Frontier

**Status:** Provisional Phase 4 catalogue. Titles and prose pending owner approval.  
**IDs are stable.**

**Current content guide:** Quest records to add or complete now come from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. This catalogue is Phase 4 implementation evidence. Preserve IDs and record mapping.

Quest types: `Main` | `Side` | `Repeatable`.  
Repeatable skill work also continues through existing **contracts**.

Pinned objectives: max **3**. Acceptance is unlimited.

---

## Main arc

| ID | Title [PH] | Giver | Prerequisites | Core objectives | Reward |
|----|------------|-------|---------------|-----------------|--------|
| `quest_main_arrival` | A Town That Remembers | Mara | none | Talk Mara; visit beacon | 12 currency, 10 Combat XP |
| `quest_intro_first_ore` | First Strike | Mara | arrival | Mine 1 copper ore | 15 currency, 20 Mining XP |
| `quest_main_first_craft` | Heat and Hammer | Brann | first ore | Talk Brann; refine 1 copper ingot; optional bracelet craft | 20 currency, 20 Smithing XP; bonus 8 currency |
| `quest_main_skill_tour` | Four Roads Out | Mara | first craft | Visit Softwood, Lanternmere, Oldwatch checkpoints; catch 1 minnow; defeat 1 slime; optional softwood chop | 25 currency, 12 Woodcutting XP; bonus 6 currency |
| `quest_main_missing_patrol` | The Missing Patrol | Rook | skill tour | Talk Rook; investigate Oldwatch journal; discover Watch Seal collectible | 30 currency, 16 Combat XP |
| `quest_main_recover_seals` | Seals in the Deep | Sela | missing patrol | Defeat elite slime; deliver Watch Seal to Sela | 40 currency, 30 Combat XP, 2 healing salves |
| `quest_main_sealed_gate` | The Cracked Ward | Sela | recover seals | Visit outpost; investigate dungeon gate; use gate prompt; talk Sela | 35 currency, 18 Combat XP |
| `quest_main_resolution` | What the Gate Remembers | Mara | sealed gate | Return to Mara | 50 currency, 24 Combat XP, Frontier Charm |

`quest_dungeon_intro` remains the inspect-gate stub used by world discovery. Main arc `quest_main_sealed_gate` is the authored climax inspect.

---

## Side quests

| ID | Purpose | Giver / discovery | Objective | Reward |
|----|---------|-------------------|-----------|--------|
| `quest_side_slime_sweep` | Combat | Rook | Kill 4 slimes | 20 currency, Combat XP |
| `quest_side_boar_trouble` | Combat / wildlife | Ash | Kill 3 boars | 18 currency |
| `quest_side_bandit_watch` | Combat | Rook | Kill 3 bandits | 22 currency |
| `quest_side_copper_samples` | Mining | Tess | Gather 5 copper ore | 16 currency, Mining XP |
| `quest_side_softwood_timber` | Woodcutting | Ash | Gather 5 softwood | 16 currency, Woodcutting XP |
| `quest_side_lantern_catch` | Fishing | Nel | Catch 3 minnows | 16 currency, Fishing XP |
| `quest_side_bracelet_commission` | Smithing | Brann | Craft 1 copper bracelet | 24 currency, Smithing XP |
| `quest_side_overlook` | Exploration | Orin / board / overlook discovery | Discover Frontier Overlook | 18 currency |
| `quest_side_journal_circuit` | Lore | Orin | Discover 4 subarea journals | 22 currency |
| `quest_side_orin_lore` | NPC story | Orin | Talk Orin; investigate Watch Seal collectible | 18 currency |
| `quest_side_outpost_delivery` | Delivery | Lira / Sela | Deliver 1 copper ingot to Sela | 20 currency |
| `quest_side_stand_together` | Party / assist | Rook | Assist: defeat 3 enemies (party share) | 20 currency |
| `quest_dungeon_intro` | Dungeon hook | Discovery | Investigate sealed gate | 10 currency |
| `quest_side_dungeon_interior` | Complete dungeon | Sela | Complete The Sealed Watch `[PH]` (unlocked in Phase 5) | 40 currency |

Optional bonuses exist on combat, gathering, and journal quests.

Discovery sources: NPCs, hub/outpost boards, environmental discoveries, and profile-ready notifications.

---

## Repeatables

Permanent contracts remain always listed:

- Copper Haul, Timber Run, Pond Catch, Ingot Quota, Slime Sweep

Daily rotation: 3 templates from a handcrafted pool, refresh at 00:00 UTC.  
Weekly rotation: 1 larger bounty / muster, refresh Monday 00:00 UTC.

Missing a day does not remove permanent contracts and does not apply a streak penalty.

`quest_repeat_frontier_muster` is the optional weekly muster: accept at the board, earn live event contribution credit, turn in at Rook. Missing a week does not lock later musters. Overworld kills alone no longer count as event contribution.

---

## Objective types used

kill, gather, craft, refine, deliver, discover, interact, talk, investigate, visit, complete_dungeon, contribute_event, assist_party.

---

## Dependency graph

See `docs/NARRATIVE_CONTENT_BIBLE.md` §7.
