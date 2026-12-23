# Terrain handoff to environment art, architecture, and ambiance

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Place save:** pre-dressing backup **193**; dressed world **199**  
**Gate:** Owner accepted the empty terrain. Prompt 2 dressing is in the development place. Haven and region visual approval remain open.  
**This file is the Prompt 2 briefing.** Live Studio positions below override older manifests.

**Crownspire, 2026-12-23:** The empty corridor between Greenveil and Ironridge is now the Crownspire snowcapped range. Keep it terrain only. Do not add a summit path, foliage or dressing. Show concept images and wait for owner confirmation before live terrain changes. Rollback is `ServerStorage.FF_Crownspire_PreSculpt`.

Prompt 2 turns this approved empty geography into dressed environment art, architecture, lighting, and ambiance. It does not rebuild mechanics, move region centres, or invent a new map.

---

## 1. Read these first

| Need | File |
|---|---|
| Standing rules | `AGENTS.md` |
| Current phase | `PROJECT_STATUS.md`, `AGENT_START_HERE.md` |
| Prompt 2 task | `docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md` Prompt 2 |
| Authored content, districts, NPCs, resources | `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` |
| Visual identity | `FORGOTTEN_FRONTIER_ART_DIRECTION_BIBLE.md`, `docs/WORLD_ART_BIBLE.md` |
| Haven district plan | `docs/HUB_MASTERPLAN.md` |
| Region identity sheets | `docs/REGION_DESIGN_SHEETS.md` |
| How the terrain was designed | `WORLD_TERRAIN_DESIGN_PROFILE.md` |
| As-built QA | `TERRAIN_QA_REPORT.md` |
| Terrain history | `TERRAIN_CHANGELOG.md` |
| Water | `WORLD_WATER_AND_DRAINAGE_PLAN.md` |
| Audio / VFX language | `ANIMATION_VFX_AUDIO_STYLE_GUIDE.md` |
| Placeholders | `POLISH_UPDATE.md` |
| Performance | `PERFORMANCE_BUDGET.md` |
| Screenshot notes | `TERRAIN_SCREENSHOT_INDEX.md` |

### Stale files — do not dress from these coordinates

These files still contain pre-rebuild or pre-expansion positions:

- `WORLD_PLACEMENT_MANIFEST.md` — Prompt 2 compass layout from before the Prompt 1 rebuild
- `WORLD_LOCATION_MANIFEST.csv` `live_*` columns — many no longer match Studio
- `docs/WORLD_GEOGRAPHY_MASTERPLAN.md` — planning diagram; some Z values predate the as-built north
- `docs/agent-handoffs/2026-12-22-prompt2-handoff.md` — old dressed world, save version 88
- Ambience Parts and some safe-zone volumes listed in section 12

If a document disagrees with the live development place, use the live place and this handoff.

---

## 2. Place, authority, and workflow

| Item | Value |
|---|---|
| Development place only | Forgotten Frontier — Development |
| Coordinates | `+X` east, `+Z` north, `+Y` up. Haven origin. |
| WalkSpeed | 16 |
| Water surface | about Y 8.2 |
| Fall recovery | `FALL_Y = -18` |
| Terrain source | `tools/terrain/prompt1_detail_sculpt.luau` and the expanded `ServerStorage.FF_Prompt1DetailSculpt` |
| Rojo | Edit `src/` on disk. Do not MCP-edit Rojo scripts while `rojo serve` is connected. |
| Studio work | Verified development place only. Confirm placeId before any Studio change. |
| Publish | Forbidden without explicit owner approval |

Prompt 2 may dress the world. It must not:

- call `Terrain:Clear()`
- blanket-clear Workspace
- delete unknown objects
- move live IDs or region centres casually
- award gameplay outcomes from the client
- publish, spend Robux, or enable monetization
- start before owner terrain acceptance

World art stays in `Workspace.World.Art`. Gameplay anchors stay in their current folders.

---

## 3. As-built map

North is `+Z`. Haven is the south-central shelf. The island is irregular. Ocean surrounds the land polygon. North collision bounds sit at `z 4540`.

