# TERRAIN CURRENT STATE AUDIT — Forgotten Frontier

**Task:** Terrain-only world rebuild, Stage 1  
**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Studio ID:** `adca512a-8fdc-4292-97f0-a8d1c7290378`  
**Place version at audit:** **122**  
**Git:** `main` @ `2899dbd`, working tree dirty with uncommitted Prompt 0–2 / Gate 1 work  
**Mode:** Read-only inspection of the live development place. Terrain was not sculpted during this audit. Place was not published.

**Evidence:** MCP Studio captures were inspected in-session. Named image files could not be persisted from the MCP capture pipeline. See `docs/terrain-audit-screenshots/SCREENSHOT_INDEX.md`.

---

## 1. Verdict

The current world is one continuous `Workspace.Terrain` heightfield. Compass order is now roughly correct, and Wayfarer's Rest sits at `z≈1220`. The landmass is still a **rectangular island** with **tiled biome plates**, **oval water blobs**, **faceted voxel banks**, **no cave volumes**, and a **straight north runway**. Temporary Prompt 2 occupancy still dresses the map. This terrain does not yet read as a handcrafted fantasy MMORPG landmass.

Owner criticisms are confirmed: areas remain geometric, artificial, sparse, badly proportioned, and poorly composed.

---

## 2. Inspection method

1. Confirmed development place and universe. A second unrelated Studio was present during planning and absent during this audit.
2. Inspected Workspace hierarchy, Terrain, bounds, spawn, checkpoints, occupancy folders, dungeon interior template, and leftover sculpt source `tmp_terrain_sculpt.luau`.
3. Raycast height/material samples and an 80-stud grid over the playable envelope.
4. Captured Edit overview, oblique, and player-height cameras.
5. Compared live placement with Content Bible §2 and the owner locks: Wayfarer `z≈1220`; irregular landmass inside 3500–4500 × 3000–4000.

Coordinate system: **+X east, +Z north, +Y up**. Haven origin.  
WalkSpeed **16**. JumpPower **50**. `CharacterUseJumpPower=false`.

---

## 3. Ten required questions

### 1. What terrain currently exists and where?

One `Workspace.Terrain` object. Occupied terrain scan (`Y > -20`): **x -2600..2750, z -1600..4200**. Hidden `Baseplate` and safety plates remain. Temporary art occupancy sits on the terrain:

| Folder | Descendants |
|---|---|
| Haven | 1282 |
| Greenveil | 1053 |
| Ironridge | 516 |
| Ruins | 290 |
| Ashenwilds | 301 |
| Wayfarer | 100 |
| SanctumApproach | 56 |

### 2. What are the current world bounds and scale?

Invisible collision bounds: **x ±2700, z -1200 to 4200** (~**5400 × 5400**). Extra segments exist because part size is capped at 2048. Fall recovery plates sit at `Y=-32`. `WorldService` also recovers below `Y=-18`.

This bound box is larger than the 3500–4500 × 3000–4000 planning range. Most of the extra area is empty hinterland and rectangular ocean.

### 3. Which regions and subareas are present, and where are they actually located?

Live checkpoints:

| Marker | Position |
|---|---|
| Spawn | `(0, 18.2, -70)` |
| Checkpoint_Hub | `(0, 19.8, -40)` |
| Checkpoint_Softwood | `(-520, 24.2, 180)` |
| Checkpoint_Lanternmere | `(-732, 9.9, -40)` |
| Checkpoint_Copperdeep | `(464.2, 20.6, 80)` |
| Checkpoint_Outpost | `(20, 19.9, 1220)` |
| Checkpoint_Oldwatch | `(0, 20.3, 2183.7)` |
| Checkpoint_Ashenwilds | `(126, 25.8, 3385.7)` |
| Checkpoint_Dungeon | `(0, 19.5, 4020)` |

Subarea samples:

