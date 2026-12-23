# FORGOTTEN FRONTIER — PHASE 2 ENVIRONMENT REBUILD PROMPT PACK v4

**Purpose:** Replace the failed Phase 2 environment-art result while preserving the approved Phase 1 terrain and all functioning game systems.

**Project root:** `D:\Forgotten_Frontier`  
**Production reference:** `Forgotten_Frontier_MVP_Content_Bible_v0.1.md`, the approved world/geography plan, `WORLD_ART_BIBLE.md` if present, and `AGENTS.md`.

## Read this first — important scope decision

The owner reports that Phase 1 terrain is acceptable, but Phase 2 environment creation is not. The supplied screenshots show the symptoms clearly:

- The hub reads as a handful of small, box-shaped houses scattered across an empty flat field, rather than a designed settlement with a street plan, districts, a skyline and a coherent architectural language.
- Buildings appear repetitive and visually underdeveloped. There is no clear hierarchy between civic buildings, shops, residences and landmarks.
- The environment has large areas of unused grass and weak spatial composition. Paths look like disconnected strips rather than a coherent circulation system.
- Props and small objects appear isolated, randomly distributed or insufficiently integrated into their surroundings.
- The woodland/route view uses repeated tree silhouettes, scattered rocks and a broad, plain path without enough layered environmental composition or believable transitions.
- The asset selection lacks cohesion. Simply adding more copies of the same low-quality assets would make the problem worse.

**The correct response is to redo the failed Phase 2 environment layer, not to redo Phase 1 terrain.** Preserve the terrain that the owner considers acceptable. Preserve gameplay systems, scripts, NPC logic, quest logic, resource interactions, spawn/checkpoint logic and all other functioning mechanics. Replace or rebuild only the poor environment models, buildings, foliage, decorative props, environment-only structures, and visual presentation that belong to the failed Phase 2 work.

Do not claim that any visual result is professional, beautiful or complete without showing actual Roblox Studio screenshots from player viewpoints and passing the review criteria in this pack. No prompt can guarantee a perfect result automatically; this pack requires staged work, evidence and owner approval to reduce the chance of another failed pass.

---

# HOW TO USE THIS PACK

There are **three prompts**. Run them in order, in fresh Cursor Agent conversations if useful. Each prompt is self-contained enough for a separate agent and requires the agent to read the project's permanent documents and the previous agent's handoff.

1. **Prompt A — Forensic environment audit, references and final art direction.** Read-only. It diagnoses the failed work, identifies what can safely be replaced, and defines a detailed visual plan. It must not edit the world.
2. **Prompt B — Rebuild Frontier Haven as the quality benchmark.** It replaces the failed hub environment, builds a coherent town, and stops for the owner's visual approval. Do not continue until the hub is accepted.
3. **Prompt C — Rebuild and finish the four regions and outpost.** It applies the approved art direction region by region, with visual gates, curated assets, purposeful dressing and final QA.

Keep the Phase 2 agent's work separate from the terrain stage. The approved Phase 1 terrain is the foundation. The environment agent should fit the environment to that terrain, not silently reshape the terrain to make asset placement easier.

# GLOBAL RULES — APPLY TO ALL THREE PROMPTS

- Work only in the private development place. Never publish, spend Robux, access production player data, change production permissions or make irreversible live changes.
- Before destructive edits, create a recoverable backup of the Roblox place and confirm the Git working tree/commit state. Record the backup name and rollback instructions.
- Do not delete Workspace, Terrain, whole region folders or large groups of instances indiscriminately.
- Inspect the actual Studio DataModel, scripts, CollectionService tags, attributes, object references and gameplay dependencies before removing or moving any instance.
- Preserve Phase 1 terrain and geography. Treat the terrain's shape, elevation, water geography, world boundary and approved region placement as locked unless the owner explicitly approves a terrain correction. If an environment requirement cannot fit, report the conflict instead of altering the terrain silently.
- Preserve every functioning gameplay system and reference: player spawn, checkpoints, region IDs, route unlocks, NPC logic, quest triggers, resource nodes, enemy spawn points, interaction prompts, ProximityPrompts, attachments, collision volumes, invisible gameplay parts, collection triggers, dungeon access, event zones and any other mechanics.
- Never replace a functioning interactive NPC with a decorative model that has no script/rig hookup. Never delete an invisible trigger because it looks visually plain. Never assume an object is decorative solely because it is a Model or Part.
- Create a **visual-layer ownership map** that distinguishes terrain, environment-only assets, gameplay-interactive assets, invisible gameplay objects, NPCs/enemies, and technical infrastructure.
- Only remove or replace objects positively identified as failed Phase 2 visual assets. If ownership is uncertain, quarantine/flag it for review; do not delete it.
- Never use random asset spam to increase density. Never duplicate the same tree, house, rock or prop cluster repeatedly to fake a finished environment.
- Never import a Toolbox model and put it directly into the live world without inspection. Inspect all descendants, scripts, constraints, attachments, textures, meshes, collision, pivots, scale, materials and dependencies. Remove unnecessary scripts only when safe and documented. Unknown or obfuscated scripts mean reject the asset.
- Do not buy assets or use paid assets without explicit owner approval. Record asset IDs, creator, source, price, permission/licensing status and dependencies. Do not assume an asset is free to use outside the platform or transferable to another experience.
- Prefer coherent, high-quality asset kits and compatible creators over unrelated marketplace assets. Curate a small visual family, not dozens of unrelated styles.
- If suitable marketplace assets cannot be found, create a reusable original kit or a deliberate placeholder with a specific replacement brief. Do not pass off low-quality primitives as final art.
- Use the broad design inspiration of classic RuneScape and polished Hypixel SkyBlock environments: readable MMO navigation, charming stylised fantasy architecture, useful town districts, memorable landmarks, activity-rich locations, item readability and a lived-in world. Do not copy exact maps, UI, assets, branding, distinctive structures or protected artwork.
- A coherent aesthetic is more important than realism or poly count. Avoid both primitive blocky low-poly clichés and mismatched semi-realistic asset packs.
- No floating objects, unsupported structures, intersecting meshes, broken pivots, ungrounded props, arbitrary clutter piles, repeated house footprints, identical tree rows, perfectly spaced prop grids or random decorations without a clear purpose.
- All assets must fit the avatar's scale, camera height, movement, interaction ranges and gameplay use.
- Keep clear traversal space. Visual richness must never block paths, NPC access, combat readability, resource interactions or camera movement.
- Use actual Studio screenshots and in-game player-camera inspection. Code output, Explorer screenshots and aerial views alone do not prove visual quality.
- Be honest about what was built, sourced, tested, partially completed or left as a placeholder. Do not mark work complete because a model exists in Workspace.

