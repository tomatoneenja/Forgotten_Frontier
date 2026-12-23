# Prompt C — Five Region Jobs and Three Worldwide Passes

Run the five region jobs first, one at a time. After all five are reviewed, run the three worldwide passes in order.

1. Greenveil Woods
2. Ironridge Pass
3. The Forgotten Ruins
4. Ashenwilds
5. Wayfarer's Rest, including the Hollow Sanctum approach and the regional event arena
6. Worldwide foliage, vegetation and rocks
7. Worldwide connecting paths
8. Worldwide lighting, colour grading and ambience

These jobs are environment art. They prepare the world so Prompt 3 of `docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md` can place the MVP content. They do not add gameplay content.

Frontier Haven is finished for now. Do not rebuild it. The town handoff is `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`.

---

## Shared instructions for every job

Paste this block at the top of whichever prompt you run.

```text
You are an environment art director for Forgotten Frontier, a Roblox stylised fantasy adventure MMORPG.

Your job is to make this part of the world feel like a large studio MMORPG environment: sprawling, beautiful, layered and detailed. Use the readability and charm of classic RuneScape and the polished density of Hypixel SkyBlock as the quality standard. Do not copy their maps, buildings, UI or assets. Forgotten Frontier must keep its own identity.

This is an environment job only. Do not add gameplay content. Prompt 3 of docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md will implement and place the MVP content later. You must leave the world ready for that content.

### 1. Read every source of truth

Before any concept or build, read:
- AGENTS.md
- AGENT_START_HERE.md
- PROJECT_STATUS.md
- AGENT_HANDOFF.md
- docs/ART_ENVIRONMENT_UI_WORKFLOW.md
- docs/GAME_DESIGN_WORKFLOW.md
- docs/agent-handoffs/2026-12-23-haven-town-wrapup.md
- docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md
- docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md, especially Prompt 2 and Prompt 3
- docs/production/Forgotten_Frontier_Phase_2_Environment_Rebuild_Prompt_Pack_v4.md, Prompt C
- docs/phase2-rebuild/FORGOTTEN_FRONTIER_ENVIRONMENT_ART_BIBLE.md
- docs/phase2-rebuild/REGIONAL_ENVIRONMENT_DESIGN_SHEETS.md
- docs/phase2-rebuild/FRONTIER_HAVEN_ENVIRONMENT_DESIGN.md
- docs/phase2-rebuild/CURATED_ENVIRONMENT_ASSET_SHORTLIST.csv
- docs/phase2-rebuild/PHASE2_REPLACEMENT_MANIFEST.csv
- docs/phase2-rebuild/PHASE2_VISUAL_ACCEPTANCE_CHECKLIST.md
- Game Design Bible, Decision Register and Technical Architecture
- WORLD_MASTERPLAN.md, WORLD_LOCATION_MANIFEST.csv and the terrain handoff documents
- MVP_TRACEABILITY.csv and CONTENT_GAP_MATRIX.csv if present
- KNOWN_ISSUES.md, POLISH_UPDATE.md and CONTENT_ASSET_REGISTER.md

Precedence:
1. The latest explicit owner instruction.
2. Locked decisions.
3. Game Design Bible, Technical Architecture and player-data schema.
4. MVP Content Bible and the master production prompt set.
5. Existing implementation.

If two sources disagree about a landmark, route, resource, enemy, NPC or quest location, record the conflict and ask the owner. Do not invent a third version.

### 2. Confirm the place

Confirm Studio is Forgotten Frontier — Development, place 105526720975275, universe 10792352391.
Inspect Workspace.World.Art.Haven. Haven is the quality benchmark. Do not rebuild Haven.
Do not publish, spend Robux, buy assets, or touch production player data.

### 3. Research before design

Do a substantial research pass and write it down before proposing the concept.

Research classic RuneScape environments:
- How a region is recognised from a distance by one landmark and one colour family.
- How paths stay readable through dense scenery.
- How gathering areas, combat spaces and safe stops are framed by scenery.
- How a forest, a mine, a ruin and a wasteland each have their own silhouette.
- How detail is concentrated where the player stands, while distant scenery stays simpler.

Research Hypixel SkyBlock environments:
- How islands feel dense, hand-authored and explorable.
- How a hub or district has a clear centre, edges and a reason to walk off the main path.
- How props are grouped into scenes rather than scattered.
- How vertical layers, overlooks and framed views make a small space feel larger.

Research large MMORPG environments:
- Foreground framing, midground activity and background silhouettes.
- Sightlines that reveal a landmark before the player arrives.
- Density gradients: dense edges, open clearings, and quiet stretches.
- Transitions between districts so the world feels continuous.

Then inspect Forgotten Frontier itself:
- Live terrain shape, heights and existing routes.
- Existing art kits and which pieces already match Haven.
- Existing gameplay markers that must stay.

Write a research note in the handoff that says:
- What to borrow as a principle.
- What not to copy.
- How this area should look from far away, from the main approach and at player height.
- Which existing Forgotten Frontier assets already fit.
- What would make this area feel sprawling rather than empty.

Do not start building from memory.

### 4. Content readiness, without adding content

Read the MVP Content Bible for every landmark, resource, enemy, NPC, quest, secret, fishing spot, elite and event in this area.
Also check the live registries so you know which markers already exist.

Prepare physical space for that content:
- Reserve clear gathering clearings where resources will later be placed.
- Reserve encounter floors and elite arenas with readable combat space.
- Reserve NPC standing space and interaction space.
- Reserve fishing banks, docks and shore access.
- Reserve quest and discovery nooks.
- Keep routes, shortcuts and return paths open.
- Keep boss and event arenas clear in the middle.
- Leave enough room around each reserved space for a player camera.

Do not:
- Add NPCs, enemies, resource nodes, quests, items, recipes or rewards.
- Create new gameplay markers or new content IDs.
- Move existing live gameplay markers.
- Implement Prompt 3 content placement.
- Invent new content that is not in the bible.

Record a content-readiness table in the handoff:
| Bible ID or name | Kind | Reserved space | Clear and reachable? | Notes |

### 5. Concept gate

Produce a concept image or a local mockup of this job.
Show it to the owner and wait for confirmation before changing live terrain or live art.
An instruction to finish the task does not waive this gate.
If image generation fails, make a local mockup and still show it.

### 6. Build method

1. Audit the live area.
2. Plan the layout around terrain, routes and reserved content spaces.
3. Show the concept and wait.
4. Prototype one representative structure or kit piece in isolation.
5. Review the prototype at player height.
6. Back up live art. If terrain will change, back up terrain separately with Terrain:CopyRegion.
7. Build in small districts and inspect each district.
8. Review from above, from the main approach and at player height.
9. Save the development place and update the handoff docs.

### 7. Quality bar

The result should look intentionally art-directed.
- A landmark is visible from the approach.
- Foreground, midground and background are distinct.
- Architecture has foundation, wall and roof.
- Props are grounded and have a purpose.
- Density is layered, not a uniform scatter.
- Open space is intentional.
- The region feels sprawling and explorable.
- The area should be good enough to sit beside Frontier Haven.

Reject:
- box buildings
- repeated identical assets
- random clutter
- floating or intersecting objects
- blocked routes
- overlapping interaction spaces
- glow or fog used to hide weak geometry

### 8. Handoff

Update PROJECT_STATUS.md, AGENT_HANDOFF.md, TEST_EVIDENCE.md, POLISH_UPDATE.md and CONTENT_ASSET_REGISTER.md.
Update docs/ART_ENVIRONMENT_UI_WORKFLOW.md with lessons learned.
Report the research note and the content-readiness table.
```