| Point | Terrain |
|---|---|
| Plaza `(0,0)` | Y 18.0 LeafyGrass |
| Softwood `(-520,180)` | Y 22.6 Grass |
| Deepwood `(-740,380)` | Y 38.7 LeafyGrass |
| Silvermere `(-760,-80)` | Y 6.2 Water |
| Grove `(-900,520)` | Y 28.0 Grass |
| Copperdeep `(464,80)` | Y 18.9 Ground |
| Mines `(720,180)` | Y 27.8 Ground |
| Overlook `(920,520)` | Y 66.7 Rock |
| Wayfarer `(20,1220)` | Y 18.3 Grass |
| Oldwatch `(0,2184)` | Y 18.6 Limestone |
| Ruins centre `(0,2500)` | Y 21.1 Limestone |
| Ashen entrance `(0,3000)` | Y 22.5 Ground |
| Basin `(0,3600)` | Y 6.4 Water |
| Dungeon gate `(0,4020)` | Y 17.9 Ground |

Hollow Sanctum interior template: `ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH`, **53 × 16.5 × 219** at about `z=8295`. Runtime builder is `src/server/DungeonInterior.luau`.

### 4. What are the major elevations and elevation discontinuities?

Coarse land grid: **Y 4.0–124.2**. Region land spans from the 80-stud scan:

| Region | Land Y | Water cells in region box |
|---|---|---|
| Haven | 17.8–38.7 | 0 |
| Greenveil | 6.8–85.0 | 5 |
| Ironridge | 11.8–122.2 | 3 |
| Wayfarer | 18.4–31.7 | 0 |
| Ruins | 7.9–60.0 | 0 |
| Ashenwilds | 6.1–63.9 | 5 |

Ironridge has the only strong elevation. Haven is a shallow shelf. Ruins and Ashenwilds stay close to the same Y band as the north road. Voxel cliffs and banks are faceted. The overlook camera can clip into rock sheets.

### 5. Where are the existing routes, lakes, rivers, caves, cliffs and region boundaries?

Routes are carved valley spines from the last heightfield pass, still reading as corridors on a rectangular plate:

- Haven–Greenveil–Wayfarer
- Haven–Ironridge–Wayfarer
- Wayfarer–Ruins–Ashenwilds–dungeon gate, still visually straight

Water, 8-stud scan:

| Feature | Approx span | Water Y |
|---|---|---|
| Haven cove | 184 × 128 | 6.1–6.3 |
| Silvermere | 256 × 232 | 6.0–6.5 |
| Ironridge river | 240 × 408 | 6.9 |
| Ashen basin | 256 × 208 | 6.1–6.4 |
| Library pool | 32 × 24 | 14.7–14.8 |

**Caves:** voxel probes at Old Mines, Deep Veins, Hollow Depths, Ember Caves, and Rootbound were solid fill. No playable cave volumes exist.

Region boundaries are material/height fades from rectangular `fadeBox` masks, visible from above as tiled plates.

### 6. Which areas are flat, empty, grid-like, rectangular, repetitive, disconnected or otherwise poorly composed?

- Whole landmass reads as a rectangle in water.
- Top-down biome plates are square/rectangular.
- Haven is a nearly flat grass shelf.
- Silvermere, Haven cove, and Ashen basin are oval ponds.
- Ironridge river is a thin blue line.
- North road from Wayfarer to the dungeon is a straight grass runway.
- East/west/south hinterland is empty plate.
- Occupancy still tries to fake region identity.

### 7. Which authored terrain areas are good and should be retained?

Retain as systems and layout, not as finished landforms:

- One Terrain object, one spawn, live IDs
- Compass order
- Wayfarer at `z≈1220`
- Ironridge as the high region, overlook near Y 67, east wall near Y 122
- Connected walkable ground
- Checkpoint / node / enemy / discovery / shortcut IDs
- Dungeon room IDs and spawn marker names

Do **not** retain the rectangular island, tiled biome plates, oval ponds, missing caves, or straight north corridor as final geography.