```text
                         N (+Z)
                         ^
              north tip / ocean  z≈4280–4540
                         |
              dungeon gate (20, 3720)
                         |
         ASHENWILDS  caves, basin lake (0, 3460)
                         |
              Ashen trail / checkpoint (20, 2920)
                         |
              Hollow Depths mouth z≈2546
                         |
         Rootbound west ---- RUINS (0, 2360) ---- library terrace east
                         |
              Broken Causeway (0, 2060)
                         |
              WAYFARER saddle (60, 1680)
                    /              \
     GREENVEIL west                  IRONRIDGE east
     Silvermere (-868, -16)          pass, mines, high ridge
     Grove (-1040, 680)              Upper Ridge (980, 520)
                   \              /
                     HAVEN (0, -20)
                     spawn (0, 24.8, -80)
                     south cove z≈-360
```

### Land polygon used by the sculptor

`tools/terrain/prompt1_detail_sculpt.luau` `LAND`, clockwise-ish from the south-west:

`(-180,-620) (-620,-540) (-1080,-360) (-1420,-80) (-1580,280) (-1520,640) (-1280,980) (-980,1280) (-790,1560) (-850,1880) (-760,2280) (-690,2680) (-640,3170) (-470,3600) (-330,3980) (-110,4210) (110,4285) (320,4105) (455,3700) (620,3220) (690,2720) (775,2320) (855,1920) (785,1520) (980,1180) (1280,860) (1480,480) (1540,160) (1460,-120) (1120,-380) (680,-520) (240,-600)`

Ruins and Ashenwilds were later pulled toward the ocean and the Ashen tip was extended north. Dress to the live coast, not to an older smaller outline.

### Collision bounds

Invisible walls: west `x -1900`, east `x 1880`, south `z -700`, north `z 4540`. Fall recovery plates sit at Y -32. Prompt 2 must not make these walls visible.

### Live region samples

Terrain raycasts, 2026-12-22.

| Place | XZ | Live ground |
|---|---|---|
| Haven | `(0, -20)` | Ground 23.6 |
| Spawn | `(0, -80)` | Grass 24.2; SpawnLocation Y 24.8 |
| Haven cove | `(18, -360)` | Water 8.2 |
| Outerwood | `(-460, 140)` | Ground 49.6 |
| Deepwood | `(-900, 400)` | Grass 172.6 |
| Silvermere | `(-868, -16)` | Water 8.2 |
| Ancient Grove | `(-1040, 680)` | Ground 68.7 |
| Lower Pass | `(460, 100)` | Ground 20.3 |
| Old Mines | `(720, 210)` | Ground 21.1 |
| Upper Ridge | `(980, 520)` | Ground 126.9 |
| Wayfarer | `(60, 1680)` | Ground 30.5 |
| Causeway | `(0, 2060)` | Ground 11.5 |
| Ruins | `(0, 2360)` | Rock 42.5 |
| Library terrace | `(230, 2360)` | Sand 16.7; pool Water 16.4 |
| Depths approach | `(0, 2546)` | Slate 62.4 |
| Ashen trail | `(20, 2920)` | Ground 55.6 |
| Ember mouth approach | `(-112, 3048)` | Limestone 58.0 |
| Ashen basin | `(0, 3460)` | Water 8.2 |
| Dungeon gate | `(20, 3720)` | Ground 25.9 |
| Event ground | `(40, 3600)` | Basalt 13.0 |

Haven service shelves sit higher than the plaza: forge ground about 44.5, market about 38.9–41.8. Build to local ground, not to plaza Y.

---

## 4. Region identities for dressing

Use Content Bible districts. Terrain already supplies the landform. Art supplies the readable identity.