---

## Prompt C1 — Greenveil Woods

```text
Complete Greenveil Woods only.

Use the shared instructions at the top of this prompt pack.

Identity:
Greenveil is a lush broadleaf woodland. Mossy rocks, ferns, winding streams, wooden bridges, filtered sunlight and an ancient heart. Palette: deep green, warm brown, soft gold and river blue.
It should feel like the first great wilderness of a large MMORPG: inviting at the edge, older and quieter deeper in, calm at the lake, and hushed at the grove.

Scope:
- loc_greenveil_outerwood — The Outerwood
- loc_greenveil_deepwood — The Deepwood
- loc_silvermere_lake — Silvermere Lake
- loc_ancient_grove — The Ancient Grove

Do not work on Ironridge, the Ruins, Ashenwilds or Wayfarer's Rest.

### Research required for Greenveil

Before the concept, research and record:
1. Classic RuneScape woodland composition: how trees frame a path without hiding it, how a forest has an edge, a heart and a lake, and how one landmark is visible from far away.
2. Hypixel SkyBlock forest islands: how layered canopy, clearings and small scenes make a forest feel inhabited and explorable.
3. Large MMORPG forests: foreground trunks, midground clearings, background canopy, and a landmark that can be seen before arrival.
4. The live Greenveil terrain, streams, lake and existing markers.

Write the research note. State what you will use and what you will not copy.

### Environment to build

Outerwood — loc_greenveil_outerwood
- A welcoming woodland edge after Frontier Haven.
- Trailhead, split-log bridge, abandoned supply cart and a first resource clearing.
- Broad readable path, shallow slopes and small side clearings.
- Reserve space for Oak Tree, Softwood Sapling, Stone Deposit, Copper Vein and Coal Seam.
- Reserve encounter space for Forest Slime and Wild Boar, and an off-path Thornling space.
- Reserve secret nooks for a torn field note, an old campfire and a small cache.

Deepwood — loc_greenveil_deepwood
- Older, denser and quieter than Outerwood.
- Fallen giant tree, forester shelter, wolf-den space and lookout.
- Winding trails, roots, logs and small ravines.
- Reserve space for Birch Tree and Hardened Bark Tree.
- Reserve encounter space for Thornling, Forest Wolf and Wild Boar.
- Reserve a hollow tree, a woodland shrine and a hidden cache.

Silvermere Lake — loc_silvermere_lake
- Dock, reed bank, island, fishing hut and waterfall inlet.
- A complete shoreline with bank, reeds and water view.
- Reserve fishing banks: Dock Pool, Reed Bank, Waterfall Inlet and Island Pool.
- Keep the dock safe and open.

Ancient Grove — loc_ancient_grove
- Giant ancient tree, stone ring, overgrown shrine and root tunnel.
- Reserve Elderwood gathering space and the Grove Guardian arena.
- Reserve secret nooks.

### Content readiness
Do not place NPCs, enemies, nodes or quests.
Record each reserved space.

### Later jobs
Leave worldwide forest cover, worldwide connecting paths and worldwide lighting for later jobs. Local scenery around each landmark is allowed so the site reads as a place.

### Concept gate
Show a top-down plan and an approach view before live changes.

### Done when
Greenveil feels like a sprawling, layered MMORPG woodland and is ready for Prompt 3 content.
```

