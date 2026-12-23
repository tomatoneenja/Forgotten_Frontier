# WORLD ART BIBLE — Forgotten Frontier

**Status:** Prompt 2 art-direction package. Owner accepted Prompt 1 empty terrain and authorized compact Frontier Haven. Haven and the regions are dressed. Visual approval of that dressing remains open.  
**Date:** 2026-12-22  
**Applies to:** Frontier Haven, Greenveil Woods, Ironridge Pass, The Forgotten Ruins, Ashenwilds, Wayfarer's Rest, Hollow Sanctum.  
**Scale source:** live avatar WalkSpeed 16, HipHeight 2.77, JumpPower 50.  
**Root pointer:** `WORLD_ART_BIBLE.md` points here. Do not keep a second competing bible.

This bible replaces the failed Prompt 2 “place kits until the checklist is full” method. A beautiful world is composition, not object count.

---

## 0. Visual thesis and mood

Forgotten Frontier is a warm, readable frontier MMO: a lantern-lit civic town on a south shelf, then four wilderness identities that stay distinct at player height.

**Mood words:** inhabited, handcrafted, adventurous, readable, weathered, restrained magic.

**Not this world:** neon ruins, identical cottages, card-tree forests, random barrel scatter, horror Ashenwilds, or a collage of unrelated free models.

Shape language:

| Region | Silhouette rule |
|---|---|
| Haven / Greenveil | Friendly readable roofs, chimneys, round-to-broad canopies, clear doorways |
| Ironridge | Rugged angular geology, mine timber, switchback cuts |
| Forgotten Ruins | Eroded monumental stone, broken colonnades, sunken courts |
| Ashenwilds | Fractured aggressive deadwood, basalt shelves, restrained ember |

---

---

## 1. Target style

- Stylised, inviting, polished fantasy. Readable at Roblox third-person camera height.
- Geometry may be simplified, but the world must not read as cubes, cylinders, or card trees.
- Not photoreal. Not primitive low-poly. Not a collage of unrelated free models.
- Silhouettes first: roof, tree, ridge, ruin arch, gate, chimney, giant tree, mine headframe.
- Decision 116 remains: Haven needs a distinctive magical/civic landmark. The current cylinder beacon is identity-only until an authored mesh exists.

**Rendering approach:** Roblox materials + curated MeshParts + Terrain. Shared palettes. Limited local lights. No per-prop scripts.

---

## 2. World palette

| Role | Colour intent |
|---|---|
| World shadow | deep slate `#2C3540` |
| Civic accent | warm gold `#C6A15B` |
| Magic / safe trim | muted teal `#3E8C8A` |
| Plaster | warm ivory `#E6D7BE` |
| Timber | umber `#6B4A32` |
| Path | worn ochre / cool cobble |
| Foliage base | deep green `#2F5A38` |

Avoid neon ore, overbright lava, and pure white ruin blocks.

### Region palettes

| Region | Ground | Foliage / rock | Accent | Light |
|---|---|---|---|---|
| Haven | warm grass, pale stone, packed earth | orchard / garden greens | gold + teal | warm lanterns |
| Greenveil | moss, leaf litter, riverbank | deep green, warm brown, river blue | gold-green shafts | filtered daylight |
| Ironridge | slate, scree, wet stone | muted pine, steel grey | copper, mineral blue, lantern orange | cool daylight, warm mine lamps |
| Ruins | aged ivory stone, moss | muted teal growth | weathered gold, blue-green rune | quiet, slightly cooler |
| Ashenwilds | charcoal, rust earth, pale ash | blackened wood, ember root | ember orange, muted violet | low sun, restrained glow |
| Wayfarer | packed dirt, timber, slate | mixed roadside greens | travel teal + warm fire | practical lanterns |

---

## 3. Materials

