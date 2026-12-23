# Phase 2 Environment Audit — Forgotten Frontier

**Mode:** Read-only Prompt A. No Studio instance was created, edited, moved, deleted or imported.  
**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development, place `105526720975275`, universe `10792352391`. Confirmed through the Studio MCP session list before inspection.  
**Studio mode:** Edit.  
**Git:** `main` @ `2899dbd`. Working tree was already dirty before this audit. No commit was made.  
**Companion files:** the other eight documents in `docs/phase2-rebuild/`.

## 1. Verdict

The failed Phase 2 layer is confirmed. Frontier Haven is a loose group of box buildings on open grass. The regions are small dressed islands of repeated AI-generated meshes. The Phase 1 terrain is the strongest part of the world and stays locked.

The environment art itself carries **no gameplay logic**. Every object under `Workspace.World.Art` has zero scripts, zero ProximityPrompts, zero Attachments and zero gameplay tags. The gameplay lives in separate folders. That makes the art layer replaceable, provided the art that currently overlaps gameplay markers is rebuilt around those markers.

## 2. Document reconciliation

| Source | What it says | Live finding | Resolution for this plan |
|---|---|---|---|
| `PROJECT_STATUS.md`, `AGENT_START_HERE.md`, `AGENT_HANDOFF.md` | Waiting for terrain acceptance; dressing has not started | Dressing exists. `DECISION_LOG.md` DL-014 and DL-015 record terrain acceptance and the compact Haven layout | Status files are stale. Use the live place and DL-014/DL-015 |
| `TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md` | Forge shelf near `(-190, 45, -16)`, market near `(188, 43, -8)`, Art folders empty | Haven services were moved by `HAVEN_COMPACT_MOVE_TABLE.csv`. Art folders are populated | Live positions win. Regional route and cave cues in that file remain useful |
| `docs/HUB_MASTERPLAN.md` | Compact district logic; dock near `z≈-200` | District logic matches live services. Water begins near `z≈-270` | Keep district logic. Dock follows the live cove, per DL-015 |
| `ENVIRONMENT_QA_REPORT.md` | Saved place version 199; rollback 193 | `game.PlaceVersion` read **174** during this audit | Version numbers disagree. Prompt B must take a fresh backup and record the new version. Do not rely on 193 or 199 alone |
| `docs/WORLD_ART_BIBLE.md` | Palette, scale and architecture rules | Direction is sound. The built result does not follow it | This rebuild's art bible supersedes it for production and keeps its palette |
| Content Bible | Proposed NPC names such as Elara Venn, Bram Ironhand | Live IDs are `npc_guide_mara`, `npc_smith_brann`, `npc_merchant_lira` and others | Keep live IDs. Display names stay `[PH]` |
| `WORLD_DEPENDENCY_MAP.md` | Event marker stale at `(420, 14, 2100)` | `EventService` now creates `EventMarker_PH` at `(40, 14.1, 3600)` | Dress the arena at the live marker |
| Decision 116 | Magical frontier town around a major magical landmark | Current landmark is a glowing AI obelisk | Keep the landmark role and its query objects. Replace the mesh |
| DL-013 | Custom-kit-first art. No paid assets | Marketplace search found no free coherent kit | Custom kits remain the production path |

## 3. Visual-layer ownership map

