# World Rescue Prompt A — Before-state screenshot index

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Studio:** `f5d1fccc-3626-4a98-ab7e-12dd7cfda726`  
**Mode:** Read-only inspection. No geometry, terrain, placements, assets, or scripts were changed.

## Persistence limitation

Studio MCP `screen_capture` returned live viewport images that were inspected in-session. Those captures were **not** written by the MCP pipeline as named files on disk (`/home/workdir/attachments/image.jpg` is session-only and was overwritten after every capture).

Desktop window capture could not recover the Studio viewport:

- Roblox Studio process `RobloxStudioBeta` PID `9736` reported `MainWindowHandle = 0`.
- No visible top-level window titled Roblox Studio / Forgotten Frontier was enumerable from this shell.
- Desktop screenshots therefore showed Chrome, not the development place.

Named PNG/JPG evidence files for the views below are therefore **missing from this folder**. The capture IDs, cameras, and observed defects are recorded here and cited in `docs/WORLD_FORENSIC_AUDIT.md` and `docs/WORLD_DEFECT_REGISTER.csv`. Re-exporting these views from Studio is an owner/follow-up action before Prompt B.

## Capture catalogue

Camera positions are studs. `Play Client` is the player viewport. `Edit` is the Studio edit camera.

| Capture ID | Mode | Camera / look-at | What the view showed |
|---|---|---|---|
| `before_00` world overview high | Edit | high overview | FogEnd 1100 + Haze 1.40 washed distant forms |
| `before_01` oblique | Edit | oblique world | Isolated art blobs on a flat plane |
| `before_02` spawn arrival | Edit | spawn toward plaza | Empty grass, cloned houses, cylinder beacon |
| `before_03` town square | Edit | plaza | Scattered props, cloned houses, no street plan |
| `before_04` blacksmith row | Edit | west services | Brown box smithy, cloned house, empty grass |
| `before_05` market | Edit | east | Camera landed inside House_Medieval wall |
| `before_06` training yard | Edit | yard | Posts on empty grass |
| `before_07` fishing dock | Edit | south water | Primitive piers, hard water rectangle |
| `before_08` town exit north | Edit | north gate | Straight cobble into fog |
| `before_09` residential | Edit | houses | Identical house clones, no yards/lanes |
| `before_10` market retry | Edit | market exterior | Timber stall boxes, cloned houses |
| `before_11` / `before_29` dump SW | Edit | `(-489, 2, -409)` | Empty grass. Later census proved this coordinate is a stale model pivot, not a visible dump |
| `before_12` Greenveil entrance | Edit | west road | Distant sparse pines across empty grass |
| `before_13` Greenveil camp | Edit | Softwood | Orchard pines, not a forest |
| `before_14` Silvermere | Edit | lake | House/prop occlusion; lake still readable as a pit |
| `before_15` Ironridge entrance | Edit | east | Flat gray shelf, distant kit cluster |
| `before_16` Ironridge camp | Edit | Copperdeep | Rock floor, timber braces, same medieval house |
| `before_17` / `before_30` Wayfarer | Edit | outpost | House clone, gray box, signs, huge empty pad |
| `before_18` ruins entrance | Edit | Oldwatch | White block corridor |
| `before_19` ruins hero | Edit | temple | Isolated arches on a gray plane |
| `before_20` ruins-ashen gap | Edit | `z≈1940` | Empty ground, raised mound, distant lollipop trees |
| `before_21` Ashen entrance | Edit | ashen | Cylinder+ball burnt trees on dark flat |
| `before_22` event arena | Edit | basin | Tiny ring, empty dark ground |
| `before_23` dungeon approach | Edit | sanctum | Graybox cubes and white arch |
| `before_24` Ancient Grove | Edit | grove | Three pines, limestone cube, empty field |
| `before_25` softwood resource | Edit | `-780, 220` | Hybrid placeholder tree |
| `before_26` Ironridge mines | Edit | mines | Primitive braces, flat rock |
| `before_27` Haven north junction | Edit | `z≈368` | Gate marker, straight road |
| `before_28` empty northwest | Edit | NW flats | Unused grass |
| `before_31` hub topdown | Edit | y=280 | Plaza square, scattered identical houses, south water rectangle, no streets |
| `before_32` Greenveil topdown | Edit | y=280 | Sparse orchard, straight path, rectangular water |
| `before_play_spawn_playercam` | Play Client | spawn | Marketplace `[PH]` panel open (KI-038); hub clutter |
| `before_play_plaza_playercam` | Play Client | plaza `(-3.2, 13.1, -0.8)` | Marketplace still open; barrels/crates on plaza; empty horizon |
| `before_play_greenveil_softwood_playercam` | Play Client | Softwood CP `(-857, 17.8, 258)` | Flat grass, identical pines, hybrid SoftwoodTree_PH, dirt mound, no canopy |
| `before_play_silvermere_cam` | Play Client | `(-1420, 28, -8)` → lake | Rectangular water pit, hard sand seam, primitive dock, glass discs, lollipop pine |
| `before_play_ironridge_entrance_cam` | Play Client | `(700, 28, 40)` → camp | Empty grass foreground, distant kit cluster, no mountain silhouette |
| `before_play_wayfarer_cam` | Play Client | `(0, 22, 940)` → outpost | Cloned house, NPCs, timber stalls, giant gray pad, ruins silhouette in fog |
| `before_play_ruins_entrance_cam` | Play Client | `(0, 28, 1120)` → `z=1300` | White block walls/arches, straight cobble, gray plane |
| `before_play_ashen_entrance_cam` | Play Client | `(40, 28, 2200)` → ashen | Lollipop burnt trees, primitive rocks, leftover house, dark flat |
| `before_play_dungeon_approach_cam` | Play Client | `(0, 30, 2780)` → `z=2920` | Empty slate rise; gate not visible from this player-height camera |
| `before_play_dungeon_gate_retry` | Play Client | `(0, 28, 2820)` → `z=2900` | Same slate rise; gate still hidden |
| `before_play_dungeon_from_south` | Play Client | `(0, 42, 2740)` → `z=2880` | Slate mound fills the frame; Edit LOS from this point was later measured clear, so Play occlusion remains a camera/terrain readability defect |
| `before_play_event_arena_cam` | Play Client | `(20, 28, 2440)` → basin | Empty dark ground and a straight path; 28×28 EventRing_PH not readable as an arena |
| `before_play_hub_spawn_cam` | Play Client | spawn `(0, 16, -58)` → plaza | Cylinder beacon, cloned houses, random barrels/benches, yellow lantern cubes, huge plaza |
| `before_play_town_exit_cam` | Play Client | `(0, 16, 340)` → north | Straight cobble into fog; no gate architecture; floating unreadable marker |
| `before_play_greenveil_entrance_cam` | Play Client | `(-420, 24, 180)` → west | Empty grass parking-lot approach; tree line is a distant sprinkle |
| `before_play_blacksmith_row` | Play Client | `(-180, 18, -40)` → smithy | Brown box, cloned house, anvil, yellow lantern, empty grass |
| `before_play_market_lane` | Play Client | `(180, 18, 0)` → market | Camera crowded by identical House_Medieval clones; stall is a timber box |
| `before_play_fishing_dock` | Play Client | `(0, 18, -260)` → dock | Hard-edged water rectangle meeting grass; plank piers; no shoreline |
| `before_play_training_yard` | Play Client | guessed NW | Camera inside timber frame |
| `before_play_training_retry` | Play Client | guessed | Missed yard; showed cloned houses on empty grass |
| `before_play_training_actual` | Play Client | `(-180, 16, -10)` → dummies `(-208, -40)` | Six black posts and a timber rail beside the brown smithy box; no yard enclosure |
| `before_play_residential` | Play Client | guessed | Camera against house wall and grass bank |
| `before_play_ancient_grove` | Play Client | `(-1280, 24, 680)` → grove | Sparse recoloured pines, gray cubes, empty field; no giant tree |
| `before_play_ironridge_mines` | Play Client | `(1280, 28, 80)` → mines | Flat gray rock, primitive timber frames, moss ball, no mountain pass |
| `before_play_ruins_hero` | Play Client | `(40, 30, 1480)` → temple | Disconnected white arches, moss balls, raised slab, gray plane |
| `before_play_ruins_ashen_gap` | Play Client | `(0, 28, 1880)` → ashen | Dirt mound, empty dark flats, distant lollipop trees |
| `before_play_world_overview` | Play Client | `(0, 420, 900)` top-down | Geometric green/gray seam, straight road, empty wilderness |
| `before_play_hub_topdown` | Play Client | `(0, 280, 0)` | Scattered identical houses, plaza square, south water rectangle, one ball-tree, no street network |
| `before_edit_world_overview` | Edit | `(0, 900, 800)` → `(0, 0, 800)` | Continuous terrain, isolated region blobs, straight north road, huge empty flats |
| `before_edit_hub_topdown` | Edit | `(0, 420, 40)` → origin | Same hub failure: no streets, cloned houses, south dock rectangle |
| `before_edit_dungeon_gate` | Edit | `(80, 50, 2800)` → gate | Graybox dungeon walls, white arches, lantern posts, flat slate |
| `before_edit_dump_sw` / `before_edit_dump_close` | Edit | SW grass | Empty grass. Stale pivots at `(-489, 1.5, -409)` are not visible meshes |
| `before_edit_spawn_arrival` | Edit | spawn view | Same plaza failure without HUD |
| `before_edit_greenveil_topdown` | Edit | `(-1100, 380, 400)` | Sparse orchard, straight path, small water blob |
| `before_edit_ironridge_topdown` | Edit | `(1400, 360, 140)` | Rectangular rock/slate pads, primitive mine frames, isolated water blob |
| `before_edit_ruins_topdown` | Edit | `(0, 320, 1500)` | Narrow corridor of white walls, circular dark pad, tiny water squares |
| `before_edit_ashen_topdown` | Edit | `(0, 300, 2340)` | Grid of lollipop trees, straight road, small water blobs |
| `before_edit_wayfarer_topdown` | Edit | `(0, 220, 980)` | Tiny outpost cluster on a road gap between grass and ruins |
| `before_edit_silvermere` | Edit | lake | Rectangular pits, hard sand, primitive dock |
| `before_edit_haven_dock` | Edit | south water | Broken plank piers, hard grass/water seam, floating barrel |

