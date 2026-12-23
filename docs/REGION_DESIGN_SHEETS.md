# REGION DESIGN SHEETS — Forgotten Frontier

**Status:** Owner approved region identity and route graph. Footprints follow the revised `WORLD_MASTERPLAN.md`. Gate 1 moved masses and markers. Region dressing stays blocked pending owner review.  
**Date:** 2026-12-22  
**Current failure:** four isolated dressed pads. Greenveil is an orchard, Ironridge is a flat rock shelf, Ruins are a white corridor, Ashenwilds is a lollipop recolour. See forensic audit.

Each region must be unmistakable at a glance. Live IDs stay and move with the approved footprints.

---

# A. Greenveil Woods

**Identity:** first wilderness. Lush woodland and fishing.  
**Tone:** safe-adjacent, curious, lightly dangerous off-path.  
**Palette:** deep green, warm brown, soft gold, river blue.  
**Must not become:** Ironridge with green materials.

**Proposed footprint:** irregular west mass, entrance ~`(-260, 80)`, outer edge ~x -860.  
**Current footprint:** art x -1565 to -754, sparse pines, rectangular water.

**Distant silhouette:** layered canopy, then Silvermere shine, then Ancient Grove crown.  
**Hero view:** trail opening onto the lake, or the grove tree framed by roots.

**Major landmark:** Ancient Grove tree.  
**Secondary:** Silvermere dock/hut; Deepwood fallen giant.

**Connections:** Haven west road; north road to Wayfarer after milestone; hidden Rootbound Passage to Ruins.

**Camera / performance:** canopy density vs mobile FPS; keep path clearance 12+.

## A1. Outerwood — `loc_greenveil_outerwood`

| Item | Plan |
|---|---|
| Layout | 220 × 200 around `(-380, 120)` |
| Terrain | shallow slopes, stream edge, readable path |
| Paths | main trail, two clearings, loop back to trailhead |
| Entry / exit | Haven west; north to Deepwood; south spur to Silvermere |
| Silhouette / hero | trailhead sign and split-log bridge |
| Landmarks | trailhead, bridge, abandoned cart, first clearing |
| Foliage / rock / water | open wood, mossy rocks, stream |
| Architecture | trail shelter, cart, fence remnant |
| Story beats | torn field note, old campfire, cache |
| Gathering / combat | Oak, Softwood, Stone, Copper, Coal; slimes, boars |
| Enemy / node principle | nodes in clearings; enemies off the first path edge |
| Lighting | bright woodland edge |
| Risks | orchard spacing; placeholder trees |

## A2. Deepwood — `loc_greenveil_deepwood`

| Item | Plan |
|---|---|
| Layout | 260 × 240 around `(-620, 280)` |
| Terrain | roots, logs, small ravines |
| Paths | narrow winding trail, lookout branch, den spur |
| Entry / exit | Outerwood south; Wayfarer north; Grove west |
| Silhouette / hero | fallen giant across a ravine |
| Landmarks | fallen giant, forester shelter, wolf den, lookout |
| Foliage | denser canopy, ferns, mushrooms |
| Architecture | timber shelter, rope rail, lookout |
| Story | recovered tools, hollow tree, shrine |
| Gathering / combat | Birch, Hardened Bark; wolves, thornlings, boars |
| Principle | tighter combat spaces, still readable |
| Lighting | filtered, slightly darker |
| Risks | pathfinding blockage; current Silvermere path already failed |

## A3. Silvermere Lake — `loc_silvermere_lake`

| Item | Plan |
|---|---|
| Layout | 240 × 200 around `(-700, -40)` |
| Terrain | sloped banks, shallow rim, small island |
| Paths | shore loop, dock, island stepping route |
| Entry / exit | Outerwood |
| Silhouette / hero | lake bowl and hut |
| Landmarks | main dock, reed bank, island, fishing hut, waterfall inlet |
| Water | real shoreline, no rectangular pit |
| Architecture | hut, pier, boat |
| Story | journal page, island cache, boat marker |
| Fishing | Dock Pool, Reed Bank, Waterfall Inlet, Island Pool |
| Enemies | none at safe dock; wildlife away from dock |
| Lighting | open sky, water reflections restrained |
| Risks | current hard sand seams and glass discs |

