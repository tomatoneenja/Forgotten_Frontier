# FORGOTTEN FRONTIER — MASTER PRODUCTION PROMPT SET v5

**Purpose:** Take the existing, mechanically functional Forgotten Frontier Roblox project from its current state through a complete, polished, content-complete, tested and publicly launchable MVP.

**Project root:** `D:\Forgotten_Frontier`  
**Studio project:** `D:\Forgotten_Frontier\project-template`  
**Primary content specification:** `Forgotten_Frontier_MVP_Content_Bible_v0.1.md`  
**World scale target:** approximately 3,500–4,500 studs wide × 3,000–4,000 studs deep, subject to measured traversal and approved geographic design.  
**Target first-playthrough:** approximately 3–4 hours of meaningful content, not padded travel time.

---

# READ THIS BEFORE RUNNING ANY PROMPT

This is a production sequence, not a one-click game generator. Run the prompts in order, one at a time. Do not paste the whole document into Cursor as one task. Every phase requires inspection, a scoped implementation plan, actual work, tests, visual evidence, a completion report and a handoff.

The project has already progressed through approximately original **Phase 6 / Prompt 7**. The foundational mechanics and systems are substantially built. Your task is to preserve and finish that game—not restart it.

There is one explicit exception: **the existing physical overworld design is to be discarded and rebuilt from scratch.** The current geography, terrain, region placement, settlement layout, environmental geometry, decoration and physical world composition have been judged unacceptable. Do not merely patch, decorate or cosmetically improve the failed world. Replace the physical world design with a professionally planned and authored one. However, preserve the actual game: code, systems, mechanics, data contracts, progression, content IDs, quest logic, skill logic, combat, inventory, equipment, crafting, dungeon/event frameworks, multiplayer/social systems and other functioning gameplay.

The user's instruction authorizes a complete redesign/rebuild of the physical world. It does **not** authorize deleting working mechanics, player data architecture, source code, Rojo mappings, remotes, service APIs, content definitions or unrelated project assets. The agent must distinguish world geometry and world-only presentation from gameplay implementation before deleting anything.

No prompt can guarantee zero failure. This pack reduces risk through explicit scope, staged implementation, backups, approval gates, evidence, regression testing and traceability. Cursor must never claim success for work it did not actually perform or test.

## Project identity and locked creative direction

Forgotten Frontier is a Roblox fantasy adventure MMORPG/RPG with:
- Old-school MMO progression, skills, gathering, crafting, collections and exploration.
- The approachable readability and charm associated with RuneScape and polished Roblox SkyBlock experiences.
- A handcrafted, beautiful, coherent fantasy world with professional composition and a consistent visual language.
- Satisfying short gameplay loops and meaningful longer-term progression.
- Solo-friendly play with worthwhile cooperative multiplayer.
- Cosmetic-first, non-competitive monetization.
- A first public MVP designed around roughly 3–4 hours of meaningful first-playthrough content.

Use RuneScape, Hypixel SkyBlock, World of Warcraft, Guild Wars 2 and high-quality stylized adventure games as broad references for readability, world composition, charm, atmosphere, progression communication and interface usability. Do not copy their maps, distinctive assets, branding, UI artwork, icons, text, names or protected designs. Forgotten Frontier must have its own identity.

## Existing foundations to inspect and preserve

The current project is reported to contain substantial work in:
- Rojo/Git project structure and server/client/shared architecture.
- Player profile, persistence and rejoin foundations.
- Five skills: Combat, Mining, Woodcutting, Fishing and Smithing.
- Skill XP, progression and gathering loops.
- Combat, enemy framework and rewards.
- Inventory, items, equipment and loot foundations.
- Crafting/refining and tool progression foundations.
- Hub and region framework.
- NPC, dialogue, quest, journal and objective framework.
- Dungeon, encounter, boss and regional-event framework.
- Parties, social/player profiles, friends integration where supported, and player-safety foundations.

This list is a starting hypothesis, not proof that every feature is complete. Inspect the actual repository and connected development place. Reuse functioning services and APIs. Add missing content and presentation. Repair actual defects. Do not replace a system simply because it is easier to write a new one.

## Source-of-truth order

1. Latest explicit owner instruction.
2. Latest locked decision register and decision-reconstruction notes. Later explicit decisions supersede earlier ones.
3. Approved Game Design Bible, technical architecture, project rules and existing production documents.
4. `Forgotten_Frontier_MVP_Content_Bible_v0.1.md` for MVP content, except where it conflicts with a higher-priority locked decision.
5. Current repository and connected development Studio place as implementation evidence.
6. Agent assumptions only when all higher sources are silent; label assumptions and do not silently lock consequential decisions.

If documents conflict, report the exact conflict and follow the higher-priority source. Never invent missing historical decision wording. Never rename stable IDs casually.

---

# SHARED OPERATING RULES — INCLUDE WITH EVERY PROMPT

```text
You are the senior cross-disciplinary production team for Forgotten Frontier: technical director, Roblox engineer, environment art director, world/level designer, technical artist, 3D asset curator, content designer, MMO UI/UX designer, animation director, VFX artist, audio designer, economy designer, QA lead and release producer.

PROJECT STATE
The project has already progressed through approximately original Phase 6 / Prompt 7. Preserve existing functional mechanics and foundations. The physical overworld design is explicitly authorized for complete replacement because its geography, terrain and visual composition are unacceptable. Rebuild the physical world, not the game systems.

NON-NEGOTIABLE PRESERVATION BOUNDARY
Preserve functioning source code, service APIs, data schemas, persistence, remotes, content IDs, skill/combat/inventory/crafting/quest/dungeon/event/multiplayer/social mechanics, player progression, security checks, Rojo mappings and project configuration unless a specific verified defect requires a scoped change. Never delete or reset player data architecture. Never overwrite production data. Do not remove scripts merely because they are parented beneath a world model; inspect their purpose and dependencies first. If world objects contain gameplay scripts, migrate/reparent the scripts safely before removing obsolete geometry.

WORLD REBUILD AUTHORIZATION
The owner has explicitly requested that the failed physical world design be scrapped and replaced. You may remove/rebuild obsolete overworld terrain, world-only models, bad region geometry, failed decoration, old physical hub layout and other obsolete physical presentation after you have inventoried them, created a recoverable backup, mapped dependencies and separated gameplay logic from world assets. Preserve stable region/location/resource/NPC/quest/enemy IDs and update their spatial placement references. Do not delete working mechanics or content definitions. Keep an archived rollback copy of the old physical world outside the active playable hierarchy until the new world is accepted.

SAFETY AND CHANGE CONTROL
- Work only in the local development project and development Roblox Studio place.
- Never publish, deploy, change production permissions/settings, spend Robux, purchase assets, enable monetization or use live player data.
- Before destructive work, record Git status, create a named commit/checkpoint where possible, save a Studio place backup, export/archive the old physical world, and write a rollback procedure.
- Never run an unbounded destructive script against Workspace. Use explicit allowlists of world-only containers/instances and verify the target set before deletion.
- Do not delete unknown objects. Classify them first. If uncertain whether an object contains gameplay logic or references, preserve it and report it.
- Do not run two agents concurrently against the same Studio place, scripts, shared registries or world region.
- Never claim an asset was imported, a screenshot captured, a test passed, or a Studio change succeeded unless it actually happened.

IMPLEMENTATION LOOP
For every task: (1) read relevant project documents; (2) inspect current code and live Studio state; (3) produce a bounded plan listing files, services, Studio objects, dependencies and risks; (4) identify any owner approval gate; (5) implement in small reversible batches; (6) run automated and Studio tests; (7) capture actual evidence; (8) update documentation and traceability; (9) report incomplete items honestly; (10) provide a precise next-agent handoff.

ENGINEERING QUALITY
- Extend existing architecture; avoid duplicate systems.
- Keep stable IDs and data-driven registries.
- Keep valuable state server-authoritative. Validate client requests, ownership, distance, state, prerequisites, quantities, cooldowns, rate limits and transaction integrity.
- Preserve current Rojo source-of-truth boundaries. Do not create competing script sources.
- Use strict Luau typing where compatible with the existing project.
- Avoid giant one-shot scripts, blind mass edits and unreviewable generated code.
- Build reusable modules/components rather than one-off implementations.
- Keep performance, memory, streaming and mobile constraints in mind from the beginning.

ASSET AND IP RULES
- Prefer existing good project assets, original assets, verified free Creator Store assets and clearly tracked placeholders.
- Do not spend Robux, purchase assets or access paid packs.
- Treat every imported model/package/plugin/script as untrusted. Inspect descendants, scripts, constraints, textures, mesh dependencies, scale, pivot, collision, performance and permission status before use.
- Do not import executable scripts from random models. Remove/quarantine unexpected scripts unless explicitly required and audited.
- Record asset ID/path, source, creator, permission/licence status, dependencies, intended use, quality rating and replacement status in CONTENT_ASSET_REGISTER.md.
- Never pretend an asset is free, licensed or available without verifying it.
- Avoid mismatched free-model mashups, default-looking Toolbox spam, generic AI-looking geometry, repeated identical props, random scatter and placeholder assets presented as final.

VISUAL QUALITY STANDARD
A feature is not complete because it exists. It must be visually coherent, readable, intentionally composed, appropriately scaled, technically sound and tested from the real player camera. Favor strong silhouettes, clear hierarchy, restrained palettes, believable materials, purposeful negative space, varied forms, controlled asymmetry, polished transitions and handcrafted detail. No arbitrary clutter, noisy procedural spam, generic gradients everywhere, excessive neon, default Roblox-looking interfaces or repeated asset clones.

QUALITY GATES
Do not advance past an approval gate without presenting the requested plans/screenshots and receiving owner approval. When an issue is found, fix it before marking the stage complete. A TODO, placeholder, mockup, file, untested script or agent assertion is not proof of a finished feature.

DOCUMENTATION AND HANDOFF
Maintain and update at minimum:
- PROJECT_STATUS.md
- PROJECT_DECISIONS_AND_ASSUMPTIONS.md
- WORLD_MASTERPLAN.md
- WORLD_LOCATION_MANIFEST.csv
- MVP_CONTENT_TRACEABILITY.csv
- CONTENT_ASSET_REGISTER.md
- POLISH_BACKLOG.md
- KNOWN_ISSUES.md
- TEST_EVIDENCE_INDEX.md
- CHANGELOG.md
- AGENT_HANDOFF.md
Each stage must record what changed, what was tested, evidence paths, known issues, rollback instructions and the exact next step.
```