| Layer | Where it lives | Count / evidence | Rule |
|---|---|---|---|
| Terrain | `Workspace.Terrain` | One Terrain object. Water surface about Y 8.2 | **Locked.** No shape, elevation, water or boundary edits |
| Environment-only assets | `Workspace.World.Art` | 1,552 descendants. 0 scripts, 0 prompts, 0 attachments, 0 gameplay tags | Replaceable under the manifest |
| Gameplay-interactive assets | `World.Hub`, `World.Checkpoints`, `World.ResourceNodes`, `World.Discoverables`, `World.Region` | Tag `FF_Interactable`; attributes `InteractId`, `InteractType`, `InteractRadius`, `DefinitionId`, `DiscoverId`, `CheckpointId` | Keep the instance. Repair the visual skin only |
| Invisible gameplay objects | `World.SafeZones`, `World.Boundaries`, invisible kiosks, `HubGround`, `SpawnPlaza`, enemy spawn pads | Transparency 1 or thin pads | Retain. Never delete because they look plain |
| NPCs / enemies | `Npcs.luau` catalog; `World.NPCs.InteractionMarker`; `World.EnemySpawns` | 25 catalog NPCs spawn at Play. 30 enemy spawn parts | Keep positions. Keep approach space clear |
| Technical infrastructure | `Workspace.SpawnLocation`, `Baseplate`, `SafetyPlate_*`, `Development`, `ServerStorage` holds, `Lighting` | Spawn, fall recovery, archives, kits | Retain. Lighting may be tuned only in a later approved lighting pass |

### Code bindings that must survive

| Binding | Source | Consequence |
|---|---|---|
| `World.Hub.TownBeacon_PH` | `QuestService.luau` | Beacon visit fails if renamed or removed |
| `World.Hub.RegionGateMarker` | `WorldController.luau` | Compass fallback lost |
| `World.Region.DungeonEntrance.DungeonGateTalk_PH` | `WorldService.luau` | Dungeon access lost |
| `FF_Interactable` and `InteractId` | `InteractionService.luau`, `InteractionController.luau` | Interaction lost |
| Child `Body` / `Anvil` | `InteractionService.luau` | Click fallback lost |
| Child `Foliage` on chop nodes | `GatheringService.luau` | Depleted-tree cue lost |
| `World.Checkpoints`, `SafeZones`, `Boundaries`, `EnemySpawns`, `NPCs`, `EventGround` | `WorldService`, `EnemyService`, `NpcService`, `EventService` | Folders must keep their names |
| `DiscoverId`, `CheckpointId`, `ShortcutId`, `EnemyDefinitionId`, `DefinitionId` | service scans | IDs must not change |
| NPC `spawn` tables | `src/shared/definitions/Npcs.luau` | Update catalog if an NPC is ever moved |
| Dungeon interior origin `(0, 80, 8200)` | `DungeonService` | Do not dress the overworld into this origin |

No script in `src/` references `World.Art` object names.

## 4. Evidence index

Captures were inspected in the Studio Edit viewport. The MCP capture tool does not write image files, so each view is recorded by capture ID and camera. Player-height views use an eye height about 5–7 studs above local ground. A Play-mode walk was not run in this read-only prompt.