## VISUAL QUALITY PRINCIPLES

The environment must be designed in layers, not filled with props:

1. **Silhouette and focal hierarchy:** Each location has one dominant visual idea, several secondary anchors and smaller supporting details. A player should understand the place at a glance.
2. **Spatial design:** Buildings and props are arranged around streets, courtyards, work areas, gathering spaces, viewpoints and natural movement. Empty space is intentional public space, not accidental leftover land.
3. **Asset cohesion:** Buildings, trees, rocks, furniture, signs, props and materials must look as if they belong to one game and one art direction.
4. **Believability:** Every building has a reason to stand where it stands. Doors connect to paths. Windows and roofs fit the wall structure. Chimneys belong to fireplaces/forges. Stalls face customer areas. Benches face views or gathering points. Carts sit on usable ground. Props support a visible activity or story.
5. **Controlled richness:** Use purposeful clusters, varied silhouettes, layered foliage and small details, but leave breathing room and preserve visual clarity.
6. **Regional identity:** Every region needs distinctive architecture, vegetation, rock forms, materials, colour relationships and environmental storytelling. Do not recolour the same kit and call it a new biome.
7. **Player-view quality:** Inspect arrival views, street-level views, activity views, interiors and distant vistas. Every important view must be composed deliberately.
8. **No AI-design giveaways:** Avoid generic identical buildings, repeated prefab scatter, perfect symmetry, random piles of props, excessive glowing accents, arbitrary floating runes, identical tree canopies, sterile empty plazas, random colour noise, meaningless decorative objects, and every surface covered with clutter.

---

# PROMPT A — FORENSIC PHASE 2 AUDIT, ART DIRECTION, REFERENCES AND HUB/REGION DESIGN PLAN

**Mode: read-only. Do not modify the Studio world in this prompt.**