---

# MASTER EXECUTION ORDER

| Prompt | Stage | Main output | Must wait for |
|---|---|---|---|
| 0 | Project audit, preservation map and rebuild plan | Verified inventory, dependency map, backup and execution plan | Owner approves rebuild plan |
| 1 | New world geography and terrain | Approved masterplan and complete terrain-only overworld | Geography approval before sculpting; terrain approval before dressing |
| 2 | Environment art, architecture and world dressing | Fully built hub, four regions, outpost and dungeon environment | Hub vertical-slice approval before scaling style |
| 3 | MVP content population and world integration | All specified items, nodes, mobs, NPCs, quests, rewards and placements | Content manifest and region environment ready |
| 4 | UI/UX complete redesign and implementation | Cohesive complete MMO interface | Approved UI design system before full implementation |
| 5 | Animation, VFX, audio and game feel | Complete feedback and presentation layer | Feature/content IDs and visual direction stable |
| 6 | Economy, trading, monetization and operations | Secure balanced economy and launch operations | Existing transaction systems audited |
| 7 | Full integration, progression and balance | Coherent end-to-end MVP | Prompts 1–6 complete or explicitly scoped exceptions |
| 8 | Optimization, compatibility, security and beta | Stable release candidate and beta report | Integration gate passed |
| 9 | Publicity, store page and launch operations | Launch-ready marketing and release plan | Release candidate approved |
| 10 | Final independent acceptance audit | Evidence-based MVP sign-off and remaining blockers | All prior prompts complete |

Do not run future prompts early just because an agent claims its current stage is complete. Some work can be prepared in parallel on separate branches (for example marketing research), but never concurrently edit the same project/Studio state.

---

# PROMPT 0 — FORENSIC PROJECT AUDIT, PRESERVATION MAP AND WORLD REBUILD PLAN

**Mode:** Read-only inspection and documentation, except creating backups/checkpoints.  
**Do not modify or delete active world content yet.**

```text
Perform a comprehensive forensic audit of the existing Forgotten Frontier project before the physical world rebuild.

The owner has explicitly authorized replacing the current physical overworld design from scratch while preserving all functioning mechanics and systems. Your job in this prompt is to determine exactly what exists, what is safe to replace, what must be preserved, and how the rebuild can happen without breaking gameplay.

1. READ THE PROJECT SOURCE DOCUMENTS
Locate and read the Game Design Bible, locked decision register, decision reconstruction notes, technical architecture, AGENTS.md, Cursor rules, MVP Content Bible v0.1, previous prompt packs, terrain-only prompt, world rescue pack, roadmap, player data schema, QA checklist and all current handoffs. Record the actual paths and versions. Do not assume filenames or folders; search the repository.

2. REPOSITORY AND SYSTEM AUDIT
Inspect the full Rojo project tree and relevant source files. Identify:
- Server services, shared modules, client controllers and UI components.
- Profile/data persistence and migration/versioning.
- Skills, XP, gathering, resource nodes, fishing, tools and progression.
- Combat, weapons, enemy AI, hit validation, death/respawn and loot.
- Items, inventory, equipment, crafting/refining and recipes.
- NPCs, dialogue, quest state, objectives, journal and rewards.
- Dungeon instances, room flow, boss logic, event framework and reward eligibility.
- Parties, social/profile systems, friend integration, player safety and moderation hooks.
- Remotes, server validation, rate limits, logging, tests and configuration.
- Existing UI, animations, VFX, audio and asset registries.
For each, classify: working and tested; present but unverified; partially implemented; broken; missing; duplicated; or obsolete. Cite concrete files/modules and test evidence.

3. LIVE STUDIO AUDIT
Use the connected Studio MCP against the development place. Inspect Workspace, Terrain, models, folders, spawn locations, region markers, resource/enemy/NPC placements, physical routes, world-only scripts, collision, lighting and camera views. Capture actual top-down, oblique and ground-level screenshots. Do not infer the live place from source code alone.

4. CLASSIFY EVERY WORLD OBJECT
Create a world-object inventory that separates:
A. Physical presentation safe to replace: terrain, failed landscape geometry, decorative models, buildings, roads, props, vegetation, old hub geometry, failed region structures and obsolete world-only presentation.
B. Gameplay objects that must survive or be migrated: resource nodes with IDs/state, NPC interaction anchors, enemy spawn definitions, quest triggers, region/zone volumes, checkpoints, portals, dungeon entry points, spawn points, interactable prompts, scripts, tags, attributes, attachments, collision volumes and references used by code.
C. Unknown objects: anything whose purpose/dependencies are not established. Preserve until understood.
Record object path, class/type, attributes/tags, stable ID, scripts/descendants, references, region, and disposition: preserve, migrate, replace, archive or owner review.

5. DEPENDENCY MAP
Search code for references to Workspace paths, model names, tags, CollectionService tags, attributes, names, object values, coordinates, CFrames, region IDs and world manifests. Determine which systems depend on physical object paths or coordinates. Identify brittle references that must be migrated to stable IDs/registries. Do not rewrite them in this prompt; document exact migration requirements.

6. CURRENT WORLD FAILURE REPORT
Measure current dimensions, region positions, footprint, elevation, route distances, travel times and terrain/material issues. Record what is visibly wrong: artificial geometry, scale, spacing, gaps, poor hub composition, empty areas, poor transitions, repeated forms, water defects, bad routes, clutter, asset mismatch and camera problems. Include actual screenshots and coordinate evidence.

7. PRESERVATION AND BACKUP PLAN
- Record Git status and current branch.
- Create a checkpoint commit only if the working tree is understood; do not silently commit unrelated changes.
- Save a separate Studio place backup.
- Export/archive the current physical world into a clearly named, inactive archive outside the playable Workspace hierarchy.
- Preserve a mapping from old stable gameplay IDs to their future world placements.
- Write exact rollback instructions.
Do not delete the current physical world in this prompt.

8. REBUILD PLAN
Produce a detailed staged plan for replacing the physical world. Identify which world-only containers/instances can be removed, which gameplay objects must be migrated, which scripts need path updates, which IDs remain stable, and the order of operations. Include risks and tests.

REQUIRED DELIVERABLES
- PROJECT_FORENSIC_AUDIT.md
- EXISTING_SYSTEMS_STATUS.csv
- WORLD_OBJECT_PRESERVATION_INVENTORY.csv
- WORLD_DEPENDENCY_MAP.md
- CURRENT_WORLD_FAILURE_REPORT.md
- WORLD_REBUILD_DELETION_ALLOWLIST.csv
- WORLD_REBUILD_ROLLBACK_PLAN.md
- PROMPT_SEQUENCE_STATUS.md
- updated PROJECT_STATUS.md and AGENT_HANDOFF.md

STOP CONDITION
Do not delete, replace or move active world geometry yet. Present the audit, exact deletion allowlist, preservation/migration map and rollback plan. Stop for owner approval of the physical-world replacement plan. Do not ask whether the user still wants the world rebuilt; that instruction is already explicit. Ask only about genuine unresolved conflicts or ambiguous objects that could contain gameplay logic.
```

**Owner gate:** Review the object allowlist and dependency map. Approve the physical world replacement plan. This is the one destructive scope explicitly authorized, but the agent must still show what it will remove and how it protects mechanics.

---

# PROMPT 1 — REBUILD WORLD GEOGRAPHY AND TERRAIN FROM ZERO

**Mode:** Destructive physical-world rebuild, strictly limited to approved world-only targets and migrated gameplay anchors.  
**Terrain only:** No decoration, buildings, foliage, props or asset dressing.

