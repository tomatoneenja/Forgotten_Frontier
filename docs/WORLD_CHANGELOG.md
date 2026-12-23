# WORLD CHANGELOG — Forgotten Frontier

## 2026-12-22 — Prompt 2 environment art

- Dressed the accepted terrain. Compact Frontier Haven, Greenveil, Ironridge, Wayfarer, Ruins, Ashenwilds, and the Sanctum approach now have kit dressing.
- Moved Haven service markers and NPC catalog spawns while keeping stable IDs. Dock follows the live south cove.
- Saved development place version **199**. Rollback is **193**. Not published.

## 2026-12-22 — Silvermere waterfall repair

- Put terrain water on the Silvermere cliff waterfall, moved the fall to the left cave notch, widened the curtain, and added a placeholder splash at the plunge.
- Reseated the waterfall fishing marker onto that plunge. Terrain acceptance remains open. Not published.

## 2026-12-22 — Prompt 1 geological terrain rewrite

- Rebuilt region landforms as larger hills, ranges, ravines, and basins.
- Kept main roads walkable, restored water, recarved caves, and reseated anchors.
- Terrain acceptance remains open. Not published. See `TERRAIN_QA_REPORT.md`.

## 2026-12-22 — Prompt 1 extreme terrain rewrite

- Raised region relief, deepened valleys and basins, restored the Ironridge river channel, and reseated anchors.
- Terrain acceptance remains open. Not published. See `TERRAIN_QA_REPORT.md`.

## 2026-12-22 — Prompt 1 Phases D–F

- Detailed the approved macro landmass: region relief, water, caves, route grading, and materials.
- Reseated live gameplay anchors and updated NPC catalog coordinates from as-built ground.
- Resized Hollow Sanctum runtime rooms toward 500 × 700 while keeping names.
- Terrain acceptance remains open. Not published. See `TERRAIN_QA_REPORT.md`.


## 2026-12-22 — Gate 1 rollback

- Confirmed development place `105526720975275` / universe `10792352391`.
- Saved rollback point: place version **88**, note `Gate 1 rollback before macro geography rebuild`.
- No publish.

## 2026-12-22 — Stage 1 in progress

- Owner-approved Prompt A with revised footprints and travel times.
- Stage 1 target: macro geography and natural terrain only.
- Hub style proof and region dressing remain blocked.

## 2026-12-22 — Gate 1 Stage 1 stop

- Rebuilt macro terrain for Haven, Greenveil, Ironridge, Wayfarer, Ruins, Ashenwilds, and the dungeon approach. Did not call `Terrain:Clear()`.
- Moved live checkpoints, safe zones, nodes, discoveries, enemies, and temporary region occupancy. Live IDs stayed.
- Raised buried Haven spawn/checkpoint/discovery markers onto the new terrain.
- Hid and extended world bounds to `z=4200`.
- Walked the Gate 1 route graph at WalkSpeed 16. See `WORLD_MASTERPLAN.md` as-built and `TEST_EVIDENCE.md` TE-2026-12-22-GATE1.
- Hub architecture, region dressing, and Hollow Sanctum interior resize remain blocked pending owner Gate 1 review.
- Saved development place version **98**. Rollback remains version 88. Place not published.

## 2026-12-22 — Terrain relief pass

- Owner rejected the Gate 1 terrain as mostly flat, with leftover geometric blobs and line-like water.
- Resculpted connected heightfield terrain on the development place without `Terrain:Clear()`. Kept approved footprints, route graph, live IDs, and one spawn.
- Added rolling Haven meadow, Greenveil hills and stream valley, Silvermere banks and island, Ironridge ridge/climb/east wall, Wayfarer and north-road roll, Ruins shelves and warped rock sides, Ashen basin and rim, plus a small library pool.
- Reseated spawn, checkpoints, nodes, discoveries, enemy spawns, and temporary occupancy onto the new ground. Moved Lanternmere checkpoint and fisher NPC hints onto the Silvermere sand bank.
- Walked Haven, Softwood, Silvermere, Copperdeep, Ironridge overlook, Wayfarer, Ruins, Ashenwilds, and the dungeon gate. Unit harness 82/82.
- Hub architecture and region dressing remain blocked. Saved development place version **103**. Terrain-pass rollback is version 98. Place not published.

## 2026-12-22 — Route and terrain revision

- Owner asked to shorten Greenveil and Ironridge travel to the outpost, give each side area one natural main path with side branches, raise rolling-terrain quality, and soften material seams.
- Moved Wayfarer's Rest and its live markers/NPCs south from `z≈1900` to `z≈1220`. Live IDs stayed. Did not call `Terrain:Clear()`.
- Resculpted connected heightfield terrain with valley spines, side branches, richer rolling relief, and warped/dithered material transitions. Deepened the Ironridge river after the first rewrite left a thin film.
- Reseated spawn, checkpoints, occupancy, nodes, and discoveries onto the new ground.
- Walked the Greenveil spine and Silvermere branch to Wayfarer, then the Ironridge spine to Copperdeep and the river branch. Unit harness 82/82.
- Hub architecture and region dressing remain blocked. Route-revision rollback is version **103**. Place not published.

## 2026-12-22 — v5 Prompt 1 Phase C macro landmass

- Geography package approved. Allowlisted `World.Art` occupancy removed. Live gameplay IDs kept and not reseated.
- Wrote a new connected macro landmass without `Terrain:Clear()`. Added ocean, Haven cove, Silvermere, Ironridge river, library terrace pool, and Shattered Basin water.
- Raised Ironridge east peak to about Y 106. Saved development place version **144**. Not published.
- Stopped for macro review. Region detail, caves, routes, Sanctum rebuild, and ID reseat have not started.