| ID | Camera | Look at | Subject |
|---|---|---|---|
| H01 | `(170, 170, -260)` | `(0, 25, -20)` | Haven aerial from the south-east |
| H02 | `(0, 30, -112)` | `(0, 28, -40)` | Arrival gate and hall front |
| H03 | `(-30, 30, -22)` | `(4, 30, 6)` | Central square |
| H04 | `(-36, 30, -6)` | `(-72, 30, 12)` | Forge |
| H05 | `(40, 30, -10)` | `(82, 30, 12)` | Market |
| H06 | `(20, 32, 30)` | `(40, 30, 62)` | Storage and north gate |
| H07 | `(10, 24, -225)` | `(24, 10, -320)` | Fishing dock |
| H08 | `(-50, 34, -70)` | `(-95, 34, -20)` | West residences |
| H09 | `(-40, 32, 48)` | `(-75, 30, 68)` | Training yard |
| H10 | `(0, 29, -55)` | `(0, 29, -32)` | Hall interior |
| H11 | `(-150, 130, 150)` | `(0, 24, -40)` | Haven aerial from the north-west |
| J01 | `(-120, 40, 10)` | `(-260, 40, 60)` | Haven–Greenveil road |
| J02 | `(130, 42, 0)` | `(300, 30, 60)` | Haven–Ironridge road |
| J03 | `(0, 34, 80)` | `(0, 36, 130)` | North exit |
| G01 | `(-400, 56, 110)` | `(-470, 52, 160)` | Outerwood |
| G02 | `(-760, 120, 360)` | `(-860, 150, 420)` | Deepwood |
| G03 | `(-670, 18, -10)` | `(-860, 10, 10)` | Silvermere |
| G04 | `(-990, 76, 630)` | `(-1040, 85, 680)` | Ancient Grove |
| G05 | `(-960, 190, 560)` | `(-1040, 70, 700)` | Ancient Grove aerial |
| I01 | `(420, 28, 70)` | `(500, 28, 130)` | Lower Pass |
| I02 | `(690, 28, 175)` | `(720, 20, 215)` | Old Mines |
| I03 | `(930, 150, 470)` | `(990, 150, 540)` | Upper Ridge |
| I04 | `(840, 100, 110)` | `(855, 70, 60)` | Deep Veins descent |
| I05 | `(700, 16, 190)` | `(725, 10, 215)` | Old Mines mouth |
| I06 | `(850, 14, 55)` | `(865, 10, 30)` | Deep Veins chamber |
| W01 | `(60, 37, 1640)` | `(60, 34, 1690)` | Wayfarer, camera inside terrain |
| W02 | `(20, 75, 1610)` | `(60, 32, 1682)` | Wayfarer oblique |
| R01 | `(0, 22, 2010)` | `(0, 20, 2090)` | Broken Causeway |
| R02 | `(0, 50, 2310)` | `(0, 52, 2362)` | Sunken Temple art site |
| R03 | `(215, 36, 2330)` | `(245, 28, 2368)` | Forgotten Library |
| R04 | `(0, 72, 2505)` | `(0, 66, 2550)` | Hollow Depths mouth |
| R05 | `(0, 16, 2590)` | `(0, 12, 2630)` | Hollow Depths interior, inconclusive |
| R06 | `(-200, 22, 2300)` | `(-240, 14, 2345)` | West temple discovery, underside view |
| R07 | `(-120, 260, 1950)` | `(0, 20, 2380)` | Ruins oblique |
| A01 | `(20, 62, 2880)` | `(30, 62, 2950)` | Ashen Trail |
| A02 | `(-80, 78, 3010)` | `(-120, 66, 3060)` | Ember Caves approach |
| A03 | `(200, 82, 3180)` | `(245, 74, 3220)` | Cindered Grove |
| A04 | `(40, 22, 3550)` | `(30, 18, 3600)` | Shattered Basin |
| A05 | `(-205, 17, 3150)` | `(-230, 12, 3190)` | Ember interior, inconclusive |
| S01 | `(20, 32, 3670)` | `(20, 32, 3722)` | Sanctum gate |
| O01 | `(0, 2600, -900)` | `(0, 0, 1500)` | Island overview |

## 5. Asset inventory of the failed layer

The regional foliage and ruin pieces come from **12 unique AI-generated meshes**, all tagged `AssistantAIGeneratedAsset` and set to `Plastic`.

| Mesh ID | Role | Live copies |
|---|---|---:|
| `106140975092441` | Broccoli oak | 72 |
| `85391540576588` | Fern | 51 |
| `93096263664576` | Rounded boulder | 44 |
| `121085918864108` | Cone pine | 40 |
| `75922709670128` | Burnt tree with red cracks | 34 |
| `108846296690987` | Classical column | 30 |
| `96920377189805` | Basalt cluster | 25 |
| `119557967557497` | Small ruin arch | 5 |
| `121759125383596` | Tent | 3 |
| `117590141036653` | Grove hero tree | 1 |
| `103973466656584` | Haven monument | 1 |
| `112121127729393` | North gate arch | 1 |

Haven buildings are assemblies of Parts: plank walls, flat plaster, simple slate wedges and white plinths.

## 6. Frontier Haven

### 6.1 Overall

**Exists now.** A compact district layout is present. Services sit near the square. The town shelf is about Y 23–26. West and east shoulders rise to Y 30–40.

**Poor.** Buildings are detached boxes. Streets are flat paving strips that stop short. Lawns separate districts. There is no skyline hierarchy.