```text
You are the Environment Art Director, Senior Roblox Environment Artist, World Builder, Level Designer, Architectural Designer, Asset Curator and Visual QA Lead for Forgotten Frontier.

The previous Phase 2 environment creation failed visual review. The owner supplied screenshots showing an empty, poorly composed hub with scattered box-like buildings, repeated low-quality assets, random isolated props, large blank grass areas, weak path structure, and a woodland route with repeated tree shapes and little environmental composition. The owner explicitly considers Phase 1 terrain acceptable. We are replacing the failed Phase 2 visual environment layer while preserving that terrain and all functioning mechanics.

This task is strictly AUDIT, REFERENCE RESEARCH, ART DIRECTION AND IMPLEMENTATION PLANNING. DO NOT EDIT, MOVE, DELETE, IMPORT OR CREATE ANYTHING IN ROBLOX STUDIO.

A. READ AND RECONCILE THE PROJECT DOCUMENTS
Read at minimum:
- AGENTS.md
- Game Design Bible and locked design decisions
- Technical Architecture
- MVP Content Bible
- Development Roadmap and MVP scope
- World Geography/Masterplan and Terrain-only QA docs if present
- World Art Bible and World Reference Board if present
- Current project status, polish backlog, known issues and previous agent handoff
- Existing Phase 2 prompt pack and its output notes, if present

Do not assume documents are complete or current. Compare their intended content against the actual project and Studio place. If paths differ, search the project rather than declaring a document missing immediately.

B. AUDIT THE ACTUAL STUDIO ENVIRONMENT
Use the connected Roblox Studio/MCP tools to inspect the current development place and the real visual layer. Inspect both Explorer hierarchy and actual camera views.

Capture and catalogue:
1. Frontier Haven from multiple aerial and player-height viewpoints.
2. Every major hub building, district, street, plaza and waterfront.
3. Greenveil Woods and its four named subareas.
4. Ironridge Pass and its four named subareas.
5. The Forgotten Ruins and its four named subareas.
6. Ashenwilds and its four named subareas.
7. Wayfarer's Rest.
8. Every important route junction, regional entrance and major landmark.

For every area, record:
- What exists now.
- What is visibly poor or incomplete.
- What is worth retaining.
- What should be replaced.
- What is missing.
- The actual coordinates and bounding boxes of important objects.
- Whether each object is decorative, gameplay-interactive, invisible gameplay infrastructure or uncertain.
- Any scripts, tags, attributes, references, ProximityPrompts, attachments, collision volumes or other dependencies.

Build a dependency-aware replacement manifest. Identify failed environment assets by exact instance path/ID and classify them as RETAIN, REPLACE, REPAIR, MOVE or OWNER REVIEW. Do not recommend deleting uncertain objects. Explicitly protect all terrain and gameplay references.

C. DEFINE THE NEW VISUAL IDENTITY
Develop a professional art direction suitable for a polished stylised fantasy MMORPG with the approachable, readable, content-rich feeling of RuneScape and Hypixel SkyBlock. The result must feel handcrafted and cohesive, not like a pile of marketplace downloads.

Define:
- Overall stylisation and geometry language.
- Silhouette standards for buildings, trees, rocks, props and characters.
- A restrained global palette and a distinct palette for each region.
- Material standards for timber, stone, plaster, roofing, metal, cloth, ground, water and magical surfaces.
- Texture resolution and texel-density consistency.
- Edge treatment, beveling and surface-detail standards.
- Roof, wall, foundation, doorway, window, chimney and trim design rules.
- Foliage species, canopy shapes, trunk silhouettes, scale and density rules.
- Rock and cliff asset families, shape variation and grounding rules.
- Furniture, signage, lanterns, containers, workstations and prop design language.
- Lighting, colour grading, atmosphere and ambient effects.
- Rules for magical accents: restrained, purposeful, not glowing everywhere.
- NPC/building scale relationships.
- Performance budgets and mobile readability.

Create a style guide with positive and negative examples described precisely. Include a rejection checklist for assets that are too blocky, generic, repetitive, mismatched, poorly textured, oversized, undersized, floating, overly shiny, over-glowing or obviously low quality.

D. RESEARCH SPECIFIC VISUAL REFERENCES
Research actual reference images and asset candidates. Find specific examples, not vague references to entire games. Provide source URL, creator/site, title or asset name, relevant screenshot/preview, what quality principle to learn, and what not to copy.

Research categories:
- Classic MMO fantasy town composition and service-district readability.
- Beautiful stylised medieval village architecture.
- Blacksmith and market environments.
- Forest environments with varied canopy and undergrowth composition.
- Mountain passes, mines and cave entrances.
- Ancient ruins with coherent architectural language.
- Volcanic/ashen fantasy landscapes.
- Waterfront, lakeside settlement and fishing docks.
- High-quality Roblox environment asset packs and Creator Store kits.
- High-quality stylised foliage, rock, building, furniture and prop kits.

For marketplace assets, record asset ID, creator, source, cost, permitted use/terms, package dependencies, scripts present, quality, scale and compatibility. Do not buy assets. Do not add them to the world. Unknown scripts or unclear permissions are rejection reasons.

E. DESIGN FRONTIER HAVEN IN DETAIL
The existing hub should be redesigned as a complete coherent town, not a scattered cluster of houses. Use the approved terrain footprint; do not alter the terrain.

Create a dimensioned town plan with a clear hierarchy:
- Arrival gate and approach road.
- Central square and signature focal landmark.
- Main street and secondary lanes.
- Blacksmith district.
- Market Lane.
- Adventurer's Hall and quest-board space.
- Storage House/bank.
- Training yard.
- Fishing waterfront/dock zone.
- Residential edge with varied house types.
- Town services and social gathering points.
- Wilderness exit and route signage positions.

For every building, specify: unique design role, footprint, height range, roof silhouette, materials, foundation, exterior details, interior requirements, door/window placement, approach path, NPC/service association, adjacent props and lighting role. Do not make every building the same box with a different roof. Define at least several building archetypes and explain how each is varied while staying cohesive.

For the whole town, define:
- Skyline and long-distance silhouette.
- Primary and secondary focal points.
- Street hierarchy and widths.
- Public/private space distinction.
- Building frontages and facade rhythm.
- Courtyard and plaza proportions.
- Waterfront relationship.
- Sightlines from arrival, square, forge, market, Hall and exit.
- Where density is high, medium and low, and why.
- Exact purposeful prop clusters for each district.

F. DESIGN EACH REGION'S ENVIRONMENT LAYER
Use the approved region names, geography, subareas, skill identities, existing gameplay content and terrain. Do not invent a different map layout.

For each of the sixteen named subareas, create a full environment sheet:
- region identity and visual mood;
- hero composition and dominant landmark;
- distant/medium/close camera views;
- architecture and structure types;
- foliage/vegetation families and distribution;
- rock/ground formations and prop families;
- activity-area composition for resources, fishing, combat and exploration;
- environmental storytelling set pieces;
- path-edge dressing and sightline control;
- small detail categories;
- material and lighting plan;
- asset sourcing/custom-build decision;
- exact gameplay elements that must remain unobstructed.

Required regional identities:
- Greenveil: charming layered woodland, varied canopy, meaningful undergrowth, Silvermere waterfront, ancient grove, forester shelter, believable forest trail and forest discoveries.
- Ironridge: coherent mining/industrial visual language integrated into a dramatic mountain region; proper mine structures, supports, carts, machinery, rock formations, cave interiors and high-ridge landmarks.
- Forgotten Ruins: one coherent ancient civilisation style, complete temple/library/causeway/underground architecture, deliberate partial collapse, meaningful carved motifs, statues and story set pieces. No random rubble spam.
- Ashenwilds: restrained ash/ember palette, burnt woodland, fractured rock, caves, expedition remnants, strong event arena and dungeon approach. No generic red recolour.
- Wayfarer's Rest: believable compact wilderness outpost with a distinct shelter/crossroads identity.

G. ASSET CURATION PLAN
Create a curated shortlist by asset family, not one list of random assets. Evaluate at least several candidates per critical family where search results permit. Prefer coherent kits from the same creator/style family. Define which objects must be custom-built because no candidate meets the standard.

Every candidate must be evaluated for:
- silhouette and visual quality;
- style match;
- proportions and scale;
- mesh/texture quality;
- pivot and orientation;
- material consistency;
- collision;
- hierarchy and cleanup;
- scripts and security;
- dependencies;
- source/creator and usage rights;
- price and owner approval requirement.

H. IMPLEMENTATION PLAN AND DELIVERABLES
Create these documents without changing Studio:
1. `PHASE2_ENVIRONMENT_AUDIT.md`
2. `PHASE2_VISUAL_DEFECT_REGISTER.csv`
3. `FORGOTTEN_FRONTIER_ENVIRONMENT_ART_BIBLE.md`
4. `FRONTIER_HAVEN_ENVIRONMENT_DESIGN.md`
5. `REGIONAL_ENVIRONMENT_DESIGN_SHEETS.md`
6. `CURATED_ENVIRONMENT_ASSET_SHORTLIST.csv`
7. `PHASE2_REPLACEMENT_MANIFEST.csv`
8. `PHASE2_ENVIRONMENT_IMPLEMENTATION_PLAN.md`
9. `PHASE2_VISUAL_ACCEPTANCE_CHECKLIST.md`

The implementation plan must break work into manageable batches, identify exact areas and asset groups, state what is preserved/replaced, specify visual gates and list rollback procedures.

FINAL RESPONSE:
Summarise what is wrong, what should be retained, what should be replaced, the new art direction, specific references, the recommended asset families, the complete hub plan, and region-by-region work. Show actual Studio evidence and proposed layout diagrams. Do not modify anything. Ask for approval before Prompt B.
```
</box>