```text
Build the new Forgotten Frontier overworld geography and terrain from scratch using the approved world masterplan. The existing physical world design has failed and must not be cosmetically patched. Use the approved deletion allowlist from Prompt 0. Preserve all mechanics, IDs, services, scripts, progression and player data.

A. SAFE WORLD REPLACEMENT
- Verify the backup, rollback archive and approved deletion allowlist.
- Archive old physical geometry outside the active hierarchy.
- Migrate gameplay anchors and stable IDs into a clean world manifest/registry before removing their old parents.
- Update brittle Workspace references to stable IDs/registries where necessary, with compatibility tests.
- Remove only allowlisted obsolete physical geometry. Never run a blanket Workspace clear.
- Create a clean, organized world hierarchy with separate folders/models for terrain, landmarks placeholders, gameplay anchors, resource placements, NPC placements, enemy spawn zones, routes, region volumes and future decoration zones.

B. GEOGRAPHIC PLAN
Use the established world: Frontier Haven; Greenveil Woods; Ironridge Pass; Forgotten Ruins; Ashenwilds; Wayfarer's Rest; and separate Hollow Sanctum instance. Keep the four major regions and their approved subareas. Preserve all locked names, lore and content identities.

Initial scale guidance: overall playable envelope around 3,500–4,500 studs wide × 3,000–4,000 deep. Approximate planning footprints: Haven 450×550; Greenveil 800×1,000; Ironridge 850×1,000; Ruins 800×850; Ashenwilds 750×900; Wayfarer's Rest 200×250; Hollow Sanctum separate instance around 500×700. These are not rectangular build plots. Refine based on topography, player movement and travel-time tests. Document any material deviation.

Geographic relationships:
- Frontier Haven: south/central safe starting hub.
- Greenveil Woods: west/northwest woodland and fishing region.
- Ironridge Pass: east mountainous mining region.
- Forgotten Ruins: central/north ancient exploration and combat region.
- Ashenwilds: far north dangerous endgame region and dungeon approach.
- Wayfarer's Rest: logical wilderness crossroads/outpost.
- Hollow Sanctum: separate dungeon instance.
Do not arrange regions as isolated rectangles, disconnected islands or a single straight corridor. Use irregular natural boundaries and meaningful transitions.

C. WORLD TERRAIN DESIGN
Sculpt broad-to-fine, not noise-first:
1. Macro landmass, world silhouette, major ridges, valleys, watersheds, plateaus, basins and elevation bands.
2. Region-scale hills, slopes, escarpments, ravines, shelves, spurs, saddles, clearings and mountain massifs.
3. Subarea forms, natural route corridors, traversable shelves, switchbacks, shoreline profiles and cave volumes.
4. Fine terrain transitions, erosion, ground undulation and surface material blending.
Avoid giant flat plates, square pits, identical hills, repeated cones, grid layouts, abrupt height jumps, noisy random terrain and arbitrary isolated formations. Large landforms must have geological logic: ridges connect, valleys sit between high ground, streams descend, lakes occupy basins and cliffs have supporting mass.

D. SUBAREA TERRAIN IDENTITIES
Greenveil Woods:
- Outerwood: gentle rolling woodland floor, shallow stream cuts, broad clearings and a gradual transition from Haven.
- Deepwood: deeper hollows, higher ridges, narrower valleys, winding passages and elevated sightlines.
- Silvermere Lake: irregular lake basin, coves/inlets, shallow accessible fishing shelves, deeper floor, plausible feeder/outflow streams and natural banks—not a rectangular water pit.
- Ancient Grove: sheltered or raised/sunken irregular basin with a distinctive natural focal landform and clear approach.

Ironridge Pass:
- Lower Pass: rising foothill valley, natural mountain gate approach and broad traversable routes.
- Old Mines: believable excavated basin/cut with shelves and terrain pads for future mine structures.
- Upper Ridge: strong ridgeline, switchbacks, saddles, overlooks and safe broad traversable shelves.
- Deep Veins: enclosed bowl/ravine and cave/mine transition with connected chambers and safe circulation.

Forgotten Ruins:
- Broken Causeway: eroded approach across a ravine or drainage valley; provide safe terrain approaches for a future bridge/causeway.
- Sunken Temple: irregular eroded basin with multiple height bands, not a perfect crater or square hole.
- Forgotten Library: distinct elevated/sheltered terrace with stable future building footprint and meaningful approaches.
- Hollow Depths: connected subterranean cleft/chambers with varied scale, walkable floors and a return route; not repeated square rooms.

Ashenwilds:
- Ashen Trail: exposed dry approach with ridges, gullies and deliberate sightlines.
- Ember Caves: connected volcanic/heat-fractured chambers with varied profiles and readable traversal.
- Cindered Grove: distinctive scorched basin/plateau with a strong natural landform.
- Shattered Basin: large fractured valley/basin with readable event-arena footprint, multiple approaches and safe return route.

Frontier Haven: sheltered, gently sloping settlement shelf/valley with enough walkable ground for the established hub districts, natural waterfront, clear regional exits and terrain shoulders that frame the town. Keep service areas traversable and leave appropriate future building pads without flattening the entire landscape.

Wayfarer's Rest: compact crossroads on a natural saddle, sheltered valley junction or route shelf. Provide a stable central future outpost footprint and legible branching routes.

Hollow Sanctum: separate instance terrain plan with varied chambers, passages, miniboss area and final boss arena; ensure player rig/camera fit.

E. WATER AND DRAINAGE
Treat water as geography. Create natural shorelines, riverbeds, streams, lake floors, depth transitions and plausible drainage. Rivers follow low ground. Waterfalls have upstream catchment and downstream basin. No bathtub walls, square cuts, floating water or streams flowing uphill. Test water access and player movement.

F. ROUTES AND PLAYABILITY
Create primary and secondary routes, loops, shortcuts, overlooks, safe returns and deliberate dead ends only when they lead to intended content. Starting width guidance: main roads 18–28 studs, regional trails 12–18, narrow optional trails 8–12, then validate against real avatars/camera. Widen at junctions and encounters. Use switchbacks and natural ramps rather than huge vertical ramps or tiny ledges.

Measure actual travel times using current walk/sprint speeds. Targets: crossing Haven 30–60 sec; hub to nearest activity 30–60 sec; subarea crossing 1–2 min; complete region primary route 5–8 min; Haven to Wayfarer's Rest 2–3 min; initial Haven-to-Ashenwilds 3–5 min; regional loop 10–15 min. Do not pad playtime with empty distance.

G. MATERIAL LANGUAGE
Use a restrained terrain palette consistent with region geology: natural grass/soil in Haven; woodland soil, grass, damp earth and rock in Greenveil; slate/stone/gravel/mineral rock in Ironridge; weathered earth/stone and exposed rock in Ruins; ash, charcoal, scorched earth and volcanic rock in Ashenwilds. Transitions follow landforms/drainage, not straight biome borders. No pixel-noise material spam.

H. TERRAIN-ONLY SCOPE
Do not add trees, bushes, flowers, grass clump assets, decorative rocks/boulders as props, buildings, ruins architecture, bridges as finished structures, fences, carts, furniture, signs, NPCs, enemies, resource nodes, camps, lanterns, VFX, particles, decorative lighting or environmental clutter. Large natural rock landforms sculpted directly into terrain are allowed. Temporary unobtrusive scale markers only.

I. BUILD AND REVIEW GATES
1. Publish dimensioned top-down plan, coordinate convention, elevation plan, water/drainage plan and route matrix before sculpting.
2. Build macro landmass and capture top-down/oblique/ground-level Studio screenshots. Stop for owner review.
3. Sculpt region-level terrain in controlled sections and capture evidence.
4. Complete paths, shorelines, caves and route traversal.
5. Perform terrain QA and fix defects.

REQUIRED DELIVERABLES
WORLD_MASTERPLAN.md; WORLD_LOCATION_MANIFEST.csv; WORLD_ELEVATION_AND_TERRAIN_SPEC.md; WORLD_ROUTE_AND_TRAVERSAL_MATRIX.csv; WORLD_WATER_AND_DRAINAGE_PLAN.md; TERRAIN_QA_REPORT.md; TERRAIN_CHANGELOG.md; TERRAIN_SCREENSHOT_INDEX.md; TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md; updated dependency mappings and PROJECT_STATUS.md.

Acceptance: the world must be compelling as empty geography. It must read as one connected, naturally designed world, with distinct region silhouettes, correct scale, traversable routes, believable water and no obvious geometric plots. Test routes in Studio. Capture actual screenshots. Do not proceed to decoration until owner accepts the terrain.
```

**Owner gate:** Approve the top-down geography and macro terrain before detailed sculpting; approve the finished empty terrain before Prompt 2.

---

# PROMPT 2 — PROFESSIONAL ENVIRONMENT ART, ARCHITECTURE AND WORLD DRESSING

**Objective:** Turn the approved terrain into a beautiful, cohesive, inhabited fantasy MMORPG world. This is not a scatter-assets task. Build a deliberate art-directed environment.

