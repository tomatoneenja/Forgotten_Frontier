# WORLD FORENSIC AUDIT — Forgotten Frontier

**Task:** World Rescue Prompt A — read-only forensic audit and rebuild plan  
**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Studio ID:** `f5d1fccc-3626-4a98-ab7e-12dd7cfda726`  
**Place version at Prompt 2 handoff:** 88. Rollback copy: version 72.  
**This task:** inspection, measurement, references, and design only. Studio geometry, terrain, placements, assets, and scripts were not modified. The place was not saved or published.

**Evidence folder:** `docs/world-audit-screenshots/SCREENSHOT_INDEX.md`  
Named image files could not be persisted from the MCP capture pipeline. Capture IDs below refer to Studio views inspected in-session.

---

## 1. Verdict

The current world is **not** a coherent fantasy MMORPG environment. Prompt 2 moved live markers onto the Content Bible compass and dressed the graybox with a small free kit plus original Part assemblies. The visible result is still a parking-lot world: an oversized empty hub, identical cloned houses, straight cobble strips, isolated region blobs, primitive water pits, blocky foliage, leftover placeholders, and large unused flats.

The owner’s reported symptoms are confirmed, with one correction: the four major **checkpoint labels** are roughly in the bible quadrants after the Prompt 2 reorient. The **playable footprints, scale, transitions, sightlines, and region identity** are wrong. Relabelling or nudging the four region names will not fix this.

The world is **one continuous Terrain object**, not floating islands. Continuity of ground does not create a world. The art and playable content sit as disconnected dioramas on a mostly flat grass/rock/slate plane.

---

## 2. Inspection method

1. Confirmed the connected development place and universe.
2. Inspected Workspace hierarchy, Terrain, Lighting, Atmosphere, Art folders, Hub placeholders, checkpoints, nodes, enemies, discoveries, kits, and lighting.
3. Measured bounding boxes, raycast heights, avatar scale, and path lengths.
4. Played the place, spawned at the live spawn, walked plaza → Softwood → Greenveil stream, and captured player-camera views of hub districts and every major region.
5. Stopped Play and recaptured Edit overviews and top-downs.
6. Compared live placement with `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` §§2–7 and 15.

Avatar measured in Play: **WalkSpeed 16**, **JumpPower 50**, **HipHeight 2.77**. SpawnLocation `(0, 4.2, -70)`. Default third-person camera at spawn ≈ `(0, 15.0, -57.9)`.

Coordinate system used throughout: **+X east, +Z north, +Y up**, hub origin.

---

## 3. What currently exists

### 3.1 Continuity

| Question | Finding |
|---|---|
| One terrain or islands? | One `Workspace.Terrain` object covering the playable map. |
| Separate platforms? | Art and graybox floors sit on that terrain. Hidden `Baseplate` 2048×16×2048 at y=-40. Extra safety plates west/north/east. |
| Disconnected chunks? | Gameplay is walkable across one ground, but **visual regions are disconnected blobs** separated by empty flats. |
| Travel effect | Players can walk, but routes read as crossing a giant empty field, then arriving at a small dressed pad. |
| Streaming / fog | `StreamingEnabled` is documented true. Play FogEnd **1100** and Atmosphere Haze **1.40** erase distant landmarks. A player leaving Haven cannot see Greenveil, Ironridge, or the north ruins as navigational silhouettes. |

### 3.2 Live art extents (Play census, 2026-12-22)

| Folder | Bounding box | Size (X × Y × Z) | Descendants |
|---|---|---|---|
| `World.Art.Haven` | (-362.4, 1.4, -340.1) to (362.4, 53.2, 349.1) | 724.8 × 51.8 × 689.2 | 1282 |
| `World.Art.Greenveil` | (-1565.0, 6.1, -57.3) to (-753.9, 53.6, 964.4) | 811.0 × 47.6 × 1021.7 | 1053 |
| `World.Art.Ironridge` | (977.2, 5.8, -81.8) to (1991.0, 42.7, 365.2) | 1013.8 × 36.9 × 447.0 | 516 |
| `World.Art.Ruins` | (-95.0, 6.1, 1113.9) to (78.1, 34.8, 1881.2) | **173.1** × 28.7 × 767.3 | 290 |
| `World.Art.Ashenwilds` | (-158.1, 14.1, 2136.0) to (147.1, 50.3, 2540.3) | 305.2 × 36.2 × 404.2 | 301 |
| `World.Art.Wayfarer` | (-92.9, 3.6, 938.9) to (74.2, 27.6, 1014.4) | 167.0 × 24.0 × 75.5 | 100 |
| `World.Art.SanctumApproach` | (-49.0, 17.7, 2786.9) to (49.0, 34.8, 2901.1) | 98.1 × 17.1 × 114.1 | 56 |