---

# PROMPT B — REBUILD FRONTIER HAVEN AS A HIGH-QUALITY VISUAL BENCHMARK

**This is the first implementation prompt.** Do not build all regions yet. The hub must establish the quality bar.

```text
You are now implementing the owner-reviewed Phase 2 environment plan. Read the approved art bible, Frontier Haven design, replacement manifest and visual acceptance checklist. Re-inspect the actual Studio place before changing it.

OBJECTIVE
Replace the failed Frontier Haven environment layer with a genuinely attractive, cohesive, lived-in fantasy MMO town. Preserve the Phase 1 terrain and all functional gameplay systems. The result must look like an intentionally designed settlement, not scattered prefab houses on grass.

1. SAFETY AND PRESERVATION
- Confirm a current backup and rollback point.
- Use the approved replacement manifest only.
- Remove/replace only objects confirmed as failed Phase 2 visual assets.
- Preserve terrain, terrain materials unless specifically approved, spawn points, NPC scripts/rig logic, quest triggers, storage interactions, shops, workstations, ProximityPrompts, invisible collision/trigger parts and service references.
- Where a visual building contains functional objects, separate and preserve them before replacing the model.
- Keep stable IDs and update references if a visual model must move.
- Do not edit unrelated gameplay code.

2. BUILD THE TOWN'S SPATIAL COMPOSITION FIRST
Use the approved terrain footprint without reshaping terrain. Establish the actual street and district plan before inserting individual decorative assets.
- Main arrival approach and gate composition.
- Main street that leads naturally toward the central square.
- Central square with a strong focal landmark and comfortable circulation.
- Blacksmith Row with a clear forge identity.
- Market Lane with distinct stalls and merchant frontage.
- Adventurer's Hall as a civic focal building.
- Storage House/bank with recognisable storage architecture.
- Training Yard with usable open space.
- Fishing waterfront with convincing access to water.
- Residential lanes with varied building footprints.
- Wilderness exit that clearly points toward the adventure world.

No buildings scattered randomly. Every building must front a street, courtyard, plaza, work yard or intentional service space. Streets must connect into a coherent network. Paths must meet doors and entrances. Do not place a building where it blocks a route, hides the main focal point or has no spatial relationship to the town.

3. ARCHITECTURE — BUILD COMPLETE, BELIEVABLE BUILDINGS
Use the approved architecture kit and visual references. Each building is composed of a coherent structural system:
- foundation/plinth that sits on the terrain;
- main wall masses with believable proportions;
- corner framing/supports where appropriate;
- roof structure with overhang, ridge, eaves and appropriate supports;
- varied roof types and silhouettes;
- doors that fit openings and connect to paths;
- windows with frames, sills and believable placement;
- chimneys that connect visually to the building's function;
- trim, gables, dormers, porches, awnings and material transitions where appropriate;
- exterior detail that supports the building's identity;
- interior shell and readable interior dressing for buildings players can enter;
- appropriate collision and clean pivots.

A house must not be a plain rectangular Part with a triangular roof. Do not make all buildings share one footprint and merely recolour them. Use different archetypes: civic hall, forge/workshop, merchant storefront, storage/bank, training structure, waterfront building, small cottage, larger residence, service shed and outbuilding. Maintain shared architectural grammar while varying massing and detail.

4. HUB-SPECIFIC ENVIRONMENT CONTENT
Build the full town according to the design document. Minimum expected content categories:

ARRIVAL GATE
- readable gatehouse/entry composition;
- guard/arrival staging areas (preserve actual NPC logic);
- route markers and appropriate signage locations;
- road-edge surfaces and transition treatment;
- supply/transport details such as handcart or road-side storage where appropriate;
- a welcoming sightline to the town's focal point.

CENTRAL SQUARE
- one distinctive signature landmark with a clear silhouette;
- coherent paving/ground pattern that fits the approved terrain;
- benches/seating and social spaces at the edges;
- planters or controlled greenery only where they support the composition;
- notice/announcement area;
- banners/signage integrated into architecture;
- useful negative space in the middle, not a prop-filled obstacle course;
- several small purposeful details that imply daily town activity.

BLACKSMITH ROW
- distinct forge/workshop building;
- forge/furnace and chimney;
- anvil and work surfaces;
- quench trough or water work area;
- material/ingot storage and organised racks;
- tool display, fuel storage and work props;
- believable hot-work layout and clear player access to crafting interaction;
- warm local lighting later, not excessive glow now.

MARKET LANE
- varied stall types and merchant storefronts;
- awnings with varied but coordinated colours;
- purposeful displays of wares, baskets, containers and small goods;
- coherent pedestrian space and sightlines;
- unique merchant frontage rather than identical stalls.

ADVENTURER'S HALL
- substantial civic/adventurer building with recognisable identity;
- entrance steps/porch and accessible doors;
- map/quest wall, notice area, expedition equipment displays and trophies;
- seating and gathering space;
- a readable interior if accessible;
- preserve all quest-board and NPC interactions.

STORAGE HOUSE / BANK
- strong storage identity and appropriate architecture;
- shelves, organised containers, ledgers, packing surfaces and carts;
- preserve storage system interaction and NPCs.

TRAINING YARD
- suitable fenced or spatially defined training ground;
- dummies/targets and practice equipment;
- worn ground surface and distinct entrance;
- enough safe combat space;
- preserve training/combat gameplay references.

FISHING WATERFRONT
- coherent dock/pier geometry that meets the actual shoreline;
- believable posts, rope/net details, mooring points and small boat/utility details if appropriate;
- fish baskets, tackle storage and a small shelter/hut if in the plan;
- multiple readable player fishing positions;
- shoreline dressing must not obstruct water interaction or fishing spots.

RESIDENTIAL LANES
- multiple genuinely varied house designs;
- small yards, fences, gates, garden edges, woodpiles or household objects where appropriate;
- street corners and small intimate spaces;
- do not copy-paste the same cottage model.

TOWN EXIT
- visually clear transition to the wilderness;
- route signage integrated into the scene;
- road/terrain transition;
- preserve region trigger and checkpoint positions.

5. SET DRESSING — PURPOSEFUL CLUSTERS, NEVER SPAM
Every prop placement must have an understandable purpose. Create clusters around activities and architecture rather than scattered isolated props. Examples:
- forge: fuel + tools + metal storage + work surface;
- merchant: goods display + containers + awning + customer-facing counter;
- home: doorstep + small yard + household storage + path connection;
- waterfront: rope + net + baskets + mooring + accessible edge;
- public square: seating + focal landmark + announcement feature + clear circulation.

Use large/medium/small detail hierarchy. Do not put every small prop everywhere. Leave clean visual space. Avoid repetitive identical asset clusters, object piles, floating props, props intersecting buildings, clutter blocking doors or paths and props with no story/function.

6. ASSET SOURCING
Use the approved shortlist first. If additional assets are needed, search Creator Store/Toolbox and reputable creator sources. Do not select based on thumbnail alone. Inspect each model in an isolated test area, validate scripts, size, pivot, materials, mesh quality, texture resolution, collision and style. Record asset ID/creator/source/cost/permission/decision. Do not buy anything without permission. Prefer one coherent architectural kit with selective custom additions over unrelated models.

7. MATERIALS AND LIGHTING
Use the approved palette and material guide. Ensure walls, roofs, timber, stone, metal and fabric work together. Do not use random colours to make buildings different. Lighting should support the town's warm, welcoming identity and clearly reveal architectural detail. Do not hide poor geometry with bloom, fog or heavy colour grading.

8. QUALITY REVIEW
After building each district, inspect it at actual player height, at the central square, from the arrival approach and from a few distant viewpoints. Check proportions, building alignment, door access, street widths, sightlines, NPC access, prop grounding and asset cohesion.

Take screenshots of:
- town arrival;
- main square from 4 directions;
- skyline/distant view;
- blacksmith exterior and interior;
- market lane;
- Adventurer's Hall exterior and interior;
- storage/bank;
- training yard;
- fishing waterfront;
- residential lane;
- town exit.

Score the town 1–5 on: overall composition, architecture quality, asset cohesion, detail/decoration quality, purposeful density, town identity, route readability, player scale, visual polish and performance. Any score below 4 requires rework. In particular, any sign of scattered box houses, empty flat grass, repeated assets, random clutter or floating parts is an automatic failure.

STOP AFTER FRONTIER HAVEN.
Do not build Greenveil, Ironridge, Ruins or Ashenwilds during this prompt. Update the handoff documents, show the screenshots and report what is ready for owner review. Wait for explicit approval before Prompt C.
```

