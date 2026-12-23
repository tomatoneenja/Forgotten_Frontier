# WORLD DEPENDENCY MAP — Forgotten Frontier

**Date:** 2026-12-22  
**Prompt:** v5 Prompt 0  
**Scope:** Code and live-object bindings that would break if physical world objects were deleted without migration.  
**No rewrites were made.**

Coordinate system: +X east, +Z north, +Y up.

---

## 1. Stable-ID systems that can survive a world rebuild

These systems key off IDs, not mesh names. They still need the live Studio instances to exist after reseating.

| System | Binding | Source |
|---|---|---|
| Interaction registry | Tag `FF_Interactable`; attributes `InteractId`, `InteractType`, `InteractRadius`, `DefinitionId` | `src/server/Services/InteractionService.luau`, `src/client/UI/InteractionController.luau` |
| Checkpoints | Folder `World.Checkpoints`; attribute `CheckpointId` matching `WorldCatalog` | `WorldService.luau` ~110–118 |
| Discoveries | Attribute `DiscoverId` | `WorldService.luau` ~327 |
| Shortcuts | Tag `FF_ShortcutGate`; attribute `ShortcutId` | `WorldService.luau` ~140–150 |
| Gathering | Node `DefinitionId` / `InteractId` | `GatheringService.luau`, live `World.ResourceNodes` |
| Fishing | Spot `DefinitionId` / `InteractId` | `FishingService.luau`, live fishing Parts |
| Enemies | `World.EnemySpawns` parts with `EnemyDefinitionId` | `EnemyService.luau` ~141–168 |
| Merchants | `DefinitionId` `merchant_frontier_01` / `merchant_outpost_01` | live kiosk Parts |
| Crafting | `InteractId` `craft_forge_01` / `craft_forge_oldwatch`; `StationType=Forge` | live forge models |
| Storage / market | `storage_bank_kiosk`, `marketplace_kiosk` | live hub kiosks |
| Dungeon gate | Name `DungeonGateTalk_PH`; `TalkId=dungeon_gate` | `WorldService.luau` ~426–448 |
| Quests / journal | Location IDs resolved through NPC catalog or World attributes | `QuestService.luau` `_resolveMarkerPos` |

If Prompt 1 recreates parts with the **same IDs, tags, and folder roles**, these services can keep working.

---

## 2. Brittle path, name, and coordinate bindings

These must be migrated or kept compatible. Do not delete the current objects until replacements exist.