Edit census after Play: Workspace descendants **4599**. Play descendants rose to **13956** because of runtime clones. `House_Medieval` count in Art during Play: **35**. Haven Edit children include **14** identical `House_Medieval` clones.

### 3.3 Checkpoints vs bible compass

| Marker | Live position | Bible intent | Compass quadrant |
|---|---|---|---|
| `Checkpoint_Hub` | (0, 6.4, -40) | Frontier Haven south/central | Correct origin |
| `Checkpoint_Softwood` | (-860, 14.4, 260) | Greenveil west/northwest | West: yes. Footprint/identity: no |
| `Checkpoint_Lanternmere` | (-1480, 18.4, -20) | Silvermere inside Greenveil | West: yes. Lake quality: no |
| `Checkpoint_Copperdeep` | (1120, 16.1, 40) | Ironridge east | East: yes. Mountain: no |
| `Checkpoint_Outpost` | (0, 4.4, 980) | Wayfarer's Rest crossroads | On the north spine, not a crossroads settlement |
| `Checkpoint_Oldwatch` | (0, 18.4, 1180) | Ruins central-north | North: yes. Region width: no |
| `Checkpoint_Ashenwilds` | (70, 15.8, 2320) | Ashenwilds far-north | North: yes. Biome: no |
| `Checkpoint_Dungeon` | (0, 18.4, 2860) | Dungeon approach | Far north: yes. Landmark: no |

**Conclusion on “all four regions placed incorrectly”:** compass labels/checkpoints were moved into roughly correct quadrants. The regions themselves are not correctly placed as geography. Greenveil starts ~390 studs west of Haven art. Ironridge starts ~615 studs east of Haven art. Ruins are a 173-stud-wide corridor. Ashenwilds is a 305×404 pad. Wayfarer's Rest is a tiny cluster on the ruins threshold rather than a wilderness crossroads with routes to Greenveil and Ironridge.

### 3.4 Paths

All major routes are **16-stud-wide straight cobble Parts**:

| Path | Position | Size |
|---|---|---|
| `Path_HavenNorth` | (0, 6.5, 210) | 16 × 1 × 420 |
| `Path_Crossroads` | (0, 4.5, 700) | 16 × 1 × 620 |
| `Path_Ruins` | (0, 18.5, 1300) | 16 × 1 × 520 |
| `Path_Ashen` | (0, 15.3, 2300) | 16 × 1 × 520 |
| `Path_Dungeon` | (0, 18.5, 2780) | 16 × 1 × 280 |
| `Path_Greenveil` | (-560, 14.5, 180) | 280 × 1 × 16 |
| `Path_Ironridge` | (560, 27.1, 40) | 280 × 1 × 16 |
| `Path_RuinsAshenGap` | (0, 16.4, 1940) | 16 × 1.2 × 44 |

The north journey from Haven exit `z≈368` to dungeon `z≈2860` is essentially **one straight corridor of ~2490 studs**. The Content Bible requires a loop, branches, hidden routes, and repaired shortcuts. Those connections are not readable in the world.

### 3.5 Terrain and water

Raycast samples (Edit, after Play):