| Family | Use | Rule |
|---|---|---|
| Terrain grass / leafy | Haven outskirts, Greenveil | Break large flats with slope, colour, and clutter clusters |
| Terrain rock / slate | Ironridge, mine cuts | Strata and ledges, not a gray floor |
| Terrain ground / mud | paths, ruins approaches | Worn, not a beige plane |
| Terrain basalt / ash | Ashenwilds | Varied, not a single dark sheet |
| Wood planks / timber | Haven, docks, mines | Show construction: posts, braces, grain direction |
| Smooth stone / limestone | Haven civic, ruins | Ruins are older and more carved; Haven stone is maintained |
| Metal | forge, mine rails, hinges | Dark iron, not chrome |
| Cloth | banners, awnings | Region colours; no random rainbow |
| Water | lakes, streams | Terrain water with banks; no glass discs as final art |

Roughness: matte world. Specular only on wet stone, water, and metal tools.

Exact Haven authoring colours:

| Surface | Material | Colour |
|---|---|---|
| Timber walls | WoodPlanks / Wood | `#6B4A32` to `#8A6240` |
| Dark beams | Wood | `#3E2C22` |
| Plaster infill | SmoothPlastic / Limestone | `#E6D7BE` |
| Civic stone | Limestone / Slate | `#C8C0B0` |
| Slate roofs | Slate | `#3A424C` |
| Path cobble | Cobblestone / Pavement | `#8A7A62` |
| Gold trim | Metal, low reflectance | `#C6A15B` |
| Teal magic | SmoothPlastic / Neon only on tiny inlay | `#3E8C8A` |
| Iron | Metal | `#6E737A` |

Do not use default Bright green, cyan neon beacons, or chrome metal as finished art.

---

## 3.1 Proportion and interaction standards

| Element | Standard |
|---|---|
| Avatar | 5–6 studs |
| Door | 8–10 high, 5–6 wide |
| Window | 3.5–5 high, sill ~3.2 |
| Floor to floor | 12–14 |
| Interior ceiling | ≥ 10 |
| Stair rise/run | ≤ 1 / 1.2 |
| Railing | 3.2–3.6 high |
| Crate | 2–3 |
| Barrel | ~3 |
| Bench seat | ~2 |
| Lantern post | 7–9 |
| NPC interact space | 8–12 studs clear in front of the prompt |
| Town street | 14–18 wide |
| Wilderness path | 10–14 wide |
| Camera clearance | 12+ above path centre |

---

## 4. Architecture kit rules

Every finished building needs: foundation, wall thickness, roof structure, trim, door, windows, and a reason to exist.

| Element | Standard |
|---|---|
| Door height | 8–10 studs |
| Floor-to-floor | 12–14 studs |
| Interior ceiling | ≥ 10 studs |
| Stair rise / run | ≤ 1 / 1.2; landings at turns |
| Haven house footprint | 16×20 to 28×32 |
| Civic building footprint | 28×32 to 48×56 |
| Roof pitch | 30–45°, varied gables, no identical clones in a row |
| Foundation | 0.6–1.5 studs above grade, with steps where needed |
| Chimney | required on forge, hall, inn, at least two homes |

**Haven language:** warm timber, pale stone, slate roofs, lanterns, banners.  
**Wayfarer language:** practical travel timber, repairs, mixed salvage.  
**Ironridge language:** mine timber, stone retaining, iron braces.  
**Ruins language:** one ancient culture: carved ivory stone, broken colonnades, teal inlay, root damage.  
**Ashen language:** scorched expedition timber and older buried stone, not Haven houses recoloured.

Do not clone one house 14 times. Residential Edge needs 3–5 distinct homes.

Interiors: if a door looks usable, either make a convincing interior or dress it as closed/private. No fake interactable doors.

---

## 5. Foliage

| Type | Height | Placement |
|---|---|---|
| Haven garden / orchard | 8–18 | yards, square edges, not a forest |
| Greenveil sapling / pine-broadleaf mix | 16–28 | Outerwood open; Deepwood denser |
| Hero trees | 36–55 | Ancient Grove, plaza old tree if used |
| Ironridge pine / scrub | 12–24 | gullies and ridge edges, sparse on rock |
| Ashen deadwood | 14–30 | irregular, broken crowns, not lollipops |
| Undergrowth | 1–4 | clusters beside paths, never a carpet that hides nodes |

Rules:

- At least three canopy silhouettes per woodland region.
- Density varies: approach, trail, deep, clearing, landmark.
- No identical tree rows.
- Resource trees must read as choppable and sit in gathering clearings.
- Canopies must not permanently block the third-person camera on main paths. Clearance ≥ 12 studs above path centre.