## A4. Ancient Grove — `loc_ancient_grove`

| Item | Plan |
|---|---|
| Layout | 180 × 180 around `(-780, 420)` |
| Terrain | root terraces, stone ring |
| Paths | one approach, inner ring, hidden root tunnel |
| Entry / exit | Deepwood; hidden passage toward Ruins |
| Silhouette / hero | giant tree |
| Landmarks | giant tree, stone ring, overgrown shrine, root tunnel |
| Foliage | older broader trees, restrained magic |
| Architecture | shrine stones, not Haven houses |
| Story | inscription, recipe note, seed |
| Gathering / combat | Elderwood; thornlings; Grove Guardian |
| Lighting | quiet gold-green |
| Risks | current three pines and limestone cube |

---

# B. Ironridge Pass

**Identity:** mountain and mining.  
**Tone:** exposed, industrious, increasingly dangerous.  
**Palette:** slate, steel grey, muted pine, mineral blue, lantern orange.  
**Must not become:** rocks scattered on a flat floor.

**Proposed footprint:** east pass, entrance ~`(280, 40)`, ridge rising to Y 28–52.  
**Current:** art x 977–1991, Y mostly ~14–16, House_Medieval camp clones.

**Distant silhouette:** ridge line and headframe.  
**Hero view:** overlook toward ruins / haven.

**Major landmark:** Upper Ridge overlook.  
**Secondary:** main shaft; broken bridge.

**Connections:** Haven east; Wayfarer pass road; repaired bridge to Ruins; Old Mine Lift shortcut.

## B1. Lower Pass — `loc_ironridge_lower_pass`

| Item | Plan |
|---|---|
| Layout | 220 × 180 around `(420, 40)` |
| Terrain | foothill rise, first switchback |
| Paths | gate road, switchback, camp spur |
| Entry / exit | Haven; mines; later Wayfarer descent |
| Hero | mountain gate |
| Landmarks | gate, ore cart, switchback, miner camp |
| Foliage / rock | sparse pine, scree, stream |
| Architecture | timber camp, not Haven houses |
| Story | field note, abandoned pack, overlook glimpse |
| Nodes / enemies | Copper, Stone, Coal, limited Iron; mountain wolves, crawlers near mine |
| Lighting | cooler daylight |
| Risks | current empty-grass approach |

## B2. Old Mines — `loc_old_mines`

| Item | Plan |
|---|---|
| Layout | 200 × 180 around `(620, 80)` plus interior |
| Terrain | cut face, short tunnels, one loop |
| Paths | shaft entry, sorting loop, return |
| Entry / exit | Lower Pass; lift to upper/deep |
| Hero | main shaft |
| Landmarks | shaft, sorting room, collapsed tunnel, lift, tool store |
| Architecture | braces, rails, carts, lanterns |
| Story | ledger, side chamber, rich vein |
| Nodes / enemies | Iron, Tin, Lumen, Coal, Stone; crawlers, golems, bandit scout |
| Lighting | warm lamps in cool rock |
| Risks | current primitive frames on flat rock; underground rooms must stay readable |

## B3. Upper Ridge — `loc_upper_ridge`

| Item | Plan |
|---|---|
| Layout | 220 × 200 around `(780, 180)` |
| Terrain | high shelf, broken edge |
| Paths | climb, overlook, bridge approach |
| Entry / exit | mines / lift; repaired bridge to Ruins |
| Hero | overlook |
| Landmarks | broken bridge, overlook, crystal seam, ruined watch post |
| Nodes / enemies | Silver, Gold, Azure, Iron; wolves, bandits, golems, Mine Warden |
| Lighting | wind-exposed, long view |
| Risks | current gold vein on a tiny rise is not a ridge |