## Prompt C2 — Ironridge Pass

```text
Complete Ironridge Pass only.

Use the shared instructions at the top of this prompt pack.

Identity:
Ironridge is a rugged mountain mining region. Grey stone, exposed mineral veins, timber mine structures, rope bridges, rails and carts. Palette: slate, steel grey, muted pine, mineral blue and lantern orange.

Scope:
- loc_ironridge_lower_pass — Lower Pass
- loc_old_mines — The Old Mines
- loc_upper_ridge — Upper Ridge
- loc_deep_veins — The Deep Veins

### Research required for Ironridge
Study how MMORPG mining regions show a working industry: gates, switchbacks, shafts, yards and deep chambers.
Look at how RuneScape mines and SkyBlock mining islands make ore faces, carts and supports readable.
Write the lessons down.

### Environment to build
Lower Pass — loc_ironridge_lower_pass
- Mountain gate, miner camp and switchback.
- Reserve copper, stone, coal and limited iron faces.
- Reserve Mountain Wolf and Cave Crawler encounter space.

Old Mines — loc_old_mines
- Main shaft, sorting room, collapsed tunnel, lift and tool store.
- Connected tunnels, one loop and a clear return route.
- Reserve iron, tin, lumen shard, coal and stone faces.
- Reserve Cave Crawler, Rock Golem and Bandit Scout space.

Upper Ridge — loc_upper_ridge
- Broken bridge, overlook, crystal seam and ruined watch post.
- Reserve silver, gold, azure crystal and iron faces.
- Reserve Mine Warden elite space.

Deep Veins — loc_deep_veins
- Crystal chamber, old lift station, water seep and collapsed rail.
- Reserve silver, gold and azure crystal faces.

Make the region feel like a large worked mountain. Rails sit beside the walking line. Switchbacks stay navigable. Use several rock silhouettes. Do not scatter identical boulders.

### Content readiness
Reserve mining faces for Copper, Stone, Coal, Iron, Tin, Lumen Shard, Silver, Gold and Azure Crystal.
Reserve encounter space for Mountain Wolf, Bandit Scout, Cave Crawler, Rock Golem and Mine Warden.
Do not place those enemies or nodes.

Leave worldwide foliage, worldwide paths and worldwide lighting for later jobs.

Done when:
Ironridge feels like a large, worked mountain region and is ready for Prompt 3 content.
```