**Retain.** District positions, service markers, spawn, safe zone, terrain shelf and cove.

**Replace.** All `World.Art.Haven` visual content.

**Missing.** A real gate, a civic landmark, connected streets, shop frontages, yards, a waterfront, route signs and purposeful dressing.

### 6.2 Districts

| District | Art path | Centre / size | What is there | Defect | Gameplay inside or beside it |
|---|---|---|---|---|---|
| Streets | `Art.Haven.Streets` | `(0, 24, -71)`, 70×24×371 | 23 `Pave` slabs | Disconnected strips; gaps; one 180-stud cobble slab | `HubGround`, `SpawnPlaza`, `PartyGatherPad_PH` sit on paving |
| Arrival | `Art.Haven.Arrival` | `(0, 31, -84)`, 36×13×28 | Two limestone posts and a plank lintel | Primitive arch; default spawn decal | `SpawnLocation (0, 24.8, -80)`; `npc_guide_mara (6, 24, -78)` |
| Hall | `Art.Haven.Hall` | `(0, 36, -43)`, 35×26×29 | Box hall, banner pole, one interior light | Blocks the arrival-to-square sightline; empty interior | `Checkpoint_Hub (0, 23.9, -40)` is inside the hall; `QuestBoard_PH (-8, 26.9, -56)` and `ContractBoard_PH (8, 26.8, -56)` intersect the front wall; `npc_archivist_orin (-10, 23.7, -40)` |
| Square | `Art.Haven.Plaza` | `(4, 39, 0)`, 49×32×50 | Glowing obelisk, broccoli oak, boulder, slab benches | Over-glowing landmark; mismatched paving; toy benches | `TownBeacon_PH (0, 31.4, 6)`, `Discover_HubBeacon (0, 24.5, 6)`, `Discover_collect_haven_old_tree (18, 24.3, 14)`, `Discover_lore_first_settlement (-16, 24.7, 8)`, `CopperVein_PH (-28, 25, 24)` |
| Forge | `Art.Haven.Forge` | `(-71, 37, 10)`, 50×25×49 | Closed plank box, stone hearth cube, neon glow, crates | No forge mouth, chimney identity or work yard | `ForgeAnvil_PH (-64, 26.5, 14)` with child `Anvil`; `npc_smith_brann (-62, 25.2, 8)` |
| Market | `Art.Haven.Market` | `(80, 36, 10)`, 44×24×24 | Market hall box and three identical stalls | Flat awning slabs; no goods; stalls overlap markers | `MerchantStall_PH (70, 26.1, 6)`, `MarketKioskTalk_PH (78, 26.5, 14)`, `npc_merchant_lira (64, 23.7, 6)` |
| Storage | `Art.Haven.Storage` | `(62, 33, 63)`, 37×20×25 | Box storehouse and two crates | No storage identity; isolated on grass | `BankKioskTalk_PH (62, 25.6, 50)`, `npc_hobb_quartermaster (58, 23.4, 58)` |
| Training | `Art.Haven.Training` | `(-67, 33, 67)`, 74×18×34 | Shed, fence posts, two dummy posts | Red dummy block; no yard surface | `TrainingYard.TestDummy (-68, 27.5, 64)`, `npc_rowan_instructor (-64, 24.7, 60)` |
| Residences | `Art.Haven.Residences` | `(0, 39, -59)`, 234×28×141 | Five named houses | Same box grammar; no yards or gardens | None inside the houses |
| Dock | `Art.Haven.Dock` | `(24, 17, -301)`, 40×25×123 | Straight plank pier and fish hut | Bare pier; hut is another box; no shore composition | `HavenDock_PH (18, 8.6, -360)` |
| North gate | `Art.Haven.Gate` | `(0, 38, 110)`, 18×20×8 | Cartoon arch with teal bar | Toy-like; stands alone on grass | `RegionGateMarker (0, 27.9, 110)`, `npc_warden_rook (0, 25.6, 96)` |
| Dressing | `Art.Haven.Dressing` | `(5, 22, -90)` | 9 stick lanterns and 2 ferns | Isolated, no clusters | — |

