# TERRAIN CHANGELOG — Prompt 1

## Crownspire — 2026-12-23

- Sculpted a snowcapped Crownspire range in the empty central corridor between Greenveil and Ironridge.
- Redesigned as a chain of distinct peaks along a curved spine, with cols and open valleys. The earlier broad snow mound and its summit trail were removed.
- Summit measured about Y 502 near `(28, 764)`, above Ironridge's earlier high of about Y 297.
- Footprint stays off Outerwood, Deepwood, Haven, Ironridge Lower Pass and Wayfarer. Greenveil and Ironridge roads are protected.
- Terrain only. No summit path, foliage or dressing. Players choose their own way up.
- Rollback: `ServerStorage.FF_Crownspire_PreSculpt`. Sculptor: `tools/terrain/crownspire_sculpt.luau`.

**Date:** 2026-12-22  
**Place:** Development `105526720975275`

## Geological rewrite

- Replaced shredded Deepwood noise with larger woodland hills, hollows, and a higher Silvermere rim.
- Raised Ironridge into a taller range, deepened the pass and mining valley, and kept the main road above the river.
- Added an interior spine ridge so the travel corridor is no longer a flat green table.
- Deepened the Ruins causeway ravine, then raised dry drainage so it no longer drops below the fall line.
- Strengthened Ashen ridges, gullies, and basin rims.
- Wound long route polylines and recarved caves. Moved the Old Mines return passage off the road so it no longer pits the route.
- Reseated surface anchors, kept cave anchors underground, and put fishing spots on water.
- Updated NPC catalog Y values from ground probes.

## Silvermere waterfall repair

- The earlier inlet was a low canal beside the cliff, so the tall Silvermere wall stayed dry.
- Cut a shelf stream and cliff chute and filled it with terrain water from the lip into the lake.
- Moved that fall left into the cave notch and restored the earlier chute to dry cliff.
- Reseated `WaterfallInlet_PH` / `fish_waterfall_01` to the plunge at `(-986, 62)`.
- Widened the cave pour and cliff curtain, raised a splash crest at the landing, and added placeholder spray and mist.

## Abrupt wall smoothing

- Blended the old region gates so Greenveil, Ironridge, Ruins, and Ashen no longer start as hard walls.
- Widened road shoulders so mountain roads cut valleys instead of slot canyons.
- Eased lake rims, the Silvermere cliff, the Ruins ravine, Ashen gullies, and cave bowls.
- Capped shore height by distance from the coast so coastal ranges climb as slopes. Coastal summits close to the shore are lower than the earlier extreme pass.
- Kept the Silvermere waterfall drop, lake water, route cores, and cave volumes.
- Rewrote terrain without `Terrain:Clear()`, recarved caves, reseated surface anchors, and updated NPC catalog Y values.

## Ruins and Ashenwilds expansion

- Pulled the Ruins and Ashenwilds coasts out into the ocean and extended the Ashen headland north.
- Kept existing landmark coordinates, including Oldwatch, the Ashen basin, the dungeon gate, and the checkpoints.
- Rewrote the northern terrain without `Terrain:Clear()`, recarved the caves that the rewrite filled, and restored a Rootbound roof that the cave carve had opened.
- Moved the north bounds to `z 4540` and added recovery and side-wall coverage past the new tip.
- Reseated the surface markers that the new ground buried or left behind.

## Ruins grass ring, landforms, and Ashen caves

- Extended Ruins limestone, slate, and rock onto the former grass ring around the pale upland.
- Raised outer Ruins plateaus, cut wider west and east ravines, and sank courts off the south road.
- Broke the new Ashen shoulders into shelves, fissures, dry basins, and cave hills, with more basalt and slate so the ash ground no longer reads as pale snow.
- Recarved Ember Caves and added west, east, north, cinder, basin, northwest, and southeast volcanic cave networks with roofed chambers and walk-in mouths.
- Smoothed the Ember cave descent into a stepped basalt ramp. Kept the Ashen basin, Depths pool, Library pool, and landmark coordinates.
- Rewrote northern terrain without `Terrain:Clear()`, then reseated surface markers and put cave resource markers back underground.

## Ashen cave enlargement

- Enlarged the eight Ashen volcanic cave chambers and widened their mouths, then recarved those caves without rewriting the heightfield.
- Opened the east fissure mouth farther onto its approach shelf. Closed southeast chamber roof holes after a later mouth recut, and kept the southeast walk-in mouth.
- Left the Ashen basin, dungeon gate, Ashen trail, and cave resource markers in place.

## Not changed

- Mechanics, schemas, remotes, and live IDs.
- No dressing, buildings, foliage, or props.
- No publish. No production data.