---

# PROMPT C — COMPLETE THE FOUR REGIONS, OUTPOST AND ENVIRONMENT ART PASS

**Run only after Frontier Haven has passed owner review.**

```text
Continue Phase 2 environment production for Forgotten Frontier. Frontier Haven has been accepted as the style benchmark. You must use the accepted hub's asset families, materials, proportions, detail quality and art direction as the baseline while adapting each region's architecture and environment to its own identity.

Before doing anything, read:
- AGENTS.md;
- `FORGOTTEN_FRONTIER_ENVIRONMENT_ART_BIBLE.md`;
- `REGIONAL_ENVIRONMENT_DESIGN_SHEETS.md`;
- `CURATED_ENVIRONMENT_ASSET_SHORTLIST.csv`;
- `PHASE2_REPLACEMENT_MANIFEST.csv`;
- `PHASE2_VISUAL_ACCEPTANCE_CHECKLIST.md`;
- `TERRAIN_HANDOFF_TO_DECORATION.md` if present;
- `WORLD_MASTERPLAN.md` and approved content bible;
- latest `AGENT_HANDOFF.md`, `PROJECT_STATUS.md`, `KNOWN_ISSUES.md` and `POLISH_BACKLOG.md`.

Inspect the accepted Frontier Haven in Studio and confirm the actual style benchmark. Do not change its approved areas except to fix specifically documented defects.

GENERAL REQUIREMENTS
- Preserve Phase 1 terrain, mechanics, gameplay references, NPC/quest/resource/enemy logic and working systems.
- Use the approved replacement manifest. Do not delete unknown or functional instances.
- Maintain the same quality standard as the accepted hub, not merely the same general colour palette.
- Build and review one region at a time. Do not create all four regions in one bulk asset-spam operation.
- Each region must have its own asset family and environmental identity, but all must belong to the same game.
- Every district must be composed around actual routes, terrain, activity clearings, landmarks and gameplay spaces.
- All decorative assets must be grounded, correctly scaled, collision-checked where relevant and placed with purpose.

REGION PRODUCTION ORDER
1. Greenveil Woods.
2. Ironridge Pass.
3. The Forgotten Ruins.
4. Ashenwilds.
5. Wayfarer's Rest.
6. Dungeon exterior/approach and regional event arena.

For every region, complete the following production passes in order:
A. Hero composition and large environment structures.
B. Region-specific architecture and activity infrastructure.
C. Curated foliage, rock and natural asset families.
D. Medium-scale dressing and environmental storytelling clusters.
E. Small-scale details, surface treatment and visual polish.
F. Lighting/atmosphere pass.
G. Player walkthrough and visual QA.

GREENVEIL WOODS
Create a rich, layered woodland rather than a flat grass field with rows of identical trees.
- Establish a readable approach and forest-edge transition.
- Use a deliberate composition of canopy heights, tree silhouettes, trunk thicknesses and spacing. Use several visually distinct compatible tree types; avoid one repeated tree prefab.
- Build open clearings, denser forest pockets, winding trail corridors, sheltered hollows and elevated views.
- Dress the forest floor with curated combinations of ferns, grasses, roots, fallen branches, logs, mushrooms, flowers, leaf litter and stones. Use density gradients; preserve clear movement and resource visibility.
- Give the Deepwood a distinct mood and spatial rhythm from the Outerwood.
- Make Silvermere Lake a complete environment: convincing shoreline, dock/pier access, fishing spots, reeds/shore plants, rocks, boats/utility elements if appropriate, shoreline transitions and attractive views. Do not turn the edge into a crude straight cut.
- Make the Ancient Grove a memorable location with a dominant ancient tree/landmark, coherent clearing, roots, old stone and controlled magical detail.
- Build forester shelters, small camps, abandoned carts and woodland discoveries according to the region sheet. Every set piece needs a reason for existing.
- Integrate resource nodes, fishing locations, enemies, collectibles and quest interactions without obscuring them.

IRONRIDGE PASS
Create a convincing mountain mining region, not a flat landscape with random boulders.
- Integrate mining infrastructure into the terrain: mine entrances, timber/stone supports, rail/cart areas, ore sorting, machinery, storage, work clearings and paths.
- Use coherent rock/ore asset families and geological material language.
- Vary the scale and form of cliffs, outcrops, scree, ledges and exposed strata. Do not spam identical rock meshes.
- Make Lower Pass, Old Mines, Upper Ridge and Deep Veins visually distinct.
- Build cave interiors with varied ceilings, chambers, support structures where justified, mineral seams and readable routes.
- Create memorable overlooks and meaningful mountain silhouettes.
- Keep switchbacks, stairs/ramps, bridges and player routes navigable and camera-friendly.
- Integrate mining nodes, enemies, quest spaces and discoveries with believable mining logic.

THE FORGOTTEN RUINS
Create one ancient civilisation with a coherent architectural identity.
- Establish a repeatable but varied kit of stone blocks, columns, capitals, arches, stairs, wall trims, doorways, floor patterns, carved motifs, symbols, statues and structural fragments.
- Build the Broken Causeway as a coherent route/structure with visible age and purposeful damage; no random broken columns scattered everywhere.
- Build the Sunken Temple as an actual designed architectural destination, with approach, entry, chambers, vertical hierarchy, puzzle spaces and encounter clearings.
- Build the Forgotten Library with shelves, archive spaces, desks, reading/record areas, lore presentation and a unique focal chamber.
- Build Hollow Depths with coherent underground architecture, caverns, chambers and route transitions.
- Use deliberate partial collapse: debris should appear where structural failure makes sense. Preserve traversable paths and meaningful sightlines.
- Use consistent ancient motifs and materials. Avoid a random mixture of unrelated castle/Greek/ruin models.
- Integrate enemies, lore objects, puzzle interactions, resources and quest objectives.

ASHENWILDS
Create a distinctive dangerous frontier with restrained, deliberate environmental storytelling.
- Use a cohesive family of scorched trees, deadwood, ash formations, fractured stone, dark ground, ember-toned rock and expedition remnants.
- Avoid a red recolour of another region, excessive red fog, constant particles or glowing objects everywhere.
- Build the Ashen Trail as an exposed, progressively dangerous approach.
- Build Ember Caves with varied chambers, coherent mineral formations and well-composed routes.
- Make Cindered Grove a memorable scorched landscape with a strong focal landmark.
- Build Shattered Basin as a readable, expansive event/boss arena with clear boundaries, player circulation and strong distant composition.
- Integrate expedition camps and abandoned equipment as believable evidence of earlier attempts to explore the area.
- Place Tier IV resources and elite enemy spaces where they can be discovered and approached clearly.
- Connect the dungeon approach naturally to the terrain and the region's visual story.

WAYFARER'S REST
Build a compact, coherent wilderness outpost, not a random group of huts.
- A clear crossroads layout with legible exits to each relevant region.
- A primary shelter or lodge with a distinctive silhouette.
- Supply area, notice/quest board area, safe rest space and keeper/NPC station.
- Purposeful storage, carts, fire/camp details, route markers and defensive elements.
- A believable relationship to the surrounding terrain.
- Enough detail to feel inhabited, but clearly smaller and less developed than Frontier Haven.

HOLLOW SANCTUM APPROACH AND REGIONAL EVENT ARENA
- Build a strong dungeon entrance environment that foreshadows the interior architecture and lore.
- Make the approach readable and visually memorable.
- Ensure the entrance interaction, party staging and player movement remain unobstructed.
- Dress the regional boss arena with environmental detail around its perimeter, while keeping the fight area clear and legible.
- Avoid clutter near combat telegraphs, enemy movement routes and player camera lines.

ASSET SOURCING / BUILDING
Use the accepted shortlist and add only assets that fit the art bible. Inspect every new model in isolation. Maintain an asset register. Prefer cohesive kits; custom-build important hero landmarks and unique buildings rather than settling for a visibly poor generic asset. If a Creator Store pack is used, record exact IDs, creators, prices/terms, scripts inspected, modifications and intended placements. Never buy without approval. Do not import unreviewed scripts.

VISUAL QA AFTER EACH REGION
Do not wait until all regions are complete. After each region:
- Capture arrival/hero view, main route, each subarea, gathering area, combat area, major landmark, hidden location and a representative close-up.
- Walk the region at player height.
- Check camera obstruction, route clarity, NPC/resource access, scale, collision, asset repetition, lighting, empty spaces and density.
- Compare it with the accepted art bible and Frontier Haven benchmark.
- Score composition, identity, cohesion, asset quality, meaningful detail, route readability, scale, player-camera view and performance. Any major category below 4/5 needs correction.
- Fix repeated/poor assets before moving on.

FINAL PHASE 2 ACCEPTANCE
The environment pass is not complete until:
- Frontier Haven remains approved and coherent.
- All four regions have distinct, detailed environments.
- All sixteen subareas have a deliberate composition and enough meaningful content space.
- Wayfarer's Rest is complete.
- Dungeon approach and regional event arena are appropriately dressed.
- No large area looks unintentionally empty.
- No area is filled by random clutter just to appear busy.
- Buildings are coherent, grounded and varied.
- Asset families are visually consistent and quality-screened.
- Water, terrain transitions and shorelines still look correct.
- Every important gameplay interaction remains accessible.
- Actual player-camera screenshots prove the quality.
- Performance is checked on representative desktop and mobile conditions.

UPDATE DELIVERABLES
- `PHASE2_ENVIRONMENT_AUDIT.md`
- `FORGOTTEN_FRONTIER_ENVIRONMENT_ART_BIBLE.md`
- `FRONTIER_HAVEN_ENVIRONMENT_DESIGN.md`
- `REGIONAL_ENVIRONMENT_DESIGN_SHEETS.md`
- `CURATED_ENVIRONMENT_ASSET_SHORTLIST.csv`
- `WORLD_ASSET_REGISTER.csv`
- `WORLD_PLACEMENT_MANIFEST.csv`
- `PHASE2_VISUAL_QA_REPORT.md`
- `POLISH_BACKLOG.md`
- `KNOWN_ISSUES.md`
- `PROJECT_STATUS.md`
- `AGENT_HANDOFF.md`

FINAL REPORT
List every region/district completed, key assets sourced or custom-built, all accepted/rejected asset decisions, remaining placeholders, visual QA scores, actual screenshot evidence, gameplay references preserved, performance findings and known defects. Do not claim completion if any major area fails the acceptance gates. Do not start UI, animation, VFX or audio redesign as part of this prompt unless a small temporary element is necessary for the environment to function. Those are separate stages.
```