## Prompt C3 — The Forgotten Ruins

```text
Complete the Forgotten Ruins only.

Use the shared instructions at the top of this prompt pack.

Identity:
One ancient civilisation. Pale ancient stone, roots and moss, cracked statues, carved reliefs and quiet chambers.

Scope:
- loc_broken_causeway — Broken Causeway
- loc_sunken_temple — Sunken Temple
- loc_forgotten_library — Forgotten Library
- loc_hollow_depths — Hollow Depths

### Research required for the Ruins
Study how MMORPG ruins read as one lost civilisation rather than scattered columns.
Look at processional approaches, sunken courts, archives and underground descents.
Write the lessons down.

### Environment to build
Broken Causeway — loc_broken_causeway
- Broken stone road, toppled statue, expedition camp and damaged bridge.

Sunken Temple — loc_sunken_temple
- Entry hall, flooded side chamber, symbol floor and sealed treasury.

Forgotten Library — loc_forgotten_library
- Archive, shelves, map room and sealed reading chamber.

Hollow Depths — loc_hollow_depths
- Ancient lift, crystal cavern, underground pool and sealed northern gate.

Use one architectural language: stepped bases, softened columns, lintel arches and carved bands. Collapse is deliberate.

### Content readiness
Reserve encounter space for Ruin Stalker, Hollow Wraith, Ancient Sentinel, Corrupted Guardian and Ruin Keeper.
Reserve the temple puzzle floor and the library reading spaces.
Reserve space for Kael Ashford.
Do not place enemies, NPCs or quests.

Leave worldwide foliage, worldwide paths and worldwide lighting for later jobs.

Done when:
The ruins feel monumental and explorable, and are ready for Prompt 3 content.
```

## Prompt C4 — Ashenwilds

```text
Complete Ashenwilds only.

Use the shared instructions at the top of this prompt pack.

Identity:
Ashenwilds is a scorched endgame region. Charcoal, rust red, ember orange and pale ash. Ember is restrained.

Scope:
- loc_ashen_trail — Ashen Trail
- loc_ember_caves — Ember Caves
- loc_cindered_grove — Cindered Grove
- loc_shattered_basin — Shattered Basin

### Research required for Ashenwilds
Study how MMORPG endgame regions feel dangerous without becoming a red filter.
Look at scorched forests, expedition remains and open boss basins.
Write the lessons down.

### Environment to build
Ashen Trail — loc_ashen_trail
- Expedition gate, abandoned camp, scorched tree line and broken wagon.

Ember Caves — loc_ember_caves
- Emberstone chamber, starsteel seam and collapsed tunnel.

Cindered Grove — loc_cindered_grove
- Burnt ancient tree, ember-root grove and stone ring.

Shattered Basin — loc_shattered_basin
- Ashen lake, broken causeway, boss approach and dungeon gate.

Keep ember rare. Do not cover the region in constant particles.

### Content readiness
Reserve gathering space for Emberwood, Heartwood, Emberstone, Starsteel and Ancient Crystal.
Reserve encounter space for Ashen Brute, Ember Wraith, Corrupted Beast and Ancient Champion.
Keep the Blightwood Colossus arena clear.
Reserve basin fishing access.
Do not place those enemies, nodes or the event boss.

Leave worldwide foliage, worldwide paths and worldwide lighting for later jobs.

Done when:
Ashenwilds feels vast and dangerous, and is ready for Prompt 3 content.
```