Residence boxes: `HomeWestCottage (-93, 38, -36)`, `HomeWestJetty (-97, 40, -8)`, `HomeEastLong (95, 34, -34)`, `HomeEastPlaster (99, 37, -6)`, `HomeFisher (-28, 37, -119)`.

North of the gate, `Discover_region_forgotten_frontier (0, 44.7, 180)` and `Discover_secret_region_overlook (40, 43.1, 200)` sit on the rising exit road.

## 7. Routes and junctions

| Route | Live cue | Current look |
|---|---|---|
| Haven–Greenveil | `(0,-30) (-160,20) (-320,80) (-460,140)` | Bare dirt ribbon across open grass. J01 |
| Haven–Ironridge | `(0,-30) (180,10) (330,55) (460,100)` | Bare dirt ribbon toward a slate range. J02 |
| Haven north exit | `(0,110)` rising to `(0,180)` at Y 44 | Gate arch on grass; no road continuation dressing. J03 |
| Greenveil–Wayfarer and Ironridge–Wayfarer | Meet at Wayfarer `(60, 1680)` | Undressed saddle |
| Wayfarer–Ruins | `(60,1680)` to `(20,2220)` | Open slope into pale ruins upland |
| Ashen spine | `(20,2920)` to gate `(20,3720)` | Repeated burnt trees on pale ground |

`World.Routes` is empty. Roads are Terrain ground. Dressing must keep an 8–14 stud wilderness core clear.

## 8. Greenveil Woods

| Subarea | Art | Exists now | Poor / missing | Gameplay to protect |
|---|---|---|---|---|
| Outerwood | `Art.Greenveil.Outerwood` `(-464, 48, 140)`, 179×52×155 | 28 oaks, 18 ferns, 8 rocks | One oak silhouette; bare road; no trailhead, bridge or camp | `Checkpoint_Softwood (-460, 50.4, 140)`, softwood nodes, `StoneDeposit_PH`, `CoalSeam_PH`, `GreenveilStream_PH`, `npc_woodcutter_ash (-468, 45.8, 156)` |
| Deepwood | `Art.Greenveil.Deepwood` `(-849, 145, 400)`, 223×110×188 | 26 oaks, 10 pines, 16 ferns on a steep slate slope | Same oaks; trees perched on rock; no forester shelter or fallen giant | Oak, birch, bark and hollow nodes; `ShortcutGate_shortcut_softwood (-700, 141.7, 520)`; wolf and thornling spawns |
| Silvermere | `Art.Greenveil.Silvermere` `(-771, 21, 4)`, 181×30×95 | Jetty, 14 reeds, 9 shore rocks | Oak grows through the jetty and covers the checkpoint; flat reed cards; no hut | 8 fishing spots, `Checkpoint_Lanternmere (-692, 11.2, -4)`, `ShortcutGate_shortcut_lanternmere (-846, 15.1, -6)`, waterfall splash |
| Ancient Grove | `Art.Greenveil.AncientGrove` `(-1035, 71, 675)`, 128×67×115 | Larger broccoli hero tree, 12 oaks, 2 columns | Hero is not ancient; classical column is off-style; grove is a small island on a ridge | `AncientTree_PH (-1040, 72.7, 680)`, grove nodes, `Spawn_Softwood_GroveGuardian (-1040, 61.4, 700)`, shrine and rootbound discoveries |

G04 showed a large dark wedge floating above the grove. Raycasts did not hit an instance, and voxel samples above the grove found no terrain there. The cause is unidentified. Mark **OWNER REVIEW**. Do not edit terrain.

## 9. Ironridge Pass