## B4. Deep Veins — `loc_deep_veins`

| Item | Plan |
|---|---|
| Layout | 160 × 140 around `(700, 20)`, lower interior |
| Terrain | crystal chamber, seep, collapsed rail |
| Paths | lift down, chamber loop, return |
| Hero | crystal chamber |
| Landmarks | crystal chamber, old lift station, water seep, collapsed rail |
| Nodes / enemies | Silver, Gold, Azure; crawlers, golems |
| Lighting | low, mineral accents restrained |
| Risks | neon crystals; unreadable caves |

---

# C. The Forgotten Ruins

**Identity:** ancient exploration and combat.  
**Tone:** mysterious, quiet, not horror.  
**Palette:** aged ivory, moss, muted teal, weathered gold, deep shadow.  
**Must have:** one civilisation-wide architectural language.

**Proposed footprint:** ~460 × 420 around `(0, 980)`.  
**Current:** 173 × 767 corridor of white blocks.

**Distant silhouette:** broken terrace and temple mass.  
**Hero view:** causeway statue framing the temple.

**Major landmark:** Sunken Temple.  
**Secondary:** Forgotten Library; Hollow Depths lift / seal.

**Connections:** Wayfarer south; Rootbound west; Ironridge bridge east; seal gate north.

## C1. Broken Causeway — `loc_broken_causeway`

| Item | Plan |
|---|---|
| Layout | 200 × 160 around `(0, 820)` |
| Terrain | broken stone road, fallen blocks |
| Paths | main causeway, camp spur, damaged bridge |
| Entry / exit | Wayfarer; temple/library split |
| Hero | toppled statue |
| Landmarks | statue, expedition camp, damaged bridge |
| Architecture | same ivory culture, collapsed |
| Story | Kael trail, journal, sealed gate glimpse |
| Combat | Ruin Stalker, Hollow Wraith |
| Lighting | open, slightly cooler |
| Risks | current straight white corridor |

## C2. Sunken Temple — `loc_sunken_temple`

| Item | Plan |
|---|---|
| Layout | 180 × 160 around `(-120, 980)` |
| Terrain | sunken court, flooded side chamber |
| Paths | entry hall, symbol floor, treasury |
| Hero | temple facade |
| Landmarks | hall, flood chamber, symbol floor, sealed treasury |
| Puzzle | three visible markers, clue-based |
| Combat | Sentinel, Stalker, Corrupted Guardian |
| Water | architectural pool, not a square pit |
| Risks | current disconnected arches |

## C3. Forgotten Library — `loc_forgotten_library`

| Item | Plan |
|---|---|
| Layout | 180 × 160 around `(130, 1000)` |
| Terrain | raised archive terrace |
| Paths | archive, map room, sealed reading chamber |
| Hero | library shell / roof remnant |
| Story | three pages, schematic, hidden chamber |
| Combat | Wraith, Sentinel |
| Lighting | dimmer interior shafts |
| Risks | current Bld_Hall primitive |

## C4. Hollow Depths — `loc_hollow_depths`

| Item | Plan |
|---|---|
| Layout | 200 × 160 around `(0, 1160)` |
| Terrain | lift shaft, crystal cavern, underground pool |
| Paths | lift, pool walk, seal gate |
| Hero | ancient lift and northern seal |
| Landmarks | lift, crystal cavern, pool, sealed gate |
| Combat | Corrupted Guardian, Wraith, Ruin Keeper |
| Lighting | teal practical glow, restrained |
| Risks | current north corridor and gap mound |

---

# D. Ashenwilds

**Identity:** Tier IV gathering and regional endgame.  
**Tone:** dangerous, ashen, expedition-haunted.  
**Palette:** charcoal, rust red, ember orange, muted violet, pale ash.  
**Must not become:** red recolour with smoke everywhere.

**Proposed footprint:** ~460 × 420 around `(20, 1460)`.  
**Current:** 305 × 404 pad, 47 lollipop burnt trees, gap after ruins.