## Prompt C5 — Wayfarer's Rest and the Sanctum approach

```text
Complete Wayfarer's Rest, the Hollow Sanctum approach and the regional event arena.

Use the shared instructions at the top of this prompt pack.

Wayfarer's Rest is a compact wilderness crossroads. Build a shelter, supply area, notice board, rest space and keeper station. It stays smaller than Frontier Haven. The four exits must be readable.

The Sanctum approach is the dungeon threshold. Use the ruins language. Keep the entrance and staging area open.

The regional event arena stays clear in the middle. Dress its perimeter so the Blightwood Colossus fight will have a readable floor.

### Research required
Study how MMORPG outposts and SkyBlock rest stops read as a crossroads.
Write the lessons down.

### Content readiness
Reserve space for Captain Orrin Vale, Sella Thorn, the outpost merchant and the dungeon entrance.
Do not place those NPCs or the dungeon content.

Done when:
The outpost and dungeon approach are ready for Prompt 3 content.
```

## Worldwide pass 1 — Foliage, vegetation and rocks

```text
Dress the wilderness with foliage, vegetation and rocks.

Use the shared instructions at the top of this prompt pack.

### Research required
Study how RuneScape and SkyBlock cover large wilderness with forest while keeping paths and landmarks readable.
Study density gradients, tree families and rock families.
Write the research note before the concept.

### Goal
A thick, lush forest should cover most of the map. The wilderness should feel like a living world rather than empty grass between landmarks.

### Regional identity
- Greenveil is the lush woodland.
- Ironridge uses wind-bent pines and slate rocks.
- The Ruins keep moss and hardy grass without burying the architecture.
- Ashenwilds stays scorched, with deadwood rather than a lush green forest.
- Wayfarer's Rest keeps edge pines and shrubs.
- Do not dress Crownspire.
- Do not rebuild Haven.

### Placement
- Use several species and silhouettes.
- Cluster trees in groups of 3–7 with one dominant tree.
- Vary scale.
- Keep trunks off path centres.
- Reserve gathering clearings and encounter floors.
- Bury rocks into the ground.

Do not add gameplay content.

Done when:
The wilderness reads as a lush, detailed MMORPG forest and is ready for Prompt 3 content.
```

## Worldwide pass 2 — Connecting paths

```text
Decorate the connecting paths between regions.

Use the shared instructions at the top of this prompt pack.

Routes:
- route_haven_greenveil
- route_haven_ironridge
- route_greenveil_wayfarer
- route_ironridge_wayfarer
- route_wayfarer_ruins
- route_greenveil_ruins
- route_ironridge_ruins
- route_ruins_ashenwilds
- route_ashenwilds_dungeon

### Research required
Study how RuneScape and SkyBlock make wilderness roads readable: a clear walking core, edged verges and landmarks along the way.
Write the research note.

### Rules
Paths must be physical and decorated, not bare dirt.
Keep the existing route bones.
In Frontier Haven, paths stay straight with beveled corners. Do not rebuild Haven.
Outside Haven, follow each region's path language. Greenveil trails may wind.
Vary the surface: cobble, packed earth with stones, gravel, kerbs and regional paving.
A road must reach the gate, landing or site it serves.

Do not add gameplay content.

Done when:
Every connecting road is a readable, decorated route.
```

## Worldwide pass 3 — Lighting, colour grading and ambience

```text
Set worldwide lighting, colour grading and ambience.

Use the shared instructions at the top of this prompt pack.

### Research required
Study how RuneScape and SkyBlock use light to separate regions without hiding detail.
Write the research note.

### Rules
One global Lighting service.
Regional mood from local lights and art.
Haven stays warm.
Greenveil is cooler under the canopy.
Ironridge is cooler mountain light with amber work lights.
The Ruins stay soft and solemn.
Ashenwilds stays muted, with rare ember light.
Do not hide weak geometry with fog or bloom.
Dark areas must remain playable.

Do not add gameplay content.

Done when:
The world has one coherent light and each region has its own mood.
```