| Region | Terrain now | Dress as | Must not become |
|---|---|---|---|
| Frontier Haven | Walkable south shelf, south cove, higher service shoulders | Warm timber, pale stone, slate roofs, lanterns, plaza landmark | A forest, a quarry, or identical cloned houses |
| Greenveil | Woodland hills, Deepwood high ridges, Silvermere basin, Grove bowl | Broadleaf/moss/fern woodland, lake shore, hero grove tree | Ironridge with green paint |
| Ironridge | Pass valley, river beside the raised road, high slate range | Mine timber, rails, slate cuts, sparse pine | A flat gray plate |
| Wayfarer's Rest | Saddle at `(60, 1680)` with west, east, and north mouths | Compact travel outpost | A random campsite or a second town |
| Forgotten Ruins | Pale eroded upland, causeway ravine, plateaus, ravines, sunken courts | Aged ivory stone, moss, teal inlay, broken colonnades | White cubes or Haven houses |
| Ashenwilds | Fractured basalt/slate, dry basins, basin lake, volcanic caves | Charcoal, rust earth, deadwood, restrained ember | Neon lava carpet or snow-pale ash |
| Hollow Sanctum | Runtime interior at `(0, 80, 8200)`, about 500 × 700 | Ancient subterranean kit, readable combat floors | Overworld dressing inside the instance origin on the island |

Shape language from Prompt 2: friendly readable silhouettes in Haven/Greenveil; rugged angular geology in Ironridge; eroded monumental forms in Ruins; fractured aggressive silhouettes in Ashenwilds.

---

## 5. Routes Prompt 2 must keep walkable

Keep these corridors clear. Path clearance: town lanes 10–14 studs, wilderness paths 8–14, camera clearance 12+ above path centre. Do not plant trees, buildings, or collision props in the road core.

| Route | As-built polyline summary |
|---|---|
| Haven–Greenveil | `(0,-30) (-160,20) (-320,80) (-460,140)` |
| Greenveil grove road | `(-460,140)` through Deepwood to Grove `(-1040,680)` |
| Greenveil–Wayfarer | Grove/Deepwood north-east to `(60,1680)` |
| Silvermere spur | `(-460,140) (-560,40) (-640,-8)` |
| Haven–Ironridge | `(0,-30) (180,10) (330,55) (460,100)` |
| Ironridge switchbacks | `(460,100)` climbing to Upper Ridge `(980,520)` |
| Ironridge–Wayfarer | Lower Pass north-west to `(60,1680)` |
| Wayfarer–Ruins | `(60,1680)` to `(20,2220)` |
| Causeway to temple / library | west `(-240,2340)`, east `(260,2380)`, then Depths `(0,2620)` |
| Rootbound surface | Grove `(-1040,680)` west-north then south-east into Ruins |
| Ironridge–Ruins shortcut | Upper Ridge north to Ruins `(180,2140)` — future bridge landform |
| Ashen spine | `(20,2920)` winding east then north to gate `(20,3720)` |
| Ember spur | `(20,2920) (-80,3040) (-180,3140) (-220,3180)` |
| Cindered Grove spur | `(20,2920) (120,3060) (240,3220)` |

Measured main-road samples stayed within the 6-stud step preference. Rootbound is an optional trail and is steeper. Do not flatten these roads back into corridors while dressing.

Locked or later shortcuts, terrain only for now:

| Shortcut | Live cue |
|---|---|
| Rootbound | surface trail plus underground passage; Ruins mouth near `(-180, 2360)` |
| Old Mine Lift | `ShortcutGate_shortcut_copperdeep` `(720, 27.1, 200)` |
| Repaired bridge | discovery `(860, 142.9, 980)` — terrain approaches only |
| Ancient seal | Ruins–Ashen passage; do not open it with dressing |
| Softwood / Lanternmere / Oldwatch gates | keep the named `ShortcutGate_*` parts |

---

## 6. Water, shores, and fishing

Water is geography. Dress banks; do not replace lakes with glass discs or rectangular pits.