```text
Create the complete physical environment of Forgotten Frontier on the approved terrain. Do not alter the approved geography or region positions casually. Do not rebuild mechanics. Preserve all gameplay anchors and stable IDs. The world should feel like a professionally art-directed fantasy MMO, with the readability and charm of classic RuneScape and polished Roblox SkyBlock, but a distinctive original identity.

1. ART DIRECTION PACKAGE — BEFORE BUILDING
Create a visual art bible containing:
- Core visual thesis and mood words.
- Shape language: friendly readable silhouettes in Haven/Greenveil; rugged angular geology in Ironridge; eroded monumental forms in Ruins; fractured aggressive silhouettes in Ashenwilds.
- Proportion standards for doors, windows, floors, stairs, railings, props, NPC interaction distances and player-scale landmarks.
- Material palette with exact material/color/roughness rules where available.
- Lighting and atmosphere intent per region.
- Architectural language and modular kit rules.
- Vegetation/rock/prop density principles.
- Asset style compatibility rules.
- Screenshot references and a written explanation of what each reference teaches.
- Performance budgets for meshes, textures, parts, lights, particles and draw distance.
Do not start by importing dozens of unrelated assets.

2. REFERENCE AND ASSET RESEARCH
Research Roblox Creator Store/Toolbox and permitted public asset sources. For every candidate asset inspect preview, creator, asset ID, permission/usage terms, dependencies, scale, pivot, mesh quality, texture quality, scripts, part count, collision, LOD and style compatibility. Prefer coherent asset families/packs. Do not use paid assets, spend Robux or assume licensing. Do not blindly import free models. Quarantine suspicious scripts. Build a curated shortlist and show it before bulk integration.

3. MODULAR ASSET KIT
Create or curate reusable kits for:
- Haven architecture: foundations, wall modules, corners, door/window variants, roof modules, beams, supports, stairs, railings, chimneys, awnings, shopfronts, signs and interior pieces.
- Greenveil: multiple tree silhouettes, canopy sizes, trunk forms, fallen trees, roots, ferns, bushes, ground plants, flowers, mushrooms, logs, natural stones, stream bank pieces and woodland props.
- Ironridge: rock/cliff modules where mesh support is needed, mine timber supports, rails, carts, ore containers, ladders, lifts, mining equipment, cave formations and mountain props.
- Ruins: column families, broken columns, arches, lintels, wall modules, stairs, carved stone trims, statues, reliefs, rubble sets, library pieces, temple pieces and underground props.
- Ashenwilds: scorched trees, dead roots, volcanic rocks, cracked ground accents, cave formations, ruined expedition props and restrained ember-themed assets.
- Wayfarer's Rest: compact shelter/outpost kit, supply props, signposts and travel markers.
- Hollow Sanctum: coherent ancient subterranean architecture kit, doors/seals, chamber trims, boss arena set pieces and forge props.
- Common prop kit: crates, barrels, sacks, tools, lanterns, ropes, baskets, benches, tables, containers, carts, books, papers, banners, fences and small storytelling details.

4. BUILD FRONTIER HAVEN AS A COMPLETE VERTICAL SLICE FIRST
Do not dress all regions simultaneously. Build Haven to final quality first and request approval. It must include all established service districts and planned NPC/shop locations from the content bible and locked decisions. Design a coherent town layout with:
- Memorable arrival reveal and clear central orientation.
- Main plaza with deliberate focal hierarchy and player circulation.
- Blacksmith/Smithing area with believable work zone and readable entrance.
- Adventurer's Hall/quest board area.
- Marketplace/merchant frontage.
- Storage/banking location.
- Fishing waterfront/docks integrated with the approved shoreline.
- Residential/service streets, courtyards and small alleys.
- Distinct rooflines, varied footprints, building heights and facade rhythm.
- Interior spaces where gameplay requires them; do not create inaccessible fake doors for important services.
- NPC staging areas and clear interaction space.
- Signs and environmental wayfinding.
- Layered dressing: foreground framing, midground activity, background silhouettes, controlled prop clusters and meaningful negative space.
Avoid identical houses, repeated roof assets, floating props, random barrels, overdecorated clutter, flat facades and perfectly symmetrical streets.

Haven quality gate: capture arrival view, plaza, every district, major building exterior/interior, waterfront, night/day lighting and actual player-height walkthrough. Get approval before propagating the visual language.

5. REGION ENVIRONMENT PRODUCTION
Dress each named subarea with a distinct and purposeful asset composition. Do not treat a region as one repeated asset set.

GREENVEIL WOODS
- Outerwood: varied tree species/ages/heights, layered canopy, open sightlines, forest floor, fallen timber, roots, ferns, shrubs, flowers in controlled patches, rocks, path edges, gathering clearings and first enemy encounter spaces.
- Deepwood: denser but navigable canopy, stronger foreground/midground/background layering, ancient tree forms, winding roots, sheltered hollows, distinct clearings, subtle ruins/camps and optional discovery nooks.
- Silvermere Lake: detailed shoreline, varied bank materials, shallow water edges, reeds/shore plants, fishing docks/platforms where specified, small boats/props only where useful, underwater readability and strong vista composition.
- Ancient Grove: memorable hero landmark, unique vegetation silhouette, old stone/wood elements, controlled focal composition, elite encounter arena and discovery details.

IRONRIDGE PASS
- Lower Pass: mountain gate/approach, miner camp, switchback route dressing, ore cart, trail markers and readable gathering clearings.
- Old Mines: main shaft, sorting room, collapsed tunnel, lift, tool store, supports, rails, carts, ore staging, lamps, believable mining workflow and enemy spaces.
- Upper Ridge: broken bridge location, lookout, ruined watch post, exposed mineral seam, wind-exposed dressing and safe route edges.
- Deep Veins: crystal chamber, old lift station, water seep, collapsed rail, mine props, mineral formations and cave atmosphere.

FORGOTTEN RUINS
- Broken Causeway: ancient crossing architecture, broken spans, supports, carved stones and safe route cues.
- Sunken Temple: monumental but readable temple architecture integrated into basin geometry, columns, stairs, walls, statues, carvings, puzzle surfaces and encounter staging.
- Forgotten Library: shelves, desks, scrolls/books, research props, expedition evidence, readable interior layout and strong architectural identity.
- Hollow Depths: subterranean architecture, chambers, ancient mechanisms, environmental clues, controlled rubble, puzzle props and distinct room silhouettes.

ASHENWILDS
- Ashen Trail: expedition remains, scorched ground dressing, route markers, broken equipment and sparse hardy vegetation.
- Ember Caves: volcanic cave assets, mineral seams, cave formations, heat-source props and chamber identity.
- Cindered Grove: burnt ancient vegetation/landmark, stone ring or other approved bible feature, event/elite staging and carefully placed story clues.
- Shattered Basin: dramatic event arena, boss-readable space, approach routes, boundary landmarks, expedition remnants and dungeon approach.

WAYFARER'S REST
Build the complete compact outpost on its approved terrain footprint: shelter, supply/service area, readable route branches, NPC/interaction staging, storage/props and distinctive identity. It must feel like a useful crossroads, not a random campsite.

HOLLOW SANCTUM
Build the dungeon's room-by-room environment kit around the approved dungeon flow. Each room must have a unique silhouette, readable combat floor, clear navigation, encounter space, transition and visual story. Do not let decoration obstruct boss telegraphs or camera movement.

6. ENVIRONMENTAL STORYTELLING
Place purposeful evidence of past events and current activity: abandoned expedition supplies, mining records, broken tools, old camps, damaged structures, traces of corruption, readable clues and lore locations specified by the bible. Every cluster should communicate something. Do not scatter unrelated props just to increase density.

7. ASSET PLACEMENT AND COMPOSITION RULES
- Use deliberate clusters with varied scale and orientation.
- Avoid equal spacing, identical rotations and repeated copy/paste patterns.
- Maintain clear player routes and gathering/combat spaces.
- Use foreground framing and distant silhouettes to create depth.
- Avoid blocking critical sightlines to landmarks, enemies, resources or NPCs.
- Ensure props sit on terrain, have correct pivots and believable contact shadows.
- Avoid floating, clipping, z-fighting, intersecting geometry and impossible structural support.
- Use density gradients: dense where appropriate, open where navigation/combat/view requires it.
- Use hero assets sparingly and place them where they create memorable focal points.
- Ensure every region has unique landmarks visible from useful distances.

8. LIGHTING AND ATMOSPHERE
After geometry and asset composition are stable, establish a coherent global lighting baseline and controlled regional variation. Use atmosphere, color grading, fog, sun direction and local lights deliberately. Do not hide poor geometry with fog or bloom. Ensure night/dark areas remain playable. Avoid excessive neon, oversaturated colour and high-cost shadow lights. Keep critical gameplay cues readable.

9. PERFORMANCE AND TECHNICAL ART
- Set reasonable collision fidelity and CanCollide/CanQuery/CanTouch intentionally.
- Use anchored/static geometry appropriately.
- Use mesh/texture sizes appropriate to viewing distance.
- Use LOD/streaming strategy where supported.
- Avoid excessive unique meshes, transparent overdraw, too many dynamic lights and high-part-count models.
- Check mobile performance throughout.
- Keep all world-only art separate from gameplay logic and stable anchors.

10. DELIVERABLES
- WORLD_ART_BIBLE.md
- WORLD_REFERENCE_BOARD.md
- CONTENT_ASSET_REGISTER.md
- ENVIRONMENT_KIT_CATALOG.csv
- HUB_VERTICAL_SLICE_REPORT.md
- REGION_ENVIRONMENT_COMPLETION_MATRIX.csv
- ENVIRONMENTAL_STORYTELLING_REGISTER.csv
- LIGHTING_AND_MATERIAL_GUIDE.md
- ENVIRONMENT_PERFORMANCE_REPORT.md
- ENVIRONMENT_QA_REPORT.md
- actual Studio screenshot/video evidence index
- updated TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md and WORLD_LOCATION_MANIFEST.csv

Acceptance: Haven and each region must look intentionally art-directed from ground-level player views and overview shots. No empty placeholder expanses, random asset piles, repeated copy-paste layouts, generic blocky trees as the only foliage, disconnected asset styles or obvious unfinished districts. Do not mark a region complete until its screenshots and traversal review pass.
```

**Owner gate:** Approve Frontier Haven as the visual vertical slice before the agent builds the full style across every region. Then review each region's representative views.

---

# PROMPT 3 — IMPLEMENT AND PLACE THE COMPLETE MVP CONTENT BIBLE

**Objective:** Ensure every specified item, resource, enemy, NPC, quest, recipe, reward, discovery, event and dungeon element exists in the actual game and is correctly placed in the new world.