| ID | File | Binding | Break if |
|---|---|---|---|
| D-01 | `WorldService.luau` | `Workspace.World` must exist | World folder renamed/deleted before scan |
| D-02 | `WorldService.luau` | `World.Checkpoints`, `SafeZones`, `Boundaries` | Folders missing; fall recovery idle |
| D-03 | `WorldService.luau` | `World.Region.DungeonEntrance.DungeonGateTalk_PH` | Gate path/name changes |
| D-04 | `NpcService.luau` | `World.NPCs`; recreates `RuntimeNPCs_PH`; relabels `InteractionMarker` as Mara | NPCs folder deleted |
| D-05 | `NpcService.luau` | `Npcs.luau` `spawn.x/z` + Terrain raycast; catalog Y is fallback | Catalog coords not updated after new geography |
| D-06 | `EnemyService.luau` | `World.EnemySpawns`, fallback `Development.Blockout.EnemySpawns` | Spawn folder deleted; wilderness empty |
| D-07 | `EnemyService.luau` | Runtime folder `Workspace.FF_Enemies` | Not overworld art; do not treat as terrain |
| D-08 | `QuestService.luau` | Scans World descendants for `CheckpointId` / `DiscoverId` / `TalkId` / `NpcId` | Markers removed without replacements |
| D-09 | `QuestService.luau` | Fallback `World.Hub.TownBeacon_PH` | Beacon model renamed/deleted |
| D-10 | `WorldController.luau` | Fallback `World.Hub.RegionGateMarker` | Compass hint lost |
| D-11 | `EventService.luau` | `World.Region.EventGround`; creates `EventMarker_PH` at **`(420, 14, 2100)`** | Event participation radius uses stale hardcoded point; live ground at that xz is Y **46.6** |
| D-12 | `DungeonInterior.luau` / `DungeonService.luau` | Runtime `Workspace.FF_DungeonInterior`; template `ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH`; door/spawn names | Interior template deleted; overworld rebuild must not touch this |
| D-13 | `ServerBootstrap.server.luau` | Debug probes look for `FF_Enemies` / `FF_Telegraphs` | Dev probes only |
| D-14 | Live fishing Parts | Must sit on/near water | New lakes/rivers moved without reseating spots |
| D-15 | Live safe zones | `EnemyService` skips spawns inside safe volumes | Hub safe zone is currently **480 x 90 x 580**; wrong size after Haven reshape would suppress or leak enemies |
| D-16 | `SpawnLocation` | `(0, 19.2, -70)` | Spawn buried or floating after terrain rebuild |
| D-17 | `QuestService.luau` `_visitTick` ~1179–1184 | NPC visit uses catalog `spawn.x/y/z`, **not** the live model or Terrain Y | Visit objectives fail after NPC XZ/Y move; hub catalog Y is often `4` while live ground is ~19 |
| D-18 | `QuestService.luau` ~1170–1177 | Visit `landmark_hub_beacon` within `VISIT_RANGE = 28` of `TownBeacon_PH` | Beacon visit never fires if the placeholder model is removed without a replacement of the same name |
| D-19 | `EnemyService.luau` ~153–159 | Spawn uses marker `Position` with **no Terrain snap** | Enemies float or bury if markers are not reseated onto new ground |
| D-20 | `NpcService.luau` ~182–183 | Template-less placeholder NPCs use catalog `spawn.y` with no Terrain snap | Placeholder NPCs float/sink after terrain change |
| D-21 | `Dungeons.luau` `interiorOrigin = (0, 80, 8200)`; `DungeonService.luau` ~620 | Interior builds far north; encounter start uses `Z > origin.Z + 16` | Overworld expansion past `z≈8200` can collide with the interior; keep the interior isolated |
| D-22 | `GatheringService.luau` ~67, ~98; `FishingService.luau` ~131 | Missing `DefinitionId` silently defaults to `node_copper_vein_01` / `spot_pond_01`; depleted trees hide child named `Foliage` | Recreated nodes/spots without `DefinitionId` grant the wrong resource; trees without `Foliage` lose stump cue |
| D-23 | `InteractionService.luau` ~159–167 | Click hosts look for child `Body` or `Anvil` | Recreated nodes/forges without those child names lose click fallback |
| D-24 | `WorldService.luau` `FALL_Y = -18` | Fall recovery below Y -18 | New terrain/water below -18 constantly recovers; higher voids may never recover |
| D-25 | `tools/terrain/restore_live_occupancy.luau` | Occupancy restore still stamps dungeon gate `z=4020` and older anchors | Do **not** re-run this tool after a geometry replace; it would restamp stale placements |
| D-26 | Discovery attribute name | Code reads **`DiscoverId`**, not `DiscoveryId` | Recreated discovery parts with the wrong attribute name cannot be claimed |
| D-27 | `QuestService.luau` `_resolveMarkerPos` ~1050–1052 | Journal / compass NPC markers use catalog `spawn.x/y/z`, not the live NPC model | Compass points at stale catalog coordinates and catalog Y after the world moves |
| D-28 | `EncounterService.luau` ~96–100 | Interior markers named `spawn_slime_*` / `spawn_bandit_*`; any other definition uses prefix `spawn_boar` | Dungeon interior marker names must stay; this is not overworld art |
| D-29 | `src/client` | No `LoadAnimation` calls found | Not a world-geometry dependency; animation remains a later presentation gap |

---

## 3. Catalog coordinates that are layout hints, not live instances

NPC bodies are **not** stored in Edit Workspace. `NpcService` spawns them in Play from `src/shared/definitions/Npcs.luau`.

Current catalog examples that must be updated with the new world, not deleted:

| NPC ID | Catalog spawn | Notes |
|---|---|---|
| `npc_guide_mara` | `(8, 4, -8)` | Y is fallback; live marker `(8, 19.8, -4)` |
| `npc_smith_brann` | `(-210, 4, -10)` | Near forge `(-200, 23.3, -8)` |
| `npc_scout_sela` | `(32, 14, 1220)` | Matches current Wayfarer |
| `npc_kael_scout` | `(24, 16, 2320)` | **Stale vs Ashen checkpoint `z≈3386`**. Ground at `(24, 2320)` is Y 21.9, still in the ruins band |

Quest marker resolution uses these catalog positions for NPC locations. Moving the physical world without updating catalog x/z will send players to empty ground.

---

## 4. Live gameplay positions that future placement must remap

Current live anchors, to be remapped in Prompt 1 while keeping IDs:

| Role | Live position |
|---|---|
| Spawn | `(0, 19.2, -70)` |
| Hub checkpoint | `(0, 19.4, -40)` |
| Softwood checkpoint | `(-520, 21.9, 180)` |
| Lanternmere checkpoint | `(-732, 14.2, -40)` |
| Copperdeep checkpoint | `(464.2, 26.5, 80)` |
| Outpost checkpoint | `(20, 19.4, 1220)` |
| Oldwatch checkpoint | `(0, 24.2, 2183.7)` |
| Ashenwilds checkpoint | `(126, 14.3, 3385.7)` |
| Dungeon checkpoint / gate | `(0, 22.5, 4020)` / talk part `(0, 27.2, 4020)` |
| Shortcut softwood | `(-640, 23.3, 520)` |
| Shortcut lanternmere | `(-820, 12.4, -40)` |
| Shortcut copperdeep | `(762, 12.6, 160)` |
| Shortcut oldwatch | `(0, 30.1, 2764)` |

Straight-line checkpoint distances at WalkSpeed 16, not path times:

| Pair | Studs | Seconds |
|---|---:|---:|
| Hub → Softwood | 565 | 35 |
| Hub → Copperdeep | 479 | 30 |
| Hub → Outpost | 1260 | 79 |
| Outpost → Oldwatch | 964 | 60 |
| Oldwatch → Ashenwilds | 1209 | 76 |
| Ashenwilds → Dungeon | 647 | 40 |
| Hub → Dungeon | 4060 | 254 |

These are current-world measurements, not approved new-world travel times.

---

## 5. What Art does **not** drive

Live census found no `FF_Interactable` requirement on `Workspace.World.Art`. Services do not scan Art folders. `Landmark_Beacon` is visual; quest fallback uses `TownBeacon_PH`. `Prop_Anvil` is decorative; crafting uses `ForgeAnvil_PH`.

Art may still provide collision. Removing Art before replacement buildings exist can change walkability, but it does not remove interact IDs.

`HavenGardenOak` contains procedural ModuleScripts. They are presentation generators, not remotes. They can be archived with Art; do not copy them into the new world as gameplay.

---

## 6. Migration requirements for Prompt 1

1. Keep `Workspace.World` and the gameplay folder names, or add a compatibility scan before renaming.
2. Recreate every stable ID in `WORLD_OBJECT_PRESERVATION_INVENTORY.csv` with category `B_gameplay`.
3. Reseat anchors onto new Terrain, including enemy spawn marker Y. Then update `Npcs.luau` x/y/z so quest visit ticks and placeholder NPCs match live ground.
4. Replace EventService hardcoded coordinates with a live marker or region-relative placement. `Events.luau` `markerOffset` is unused by EventService.
5. Keep dungeon template, room names, overworld gate TalkId, and interior origin isolation at `z≈8200`.
6. Recreate bounds/FallRecovery before removing old safety plates. Recheck `FALL_Y = -18` against new water/void heights.
7. Do not parent archived Art back into Workspace as the new world. Do not re-run `tools/terrain/restore_live_occupancy.luau`.
8. Recreated nodes/forges/discoveries must keep `DefinitionId`, `DiscoverId`, `FF_Interactable`, and child names `Body` / `Anvil` / `Foliage` where those cues are used.
9. Add regression checks: 8 checkpoints, 8 safe zones, 4 shortcuts, 48 nodes, 30 enemy spawns, 25 NPCs, beacon visit, NPC visit, dungeon enter/exit.

No code was rewritten in this prompt.