| Body | Live cue | Fishing markers |
|---|---|---|
| Haven cove | `(18, -360)` Water 8.2 | `HavenDock_PH` `(18, 8.6, -360)` |
| Greenveil stream | `(-470,190)` to `(-742,-18)` | `GreenveilStream_PH` `(-580, 12.2, 92)` |
| Silvermere | centre about `(-868, -16)` | dock, reed, island, lake, plunge spots listed below |
| Silvermere waterfall | left cave notch; plunge `WaterfallInlet_PH` `(-986, 11.0, 62)`; splash placeholder `WaterfallSplash_PH` `(-1000, 16.7, 80)` | keep the fall visible |
| Ironridge river | `(468,4)` to `(734,314)`, beside the raised road | `IronridgeRiver_PH` `(604, 8.7, 148)` |
| Library pool | `(222, 16.8, 2360)` Water 16.4 | `LibraryPool_PH` |
| Hollow Depths pool | `(0, 8.5, 2620)` Water 8.0 | `HollowDepths_PH` |
| Ruins hidden water | `RuinsHidden_PH` `(90, 13.6, 2482)` | |
| Ashen basin | `(0, 3460)` Water 8.2 | `AshenLake_PH`, `BasinInlet_PH`, `StarwaterPool_PH` |

Silvermere fishing markers now live at:

- `SilvermereDock_PH` `(-702.3, 9.4, -2.3)`
- `FishingPond_PH` `(-768, 8.6, -40)`
- `FishingPond_B_PH` `(-840, 8.6, -60)`
- `ReedBank_PH` `(-672, 10.2, 30)`
- `IslandPool_PH` `(-798, 8.6, 10)`
- `FishingLake_PH` `(-876, 8.6, 20)`
- `FishingLake_B_PH` `(-900, 8.6, 40)`
- `WaterfallInlet_PH` `(-986, 11.0, 62)`

Fishing query volumes may stay. Glass discs are not final art. Docks, reeds, huts, and wet banks belong to Prompt 2. A future Ironridge bridge can still cross the valley; do not fill the river.

---

## 7. Caves and underground rooms

Caves are already carved. Dress mouths and chambers. Do not fill them, and do not punch new roofs.

| Network | Mouth / approach | Interior cue | Keep clear |
|---|---|---|---|
| Deep Veins | `(860, 96)` descent | chamber `(860, 40)` | Azure cluster and crystal discovery sit in this bowl |
| Old Mines | `(700, 188)` | loop chambers around `(720, 210)` | return mouth is off the road near `(668, 268)` |
| Hollow Depths | `(0, 2546)` | chamber `(0, 2620)` plus side rooms | pool and `fish_hollow_01` |
| Rootbound | Grove throat to Ruins | chambers along the west passage | hidden shortcut |
| Ember Caves | `(-112, 3048)` | main chamber `(-220, 3180)` | Starsteel, Emberstone, Ancient Crystal |
| West vent | `(-542, 3254)` | `(-412, 3308)` | coastal shoulder, off the spine |
| East fissure | `(552, 3218)` | `(400, 3148)` | wide dark mouth |
| Cinder cave | `(-524, 2988)` | `(-412, 3064)` | south-west hill |
| Northwest throat | `(-384, 3646)` | `(-300, 3720)` | west of the dungeon gate |
| Basin crack | `(434, 3654)` | `(340, 3560)` | east of the lake, off the road |
| North throat | `(-128, 3936)` | `(-80, 4040)` | north headland, clear of the gate |
| Southeast vent | `(352, 3826)` | `(300, 3900)` | north headland, off the spine |

Cave resource markers, still underground:

- `StarsteelVein_PH` `(-200, 11.0, 3160)`
- `AncientCrystal_PH` `(-200, 12.1, 3200)`
- `EmberstoneDeposit_PH` `(-240, 10.0, 3200)`
- `HollowDepths_PH` `(0, 8.5, 2620)`

Ember descent is a stepped basalt ramp from about Y 30–58 down to the chamber floor. Keep that ramp walkable. Mouths need readable frames, not blocked collision.

Hollow Sanctum is not an overworld cave. Dress the exterior gate at `(20, 3720)` and the instance interior at `(0, 80, 8200)` separately.

---

## 8. Live gameplay anchors

Keep names and IDs. Reseat only if a dressed prop would bury or float a marker, and record the change.

### Checkpoints