```text
Implement the complete agreed MVP content specification from Forgotten_Frontier_MVP_Content_Bible_v0.1.md using the existing game systems. The physical world has been rebuilt; now connect the full content roster to the new world. This is primarily content authoring, data configuration, placement and integration—not foundational engine rewrites.

1. SPECIFICATION RECONCILIATION
- Read the complete Content Bible, decision register, game design bible, current registries and implementation.
- Generate a row-by-row content inventory with stable IDs, names, tier, source/location, requirements, outputs/rewards, dependencies, UI hooks, world placement and status.
- Resolve conflicts by source-of-truth order. Flag missing values instead of inventing them silently.
- Create `MVP_CONTENT_BUILD_SPEC.md`, `MVP_CONTENT_TRACEABILITY.csv` and `CONTENT_GAP_MATRIX.csv`.

2. FIVE SKILLS / FOUR TIERS
Complete the actual progression and content for Combat, Mining, Woodcutting, Fishing and Smithing. Preserve existing skill engines and XP APIs. For each skill implement the bible's exact tier roster, unlocks, requirements, tools, nodes/catches/enemy targets, XP, yields, recipes, quests and rewards. Verify the tier progression is reachable and connected to the world. Do not create five inconsistent one-off progression systems.

3. ITEMS, MATERIALS AND EQUIPMENT
Implement all canonical items and materials from the bible, including raw resources, refined components, consumables, tools, weapons, armour, accessories, relics, dungeon materials and upgrade ingredients. Every item needs:
- Stable ID and canonical display name.
- Tier/rarity/category and stackability rules.
- Icon/asset reference or tracked placeholder.
- Tooltip description and relevant stats.
- Source/acquisition and use/sink.
- Recipe/drop/quest/reward references.
- Inventory/equipment/bank/trade compatibility as intended.
- Sell/value rules consistent with economy design.
- Localization-ready text keys where the project supports them.
No orphan items, duplicate IDs, impossible recipes or items with no intended source/use unless deliberately documented.

4. RESOURCES AND GATHERING PLACEMENT
Place every resource node type in its correct approved subareas and tier. Include respawn behavior, interaction range, depletion feedback, server authority, XP/yields, tool requirements, node visuals, collision and spawn density. Ensure nodes do not block paths, NPCs, combat arenas or camera. Test gathering loops and contested multiplayer behavior.

5. FISHING
Implement all fish species, fishing spots, water locations, bait requirements, tier availability, bite/catch loop, rarity, XP, yield, audio/VFX/UI feedback and quest/commission hooks. Ensure fish availability matches the Content Bible and water geometry. Test fishing from intended shore/dock positions.

6. CRAFTING AND SMITHING
Implement all recipes, ingredients, outputs, unlock requirements, stations, processing durations if applicable, XP, costs and recipe discovery. Validate every recipe graph. Ensure all required components can be obtained and no required progression is blocked by a circular dependency or impossible drop.

7. ENEMY ROSTER AND PLACEMENT
Implement every ordinary enemy and elite from the bible with correct regional placement, level/difficulty, health/damage, behavior, telegraphs, attack windows, rewards and drops. Existing enemy AI framework should be reused. Each enemy needs readable idle/patrol/notice/approach/wind-up/attack/recovery/hit/defeat states. Elites need distinct readable patterns. Ensure spawn density, leash boundaries, respawn, multiplayer attribution and anti-exploit reward validation.

8. NPCS AND WORLD INTERACTIONS
Place the full named NPC roster in correct districts/regions. Implement appearance/rig, idle behavior, interaction prompt, dialogue, quest offers/turn-ins, shop/service functions, schedules if specified, and safe navigation. Use stable NPC IDs and placement registry. Do not let NPCs block player paths or overlap each other.

9. QUESTS AND COMMISSIONS
Implement all main story quests, skill quests, side quests, dungeon quests and repeatable commission templates from the bible. Every quest must have clear prerequisites, objectives, target references, progress tracking, dialogue, rewards, failure/abandon/repeat rules where applicable, journal/tracker presentation and persistence. Verify objectives resolve to actual placed objects/locations and that all rewards are granted exactly once. Main story must not require maxing all skills or relying on an extremely rare random drop.

10. DISCOVERIES AND COLLECTIONS
Implement all named landmarks, hidden locations, lore fragments, expedition evidence, bestiary entries, achievements, titles, collection records and secrets specified by the bible. Give each a real location, interaction or discovery trigger, feedback, persistence and reward where appropriate. Avoid invisible arbitrary trigger boxes with no environmental clue.

11. REGIONAL EVENT AND BOSS
Implement the Blightwood Colossus event in Shattered Basin as specified: warning/arrival, phase progression, readable attacks, safe zones, adds/objectives, eligible contribution, guaranteed regional cache and chance rewards. Ensure rewards are server-authoritative, eligibility is fair, the event can recur without daily attendance pressure, and event state cleans up correctly.

12. HOLLOW SANCTUM DUNGEON
Complete the separate instanced dungeon with the specified rooms, encounter order, puzzles/mechanisms, miniboss/final boss, checkpoints/resets, solo/flexible party support, rewards, first-clear cache, repeatable loot, dungeon quest hooks and exit/return flow. Keep boss telegraphs visible and combat areas readable. Test disconnects, party departure, death, reset, failed entry and reward duplication.

13. CONTENT PLACEMENT VALIDATION
For every record verify its physical location, stable ID, region/subarea, accessibility, intended tier, proximity to relevant routes/NPCs, and interaction/collision. Ensure all intended content is reachable and no content is accidentally hidden behind geometry or decorative props.

14. END-TO-END CONTENT PROOF
Run targeted tests for each content type and a structured fresh-profile route. Verify content IDs, reward amounts, unlocks, drops, quest state and persistence. Use test profiles only.

DELIVERABLES
MVP_CONTENT_BUILD_SPEC.md; MVP_CONTENT_TRACEABILITY.csv; CONTENT_GAP_MATRIX.csv; ITEM_CATALOG.csv; RECIPE_CATALOG.csv; RESOURCE_PLACEMENT_REGISTER.csv; ENEMY_ROSTER_AND_SPAWN_REGISTER.csv; NPC_AND_DIALOGUE_REGISTER.csv; QUEST_TRACEABILITY.csv; DISCOVERY_AND_COLLECTION_REGISTER.csv; DUNGEON_CONTENT_CHECKLIST.md; EVENT_CONTENT_CHECKLIST.md; CONTENT_INTEGRATION_TEST_REPORT.md; updated asset register, project status and handoff.

Acceptance: every MVP Bible record is either implemented and tested or explicitly listed as a blocker with evidence and owner decision required. No silent omissions. No duplicate engines. No unreachable recipes, orphan rewards or broken world references.
```

---

# PROMPT 4 — COMPLETE MMO UI/UX REDESIGN AND IMPLEMENTATION

**Objective:** Replace placeholder/AI-looking UI with a polished, coherent, tactile, readable fantasy MMO interface inspired by classic MMO information design and modern Roblox usability.

```text
Audit and redesign the entire Forgotten Frontier UI/UX. Preserve gameplay logic and service APIs. Replace poor presentation systematically. Do not simply reskin existing frames with gradients and rounded rectangles. Build a coherent design system and implement every MVP screen/state/interaction.

1. UX AUDIT
Inventory all existing screens, components, input bindings, navigation paths, modal flows, responsive states, empty/loading/error states and controller/mobile support. Capture screenshots. Identify visual defects, duplicate patterns, inaccessible flows and missing screens. Map each UI to the actual gameplay system and data source.

2. DESIGN SYSTEM
Create a UI art bible with:
- Fantasy MMO visual thesis: warm parchment, dark timber/stone, restrained brass/bronze accents, readable neutral panels and selective region/rarity colours.
- Typography hierarchy: display headings, section headings, body, labels, numeric values, tooltips and compact metadata. Choose readable Roblox-supported fonts; avoid too many typefaces.
- Spacing/grid rules, panel sizes, safe margins, alignment, icon sizing and responsive breakpoints.
- Surface/material language: parchment, leather, carved wood, dark iron/stone, subtle borders and restrained texture.
- Button hierarchy: primary, secondary, destructive, disabled, hover, pressed, focused and loading.
- Input fields, tabs, list rows, item slots, progress bars, badges, tooltips, notifications, modal and confirmation patterns.
- Rarity and tier colour system with contrast/accessibility rules.
- Motion principles and interaction timing.
- Icon style: consistent silhouette, stroke/filled approach, legibility at small sizes.
- Sound/animation hooks and reduced-motion/accessibility options where feasible.
Avoid generic SaaS dashboard design, excessive rounded cards, random gradients, emoji icons, inconsistent shadows, tiny text, unnecessary glassmorphism, neon borders and clutter.

3. GLOBAL HUD
Design and implement a compact but information-rich MMO HUD:
- Player health/resource/status where applicable.
- Current level/XP and clear progress feedback.
- Currency display.
- Skill/quick access indicators as appropriate.
- Quest tracker with concise objectives and pin/collapse behavior.
- Interaction prompts that are clear but not intrusive.
- Notifications for XP, loot, quest progress, unlocks and important events.
- Minimap/world navigation if included in approved design.
- Party status when grouped.
- Contextual action feedback.
Keep the world visible. Do not fill the screen with permanent panels.

4. INVENTORY AND EQUIPMENT
Implement polished inventory with:
- Grid/list presentation as appropriate, consistent slots and item icons.
- Stack counts, rarity/tier treatment, selection and hover/focus states.
- Item tooltip with name, rarity, type, tier, stats, description, source/uses where appropriate.
- Sorting/filtering/search if in MVP scope.
- Drag/drop or controller/touch-compatible selection where supported.
- Equip/unequip, consume, split, discard/sell where permitted, compare and confirmation flows.
- Equipment paper-doll/slot layout with clear stats and requirements.
- Full inventory, invalid action, locked slot, loading and empty states.
- Clear visual feedback for upgrades and newly acquired items.

5. SKILLS AND PROGRESSION
Create consistent skill pages for Combat, Mining, Woodcutting, Fishing and Smithing. Each should show level, XP progress, next level, unlocks, tier status, relevant tools/resources/recipes and locked requirements. Avoid five unrelated screen styles. Use clear progression trees/lists without hiding essential requirements.

6. QUESTS, JOURNAL AND DIALOGUE
Implement quest journal with main/side/skill/dungeon/commission categories, states, objectives, rewards, tracking and completion history. Dialogue UI must support speaker identity, readable text, choices, quest actions and service actions. Provide clear objective updates and tracked quest presentation.

7. CRAFTING, SMITHING AND RESOURCE INTERACTION
Crafting screens must clearly show recipe, ingredient quantities, missing materials, output, station requirement, XP/reward and confirmation. Gathering progress/interaction UI must be readable at a glance and not obscure the node or threat. Fishing feedback should communicate bite/catch state clearly.

8. SOCIAL AND MULTIPLAYER UI
Integrate party roster, invitations, ready/entry state, member health/status if appropriate, friend/profile surfaces, trade interface if supported, player inspection and safety controls (mute/block/report) with confirmation and privacy rules. Preserve existing social backend and safety boundaries. Do not expose private profile data.

9. WORLD MAP AND NAVIGATION
If the approved design includes map/minimap, create a legible world map using actual approved region geometry and location IDs. Show discovered/undiscovered landmarks, player position, quest targets and route hints without revealing secrets prematurely. Ensure map art matches the rebuilt world rather than old coordinates.

10. SETTINGS, ACCESSIBILITY AND SYSTEM STATES
Implement audio/music/SFX sliders, camera/control settings if supported, graphics/accessibility options, UI scale where possible, confirmation preferences, notifications and control hints. Include loading, error, offline/reconnect, empty, locked, unavailable and success states. Ensure important information is not communicated by colour alone.

11. INPUT AND RESPONSIVENESS
Test PC keyboard/mouse, touch/mobile and controller where supported. Use safe areas, appropriate touch target sizes, focus navigation, text scaling and responsive layout. Avoid clipped panels, overlapping buttons, hover-only functionality and tiny labels. Test different aspect ratios.

12. POLISH
Use subtle intentional motion: panel open/close, hover/press, tab transitions, item selection, reward reveals and progress updates. Motion should be fast, consistent and skippable/reduced where appropriate. Avoid excessive bounce, overshoot or constant animation.

DELIVERABLES
UI_UX_AUDIT.md; UI_ART_BIBLE.md; UI_SCREEN_INVENTORY.csv; UI_COMPONENT_CATALOG.md; UI_STATE_AND_FLOW_MAP.md; UI_RESPONSIVE_TEST_MATRIX.csv; UI_ACCESSIBILITY_REPORT.md; UI_VISUAL_QA_REPORT.md; before/after Studio screenshots; updated project status and handoff.

Acceptance: every MVP system has a coherent, polished, usable interface. No placeholder labels, dead buttons, fake data, clipped layouts, inconsistent icon families or screens that only work with mouse hover. All buttons must perform real actions and all displayed data must come from actual systems.
```

**Owner gate:** Approve the design system and representative HUD, inventory, skill and quest screens before applying it to every interface.

---

