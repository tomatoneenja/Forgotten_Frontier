# World terrain design profile

**Date:** 2026-12-22  
**Purpose:** Record how the current Forgotten Frontier overworld was designed so later agents can add land, caves, water, routes, or regions without inventing a new look.  
**As-built place:** Forgotten Frontier — Development `105526720975275`, save **193**  
**Sculptor:** `tools/terrain/prompt1_detail_sculpt.luau`  
**Authority:** Locked decisions, Game Design Bible, Content Bible, and owner instructions outrank this profile. This file describes the working terrain method and the as-built result.

This is a design profile, not a Prompt 2 dressing brief. Dressing coordinates and anchors live in `TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md`.

---

## 1. What this world is trying to be

The overworld is one connected island a player can read from silhouette and travel:

- Haven is a sheltered south shelf, not a flat stamp.
- Greenveil is woodland hills and a real lake basin.
- Ironridge is the high east range over a pass valley.
- Wayfarer is a saddle where the west and east spines meet.
- Ruins is an eroded pale upland with a ravine, plateaus, and sunken courts.
- Ashenwilds is a fractured volcanic frontier with a basin lake and cave mouths.
- The dungeon gate is the north terminus. Hollow Sanctum is a separate interior.

The empty land must already feel like a place. Dressing later adds identity; it does not repair a featureless plate.

Failed earlier looks, which this profile rejects:

- rectangular island and unused hinterland
- isolated dressed pads
- region walls and slot-canyon roads
- bathtub lakes and dry waterfall cliffs
- shredded noise hills
- Ashen ground that reads as pale snow
- Ruins sitting on a leftover grass ring
- caves that punch their own roofs or exist only as markers

---

## 2. Coordinate and scale rules

| Rule | Value |
|---|---|
| Axes | `+X` east, `+Z` north, `+Y` up |
| Origin | Haven |
| Player | WalkSpeed 16, about 5–6 studs tall |
| Water | about Y 8.2, except raised pools such as the library terrace at 16.4 |
| Fall line | `FALL_Y = -18` |
| Voxel write | resolution 4, `WriteVoxelChannels` / `ReadVoxelChannels` |
| Dry land test | Terrain raycast, Water excluded, Y > 8.4 |
| Live raycast | often about 1.8–2.0 studs above sculptor height; always remeasure in Studio |

Haven stays a walkable shelf. Wilderness can be extreme. Literal 1000× amplitude was rejected because it made routes unplayable. Raise landforms hard, then keep roads, water, and cave floors usable.

Main roads prefer slopes at or under 25° and steps at or under 6 studs. Ironridge uses switchbacks. Optional trails such as Rootbound may be steeper if the risk is readable.

---

## 3. Design order that worked

Use this order for any later terrain addition:

1. Lock region centres, live IDs, water targets, and route graph.
2. Draw the irregular land edge first. Coast follows the polygon, not a rectangle.
3. Sculpt silhouette: ridges, valleys, basins, saddles, cave hills.
4. Cut routes as valleys or shelves with shoulders, not slot canyons.
5. Carve water as basins with banks, depth, and a drainage reason.
6. Carve caves after the heightfield. Mouths may open the surface. Interiors must keep a roof.
7. Smooth abrupt walls, region gates, and coastal cutoffs into slopes.
8. Reseat only the markers the new ground buried or left floating.
9. Measure traversal, water, caves, and anchors. Then dress, and only after owner acceptance.

Do not start with props. Do not rebuild the heightfield to hide a dressing problem.

---

## 4. Landmass profile

The current land is an irregular north-south island. Haven, Greenveil, and Ironridge form the south. The land narrows through Wayfarer, opens again across the Ruins, then runs north as the Ashen headland.

Owner-directed size changes that are now part of the profile:

- Ruins and Ashenwilds were pulled out into the ocean and lengthened by about 25–36% at measured stations.
- The Ashen tip now reaches about `z 4280`. North bounds are `z 4540`.
- Existing landmark coordinates stayed. Expansion grew the coast and the unused outer land, not the named centres.

When adding later land:

- grow outward from the existing coast or tip
- keep named centres and live IDs
- keep the coast irregular
- add collision and fall recovery past the new edge
- do not compress north-south travel to chase an old planning envelope

Coast rule: height falls with distance to shore so coastal ranges become slopes. A coastal summit beside the water should not be a sheer wall unless the design is a named cliff, such as the Silvermere fall.

---

## 5. Region landform profiles

### Haven

Sheltered settlement shelf around Y 23–25, south cove, higher service shoulders for forge and market. Town ground stays walkable. Do not raise Haven into a mountain or drop the plaza into the cove.