| Point | Hit Y | Hit |
|---|---|---|
| Spawn (0, -70) | 6.6 | `Path_Arrival` |
| Plaza (0, 0) | 34.8 | Beacon finial |
| North gate (0, 368) | 15.0 | `RegionGateMarker` |
| Outpost (0, 980) | 6.8 | discovery stone |
| Ruins (0, 1180) | 34.8 | ruin arch lintel |
| Gap (0, 1940) | 21.0 | Terrain mound (KI-039) |
| Ashen CP (70, 2320) | 16.1 | checkpoint pad |
| Basin (20, 2480) | 48.1 | `BasinMonument` |
| Dungeon (0, 2860) | 34.8 | sanctum arch lintel |
| Softwood (-860, 260) | 36.7 | pine leaves |
| Silvermere (-1480, -20) | 20.8 | pier discovery |
| Ironridge (1120, 40) | 16.4 | checkpoint pad |
| Blacksmith (-222, -18) | 27.3 | smithy roof |
| East service (222, -18) | 28.8 | cloned house overlapping `MerchantHall_PH` |
| Haven dock (16, -330) | 11.6 | `HavenDock_PH` |

Earlier Edit terrain samples: hub/spawn/north ground ≈ Y 2 LeafyGrass; Greenveil camp ≈ Y 10; Ironridge ≈ Y 14 Rock; ruins ≈ Y 14 Ground; ashen/dungeon ≈ Y 14 Basalt/Slate. Elevation change across a “mountain region” is a few studs. Ironridge is a flat rock shelf, not a pass.

Water is present as coarse rectangular Terrain pits: Haven south dock, Greenveil stream, Silvermere, Ironridge river, ruins pools, ashen basin. A 64-stud scan found 48 water cells. Player-camera views show hard grass-to-water seams, no banks, no reeds as shoreline composition, and glass fishing discs.

### 3.6 Lighting and atmosphere

| Property | Edit | Play |
|---|---|---|
| ClockTime | 15.20 | 12.78 |
| Brightness | 2.30 | 2.30 |
| FogStart / FogEnd | 220 / 1100 | 220 / 1100 |
| Atmosphere Density / Haze | 0.32 / 1.40 | 0.32 / 1.40 |

Fog hides the world. ClockTime also changed between Edit and Play, so the authored lighting is not stable.

### 3.7 Asset origin

| Class | Examples | Status |
|---|---|---|
| Imported free kit | Innovatement `18817890736` Inno pack, sanitized clones in `ServerStorage.Templates.Kits.FF_Inno` | Usable temporary MeshParts. One house, recoloured pines, crates, barrels, lanterns. Not a town/forest/mine/ruin language. Store listing still reports scripts in the source pack. |
| Original Part kits | `FF_Art` 27 kits: service boxes, ruin walls/arches, docks, beacon, mine braces | Readable as blockout. Not final architecture. |
| Placeholders | `*_PH` services, signs, nodes, discoveries, checkpoint pads, EventRing_PH, dungeon walls | Still visible in Play. |
| Procedural | `HavenGardenOak` ProceduralModel / ball-tree | Primitive canopy. |
| Runtime | NPCs, enemies, HUD, marketplace UI | Gameplay, not environment art. Marketplace panel opened on spawn (KI-038). |
| Unknown / uninspected marketplace dumps | None newly inserted this task | Prompt 2 rejected several free kits. |

### 3.8 Hub services vs art

Live Hub placeholders remain at the old graybox stations:

- Blacksmith / forge `(-222, *, -18 / -10)`
- Merchant / bank / market `(222–238, *, -18 to 26)`
- Training dummies `(-202 to -214, 4.4, -36 to -42)` — beside the smithy, not a yard
- Docks `(0 / 16, *, -300 / -330)`
- North gate markers `z≈364–368`
- `HubGround` invisible 800×800 plate

East ray at `(222, -18)` hits a `House_Medieval` roof, overlapping `MerchantHall_PH`. Districts are isolated stations on a field.

Haven house clones (Edit pivots):  
`(222, 19.2, -18)`, `(-168, 17.8, -176)`, `(236, 19.2, 8)`, `(-70, 17.8, -150)`, `(118, 17.8, -36)`, `(-228, 17.8, -148)`, `(92, 27.9, -176)`, `(-222, 19.9, 62)`, `(-70, 20.6, 90)`, `(-96, 25.8, -214)`, `(90, 17.8, 100)`, `(80, 17.8, -140)`, `(-110, 17.8, -40)`, `(-78, 20.6, 78)`.