# PROMPT 5 — ANIMATIONS, VFX, AUDIO AND MOMENT-TO-MOMENT GAME FEEL

**Objective:** Make every action feel responsive, readable, satisfying and cohesive. Avoid adding effects that obscure gameplay or harm performance.

```text
Complete the animation, VFX, sound and game-feel layer across Forgotten Frontier. Preserve gameplay timing and hit validation. Effects must communicate real gameplay state, not replace it.

1. ANIMATION INVENTORY AND STYLE GUIDE
Audit player, NPC, enemy, boss, resource, UI and environment animation needs. Create an animation style guide covering body language, timing, anticipation, follow-through, recovery, weight, scale, loop rules and consistency. Use compatible Roblox rigs and animation priorities. Verify ownership/permissions for imported animation packs. Do not assume an animation is available or licensed without checking.

2. PLAYER LOCOMOTION
Implement/curate polished idle, walk, run, sprint if present, jump, fall, land, turn, swim and relevant movement states. Ensure transitions blend naturally and do not fight the default Animate controller. Test different avatar scaling and network replication.

3. GATHERING AND CRAFTING
Create distinct readable actions for mining, woodcutting, fishing, Smithing/refining and crafting. Include anticipation, contact, tool follow-through, recovery and success/failure response. Sync animation markers with server-authoritative progress without making the client authoritative. Add node hit/depletion and catch feedback.

4. COMBAT
For every weapon/action type in the actual game implement or curate idle/combat stance, attack anticipation, strike, recovery, hit reaction, block/dodge if supported, casting if supported, defeat and respawn. Timing must align with hit windows and attack telegraphs. Ensure animations do not visually imply a hit when server validation rejects it. Avoid overly long lockouts and unreadable overlapping motion.

5. NPC AND ENEMY ANIMATION
NPCs: idle variations, work/service loops where relevant, greeting/turning, dialogue gestures and movement if used. Enemies: idle, patrol, notice, approach, wind-up, attack, recovery, hit, stagger, defeat and special elite/boss patterns. Each enemy archetype should communicate its behavior clearly. Boss phases need unique, readable animation language.

6. VFX CATALOG
Create restrained reusable effects for:
- Resource hit, crack/progress, depletion and respawn.
- Rare resource discovery and tier-specific gathering feedback.
- XP gain, level-up, skill unlock and achievement.
- Item pickup, rare loot, equipment upgrade and crafting completion.
- Fishing bite, catch and rare catch.
- Weapon impact, enemy hit, defeat, status effect and ability impact.
- Enemy telegraphs, elite spawn, boss phase changes, event warning and safe-zone markers.
- Dungeon seal/mechanism activation, room clear and completion.
- Quest accepted, progress, completion and reward.
Use a coherent effect language, appropriate scale and duration. Avoid screen-filling flashes, excessive particles, constant glows and effects that hide enemy tells or resource state.

7. AUDIO
Create/curate audio for UI hover/click/confirm/cancel, inventory, equip, pickup, currency, XP/level-up, gathering tools, refining/crafting, surface footsteps, water, region ambience, NPC interactions, enemy cues, boss warnings/phases, dungeon ambience and reward moments. Each region should have a recognizable ambience/music direction. Use original or appropriately licensed audio; record source/permission. Avoid ear fatigue, abrupt volume jumps and repetitive high-frequency loops. Provide separate music/SFX/ambience volume controls where feasible.

8. ENVIRONMENTAL AUDIO AND FOOTSTEPS
Use surface-aware footsteps where feasible, with sensible fallbacks. Layer ambience by region and location without too many simultaneous loops. Ensure 3D sounds have appropriate rolloff and do not leak excessively across the world.

9. ACCESSIBILITY AND PERFORMANCE
Critical warnings must also be visual, not audio-only. Support volume control and avoid flashing effects. Test mobile GPU/CPU, particle count, transparency overdraw, sound concurrency and animation replication. Pool/reuse effects where appropriate and clean them up reliably.

10. EVIDENCE
Create an animation/VFX/audio catalogue with asset IDs, source, permission, rig, trigger, duration, priority and status. Capture actual gameplay clips/screenshots for representative gathering, combat, enemy telegraph, boss phase, level-up, rare loot, quest completion and dungeon completion.

DELIVERABLES
ANIMATION_STYLE_GUIDE.md; ANIMATION_COVERAGE_MATRIX.csv; VFX_CATALOG.csv; AUDIO_CATALOG.csv; ASSET_PERMISSION_REGISTER.csv; GAME_FEEL_QA_REPORT.md; PERFORMANCE_EFFECTS_REPORT.md; evidence index and updated handoff.

Acceptance: all core actions have responsive, readable feedback; no major placeholder animation/sound remains in the critical path; effects are consistent and performant; combat telegraphs remain fair and readable.
```

---

# PROMPT 6 — ECONOMY, TRADING, MONETIZATION AND LIVE-OPERATIONS SYSTEMS

**Objective:** Complete the economy safely without pay-to-win mechanics, exploit paths or transaction duplication.

```text
Audit and complete Forgotten Frontier's MVP economy and live-operations features. Reuse existing systems and integrate with existing social/trade entry points. Do not invent post-MVP systems.

1. ECONOMY AUDIT
Map all currency sources and sinks: quests, gathering, enemy drops, commissions, event/dungeon rewards, NPC sales, crafting costs, repairs/upgrades if applicable, marketplace fees and cosmetics. Calculate expected earning/spending rates across the 3–4 hour first playthrough and early repeat play. Identify inflation, dead currencies, exploitable loops and progression bottlenecks.

2. NPC MERCHANTS
Implement intended shop inventories, prices, purchase/sell rules, stock behavior if specified, UI states, quantity selection, insufficient funds, inventory full, confirmation and transaction feedback. Validate everything on the server.

3. PLAYER TRADING
If trading is included in the locked MVP scope, implement safe trade flow with two-sided confirmation, changing-offer invalidation, item/currency ownership validation, inventory capacity checks, distance/session rules, cancellation, disconnect handling, timeout and atomic commit. Prevent duplicate, stale or partial trades. Respect block/report/safety systems. If the existing decision register excludes a trading feature, do not add it; document the exclusion.

4. MARKETPLACE
If the approved MVP scope includes a player marketplace, implement only the agreed listing/search/buy/cancel/fee features. Use server-authoritative ownership and price validation, listing expiry, purchase locking, transaction idempotency, stale listing handling and audit logs. Do not add auction buy orders or advanced market systems excluded from MVP.

5. CURRENCY AND BALANCE
Tune rewards, shop prices, sell values, crafting costs and any fees against expected player progression. Preserve the cosmetic-first direction. Avoid making grinding mandatory for the main story. No premium currency or paid progression advantage unless a locked decision explicitly says otherwise.

6. MONETIZATION
Implement only approved cosmetic-first products. Earnable cosmetics should exist alongside paid cosmetics. No paid XP, damage, drop-rate, resource-yield, skill-level or competitive advantage. No paid randomized loot. Do not purchase/create products or enable monetization without owner approval. Purchase receipt processing must be server-side, idempotent, retry-safe and recoverable. Test with Roblox test purchase workflows only.

7. ANALYTICS
Add privacy-conscious event instrumentation for onboarding steps, session duration, region discovery, quest starts/completions, skill progression, gathering, crafting, dungeon entry/completion, event participation, party usage, retention cohorts and technical errors. Do not collect unnecessary personal data. Document event names, payloads and purpose. Ensure analytics failure never breaks gameplay.

8. OPERATIONS
Create operational dashboards/reports where available, server logging, error categorization, bug report intake, moderation escalation guidance, content configuration/versioning and update notes workflow. Do not create unsupported claims of dashboards that do not exist.

9. SECURITY TESTS
Test duplicate requests, stale state, invalid quantities, ownership spoofing, client-side currency manipulation, race conditions, disconnect mid-transaction, full inventory, malformed item IDs and receipt retries. Valuable state remains server-authoritative.

DELIVERABLES
ECONOMY_FLOW_MAP.md; ECONOMY_BALANCE_SHEET.csv; SHOP_CATALOG.csv; TRADE_AND_MARKET_SPEC.md; MONETIZATION_SPEC.md; ANALYTICS_EVENT_CATALOG.md; OPERATIONS_RUNBOOK.md; ECONOMY_SECURITY_TEST_REPORT.md; updated project status and handoff.

Acceptance: every in-scope transaction is secure, idempotent and tested; economy sources/sinks are understandable; monetization is cosmetic-first and non-competitive; no excluded post-MVP system has been introduced.
```

---

# PROMPT 7 — FULL GAME INTEGRATION, PROGRESSION, CONTENT AND ECONOMY BALANCING

**Objective:** Verify that the game is one coherent experience rather than a set of individually completed features.