## Views not obtained as persisted files

- Named image files for every capture ID above.
- A high overview without fog wash. FogEnd 1100 made the highest Play/Edit overviews unreadable; y=280–420 top-downs were usable.
- A Play player-camera of the dungeon gate from the south approach. Three Play cameras showed only a slate rise.
- Timed walks of every named route. Walked: plaza → Softwood checkpoint, then Softwood camp → Greenveil stream. Pathfinding from Greenveil camp to Silvermere returned `Path Blocked`. Remaining travel times are straight-line or path-length estimates at WalkSpeed 16.

## Walk measurements used as evidence

| Walk | Start | End | Clock | Notes |
|---|---|---|---|---|
| Plaza → Softwood | plaza after nav to `(0, 8, 0)` at t=68578.11 | `(-857.1, 17.8, 257.6)` at t=68650.57 | 72.5 s pathfinding | Straight-line plaza→Softwood CP ≈ 898 studs / 16 = 56 s. Pathing added ~16 s. |
| Softwood camp → stream | `(-883.0, 17.8, 231.5)` t=68761.22 | `(-1018.5, 9.5, 201.0)` t=68777.14 | 15.9 s | Y dropped 8.3 studs into the stream shelf. |
| Greenveil camp → Silvermere | Softwood area | Checkpoint_Lanternmere | failed | Character navigation returned `Path Blocked`. |