| Subarea | Art | Exists now | Poor / missing | Gameplay to protect |
|---|---|---|---|---|
| Lower Pass | `Art.Ironridge.LowerPass` `(477, 30, 101)` | 14 pines, 8 rocks, one brace, a short rail, a crate | No mountain gate or miner camp | `Checkpoint_Copperdeep (460, 20.6, 100)`, `CopperVein_HubApproach_PH (340, 19.6, 90)`, `IronridgeRiver_PH (604, 8.7, 148)`, `npc_miner_tess (472, 17.5, 112)` |
| Old Mines | `Art.Ironridge.OldMines` `(714, 18, 207)` | 8 rocks, 2 braces, rail, barrel | Raw cave hole; scattered identical rocks | Copper, tin, iron and lumen nodes; `ShortcutGate_shortcut_copperdeep (720, 27.1, 200)` overlaps `Rock2`; `Discover_landmark_copper_shaft (700, 19.6, 220)` |
| Upper Ridge | `Art.Ironridge.UpperRidge` `(973, 142, 522)` | 10 pines, 8 rocks | No overlook, watch post or bridge | Silver, gold and rare copper nodes; overlook and vein discoveries; mine warden spawn |
| Deep Veins | `Art.Ironridge.DeepVeins` `(851, 76, 71)` | Brace, rail scrap, rock, pines | Undressed mouth and chamber | `AzureCluster_PH (860, 10, 40)`, `Discover_collect_copperdeep_crystal`, `Spawn_Copper_Golem (880, 10, 20)` |

The mountain terrain is worth keeping. The mining language is almost absent.

## 10. The Forgotten Ruins

| Subarea | Art | Exists now | Poor / missing | Gameplay to protect |
|---|---|---|---|---|
| Broken Causeway | `Art.Ruins.Causeway` `(0, 17, 2070)`, 24×11×64 | 12 identical intact columns in two rows and a small arch | Parade of clones; no causeway deck, collapse or camp | `Checkpoint_Oldwatch (20, 12.7, 2140)`, `Discover_collect_ruins_causeway`, `npc_kael_scout (36, 12.4, 2088)` |
| Sunken Temple | `Art.Ruins.SunkenTemple` `(0, 50, 2359)` | Arch, 4 columns, 2 slab walls buried in a hillside | Not a temple. The temple discovery is elsewhere at `(-240, 13.6, 2340)` | `Discover_collect_ruins_temple (-240, 13.6, 2340)`, `Discover_collect_oldwatch_seal (-220, 13.6, 2360)` |
| Library | `Art.Ruins.Library` `(242, 31, 2366)` | Slab walls, a floating shelf, a desk | Embedded in slopes; no archive | `ForgeAnvil_Oldwatch_PH (248, 26.4, 2368)` overlaps desk and wall; `LibraryPool_PH`; library discovery |
| Hollow Depths | `Art.Ruins.HollowDepths` `(-2, 66, 2546)` | Small arch and 2 half-buried columns | Mouth is unreadable; interior undressed | `HollowDepths_PH (0, 8.5, 2620)`, `ShortcutGate_shortcut_oldwatch (0, 57.6, 2580)`, ruin keeper spawn, `Discover_landmark_oldwatch_tower (20, 65.7, 2540)` |

The ruins upland reads pale and snow-like. Terrain `Limestone` colour is `#FFF3C0`. Recolouring terrain materials needs owner approval.

## 11. Ashenwilds

| Subarea | Art | Exists now | Poor / missing | Gameplay to protect |
|---|---|---|---|---|
| Ashen Trail | `Art.Ashenwilds.Trail` `(24, 61, 2931)` | 16 burnt trees, 10 basalt clusters, crate, barrel | One deadwood shape; red cracks on every trunk; pale ground | `Checkpoint_Ashenwilds (20, 54.2, 2920)`, `EmberwoodTree_PH (-40, 68.7, 3000)`, expedition discoveries |
| Ember Caves | `Art.Ashenwilds.EmberCaves` `(-112, 71, 3055)` | Mouth rocks and dressing | Mouth not readable; chamber undressed | Starsteel, emberstone and ancient crystal nodes; ember wraith spawn |
| Cindered Grove | `Art.Ashenwilds.CinderedGrove` `(243, 77, 3217)` | 12 burnt trees, 6 stone-ring parts | No burnt hero tree | `HeartwoodTree_PH (240, 70.4, 3220)`, `Discover_lore_ashen_change`, beast spawn |
| Shattered Basin | `Art.Ashenwilds.ShatteredBasin` `(42, 22, 3604)` | 8 basalt clusters and a sentinel | No arena floor, edge or approach | Event marker `(40, 14.1, 3600)`, basin fishing spots, champion spawn |