```text
Perform a complete integration and balancing pass across the entire Forgotten Frontier MVP. Do not add large new scope. Fix issues and reconcile systems using the existing architecture.

1. NEW-PLAYER EXPERIENCE
Test a clean profile from first join. Verify spawn, onboarding, first NPC, first quest, first tool, first gathering action, inventory feedback, first XP gain, first refining/crafting, first equipment upgrade, first combat, first region transition, first discovery and rejoin. Identify confusion, dead ends and missing instruction.

2. PROGRESSION GRAPH
Build a dependency graph linking:
- Five skills and their four tiers.
- Tools and gathering requirements.
- Raw resources and refined components.
- Recipes and equipment.
- NPC unlocks and quest prerequisites.
- Regional access and shortcuts.
- Enemy tiers and drop tables.
- Dungeon preparation and rewards.
- Event and collection progression.
Find unreachable items, circular dependencies, softlocks, unnecessary gates, dead-end materials, excessive grind and accidental bypasses.

3. COMBAT BALANCE
Test player damage/health, enemy health/damage, attack cadence, telegraph readability, recovery windows, healing, gear impact, solo difficulty, party scaling and boss phases. Do not balance only from spreadsheets; run actual Studio encounters. Ensure skill/gear tiers create meaningful but controlled progression.

4. GATHERING AND CRAFTING BALANCE
Measure time to gather each resource, node respawn, tool impact, XP, yield, recipe cost, craft time and material demand. Ensure all five skills have meaningful roles. Avoid a single dominant money/resource farm. Ensure Tier IV progression is possible through intended regional activities.

5. QUEST AND PLAYTIME BALANCE
Verify all main, skill, side and dungeon quests. Estimate/measure the intended 3–4 hour first playthrough. Separate measured test time from design estimates. Do not pad with travel. Ensure optional content adds value without being mandatory for story completion. Ensure the main path is clear without removing exploration.

6. WORLD/CONTENT INTEGRATION
Walk every region and compare physical world with world manifest and content placements. Verify nodes, NPCs, enemy camps, landmarks, secrets, quest targets, docks, caves, bridges and event spaces are accessible, correctly tiered and not obscured. Recheck the hub service locations and route readability.

7. MULTIPLAYER REGRESSION
Test solo and party flows, invitations, party departure, dungeon entry, event contribution, shared objectives where designed, reward eligibility, reconnect, death/respawn and player safety controls. Ensure no new content breaks existing Phase 6 social systems.

8. UI/FEEDBACK INTEGRATION
Every reward, unlock, quest, skill change, item acquisition, crafting result, event and dungeon state must be communicated correctly through UI/VFX/audio. No stale or fake display values. Test error and edge states.

9. DATA AND PERSISTENCE
Test save/rejoin for skills, inventory, equipment, currency, quest state, discoveries, collections, achievements, dungeon progress if intended, cosmetics and settings. Use test profiles. Test schema migration and interrupted sessions safely.

10. TRACEABILITY
Walk every row in MVP_CONTENT_TRACEABILITY.csv. Each row must have implementation reference, world placement if applicable, UI hook, test evidence and status. No row may be marked complete based only on a file existing.

DELIVERABLES
MVP_INTEGRATION_REPORT.md; PROGRESSION_DEPENDENCY_GRAPH.md; BALANCE_TELEMETRY.csv; FRESH_PLAYER_PLAYTHROUGH_REPORT.md; MULTIPLAYER_REGRESSION_REPORT.md; DATA_PERSISTENCE_TEST_REPORT.md; MVP_CONTENT_TRACEABILITY.csv updated; POLISH_BACKLOG.md updated.

Acceptance: a new player can understand, progress and complete the intended MVP path; no major progression blocker, duplication exploit, missing content link or untested critical loop remains.
```

---

# PROMPT 8 — OPTIMIZATION, DEVICE COMPATIBILITY, SECURITY, CLOSED BETA AND RELEASE CANDIDATE

**Objective:** Make the integrated game stable and enjoyable on supported Roblox devices and prepare a controlled beta build.

```text
Run a rigorous technical and usability release-candidate pass. Work in development/test environments only. Do not publish publicly or modify production settings.

1. PERFORMANCE BASELINE
Measure representative scenes: Haven plaza, dense Greenveil, Silvermere shoreline, Ironridge mine, Ruins temple, Ashenwilds event arena, dungeon boss and multiplayer hub. Record frame time, memory, instance counts, draw/texture load where available, network activity, script performance and streaming behavior. Use MicroProfiler/Studio tools where available. Do not invent measurements.

2. ENVIRONMENT OPTIMIZATION
Review mesh/texture sizes, collision fidelity, anchored/static objects, LOD, streaming, transparent overdraw, particle counts, dynamic lights, shadow casters, duplicated geometry and excessive unique assets. Preserve visual quality while reducing cost. Test low/medium/high graphics settings.

3. SCRIPT AND NETWORK PERFORMANCE
Profile expensive loops, AI update rates, remote frequency, replication, pathfinding, event connections, memory leaks, cleanup, debounce/rate limiting and server frame time. Ensure enemy/resource/event systems scale to expected player counts. Avoid unbounded loops and per-frame work where not required.

4. DEVICE AND INPUT MATRIX
Test supported desktop, mobile/tablet and controller flows. Verify UI safe areas, touch target sizes, camera, controls, performance, text legibility and interaction reachability. Record exact device/emulator and what was tested. Do not claim device coverage that did not occur.

5. SECURITY AND EXPLOIT REVIEW
Test server authority for combat, gathering, rewards, item ownership, currency, crafting, quest completion, dungeon entry, event eligibility, trade/market transactions and purchases. Validate remote arguments, range, cooldowns, state, permissions, rate limits and duplicate requests. Review imported assets/scripts for malicious or unexpected code. Confirm privacy/safety controls remain functional.

6. ROBUSTNESS
Test disconnect/reconnect, server shutdown, player departure during dungeon/event/trade, full inventory, missing asset fallback, failed data save, retry behavior, malformed state, respawn, teleport failure and instance cleanup. Do not use live player data.

7. CLOSED BETA PLAN
Prepare a small, controlled test with unfamiliar players. Create test scenarios and feedback form covering onboarding clarity, fun, navigation, progression, combat, gathering, dungeon, multiplayer, performance and bugs. Use moderated, age-appropriate community practices and Roblox safety expectations. Do not collect unnecessary personal information.

8. BUG TRIAGE
Classify issues as blocker, critical, major, minor or polish. Fix all blockers/critical issues before beta. Do not hide unresolved defects. Assign owner, reproduction steps, expected/actual result and evidence.

9. RELEASE CANDIDATE
Create a versioned release candidate in a separate development/test place or controlled branch. Record exact commit, place version, configuration, assets and known issues. Produce rollback instructions. Do not publish.

DELIVERABLES
PERFORMANCE_BASELINE.md; DEVICE_COMPATIBILITY_MATRIX.csv; SECURITY_AND_EXPLOIT_AUDIT.md; ROBUSTNESS_TEST_REPORT.md; CLOSED_BETA_TEST_PLAN.md; BUG_TRIAGE.csv; RELEASE_CANDIDATE_MANIFEST.md; RELEASE_BLOCKER_CHECKLIST.md.

Acceptance: no unresolved blocker/critical defect; supported-device testing is evidenced; performance targets and known limitations are documented; beta build is reproducible and rollback-ready.
```

---

# PROMPT 9 — PUBLICITY, COMMUNITY, ROBLOX GAME PAGE AND LAUNCH CAMPAIGN

**Objective:** Make the game discoverable and communicate why people should play it. Begin low-risk development storytelling earlier, but prepare the actual launch campaign once a credible release candidate exists.

```text
Create a practical, truthful publicity and launch campaign for Forgotten Frontier. The game must be marketed based on real, working features and actual captured footage. Do not fabricate player counts, reviews, features, partnerships, release dates or gameplay footage.

1. POSITIONING
Define the game's audience, core promise, differentiators and short pitch. Focus on the real MVP: five skills, gathering/crafting, four distinct regions, exploration, quests, equipment progression, cooperative dungeon/event content and social play where actually implemented. Avoid claiming an enormous endless MMORPG if the MVP is a compact 3–4 hour first release.

2. BRAND PACKAGE
Create a consistent name/logo treatment, icon direction, thumbnail art direction, colour palette, typography, key art brief and usage rules. Respect Roblox image/icon requirements and intellectual property. Do not copy other game logos or recognizable artwork.

3. GAME PAGE
Write and review:
- Concise title/subtitle/tagline options.
- Game description with a strong opening hook.
- Feature bullets based only on verified functionality.
- Clear new-player expectations.
- Appropriate content/age descriptors.
- Search/discovery keywords without spam.
- Update/roadmap communication that does not promise uncommitted features.

4. CAPTURE PLAN
Create a shot list and capture actual gameplay footage/screenshots from the release candidate: Haven arrival, beautiful regional vistas, gathering, crafting, combat, enemy encounter, skill progression, inventory/gear, quests, dungeon, boss/event, multiplayer/party play and exploration secrets. Use real in-game footage. Do not use concept art as proof of gameplay.

5. TRAILER
Write a concise trailer storyboard with shot durations, footage source, on-screen text, audio direction and call to action. Show gameplay early. Avoid long logo intros, fake UI, misleading combat, excessive effects or footage from unimplemented features. Produce versions suitable for Roblox page and short-form social platforms.

6. COMMUNITY AND CONTENT CALENDAR
Plan development updates and launch posts for appropriate channels. Use short authentic clips: before/after environment progress, new region reveals, skill loops, enemy animations, UI improvements, dungeon previews, bug-fix/devlog updates and beta invitations. Do not spam communities or misrepresent AI-generated assets as handcrafted work. Follow platform/community rules.

7. BETA ACQUISITION
Create a small tester recruitment message and feedback workflow. Explain what is unfinished, what feedback is useful and how to report bugs. Use safe, moderated channels and do not ask minors for private contact details.

8. LAUNCH PLAN
Prepare a launch checklist for game page, icon, thumbnails, description, privacy/safety settings, monetization checks, analytics, server monitoring, community announcement, release notes and rollback. Define a launch-day schedule and first 72-hour monitoring checklist.

9. POST-LAUNCH
Create a realistic first 30-day update cadence based on bug fixes, onboarding improvements, balance adjustments, quality-of-life improvements and one modest content update only if feasible. Avoid promising major expansions before observing player behavior.

DELIVERABLES
MARKETING_POSITIONING.md; BRAND_AND_KEY_ART_BRIEF.md; ROBLOX_GAME_PAGE_COPY.md; SCREENSHOT_AND_TRAILER_SHOTLIST.md; TRAILER_STORYBOARD.md; SOCIAL_CONTENT_CALENDAR.csv; BETA_RECRUITMENT_COPY.md; LAUNCH_RUN_OF_SHOW.md; FIRST_30_DAYS_LIVE_PLAN.md.

Acceptance: all marketing claims match the verified release candidate; the page communicates the actual game clearly; visual assets are high quality and consistent; launch and moderation workflows are prepared.
```

---

# PROMPT 10 — INDEPENDENT FINAL MVP ACCEPTANCE AUDIT

**Objective:** A separate, skeptical acceptance pass. This is not a congratulatory summary. Find what is missing and prove what is complete.