---

## 4. Player-camera findings

### 4.1 Spawn and hub

`before_play_hub_spawn_cam` and `before_edit_spawn_arrival`: the first view is a gray plaza, a cylinder beacon with teal/gold bands, identical green-roof houses spaced far apart, timber stall boxes, yellow-cube lanterns, loose barrels/crates/benches, and empty grass to the horizon. There is no arrival gate, no street, no skyline, and no readable service architecture.

`before_play_hub_topdown` / `before_edit_hub_topdown`: the hub is a plaza square with a single north road, scattered identical houses, a south water rectangle, and one ball-tree. Districts do not form a town.

Blacksmith is a brown box. Market is cloned houses plus a timber stall. Training is six posts on grass beside the smithy. Dock is broken planks over a hard-edged water rectangle. Town exit is a straight cobble strip into fog. Marketplace UI opened on spawn and occluded the first Play views.

### 4.2 Greenveil

Entrance view is a parking-lot of grass with a distant sprinkle of identical pines. Softwood camp is an orchard, not a forest: no canopy, no understory composition, hybrid placeholder resource tree, dirt mound, empty horizon. Silvermere is two rectangular water pits, a hard sand seam, a primitive dock, a lollipop pine, a moss ball, and glass discs. Ancient Grove is recoloured pines, gray cubes, and empty field. Pathfinding from Greenveil camp to Silvermere returned **Path Blocked**.

Greenveil child counts confirm prefab repetition: Pine_A 31, Pine_C 25, Pine_D 21, Pine_E 18, Pine_F 18, Pine_B 15, Rock_Mossy 28, Bush_A 30.

### 4.3 Ironridge

Entrance view is empty grass, then a distant kit cluster on a flat gray plane. There is no ridge silhouette. Mines are primitive timber frames, carts, and a moss ball on a rock floor. Three `House_Medieval` clones are used as camp buildings. Top-down shows rectangular rock/slate pads and an isolated water blob.

### 4.4 Wayfarer's Rest

A cloned house, timber stalls, signs, and NPCs sit on a huge gray pad at the grass/ruins seam. It is not a crossroads settlement. No west/east roads to Greenveil or Ironridge are visible.

### 4.5 Ruins

A straight white-block corridor. Arches and walls are disconnected primitives on a gray plane. Temple/library do not read as one civilisation. Top-down width is ~173 studs. Fishing pools are tiny squares.

### 4.6 Ashenwilds, event, dungeon

Ashenwilds is 47 `Tree_Burnt` cylinder+ball lollipops, mossy rocks, a leftover house language, and small water blobs on a dark flat. Event arena is a 28×28 ring on empty ground. Dungeon approach in Edit is graybox cubes and a white arch. Play cameras from the south approach showed only a slate rise; the gate did not read as a landmark.

### 4.7 Gaps

| Gap | Measurement |
|---|---|
| Haven art east/west edge to Greenveil art | Haven max X 362; Greenveil starts X -754. West road crosses empty grass. |
| Haven to Ironridge | Ironridge art starts X 977. |
| Haven north art end to outpost | Haven max Z 349; outpost Z 980. |
| Ruins end to Ashen start | Ruins max Z 1881; Ashen min Z 2136. Gap ≈ 255 studs plus mound at Z 1940. |
| North spine | One straight road from Z 210 to Z 2920. |

---

## 5. Distances and travel times

WalkSpeed 16 studs/s. Straight-line times are lower bounds. Walked times are marked.