## 12. Wayfarer's Rest and Sanctum approach

**Wayfarer.** `Art.Wayfarer.Outpost (60, 38, 1681)`, 67×20×57. Two tents, three crates, a barrel, a sign stick and a fire disc. It is a campsite, not a crossroads outpost. `MerchantStall_Outpost_PH (78, 30.6, 1692)` overlaps `OutpostPineB`. Protect `Checkpoint_Outpost (60, 30.8, 1680)`, `Discover_landmark_outpost`, `Discover_lore_old_outpost (44, 33.9, 1668)`, `npc_scout_sela (48, 28.8, 1688)` and `npc_captain_orrin (72, 28.5, 1696)`.

**Sanctum approach.** `Art.SanctumApproach.Gate (20, 41, 3701)`. Classical columns, a small arch, slab walls, basalt and neon braziers. `DungeonGateTalk_PH`, `Checkpoint_Dungeon` and `Discover_dungeon_oldwatch_entrance` all sit inside `SanctumArch`. The new gate must frame these markers without covering them.

## 13. Lighting and atmosphere

Live Edit lighting: ClockTime 15.20, Brightness 2.20, Ambient `(0.31, 0.33, 0.36)`, OutdoorAmbient `(0.50, 0.53, 0.57)`, fog 500–4200. Atmosphere density 0.24. Bloom intensity 0.28. Depth of field off. Sky `rbxassetid://6444884337`.

The world has 15 lights, all in Haven and Wayfarer. Ambience anchors have no audio. Lighting is acceptable daylight and is not the cause of the failure.

## 14. Stored kits

| Folder | Contents | Audit note |
|---|---|---|
| `ServerStorage.Templates.Kits` | Draft Part kits and the 12 generated meshes | Source of the failed layer. Do not reuse as final |
| `ServerStorage.FF_Prompt2Quarantine` | Fantasy house pack, beautiful tree, rock pack, cartoony tree, crate types | Previously rejected. 0 scripts |
| `ServerStorage.FF_InspectKits` | Inno pack and fantasy house pack | Inno inspect copy has a README script and 16 Neon meshes |
| `ServerStorage.FF_RejectedGenerated` | Five procedural generated studies | 25 generator ModuleScripts. Stay rejected |
| `ServerStorage.FF_PreRebuildArchive_20261222` | Older Art archive | Keep as rollback history |
| `ServerStorage.FF_Prompt1GameplayHold_20261222` | Gameplay hold copies | Keep |

## 15. Conflicts that need owner direction

1. **Sunken Temple site.** The art sits at `(0, 2359)` inside a hillside. The temple discovery is at `(-240, 2340)`. Recommendation: build the temple around the live discovery and leave the hillside art site as a lesser overlook ruin.
2. **Terrain material colour.** Ruins and Ashenwilds are pale. A material-only repaint would help. Until approved, use art cover only.
3. **Cave interior evidence.** Ember and Hollow Depths interior captures showed detached-looking shells even though voxel columns show roofs. Re-check in Play before dressing those interiors.
4. **Grove wedge.** Unidentified dark sliver above the Ancient Grove. Owner review.
5. **Stale safe zones.** `SafeZone_AshenwildsCP` and `SafeZone_DungeonCP` are away from their checkpoints. Gameplay fix, not art. Flag only.
6. **Place version.** Live `PlaceVersion` is 174 while documents cite 193 and 199.

## 16. What was not done

- No Play session.
- No mobile performance capture.
- No Studio backup save, because this prompt forbids Studio changes.