```text
Act as an independent external QA lead reviewing Forgotten Frontier for public MVP release. Do not assume previous agents were correct. Verify the actual code, live development place, content manifests, UI, assets, tests and evidence. Do not publish.

1. SOURCE AND BUILD INTEGRITY
Verify Git state, project configuration, Rojo sync, Studio place identity, build reproducibility, required dependencies and release candidate manifest. Identify uncommitted changes and undocumented manual Studio edits.

2. PRESERVATION REGRESSION
Verify that original functioning systems survived the world rebuild: profile/persistence, skills, combat, inventory, equipment, crafting, quests, NPC dialogue, dungeon, event, parties, social, player safety, server validation and data migrations. Test each critical path.

3. WORLD ACCEPTANCE
Review the new top-down geography, terrain screenshots, region placements, hub, all subareas, outpost, dungeon, route travel times, water, collision, player-camera views and world manifests. Check for empty placeholder expanses, poor transitions, repeated geometry, random clutter, bad sightlines, inaccessible content, missing landmarks and mismatched assets. Reject any region that fails visual evidence.

4. CONTENT COMPLETENESS
Walk every line of MVP_CONTENT_TRACEABILITY.csv and compare it to the Content Bible and locked decisions. Verify items, materials, refined components, tools, equipment, recipes, resource nodes, fish, enemies, elites, drops, NPCs, dialogue, main/skill/side/dungeon quests, commissions, landmarks, lore, collections, event, dungeon and rewards. Mark each as verified, failed, blocked or not in MVP. Do not infer completion from a definition existing.

5. UI AND PRESENTATION
Test every screen and interaction, all empty/loading/error/locked/full states, PC/mobile/controller as supported, accessibility, readable text, input focus, visual consistency, animations, VFX and audio. Verify no dead controls or fake data.

6. PLAYTHROUGH
Run a clean-profile first-time route through the intended MVP. Measure actual time where possible. If a complete 3–4 hour playthrough cannot be performed in one session, use focused test scenarios and explicitly state what still needs human playtesting. Verify solo and cooperative play.

7. ECONOMY AND SECURITY
Test every currency/item transaction, reward path, trade/market feature if in scope, purchases if enabled in approved test mode, duplicate claims, race conditions, client spoofing, malformed arguments and data persistence. No exploit or data-loss blocker may remain.

8. PERFORMANCE AND DEVICES
Review actual profiling evidence, mobile/desktop/controller compatibility, streaming, network/server load, memory and known limitations. No invented measurements.

9. SAFETY AND OPERATIONS
Verify mute/block/report controls, privacy handling, moderation procedures, analytics minimization, server logs, bug-report process, rollback plan and update workflow.

10. MARKETING TRUTH CHECK
Compare game page, thumbnails, trailer, social copy and feature claims against actual build. Remove every misleading or unimplemented claim.

11. FINAL VERDICT
For each requirement report: PASS / FAIL / BLOCKED / NOT IN MVP, evidence, severity and owner. Release recommendation must be one of:
- READY FOR CONTROLLED PUBLIC RELEASE
- READY ONLY AFTER LISTED BLOCKERS ARE FIXED
- NOT READY
Do not use vague percentage-complete claims. Provide the exact blocker list and recommended next action.

DELIVERABLES
FINAL_MVP_ACCEPTANCE_REPORT.md; FINAL_BLOCKER_REGISTER.csv; FINAL_CONTENT_TRACEABILITY.csv; FINAL_DEVICE_AND_PERFORMANCE_SUMMARY.md; FINAL_RELEASE_RECOMMENDATION.md; updated PROJECT_STATUS.md and AGENT_HANDOFF.md.
```

---

# GLOBAL DEFINITION OF DONE

A feature or region is complete only when all relevant conditions are met:

1. **Specified:** It matches the approved design/content source and has a stable ID where applicable.
2. **Implemented:** It exists in the actual project/runtime, not only in a document or mockup.
3. **Integrated:** It connects to the correct mechanics, UI, world placement, rewards, persistence and other dependencies.
4. **Visually finished:** It meets the approved art direction and is not an obvious placeholder.
5. **Usable:** It works with supported inputs/devices and has appropriate feedback/error states.
6. **Secure:** Valuable state and rewards are server-authoritative and validated.
7. **Tested:** It has relevant automated/Studio/playtest evidence.
8. **Documented:** Its source, dependencies, asset permissions, tests and known issues are recorded.
9. **Traceable:** Its row in the relevant traceability matrix is linked to evidence.
10. **Recoverable:** Changes have a known rollback/checkpoint path.

# FULL MVP PRE-LAUNCH CHECKLIST

## Game and systems
- [ ] New-player onboarding and first-session flow.
- [ ] Five skills with four tiers and complete core loops.
- [ ] Combat, enemies, elites, loot and equipment progression.
- [ ] Inventory, equipment, storage and item interactions.
- [ ] Gathering tools, resource nodes, fishing spots and recipes.
- [ ] Smithing/refining and all MVP crafting recipes.
- [ ] NPCs, dialogue, main quests, skill quests, side quests, dungeon quests and commissions.
- [ ] Four regions, all named subareas, hub and outpost.
- [ ] Dungeon rooms, encounters, miniboss/final boss and rewards.
- [ ] Regional event boss and repeatable event loop.
- [ ] Discoveries, lore, collections, bestiary, achievements and secrets.
- [ ] Solo and supported multiplayer flows.
- [ ] Economy, merchants and only the approved MVP trade/market features.
- [ ] Persistence, rejoin, data migration and recovery.

## World and art
- [ ] Approved dimensioned geography and region placement.
- [ ] Natural terrain, elevation, water, paths and traversability.
- [ ] Fully built Frontier Haven.
- [ ] Greenveil, Ironridge, Forgotten Ruins and Ashenwilds fully dressed.
- [ ] Wayfarer's Rest complete.
- [ ] Hollow Sanctum complete as an instance.
- [ ] Architecture, foliage, props, landmarks and environmental storytelling.
- [ ] Cohesive materials, lighting, atmosphere and asset families.
- [ ] No major placeholder geometry, empty expanses or random asset clutter.
- [ ] All resource/NPC/enemy/quest placements correct and accessible.

## Presentation
- [ ] HUD and notifications.
- [ ] Inventory, equipment and item tooltips.
- [ ] All five skill interfaces.
- [ ] Quest journal, tracker and dialogue.
- [ ] Crafting/Smithing and gathering/fishing feedback.
- [ ] Social, party and safety interfaces.
- [ ] Map/navigation if included in approved design.
- [ ] Settings and accessibility.
- [ ] Player, NPC, enemy and boss animations.
- [ ] Gathering, combat, reward, quest, event and dungeon VFX.
- [ ] UI, environment, combat and music/ambience audio.
- [ ] Consistent visual language and responsive layouts.

## Technical and safety
- [ ] Rojo build/sync and Git workflow stable.
- [ ] No critical errors/warnings in tested flows.
- [ ] Server-side validation for valuable actions.
- [ ] No known duplication or reward exploits.
- [ ] DataStore save/load/rejoin tests passed in test environment.
- [ ] Mobile performance and UI validated.
- [ ] Desktop and controller compatibility tested where supported.
- [ ] Streaming, memory, frame time and server performance reviewed.
- [ ] Imported assets/scripts inspected and permissions tracked.
- [ ] Mute/block/report and privacy/safety behavior verified.
- [ ] Backup, rollback, incident and moderation procedures ready.

## Release and publicity
- [ ] Release candidate frozen and versioned.
- [ ] Final independent acceptance audit passed.
- [ ] Roblox game page description accurate.
- [ ] Icon, thumbnails, screenshots and trailer use real build footage/assets.
- [ ] Analytics events verified and privacy-conscious.
- [ ] Community rules/moderation plan ready.
- [ ] Beta feedback resolved or documented.
- [ ] Launch announcement and first 72-hour monitoring plan ready.
- [ ] First 30-day update plan realistic and resourced.

---

# HOW TO USE THIS WITH CURSOR AND MULTIPLE AGENTS

1. Keep this file beside the MVP Content Bible, Game Design Bible, decision register, architecture and AGENTS.md in the production documentation folder. Do not create a second competing source-of-truth folder.
2. Open `D:\Forgotten_Frontier` in Cursor. Open the development Roblox Studio place. Start Rojo from `D:\Forgotten_Frontier\project-template` and confirm Studio MCP is connected to that same development place.
3. Check Git status and save a known-good checkpoint.
4. Run Prompt 0 first. It audits and prepares the physical-world rebuild. Review its allowlist/dependency map and approve the replacement plan.
5. Run Prompt 1. Review the dimensioned geography and macro terrain before allowing detailed terrain work. Approve finished terrain before decoration.
6. Run Prompt 2. Approve Frontier Haven as the visual vertical slice before the rest of the world is dressed.
7. Run Prompts 3–9 sequentially. Use a fresh agent/chat for a large stage if context becomes unwieldy.
8. Run Prompt 10 only after the other stages are complete.
9. After every successful stage, inspect the actual Studio result, review diffs, run tests, capture evidence and create a Git checkpoint.
10. Never let parallel agents edit the same scripts, shared registries, Studio place or world region. If using multiple agents, assign isolated deliverables and have one integration owner merge them.

## Agent handoff protocol

Every agent must begin by reading:
- `AGENTS.md`
- This prompt pack
- `PROJECT_STATUS.md`
- `PROJECT_DECISIONS_AND_ASSUMPTIONS.md`
- `AGENT_HANDOFF.md`
- Relevant architecture/content/world/UI specifications
- Relevant traceability and known-issue registers

Every agent must end by updating:
- `PROJECT_STATUS.md`
- `AGENT_HANDOFF.md`
- `CHANGELOG.md`
- `KNOWN_ISSUES.md`
- Relevant traceability/asset/test registers

The handoff must state exact files/Studio areas changed, tests performed, screenshots/evidence paths, remaining defects, assumptions, rollback steps and the next prompt's starting instruction. Do not rely on chat history as collective memory.

## Final production principle

Do not optimize for how many checklist items Cursor can claim to have completed. Optimize for a beautiful, coherent, playable and reliable game. A region that contains all its required props but looks bad is not complete. A UI screen that renders but is confusing is not complete. A quest that has a definition but cannot be completed in the actual world is not complete. A system that works in a solo happy-path test but duplicates rewards in multiplayer is not complete.

The goal is not a huge game with every imaginable feature. The goal is a small, unusually polished and genuinely enjoyable Forgotten Frontier MVP that players understand, explore, progress through and want to return to.