### Greenveil

West woodland mass. Outerwood is the first readable hills. Deepwood is higher and more enclosed; live Deepwood samples sit around Y 170–194. Silvermere is a cliff-rim lake. The Grove is a sheltered bowl with a Rootbound throat. Woodland reads as hills and hollows, not shredded noise.

### Ironridge

East mountain mass and the world's high silhouette. The pass road stays above the river. Switchbacks climb to Upper Ridge around Y 127. Inland peaks are much higher than the road. Mine cuts and Deep Veins are bowls, not painted circles.

### Crownspire

Snowcapped crown range in the empty central corridor between Greenveil and Ironridge, north of Haven and south of Wayfarer. A curved spine carries distinct peaks separated by cols and open valleys. Summit about Y 502 near `(28, 764)`. The range fills that unused land and stays off Greenveil, Ironridge, Haven and Wayfarer. Terrain only: no summit path, foliage or dressing. Players find their own way up. Sculptor `tools/terrain/crownspire_sculpt.luau`. Rollback `ServerStorage.FF_Crownspire_PreSculpt`.

### Wayfarer

Saddle at about `(60, 1680)`, live ground about Y 30. West, east, and north mouths must stay readable. The outpost pad stays compact.

### Ruins

Eroded pale upland around `(0, 2360)`. Causeway ravine floor about Y 11.5, kept dry and above the fall line. The former grass ring is now limestone, slate, and rock. Outer plateaus, west/east ravines, and sunken courts give the new land a job. South cuts stay off the south road. Some shelves are still broad; future work should erode them, not flatten them.

### Ashenwilds

Fractured frontier. More Basalt and Slate, less pale Ground. Shelves, fissures, dry basins, and cave hills. The basin lake stays at `(0, 3460)` Water 8.2. The dungeon gate stays at `(20, 3720)`. Ashen identity is charcoal, rust earth, and restrained ember. Avoid overbright lava carpets and snow-pale ash.

### Hollow Sanctum

Instance interior at `(0, 80, 8200)`, about 500 × 700. It is not part of the overworld heightfield.

---

## 6. Route profile

Roads wind. They do not stamp straight corridors. Each spine is a graded shelf or valley with shoulders.

Keep these connections:

- Haven to Greenveil and Haven to Ironridge, open
- Greenveil and Ironridge to Wayfarer
- Wayfarer to Ruins
- Ruins to Ashenwilds to the dungeon gate
- Rootbound hidden west passage
- Ironridge–Ruins future bridge landform
- spurs to Silvermere, Ember Caves, and Cindered Grove

Route cores stay clear. A cave return mouth must not pit the road; the Old Mines return was moved off the road for that reason. South Ruins cuts stay off the south road.

If a later road is added, give it a landform reason: saddle, valley, shelf, or ravine crossing. Then measure step and slope in Studio.

---

## 7. Water profile

Every water body needs a basin, banks, a depth profile, and a reason to be there.

Current bodies:

- Haven south cove
- Greenveil stream into Silvermere
- Silvermere lake and north-west waterfall
- Ironridge pass river
- library terrace pool
- Hollow Depths underground pool
- Ruins hidden seep
- Ashen basin lake

Water rules:

- no rectangular pits
- banks slope; shallow edges readable; deeper centres
- streams descend; none run uphill
- fishing shelves stay reachable
- waterfall needs catchment, drop, curtain, and plunge pool

The Silvermere fall belongs in the left cave notch, not a canal beside the cliff. The as-built fall runs from the north-west shelf through that notch, down a wider cliff curtain, and into a splash crest. Future water work must keep that drop wet.

The library pool sits higher than ocean water because the terrace is high. Do not force every pool to Y 8.2 if the landform is a raised shelf; do keep the pool inside its basin.

---

## 8. Cave profile

Caves are volumes, not markers. Carve them after the heightfield. `carveTile` only removes terrain, except for authored floor repair. Rewriting a cave tile fills the cave, so enlarge or repair by recarving unless a roof has to be restored.

Cave rules that this world now depends on:

- chambers have a floor, walls, and a roof
- mouths are marked `mouth = true` so they may open the surface
- non-mouth voxels stay at least about 6 studs under the surface
- mouths are walk-in openings, wide enough to read from the approach
- interiors can be larger than the mouth
- cave floors must stay walkable; if chamber height grows, check the ramp
- resource markers stay underground on the cave floor
- volcanic caves use Basalt floors and restrained CrackedLava accents
- do not use FillBall mouth cuts; they punch hills and leave shards

Current cave families:

- Ironridge: Deep Veins and Old Mines
- Ruins: Hollow Depths
- Greenveil–Ruins: Rootbound
- Ashenwilds: Ember plus west, east, north, cinder, basin, northwest, and southeast volcanic networks

Ashen caves are part of the region identity. A later Ashen expansion should add or enlarge cave mouths that a player can see, then confirm the chamber is still roofed.

If a mouth recut opens a chamber roof, rewrite only those tiles, recarve with a safer mouth, and close any remaining roof holes without filling the walk-in.

---

## 9. Material profile

| Region | Terrain materials | Intent |
|---|---|---|
| Haven | Grass, LeafyGrass, Ground, Sand at the cove | lived-in shelf |
| Greenveil | Grass, LeafyGrass, Ground, Mud near water, Rock on ridges | woodland and wet banks |
| Ironridge | Rock, Slate, Ground, sparse Grass | mountain strata |
| Ruins | Limestone, Rock, Slate, Ground | weathered pale upland |
| Ashenwilds | Basalt, Slate, Ground, restrained CrackedLava | fractured ash and volcanic stone |
| Shores | Sand, Mud, Ground | irregular banks |

Materials follow landform and moisture. No straight biome borders. No pixel-noise patches. Ashenwilds should not read as a gray recolour of Greenveil, and Ruins should not keep a grass ring around a pale island.

Northern write blending is weaker than the south so Ashen fractures stay sharp. Do not smooth Ashenwilds back into rolling grass hills.

---

## 10. Landmark and ID profile

Live IDs are more important than a prettier unused coordinate.

Preserve:

- checkpoint, node, fishing, discovery, enemy, NPC, shortcut, and dungeon IDs
- Haven origin and named region centres
- Silvermere, library pool, Depths pool, Ashen basin
- dungeon gate `(20, 3720)`
- Hollow Sanctum instance origin

Move a marker only when the ground has buried it, left it floating, or put a fishing spot off water. Cave markers go back underground. NPC catalog Y must match ground because quest visits use catalog coordinates.

Folder names such as `softwood`, `lanternmere`, `copperdeep`, and `oldwatch` are historical IDs. Display names can change later. Do not rename live instances without a migration.

---

## 11. How to add content later

Use this profile when a future task adds a subarea, cave, shore, road, or region skirt.

1. Read this file, `TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md`, the Content Bible district, and the live place.
2. Name the landform first: hill, basin, ravine, saddle, cave hill, or coast.
3. Keep existing centres, routes, water, and IDs.
4. Expand outward or carve inward. Do not stamp a new rectangle beside the island.
5. Match the region profile in section 5 and the materials in section 9.
6. If the addition is a cave, follow section 8 and confirm roof, floor, and mouth.
7. Reseat only affected anchors.
8. Measure in the development place. Update `TERRAIN_QA_REPORT.md`, `TERRAIN_CHANGELOG.md`, and the Prompt 2 handoff.
9. Do not dress new land until the owner accepts that terrain if the change is still in the Prompt 1 gate. After Prompt 2 has started, new terrain still has to match this profile before dressing.

New content fails this profile if it:

- creates a hard region wall or slot canyon
- puts a lake in a rectangle
- opens a cave roof or leaves a cave as a marker only
- moves the dungeon gate, Haven, or basin lake to make room
- uses overbright lava or neon ore as terrain
- flattens Ironridge or Deepwood back into a plate
- depends on dressing to make the land read

---

## 12. Implementation constraints

- Development place only. Confirm placeId `105526720975275` before Studio edits.
- Never `Terrain:Clear()`. Never blanket-clear Workspace. Never delete unknown objects.
- Prefer tiled writes. Heavy loops must yield.
- Raycast Terrain only when measuring ground.
- Several `FF_Prompt1DetailSculpt` modules exist. Use the expanded module; do not delete the older backups.
- Rojo-managed scripts are edited on disk, not through Studio MCP at the same time.
- Do not publish, change live data, or start Prompt 2 dressing from this profile alone.

---

## 13. As-built sources

| Source | Use |
|---|---|
| `tools/terrain/prompt1_detail_sculpt.luau` | land polygon, routes, water, caves, materials |
| `TERRAIN_QA_REPORT.md` | measured heights, routes, water, caves, defects |
| `TERRAIN_CHANGELOG.md` | what each terrain pass changed |
| `TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md` | live anchors and Prompt 2 map |
| `WORLD_WATER_AND_DRAINAGE_PLAN.md` | water bodies and fishing IDs |
| `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` | named districts and content that terrain must support |

If a later owner decision changes the land, update this profile in the same task. Do not leave future agents with only chat memory.