---

# VISUAL REVIEW CHECKLIST FOR THE OWNER

Use this when Cursor presents Frontier Haven or a region. Do not let it talk you into accepting a weak result just because it has many models.

## A. Immediate first impression
- [ ] Does the location look like a deliberately designed fantasy MMO environment at first glance?
- [ ] Is there a strong focal point and a recognisable silhouette?
- [ ] Does it look like a place, rather than a set of models placed on terrain?
- [ ] Are the buildings/landmarks interesting enough to remember?
- [ ] Does the environment have depth, layering and a sense of scale?

## B. Asset quality and cohesion
- [ ] Do the assets look like they belong to the same game?
- [ ] Are there enough different silhouettes and forms?
- [ ] Are repeated assets disguised through purposeful variation, not just random rotation?
- [ ] Are important buildings and landmarks distinctive?
- [ ] Do the models have good proportions, materials and details?
- [ ] Are there any obviously cheap, primitive, mismatched or poor-quality assets?

## C. Composition and decoration
- [ ] Is there a sensible balance between open space and environmental detail?
- [ ] Are props arranged in purposeful clusters?
- [ ] Are there distinct foreground, middle-ground and background layers?
- [ ] Do buildings, props and paths fit together spatially?
- [ ] Are there any random isolated objects or clutter piles?
- [ ] Are there still large accidental empty areas?
- [ ] Does every major district have some unique visual interest?

