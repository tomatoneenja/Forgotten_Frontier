# TERRAIN QA REPORT — Prompt 1

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275`  
**Scope:** Terrain-only overworld. No dressing. Not published.

## Verdict

The empty geography is connected. Prompt 2 briefing: `TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md`. Future terrain design profile: `WORLD_TERRAIN_DESIGN_PROFILE.md`. Abrupt region walls, road slot-canyons, and coastal cutoffs were eased into slopes. Deepwood reads as hills, Ironridge as a range over a pass valley, Ruins as a ravine, and Ashenwilds as a basin. Ruins and Ashenwilds were then pulled out into the ocean and the Ashen headland was extended north. The former Ruins grass ring is now pale stone with plateaus, ravines, and sunken courts. Ashenwilds has fractured shelves, dry basins, and larger volcanic cave mouths. Voxel facets, the waterfall drop, and some pale Ruins shelves remain. Owner terrain acceptance is still required before Prompt 2.

Literal 1000× amplitude was not used. That would make every route unplayable. Heights were raised substantially while Haven stays a walkable shelf, water stays near Y 8.2, and `FALL_Y = -18` is unchanged.

## As-built heights

Live Terrain raycasts.

| Place | Live Y |
|---|---|
| Haven `(0, -30)` | 23.6 |
| Deepwood `(-900, 400)` | 171.9 |
| Deepwood ridge `(-980, 280)` | 194.0 |
| Silvermere `(-868, -16)` | Water 8.2 |
| Ironridge coastal summit `(1340, 390)` | 104.0 |
| Ironridge inland `(1100, 560)` | 196.0 |
| Upper Ridge `(980, 520)` | 126.9 |
| Interior spine `(0, 900)` | 104.6 |
| Ruins `(0, 2360)` | 42.5 |
| Causeway `(0, 2060)` | 11.5 |
| South Ruins road `(20, 1900)` | 30.9 |
| Ashen trail `(20, 2920)` | 55.6 |
| Dungeon gate `(20, 3720)` | 25.9 |
| Ashen basin `(0, 3460)` | Water 8.2 |
| Ruins west plateau `(-680, 2140)` | 53.3 |
| Ruins sunken court `(-560, 2060)` | 12.6 |

## Route samples

Raycast every 8 studs on the authored polylines. Times are distance / WalkSpeed 16, not avatar walks.

| Route | Studs | Time | Max step | Max slope |
|---|---|---|---|---|
| Haven–Greenveil | 491 | 30.7 s | 2.4 | 16.8° |
| Haven–Ironridge | 479 | 29.9 s | 2.4 | 16.8° |
| Greenveil grove road | 802 | 50.1 s | 2.6 | 17.8° |
| Greenveil–Wayfarer | 1515 | 94.7 s | 2.5 | 17.5° |
| Ironridge switchbacks | 753 | 47.1 s | 2.7 | 18.7° |
| Ironridge–Wayfarer | 1868 | 116.7 s | 3.8 | 25.5° |
| Wayfarer–Ruins | 551 | 34.4 s | 2.6 | 18.2° |
| Ashen spine | 1350 | 84.4 s | 2.6 | 17.9° |
| Rootbound surface | 1893 | 118.3 s | 5.6 | 35.2° |
| Ironridge–Ruins shortcut | 1835 | 114.7 s | 2.6 | 18.2° |

Main sampled roads stay within the 6-stud step preference. Ironridge–Wayfarer peaks at 25.5° on one sample. Rootbound is an optional trail and peaks at 35.2°. Wayfarer–Ruins at 34 s is shorter than the 60 s planning note.

## Ruins and Ashenwilds size

Dry Terrain raycasts, Water excluded, Y > 8.4. Requested increase was about 25%.

| Station | Before width | After width | Change |
|---|---|---|---|
| Ruins `z 1800` | 1368 | 1704 | 125% |
| Ruins `z 2300` | 1176 | 1572 | 134% |
| Ashen `z 2800` | 1076 | 1384 | 129% |
| Ashen `z 3200` | 1000 | 1284 | 128% |
| Ashen `z 3600` | 728 | 988 | 136% |
| North tip | `z 3916` | `z 4280` | Ashen length 130% |

Existing landmarks stayed at their coordinates. North bounds moved to `z 4540`.

## Water and caves

| Check | Result |
|---|---|
| Silvermere, reed cove, Haven cove | Water |
| Greenveil stream | Water |
| Silvermere waterfall | Left cave notch. Cave Water `(-1052, 154)` Y 152.7, wider cliff curtain `(-1016, 100)` Y 56.6, splash crest `(-1000, 78)` Y 15.5. `WaterfallInlet_PH` at `(-986, 11.0, 62)` on Water. Placeholder spray is on `WaterfallSplash_PH`. |
| Ironridge river `(468,4)` through `(734,314)` | Water beside the raised road |
| Library pool | Water Y 16.4 |
| Ashen basin | Water |
| Deep Veins, Old Mines, Hollow Depths, Rootbound | Chamber samples open; Depths pool Water 8.0 |
| Ashen volcanic caves | Ember, west vent, east fissure, north throat, cinder, basin crack, northwest throat, and southeast vent have roofed chambers and visible mouths. Chamber floors: Ember 10.0, west 21.9, east 26.0, north 21.7, cinder 26.0, basin 22.0, northwest 14.0, southeast 13.9 |
| Ember cave ramp | Stepped basalt floor from about Y 30 to Y 14 |
| Causeway drainage | Dry floor about Y 11.5; earlier pit below Y 0 stayed filled |

## Anchors

- Surface gameplay anchors near the new ground were reseated. A northern surface-marker check found no markers buried within 18 studs of the ground. Cave resource markers were put back underground.
- Cave anchors remain underground.
- Fishing spots sit on water. `fish_hollow_01` stays in the Depths.
- NPC catalog Y values were updated from ground probes.
- Spawn Y 24.8.

## Remaining defects

- Cliff faces and some shores remain voxel-faceted. The Silvermere waterfall is still a steep voxel chute because the water has to drop.
- Coastal summits near the shore were lowered so those faces are slopes rather than walls.
- Ruins still has broad pale shelves. The outer ring now has plateaus, ravines, and sunken courts, but some shelves remain wide.
- The northwest Ashen mouth is a walk-in opening; it is less of a deep hillside tunnel than Ember, cinder, and the southeast vent.
- The east Ashen mouth is a wide dark opening in the basalt face. The southeast side chamber has a lower roof than the main chamber.
- Some enlarged cave floors sit a few studs lower than the previous pass because chamber height increased.
- Ashen dry basins read more clearly as shelves and depressions than as deep bowls.
- Interior and regional roads still show graded corridors.
- Placeholder markers, fishing discs, and hub parts remain visible.
- MCP viewport captures were reviewed in-session only.
- No full avatar walk of every route was recorded.
- Hollow Sanctum was not Play-walked this pass.

## Safety

- No `Terrain:Clear()`.
- No blanket Workspace clear.
- Unknown objects were not deleted.
- Development place only. Not published.