---

## 6. Rocks and terrain forms

- Rocks belong to geology: ridge, river, ruin fall, mine spoil. Not sprinkled balls.
- Use 3–5 rock families per biome, with scale variation 2–18 studs, hero cliffs larger.
- No perfectly circular moss balls as the dominant rock language.
- Cliffs and ridges must create silhouette and sightline breaks.
- Walkable slopes: prefer ≤ 25° on main roads; switchbacks on Ironridge.
- Jumpable steps ≤ 6 studs. No unmarked fall pits.

---

## 7. Water and shoreline

- No rectangular pits as final water.
- Banks slope; shallow edge readable; deeper centre.
- Reeds, stones, wet sand/mud, and a dock or landing where fishing happens.
- Haven dock: town waterfront, not a canal rectangle.
- Silvermere: lake with reed bank, hut, island, inlet.
- Ironridge: stream/cascade, not a blue square.
- Ruins: pools belong to temple/depths architecture.
- Ashen basin: lake, broken causeway, island, dungeon approach.
- Fishing markers may stay as invisible/query volumes; glass discs are not final art.

---

## 8. Lighting and atmosphere

| Setting | Target |
|---|---|
| Review ClockTime | lock one authored value for screenshots; current Edit 15.20 vs Play 12.78 is a defect |
| Brightness | readable faces and telegraphs |
| Fog | atmospheric, but region silhouettes must remain visible from adjacent approaches |
| Haze | lower than current 1.40 if it erases landmarks |
| Local lights | lanterns, forge, mine lamps; cap density; mobile fallback |
| Combat | effects never hide telegraphs |

Haven: warm late-afternoon or clear day. Greenveil: filtered. Ironridge: cooler. Ruins: quieter. Ashen: lower contrast with restrained ember accents.

Prompt 2 lighting intent:

| Region | Clock / sun | Atmosphere | Local lights |
|---|---|---|---|
| Haven | Warm day, review ClockTime locked at 14.5 | Low haze, landmark visible from spawn | Lanterns and forge only |
| Greenveil | Filtered daylight | Soft green-gold, not fog soup | Sparse path lanterns |
| Ironridge | Cooler daylight | Clear ridge silhouettes | Mine lamps |
| Ruins | Quieter, slightly cool | Pale stone readable | Teal/gold practicals, rare |
| Ashenwilds | Lower sun | Dry air, basin readable | Ember accents, no lava carpet |
| Caves / Sanctum | Dark but playable | Local fill, never black combat floors | Chamber lamps |

Night and cave views must stay playable. Fog must not hide unfinished terrain.

---

## 8.1 Vegetation, rock, and prop density

- Haven: garden clusters in yards and square edges. No forest inside town.
- Greenveil Outerwood: open sightlines, gathering clearings, 3+ canopy silhouettes.
- Deepwood: denser canopy, still navigable, no camera traps on the main road.
- Ironridge: sparse pine/scrub; rocks follow geology.
- Ruins: rubble in controlled falls; courts stay readable.
- Ashenwilds: sparse hardy deadwood; empty shelves stay empty unless a story beat needs them.
- Density gradient: dense edges, open combat/gathering/route cores.

---

## 8.2 Asset style compatibility

Accept an asset only if it shares: stylised readable silhouette, matte materials, Haven/region palette, avatar scale, no scripts, and no photoreal mismatch.

Reject: joke models, card trees as the only foliage, white-cube ruins, neon ore, yellow cube lanterns, default Toolbox houses, and any pack that cannot sit beside the custom Haven kit.

Custom modular kits are the default. Free Creator Store pieces may support secondary props after inspection. Paid packs stay unpurchased.

---

## 9. Prop density and dressing

Every prop must serve function, story, navigation, scale, or identity.

Cluster sizes:

- Large: building, tree mass, rock shelf, cart, boat
- Medium: stall, bench group, crate stack, stump, ore cart
- Small: tools, baskets, lanterns, flowers, debris

Rules:

- Cluster by use: forge clutter at the forge, fish baskets at the dock, mine tools at the shaft.
- Leave walking lanes 10–14 studs in town, 8–12 on wilderness paths.
- No grid placement. No random scatter. No empty-space filler.
- Decorative clutter `CanCollide=false` unless it is architecture.
- Reset model pivots to mesh bounds. Current stale pivots near `(-489, 1.5, -409)` are a production defect.

---

## 10. Weathering and age

| Place | Age language |
|---|---|
| Haven | maintained, lived-in, slight wear on thresholds |
| Wayfarer | patched, travel-stained, recent repairs |
| Greenveil | moss, damp wood, leaf litter |
| Ironridge | dust, wet stone, splintered braces |
| Ruins | cracked stone, fallen masonry, root pry, faded gold |
| Ashenwilds | ash film, scorched timber, buried older stone |

Do not apply one dirt decal to every region.

---

## 11. Signage and navigation

- Gate marks, fingerposts, banners, and building silhouettes do the wayfinding.
- `[PH]` floating text is not final navigation.
- Major forks need a readable sign: Greenveil, Ironridge, Wayfarer, Ruins, Ashenwilds, Sanctum.
- Locked routes show a physical reason: roots, broken bridge, seal gate.
- Region colours may appear on banners, not as giant neon arrows.

---

## 12. Scale standard

| Item | Studs |
|---|---|
| Avatar height | ≈ 5–6 |
| Door | 8–10 high, 5–6 wide |
| Town street | 14–18 wide |
| Wilderness path | 10–14 wide |
| Bridge | 10–14 wide |
| Haven dock | 8–12 wide, 24–40 long, posts and rails |
| Combat clearing | 36–56 across for ordinary fights; event arena 70–90 |
| Camera clearance | 12+ above path; no low beams on main streets |
| Tree, common | 16–28 tall |
| Building, house | 18–28 tall including roof |
| Civic / hall | 28–42 tall |
| Haven landmark | 36–48 tall |

---

## 13. Asset-family strategy

Prefer **few compatible families** over many marketplace finds.

| Element | Strategy |
|---|---|
| Haven architecture | Custom modular kit, or one inspected compatible paid/free kit after owner approval |
| Town props | One matching prop family |
| Greenveil foliage | Custom or one woodland family with 3+ silhouettes |
| Rocks / cliffs | Terrain + one rock family per biome |
| Ironridge mines | Custom timber/rail kit; optional inspected mine props |
| Ruins | Custom ancient kit; do not reuse Haven houses or white cubes |
| Ashenwilds | Custom deadwood/expedition kit |
| Docks / boats | Custom or one inspected waterfront kit |
| Lanterns / forge FX | Shared Haven/Wayfarer family; restrained particles |
| Signs / banners | Shared navigation family |
| Distant collision / blockers | Invisible primitives allowed |
| Background hills | Terrain and simple distant masses allowed if unread as cubes at player height |

**Custom-build:** hero landmarks, region architecture languages, shorelines, dungeon gate, Ancient Grove tree, Haven square focus.  
**Source after inspection:** secondary props, some foliage, mine dressing, market goods.  
**Remain simple:** invisible collision, kill planes, query volumes, distant non-playable blockers.

Current Inno pack: temporary only. Current FF_Art Part kits: blockout only.

---

## 14. Acceptance criteria

An asset or scene fails if it is:

- primitive cubes/cylinders/balls as final art
- identical prefab spam
- badly scaled against the avatar
- poorly pivoted
- scripted without inspection
- over-glowing
- mismatched in palette or silhouette
- floating, intersecting, or camera-blocking on main routes
- a rectangular water pit or hard terrain seam
- unreadable at player height

A district or region passes only with player-camera screenshots, not because instances exist.

---

## 15. Performance budgets

Provisional, from `PERFORMANCE_BUDGET.md`, until device tests exist:

- Hub and first region: ≥ 30 FPS mid mobile
- Prefer shared materials and cloned meshes over unique textures
- Cap local lights; current Edit census previously recorded 230 lights / 55 enabled — do not increase without a budget pass
- StreamingEnabled stays on
- No unknown Toolbox scripts
- Triangle-heavy packs (200k+) must be culled to used pieces
- Effects need quality tiers

Exact FPS/memory numbers remain unvalidated on device.