### 8. Which routes or spaces are required by gameplay systems and must not be broken?

Keep the Content Bible route catalogue and unlocks:

- `route_haven_greenveil`, `route_haven_ironridge`
- `route_greenveil_wayfarer`, `route_ironridge_wayfarer`
- `route_wayfarer_ruins`
- hidden `route_greenveil_ruins` / Rootbound
- repaired `route_ironridge_ruins`
- sealed `route_ruins_ashenwilds`
- `route_ashenwilds_dungeon`

Live shortcut gates:

- `ShortcutGate_shortcut_softwood` `(-640, 66, 520)`
- `ShortcutGate_shortcut_lanternmere` `(-820, 12, -40)`
- `ShortcutGate_shortcut_copperdeep` `(761.7, 56.5, 160)`
- `ShortcutGate_shortcut_oldwatch` `(0, 22.8, 2764.1)`

Also preserve 8 checkpoints, 8 safe zones, 48 resource-node instances, 30 enemy spawns, 49 discoverables, fishing query volumes, and dungeon return checkpoint.

### 9. What does the map look like from the actual player camera at ground level?

Edit cameras at player height:

- Haven: flat grass, occupancy buildings, little terrain framing
- Greenveil: some rolling floor and a rock shoulder, still occupancy-led
- Silvermere: small pond, glass fishing discs, faceted rock bowl, placeholder dock
- Ironridge: noisy rock, thin river, leftover mine kit; overlook camera clips terrain
- Wayfarer: occupancy cluster on mild ground, weak crossroads landform
- Ruins: pale flat floor plus white kit corridor
- Ashenwilds: grey ground, oval pool, primitive tree occupancy
- Dungeon gate: block kit on flat ground

Play third-person walk was not re-run during this Stage 1 audit. Prior Play evidence is TE-2026-12-22-ROUTE.

### 10. What are the real movement speeds and traversal constraints for the player?

- WalkSpeed 16 studs/s
- JumpPower 50
- Fall recovery below Y -18 or inside FallRecovery volumes
- StreamingEnabled true
- Review lighting: ClockTime 15.20, FogStart 400, FogEnd 5000
- Art bible walkable slope preference: ≤ 25° on main roads; switchbacks on Ironridge

---

## 4. Defects to correct

| ID | Severity | Defect |
|---|---|---|
| T-01 | Critical | Rectangular island / 5400-stud bound box |
| T-02 | Critical | Tiled biome plates from `fadeBox` masks |
| T-03 | Critical | Oval/line water, not geographic lakes and rivers |
| T-04 | Critical | No cave/mine/depths volumes |
| T-05 | High | Straight north corridor |
| T-06 | High | Haven too flat; Ruins/Ashen lack distinct topography |
| T-07 | High | Ironridge noisy/faceted; camera clipping on overlook |
| T-08 | High | Hollow Sanctum interior far below 500 × 700 planning range |
| T-09 | Medium | Temporary occupancy hides terrain review |
| T-10 | Medium | Stale docs: masterplan diagram still shows Wayfarer `z≈1900`; placement manifest still Prompt 2 coords |

---

## 5. Retain / reshape / rebuild

**Retain:** live IDs, compass order, Wayfarer `z≈1220`, one spawn, route unlocks, Ironridge as high ground, gameplay services.

**Reshape:** Haven shelf, Greenveil hills, Silvermere, Ironridge pass, Wayfarer saddle, Ruins upland, Ashen basin, bounds.

**Rebuild:** landmass silhouette, watersheds, caves, route corridors, Hollow Sanctum chamber scale.

**Do not decorate.** Occupancy stays as temporary markers until the later art pass.

---

## 6. Backup and rollback before sculpting

- Current place version at audit: **122**
- Rollback: restore development place version 122 from Studio version history
- Earlier documented rollbacks: 103 route revision, 98 terrain pass, 88 Gate 1, 72 Prompt 2
- Git checkpoint was not created; owner must request a commit
- Do not publish