**Distant silhouette:** dead canopy, basin rim, dungeon gate.  
**Hero view:** shattered lake and gate.

**Major landmark:** Shattered Basin / dungeon gate.  
**Secondary:** Ember Caves mouth; Cindered Grove burnt ancient tree.

**Connections:** seal gate south; dungeon north; Ashen checkpoint.

Avoid constant particles and overbright lava.

## D1. Ashen Trail — `loc_ashen_trail`

| Item | Plan |
|---|---|
| Layout | 200 × 160 around `(20, 1360)` |
| Terrain | ash road, scorched tree line |
| Paths | gate, camp, broken wagon |
| Hero | expedition gate |
| Landmarks | gate, abandoned camp, wagon |
| Nodes | Emberwood, Heartwood pockets, limited Emberstone |
| Combat | Ashen Brute, Corrupted Beast |
| Story | journal, cache, distant boss silhouette |
| Risks | current lollipop entry |

## D2. Ember Caves — `loc_ember_caves`

| Item | Plan |
|---|---|
| Layout | 180 × 160 around `(-140, 1460)` |
| Terrain | cave mouths, collapsed tunnel |
| Hero | ember-lit cave mouth |
| Landmarks | Emberstone chamber, Starsteel seam, crystal pocket |
| Combat | Ember Wraith, Ancient Champion, Brute |
| Lighting | restrained mineral glow |
| Risks | overbright lava look |

## D3. Cindered Grove — `loc_cindered_grove`

| Item | Plan |
|---|---|
| Layout | 180 × 160 around `(160, 1480)` |
| Terrain | burnt roots, stone ring |
| Hero | burnt ancient tree |
| Landmarks | burnt tree, ember-root grove, stone ring, seed chamber |
| Nodes | Heartwood, Emberwood |
| Combat | Corrupted Beast, Ember Wraith |
| Risks | Greenveil grove recolour |

## D4. Shattered Basin — `loc_shattered_basin`

| Item | Plan |
|---|---|
| Layout | 240 × 200 around `(0, 1580)` |
| Terrain | ashen lake, broken causeway, island |
| Hero | lake + dungeon gate |
| Landmarks | lake, causeway, boss approach, dungeon gate |
| Fishing | Emberfin, Ancient Sturgeon, Starwater |
| Event | Blightwood Colossus clearing 70–90 across, readable telegraphs |
| Combat | Brute, Wraith, Champion |
| Risks | current 28×28 ring, tiny water blobs, hidden gate behind slate rise |

---

# E. Wayfarer's Rest and dungeon approach

These are not a fifth major region, but they need the same design care.

## E1. Wayfarer's Rest

| Item | Plan |
|---|---|
| Identity | wilderness crossroads outpost |
| Proposed | `(20, 620)`, 160 × 140 |
| Current | `(0, 980)`, tiny cluster on a huge pad |
| Layout | inn/court, stall, board, three road mouths |
| Connections | Greenveil west, Ironridge east, Ruins north, Haven south |
| Landmark | inn roof + fingerpost |
| NPCs | Sella Thorn, Captain Orrin, scout |
| Dressing | repairs, travel props, safe-zone lanterns |
| Failure now | not a crossroads; no west/east roads visible |

## E2. Hollow Sanctum approach

| Item | Plan |
|---|---|
| Proposed gate | `(0, 1760)` |
| Current | `(0, 2860)` graybox |
| Need | landmark gate visible from basin |
| Interior | remains the existing instance; Prompt A does not redesign dungeon rooms |
| Failure now | cubes, white arch, Play approach cameras see a slate mound |

---

# F. Region contrast checklist

| Test | Pass condition |
|---|---|
| Greenveil vs Ironridge | canopy vs ridge; no shared house language |
| Ironridge vs flat rock | visible elevation and switchbacks |
| Ruins | one carved culture across all four subareas |
| Ashenwilds | ash ecology + expedition ruins, not red Greenveil |
| Wayfarer | three-way travel choice |
| All regions | player-camera hero view, not just a top-down census |