| Marker | Position |
|---|---|
| `Checkpoint_Hub` | `(0, 23.9, -40)` |
| `Checkpoint_Softwood` | `(-460, 50.4, 140)` |
| `Checkpoint_Lanternmere` | `(-692, 11.2, -4)` |
| `Checkpoint_Copperdeep` | `(460, 20.6, 100)` |
| `Checkpoint_Outpost` | `(60, 30.8, 1680)` |
| `Checkpoint_Oldwatch` | `(20, 12.7, 2140)` |
| `Checkpoint_Ashenwilds` | `(20, 54.2, 2920)` |
| `Checkpoint_Dungeon` | `(20, 26.1, 3720)` |

Checkpoint pads are placeholders. Replace the art, not the IDs.

### Haven services and plaza

| Marker | Position | Ground note |
|---|---|---|
| `SpawnLocation` | `(0, 24.8, -80)` | on plaza grass |
| `TownBeacon_PH` | `(0, 31.3, 6)` | plaza ground 23.4; landmark, not a neon final |
| `QuestBoard_PH` | `(-48, 26.0, 32)` | |
| `ContractBoard_PH` | `(-28, 25.5, 32)` | |
| `ForgeAnvil_PH` | `(-190, 45.2, -16)` | forge shelf |
| `MerchantStall_PH` | `(188, 43.3, -8)` | market shelf |
| `MarketKioskTalk_PH` | `(168, 40.9, 18)` | |
| `BankKioskTalk_PH` | `(208, 46.4, 28)` | |
| `TrainingYard` | `(-40, 26.8, -24)` | |
| `PartyGatherPad_PH` | `(-18, 24.1, -8)` | |
| `RegionGateMarker` | `(0, 41.3, 168)` | north exit |
| `DungeonGateTalk_PH` | `(20, 29.7, 3720)` | |

Haven still needs the Content Bible districts: arrival green, square, blacksmith, market, hall, storage, training yard, fishing dock, residential edge, town exit. Decision 116 landmark stays. Current beacon is identity-only until an authored mesh exists.

### NPCs

`src/shared/definitions/Npcs.luau` is the spawn catalog. Quest visits use catalog Y. If Prompt 2 changes ground under an NPC, update the catalog in the same task.

Named / service NPCs: `npc_guide_mara`, `npc_smith_brann`, `npc_merchant_lira`, `npc_warden_rook`, `npc_miner_tess`, `npc_woodcutter_ash`, `npc_fisher_nel`, `npc_scout_sela`, `npc_archivist_orin`, `npc_rowan_instructor`, `npc_captain_orrin`, `npc_hobb_quartermaster`, `npc_kael_scout`. Ambient NPCs are listed in the same module. Content Bible display names remain proposals until owner lock; live IDs stay.

Fishers currently stand near Silvermere: `npc_fisher_nel` `(-640, 34.7, -12)`, `ambient_fisher` `(-636, 32.1, -28)`.

### Resource nodes

48 markers in `Workspace.World.ResourceNodes`. Chop / mine / fish IDs stay. Current positions:

**Mining:** `CopperVein_PH (-28,25,24)`, `CopperVein_HubApproach_PH (340,19.6,90)`, `CopperVein_Deep_PH (688,19.6,210)`, `CopperVein_Rare_PH (940,144.4,460)`, `StoneDeposit_PH (-500,51.3,120)`, `CoalSeam_PH (-540,36.7,160)`, `IronVein_PH (720,20.8,230)`, `IronVein_Deep_PH (752,22.1,260)`, `TinVein_PH (700,10.6,190)`, `LumenCluster_PH (740,22.6,180)`, `SilverVein_PH (1020,160,540)`, `GoldVein_PH (1060,211.2,580)`, `AzureCluster_PH (860,10,40)`, `StarsteelVein_PH (-200,11,3160)`, `EmberstoneDeposit_PH (-240,10,3200)`, `AncientCrystal_PH (-200,12.1,3200)`.

**Woodcutting:** Outerwood softwoods around `(-400,120)` to `(-500,210)`; Deepwood oak/birch/bark/hollow around `(-640,340)` to `(-800,500)`; Grove trees from `(-960,640)` to `(-1120,780)`; `EmberwoodTree_PH (-40,68.7,3000)`; `HeartwoodTree_PH (240,70.4,3220)`.

