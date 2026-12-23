# WORLD ELEVATION AND TERRAIN SPEC

**Date:** 2026-12-22  
**Stage:** Prompt 1 extreme-amplitude as-built. Terrain acceptance is still open.  
**Walkable rule:** main roads prefer ≤ 25°; Ironridge uses switchbacks; jumpable steps ≤ 6 studs.

---

## 1. Elevation bands

| Band | Y range | Use |
|---|---|---|
| Water surface | 8.0–8.6 | Haven cove, Silvermere, Ironridge river, library pool, Ashen basin |
| Lake / cave floor | 4–10 | Silvermere deeps, Deep Veins, Hollow Depths, Ember Caves |
| Haven / travel shelf | 16–24 | Haven, Outerwood, Wayfarer, main roads |
| Woodland hills | 40–200 | Greenveil ridges and Deepwood; live Deepwood ridge about 194 |
| Ruins upland | 12–80 | causeway floor, library terrace, eroded sides; live Ruins about 52 |
| Ashen ridges | 13–90 | trail, grove rim, basin rim; live trail about 38 |
| Ironridge high | 90–180 | Upper Ridge overlook and shelves; live Upper Ridge about 127 |
| Ironridge peaks / walls | 200–480 | distant mass, not required walk routes; live peak about 468 |
| Lowest planned | ~4 | cave / lake floors |
| Highest as-built | ~468 | Ironridge east mass |

Water is planned at Y 8 rather than the old 6.2 so banks and fishing shelves can slope without dropping below `FALL_Y = -18`. Final water Y will be confirmed after sculpt.

---

## 2. Large forms

- **Haven:** sheltered settlement valley/shelf, south cove, low shoulders that frame the town without flattening the whole hub.
- **Greenveil:** rolling Outerwood, Deepwood hollows and ridges, Silvermere basin, Grove bowl, Rootbound cleft toward Ruins.
- **Ironridge:** rising pass valley, Old Mines cut with pads, Upper Ridge switchbacks, Deep Veins enclosed bowl.
- **Wayfarer:** natural saddle with west, east, and north mouths.
- **Ruins:** 800 × 850 eroded upland, causeway ravine, temple basin, library terrace, depths cleft.
- **Ashenwilds:** dry ridges, Ember Cave mass, Cindered Grove landform, Shattered Basin, north gate rise.

Macro sculpt, after geography approval, builds silhouette, ridges, valleys, watersheds, and basins first. Region detail waits for macro approval.

---

## 3. Subarea terrain identities

- Outerwood: gentle rolls, shallow stream cuts, broad clearings, gradual Haven transition
- Deepwood: deeper hollows, higher ridges, narrower valleys, elevated sightlines
- Silvermere: irregular lake, coves, shallow fishing shelves, deeper floor, feeder/outflow
- Ancient Grove: sheltered irregular bowl with a focal landform and clear approach
- Lower Pass: rising foothill valley and mountain-gate approach
- Old Mines: excavated basin/cut with shelves and future structure pads
- Upper Ridge: ridgeline, switchbacks, saddles, overlooks, broad shelves
- Deep Veins: enclosed bowl/ravine and cave transition with a return route
- Broken Causeway: eroded approach across a ravine; terrain abutments for a future bridge
- Sunken Temple: irregular basin with multiple height bands
- Forgotten Library: distinct elevated terrace with a stable future footprint
- Hollow Depths: connected subterranean cleft/chambers, walkable floors, return route
- Ashen Trail: dry ridges, gullies, deliberate sightlines
- Ember Caves: connected heat-fractured chambers with varied profiles
- Cindered Grove: scorched basin/plateau with a strong natural landform
- Shattered Basin: fractured valley/basin, readable event footprint, multiple approaches
- Wayfarer: compact outpost pad on a saddle
- Hollow Sanctum: 500 × 700 instance chambers, miniboss space, boss arena

---

## 4. Material palette

| Region | Materials | Rule |
|---|---|---|
| Haven | Grass, LeafyGrass, Ground, Sand at cove | settlement shelf, not a painted rectangle |
| Greenveil | Grass, LeafyGrass, Ground, Mud near water, Rock on ridges | follow slope and moisture |
| Ironridge | Rock, Slate, Ground, Grass on lower pass | strata and exposed stone |
| Ruins | Limestone, Ground, Rock, Mud in depths | weathered upland |
| Ashenwilds | Basalt, Ground, Slate, restrained Sand | charcoal / ash, no neon lava carpet |
| Water edges | Sand, Mud, Ground | irregular banks |

Transitions follow landform and drainage. No straight biome borders. No pixel-noise patches.

---

## 5. Implementation notes for later phases

- Do not reuse Gate 1 `FF_TerrainAuthor.luau` geography or `restore_live_occupancy.luau`.
- Author landmass silhouette, ridges, basins, and routes first.
- Write terrain in sections. Do not call `Terrain:Clear()` on the whole map.
- Subtract caves after the heightfield exists.
- Reseat markers after sculpt, including enemy spawn Y.
- NPC catalog Y must match planned/as-built ground because quest visits use catalog coordinates.
- Terrain-only: no trees, buildings, props, or dressing.

## 6. Phase C as-built

Macro sculpt wrote the approved landmass without `Terrain:Clear()`. Sampled heights: Haven Grass 21.36, Silvermere Water 8.18, Lower Pass Slate 35.12, Upper Ridge Rock 69.36, east peak Rock 105.85, Wayfarer Grass 24.85, Ruins Limestone 23.78, Ashen basin Water 8.18, gate Ground 21.40. Library terrace pool water is Y 16.39 so it can sit on the elevated shelf. Region relief, caves, and route cuts wait for macro approval.