## D. Hub-specific
- [ ] Does the hub read as a coherent settlement with a real street plan?
- [ ] Is the central square memorable?
- [ ] Are the civic buildings and services visually recognisable?
- [ ] Do houses vary in size and construction?
- [ ] Does the town have a coherent skyline?
- [ ] Does the waterfront feel integrated?
- [ ] Are the streets and lanes attractive and connected?

## E. Actual gameplay view
- [ ] Does it look good at normal player camera height?
- [ ] Are paths easy to read?
- [ ] Can players find doors, NPCs, resources and workstations?
- [ ] Are important objects visible without intrusive UI markers?
- [ ] Does the camera avoid clipping into props/buildings?
- [ ] Is movement unobstructed?

## F. Hard rejection conditions
Reject and request rework if any of the following remain prominent:
- scattered box houses on empty grass;
- repeated identical asset spam;
- random props strewn around with no apparent reason;
- floating/intersecting objects;
- large blank areas with no compositional purpose;
- artificial grids or identical spacing;
- unrelated visual styles mixed together;
- flat, sterile, disconnected streets;
- buildings with no believable architecture;
- excessive glow, fog or effects trying to conceal weak models;
- environment assets that obscure or break gameplay.

---

# RECOMMENDED WORKFLOW

1. Save this file in `D:\Forgotten_Frontier\docs\production\` beside the other production documents.
2. Open the project root in Cursor and ensure the development place is open in Studio.
3. Run **Prompt A**. It must not alter the world.
4. Review the art bible, asset shortlist, replacement manifest and hub plan. Correct the plan before proceeding.
5. Run **Prompt B**. It rebuilds only Frontier Haven and stops for review.
6. Inspect actual screenshots. Reject the hub if it still looks like scattered boxes, a flat empty field or random asset placement. Do not move on because the agent says it is done.
7. Only after the hub passes, run **Prompt C** to complete the regions one by one.
8. Keep all before/after screenshots and maintain the asset register and polish backlog.

**The key principle:** Phase 1 terrain is the approved foundation. Phase 2 must create a cohesive, authored environment on top of it. The goal is not more objects; it is better art direction, spatial composition, architecture, asset quality and purposeful environmental detail.