Placeholder trees and ore clusters are not final silhouettes. Resource nodes must remain reachable and readable after dressing.

### Discoverables

49 markers in `Workspace.World.Discoverables`. Keep `DiscoverId`. Full live list is in Studio; representative anchors:

- Hub: beacon, old tree, first settlement, north overlook
- Greenveil / Silvermere / Grove: journals, shrine, twins, hidden chest, Rootbound
- Ironridge: ledger, shaft, overlook, vein, hidden chest, repaired-bridge discovery
- Wayfarer: outpost landmark and old-outpost lore
- Ruins: causeway, temple, library, seal, tower, hidden chest, Depths shortcut
- Ashen / dungeon: expedition, Heartwood change, basin collect, dungeon lore, gate, sanctum purpose

`Discover_quest_side_hollow_tree` currently sits at `(0, 8.5, 2620)` in the Depths, not at the old Deepwood hollow-tree XZ. Dress the discovery where the live marker is, or get owner approval before moving it.

### Enemy spawns

30 markers in `Workspace.World.EnemySpawns`. Haven remains a safe zone. Keep combat clearings about 36–56 studs across; event arena 70–90. Current positions are the live Studio positions, including high Deepwood and Upper Ridge spawns. Do not hide telegraphs with fog, bloom, or clutter.

### Safe zones and event

| Volume | Position | Note |
|---|---|---|
| `SafeZone_Hub` | `(0, 68.6, -20)` size 480×90×580 | must not swallow Outerwood |
| `SafeZone_Outpost` | `(30.8, 48.3, 1684.4)` | compact pad |
| checkpoint safe zones | Hub area volumes exist for Softwood, Lanternmere, Copperdeep, Oldwatch | |
| `SafeZone_AshenwildsCP` | `(126, 19.4, 3385.7)` | **stale** versus checkpoint `(20, 2920)` |
| `SafeZone_DungeonCP` | `(0, 67.9, 4020)` | **stale** versus gate `(20, 3720)` |

`EventMarker_PH` is created at Play by `EventService` at `(40, 14.1, 3600)` on Basalt about Y 13.0, on the dry basin rim. `WORLD_DEPENDENCY_MAP.md` still records an older hardcoded point. Dress the event clearing at the live Play marker, and do not put the arena in the lake.

`Workspace.World.Art` currently has seven empty region folders: Haven, Greenveil, Ironridge, Ruins, Ashenwilds, Wayfarer, SanctumApproach. Previous dressed kits were removed for the terrain rebuild.

---

## 9. Lighting, atmosphere, and ambiance

Current Edit lighting, not yet a Prompt 2 art pass:

| Setting | Live value |
|---|---|
| ClockTime | 15.20 |
| Brightness | 2.3 |
| Ambient | `(0.282, 0.306, 0.361)` |
| OutdoorAmbient | `(0.463, 0.486, 0.533)` |
| FogStart / FogEnd | 400 / 5000 |
| FogColor | `(0.659, 0.722, 0.769)` |
| GlobalShadows | on |
| Atmosphere Density / Offset / Haze / Glare | 0.220 / 0.250 / 0.45 / 0.08 |
| Effects present | Sky, SunRays, Atmosphere, Bloom, DepthOfField |
| Place Sounds / AudioPlayers | **0** |

Prompt 2 owns global lighting and regional atmosphere after composition is stable. Lock one authored ClockTime for screenshots. Fog and haze must not erase region silhouettes. Night or cave areas must stay playable. Local lights are for lanterns, forge, and mine lamps, with a mobile fallback. Do not hide unfinished terrain with fog.

### Ambience anchors

`Workspace.World.Ambience` has eight Parts and no AudioPlayers:

| Part | Position | Live issue |
|---|---|---|
| `HavenBirds` | `(0, 25.6, -20)` | usable Haven bed |
| `GreenveilBirds` | `(-520, 23.6, 180)` | near Outerwood, Y is low versus ground 49.6 |
| `SilvermereWater` | `(-760, 8.2, -80)` | lake water |
| `WaterfallSplash_PH` | `(-1000, 16.7, 80)` | placeholder spray/mist, 4 children |
| `IronridgeWindBirds` | `(720, 27.6, 180)` | near Old Mines |
| `WayfarerBirds` | `(20, 21.1, 1220)` | **stale Z**; Wayfarer is now `z 1680` |
| `RuinsAir` | `(0, 74.8, 2500)` | high Ruins / Depths approach |
| `AshenWind` | `(20, 15.6, 3380)` | **in basin water** |