| From | To | Straight-line studs | Straight-line time | Walked / notes |
|---|---|---|---|---|
| Spawn (0, -70) | Softwood CP (-860, 260) | ≈ 920 | ≈ 58 s | Plaza → Softwood pathfinding **72.5 s** |
| Spawn | Ironridge CP (1120, 40) | ≈ 1125 | ≈ 70 s | Not walked this session |
| Hub CP (0, -40) | Outpost (0, 980) | ≈ 1020 | ≈ 64 s | Not walked this session |
| Hub | Dungeon (0, 2860) | ≈ 2900 | ≈ 181 s | Not walked this session |
| Softwood camp | Silvermere | ≈ 680 | ≈ 43 s | **Path Blocked** |
| Softwood camp | Greenveil stream | ≈ 140 | ≈ 9 s | Walked **15.9 s**; Y drop 8.3 |
| Ruins end | Ashen start | ≈ 255 | ≈ 16 s | Empty gap, not a designed passage |
| Haven art west edge | Greenveil art east edge | ≈ 394 | ≈ 25 s | Empty grass |

The problem is empty travel. Current hub-to-region times are long because of unused ground. After rebuild, travel should stay purposeful (about 25–50 s between adjacent hubs of activity) **inside dressed terrain**, not across a parking lot.

---

## 6. False positive corrected: “dumped props”

Earlier session notes treated model pivots near `(-489, 1.5, -409)` as a stacked dump. Recensus proved:

- 29 Art models have pivots more than 20 studs from their visual parts.
- Those crate/barrel/lantern/anvil **meshes sit at their intended town/region positions**.
- The shared stale pivot is a kit-clone origin that was never updated.
- Cameras at `(-489, -409)` correctly showed empty grass.

This is a **bad-pivot / streaming / selection defect**, not a visible clutter pile. Plaza clutter remains a separate, confirmed defect.

---

## 7. Cause analysis

1. **Graybox parking-lot geography was dressed, not redesigned.** HubGround 800×800, straight roads, and isolated pads survived Prompt 2.
2. **Compass reorient was treated as layout completion.** Markers moved; footprints, terrain, and sightlines did not.
3. **One small free kit was repeated** to fake density: 14 Haven houses, 35 houses in Play Art, recoloured pines, moss balls.
4. **FF_Art Part kits remained final-looking blockout.** Service buildings, ruins, docks, mines, and dungeon gate are boxes, cylinders, and slabs.
5. **Placeholders were left visible** (`*_PH`, yellow lanterns, glass discs, discovery stones, checkpoint pads).
6. **Water and terrain were coarse fills.** Rectangular pits, hard seams, flat region floors, almost no elevation.
7. **Fog was used as atmosphere** and instead erased landmarks and route readability.
8. **Bible loop routes were not built.** Greenveil–Wayfarer, Ironridge–Wayfarer, hidden woodland passage, and repaired bridge are not readable journeys.
9. **Relative scale is inverted.** Hub art is ~725 studs across; Ruins playable width is ~173. A starting town should be compact; a ruins region should be explorable.
10. **Prompt 2 completion language outran the visual result.** Objects were placed. The world still fails the art-direction bar.

---

## 8. What must not be done next

- Do not flatten terrain, delete the map, or move regions until the owner approves `WORLD_MASTERPLAN.md` and a rollback exists.
- Do not create a second world, duplicate spawn, or parallel region set.
- Do not solve spacing by moving four labels.
- Do not dump more free Toolbox models.
- Do not buy paid kits without explicit owner approval.
- Do not start Prompt B in this task.

---

## 9. Required owner decisions before implementation

See `WORLD_REBUILD_SEQUENCE.md`. Minimum:

1. Approve or revise the corrected macro geography and footprints.
2. Approve the compact Haven street plan and hub style-proof scope.
3. Decide asset strategy: custom kits vs inspected paid kits. No purchase is authorised by this audit.
4. Authorise a development-place backup / duplicate before any Prompt B edit.
5. Confirm live IDs stay and move with rebuilt footprints.

---

## 10. Related deliverables

- `docs/WORLD_DEFECT_REGISTER.csv`
- `docs/WORLD_REFERENCE_BOARD.md`
- `docs/WORLD_ART_BIBLE.md`
- `docs/WORLD_MASTERPLAN.md`
- `docs/HUB_MASTERPLAN.md`
- `docs/REGION_DESIGN_SHEETS.md`
- `docs/ASSET_SHORTLIST.csv`
- `docs/WORLD_REBUILD_SEQUENCE.md`
- `docs/world-audit-screenshots/SCREENSHOT_INDEX.md`