Content Bible / audio guide beds still required:

- Haven: warm, inhabited, lanterns, distant work
- Greenveil: birds, leaves, stream, restrained wildlife
- Silvermere: water lap, waterfall, shore
- Ironridge: wind, mine drips, cooler air
- Ruins: quiet, slightly cooler, sparse stone air
- Ashenwilds: dry wind, sparse ember crackle, no constant loud fire loop
- Wayfarer: travel birds / camp practicals
- Hollow Sanctum: dungeon ambience, separate from overworld
- Waterfall: splash and mist with a mobile reduction

Music/SFX/ambience volume controls already exist in profile settings. Use original or licensed audio only. Record source and permission in `CONTENT_ASSET_REGISTER.md`. Update `POLISH_UPDATE.md` for every remaining silent stub.

Region ambience must not leak loudly across the whole island. Layer by location. Keep 3D rolloff tight enough that Haven birds do not play in Ashenwilds.

---

## 10. Prompt 2 production order

Follow Prompt 2 in `docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md`:

1. Confirm owner terrain acceptance.
2. Write or refresh the art direction package before importing assets.
3. Research and quarantine assets. No paid assets without approval. No blind Toolbox imports.
4. Build or curate modular kits.
5. Finish **Frontier Haven as the vertical slice** and stop for owner approval.
6. Dress regions in Content Bible order, one identity at a time.
7. Environmental storytelling, composition, lighting, performance, QA.

Haven quality gate needs arrival, plaza, every district, exteriors/interiors, waterfront, lighting, and a player-height walkthrough.

Required Prompt 2 deliverables include `WORLD_ART_BIBLE.md`, `WORLD_REFERENCE_BOARD.md`, `CONTENT_ASSET_REGISTER.md`, kit catalog, Haven slice report, region matrix, storytelling register, lighting/material guide, performance report, environment QA, and screenshot index.

---

## 11. Placement and performance rules

- Sit every prop on terrain. No floating, clipping, or z-fighting.
- Cluster by use. No grid scatter. No empty-space filler.
- Keep landmarks, NPCs, nodes, enemies, and route signs visible.
- Decorative clutter `CanCollide = false` unless it is architecture.
- Resource trees must still read as choppable.
- Fishing banks must stay reachable.
- Cave mouths and dungeon telegraphs stay clear.
- Hub and first region target ≥ 30 FPS on mid mobile.
- Cap local lights. StreamingEnabled stays on.
- No unknown imported scripts.
- Effects need quality tiers and mobile reductions.

Scale reminders: avatar about 5–6 studs; doors 8–10; common trees 16–28; hero trees 36–55; Haven landmark 36–48.

---

## 12. Known defects Prompt 2 must not treat as finished

- Voxel facets on cliffs, some shores, and the Silvermere chute
- Placeholder markers, fishing discs, hub parts, checkpoint pads, discovery stones
- Empty `World.Art` folders
- Zero world audio
- Stale ambience anchors and two stale checkpoint safe zones
- Event marker exists at Play, not in Edit
- `Discover_quest_side_hollow_tree` live position is in Hollow Depths
- Ruins still has some broad pale shelves
- Ashen dry basins read more as shelves than deep bowls
- Northwest Ashen mouth is a shallower walk-in than Ember
- Southeast side chamber roof is lower than the main chamber
- No persisted screenshot files; owner review uses the live viewport
- Terrain acceptance is still open

Dressing can hide some voxel harshness. It must not move the approved geography to make dressing easier.

---

## 13. After Prompt 2 starts

Update this handoff when live positions change. Keep `WORLD_LOCATION_MANIFEST.csv` honest against Studio. Add every new placeholder to `POLISH_UPDATE.md` in the same task. Do not publish.
