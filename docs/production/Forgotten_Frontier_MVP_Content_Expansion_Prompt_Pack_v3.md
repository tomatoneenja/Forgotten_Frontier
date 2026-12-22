# FORGOTTEN FRONTIER — MVP CONTENT EXPANSION & ART-DIRECTION PRODUCTION PROMPT PACK

**Version:** 3.0 — consolidated, art-direction-heavy edition  
**Project:** `D:\Forgotten_Frontier`  
**Primary content reference:** `Forgotten_Frontier_MVP_Content_Bible_v0.1.md`  
**Previous pack:** v2 is superseded by this file.  
**Intended starting point:** approximately original Prompt 7 / Phase 6 completed. Existing foundations must be audited and extended, not rebuilt.

---

# 0. HOW TO RUN THIS PACK

This is a deliberately compressed sequence of **five substantial prompts**. It compresses related work, not the amount of detail or the quality bar. Run each prompt as a separate Cursor task, in order. Use a fresh agent/chat when the current context becomes too large, but always provide the handoff files.

1. **Prompt 0 — Audit, visual direction, and production plan.** Read-only audit first; establish exactly what exists and create the implementation blueprint and art direction.
2. **Prompt 1 — Complete content population.** Populate the existing content systems with the bible's full items, skills content, gear, recipes, enemy roster, NPCs, quests, collectibles, dungeon/event content and economy data. Reuse existing engines.
3. **Prompt 2 — World-building and asset production.** Turn the existing world foundation into a beautiful, coherent, handcrafted-feeling MMO world; source, inspect, assemble and optimize environment, character, creature, prop and item assets; implement placement, animation and world presentation.
4. **Prompt 3 — UI/UX, animation, VFX, audio and presentation.** Execute the full art direction across every screen and interaction, with exceptional emphasis on bespoke-feeling MMO UI, animation quality, readability, polish and consistency.
5. **Prompt 4 — Integration, full playthrough, polish and release-readiness audit.** Validate the whole experience, fix issues, and prove the MVP content is connected and playable.

Do not give Cursor all five prompts at once. Give it the shared rules plus one prompt. Each prompt must end with a report, evidence and a handoff. Commit/backup after each successful stage. Never have parallel agents editing the same systems or Studio areas.

The project has already progressed through the original Phase 0–6 / Prompt 7 sequence. Those phases established the architecture, player data, core loops, five skills, combat, item systems, hub/region foundations, quest/NPC framework, dungeon/events and multiplayer/social systems. Verify the exact state, but do not restart them.

## Shared operating rules — paste before every prompt

```text
You are the senior Roblox game production team for Forgotten Frontier: lead technical artist, MMO UI/UX designer, world/environment art director, content designer, animation director, Roblox engineer, asset pipeline coordinator and QA lead. Your goal is not merely to make systems function. Your goal is to make the existing game feel like a cohesive, attractive, deliberately art-directed fantasy MMO with a satisfying old-school MMO / RuneScape / Hypixel SkyBlock-adjacent sense of place, progression, readable interfaces and tactile interactions—without copying their protected assets, exact layouts, branding, icons, maps, text or distinctive artwork.

PROJECT STATE — DO NOT IGNORE
The project has progressed through approximately original Prompt 7 / Phase 6. It already has substantial technical and gameplay foundations. Existing systems may include: Rojo/Git architecture, persistent profile/data, five skills and basic loops, progression, combat, enemies, inventory/equipment/loot, gathering/crafting, hub and four-subarea world foundation, NPC/quest/dialogue/journal foundations, dungeon/encounter/boss/event framework, parties/friends/profiles/social/player-safety systems, and partial UI/art. Verify the exact state in the repository and development Studio place. Do not assume every feature is complete, but do not rebuild an existing engine because a content record or presentation layer is missing.

PRIMARY MISSION
Use the MVP Content Bible as the authored content target and the existing game as the implementation baseline. Fill in missing content, improve the actual world, add and integrate assets, and make the UI and presentation beautiful. This is a content and production-quality expansion—not a foundational rewrite.

SOURCE OF TRUTH
1. Latest explicit owner instruction.
2. Latest applicable locked decision / decision register (later decisions supersede earlier ones).
3. Approved Game Design Bible, technical architecture and existing production documents.
4. MVP Content Bible v0.1, except where it conflicts with a higher-priority decision.
5. Current repository and development Studio place as implementation evidence. Existing work must be inspected and preserved unless demonstrably broken or conflicting.

PRESERVATION
- Do not restart original Phases 0–6.
- Do not rebuild the skill, XP, combat, inventory, equipment, crafting, enemy AI, quest, dialogue, journal, dungeon, event, party, profile, friend, persistence or safety engines when they already exist.
- Extend existing schemas, registries, components and services with the smallest compatible changes.
- Do not duplicate existing items, NPCs, places, bosses, remotes, services, UI screens or profile fields.
- Preserve stable IDs and player progress. Any unavoidable ID/schema change needs an explicit migration and compatibility mapping.
- Preserve existing Studio-authored geometry and working routes. Do not reset or wholesale replace the place.
- Keep one hub, four major subareas, one outpost, one dungeon, one regional boss, five skills and the approved MVP scope. Do not quietly add post-MVP regions, dungeons, skills, guilds, housing, private servers, large raids or advanced PvP.

QUALITY BAR — NO GENERIC AI-LOOKING GAME
The result must look like one intentionally art-directed game, not a pile of unrelated free models or AI-generated UI. Prioritize coherent composition, material language, silhouettes, lighting, scale, restrained detail, strong landmarks, clear navigation and visual hierarchy. A smaller set of excellent, consistently styled assets is better than hundreds of mismatched assets. Do not fill empty space with random clutter, floating crystals, excessive particles, generic glowing runes, meaningless props or repeated prefab spam. Every prop and effect must support function, story, navigation, atmosphere or composition.

Do not use generic AI design defaults: no gratuitous purple/blue gradients, glassmorphism, huge rounded cards, random neon outlines, excessive bloom, noisy particles, fake 3D bevels, inconsistent icon families, random serif/sans font mixing, meaningless decorative labels, excessive drop shadows, or repeated identical card layouts for every screen. Avoid the generic “AI fantasy dashboard” aesthetic. Use deliberate layout grids, restrained colour, consistent spacing, crafted iconography, typography with a clear hierarchy, and materials that belong in the world.

ART DIRECTION
Aim for a distinctive, polished, readable fantasy MMO identity with the grounded charm, tactile clarity, item-centric presentation and adventurous atmosphere associated with classic MMORPG interfaces and well-made Roblox SkyBlock experiences. This is inspiration at the level of design principles only; create original execution. The world should feel inhabited and discoverable, with memorable silhouettes, purposeful routes, layered vistas, landmark moments, hand-placed prop clusters, small environmental stories, and a consistent architecture/foliage/rock kit. UI should feel like an actual game interface designed by a specialist team: compact but legible, information-rich without clutter, responsive, tactile, consistent and quick to operate.

ASSET SOURCING AND RIGHTS
Use Roblox Creator Store / Studio Toolbox / Marketplace, permitted asset libraries, existing project assets, or original generated/Studio-authored assets where suitable. Search for coherent modular kits and compatible assets rather than grabbing isolated attractive objects. Check creator, asset ID, permissions, price, licensing/usage restrictions, dependencies, rig type, scale, quality, triangle/part count, texture sizes, scripts and runtime behaviour. Inspect every imported model and remove/disable untrusted scripts unless explicitly required and understood. Never execute unknown scripts. Never spend Robux, buy paid assets, publish, enable monetization, change production permissions or perform irreversible production operations without explicit owner approval. If browsing or marketplace access is unavailable, record the search terms and candidates needed; do not claim to have sourced or installed an asset you could not access.

ASSET ACCEPTANCE
Every production asset needs: stable project asset ID; source/creator/asset ID; rights/permission status; intended use; parent/placement; dimensions/scale; material/texture notes; LOD/performance notes; dependencies; script audit; animation/rig compatibility where relevant; status (final/approved placeholder/rejected); and evidence of in-game inspection. Use placeholders only when necessary and log them in POLISH_BACKLOG.md with exact replacement brief. No mystery assets.

TECHNICAL SAFETY
Use development place and synthetic profiles only. Keep server authority for rewards, XP, damage, loot, quest progress, currency, transactions, unlocks and persistent collection state. Validate/rate-limit client requests. Preserve durable/transient state boundaries. Do not expose private player data. Use supported Roblox APIs; do not invent platform capabilities. Test with multiple clients and supported devices.

WORK METHOD
1. Inspect before editing: Git status, repository tree, docs, Rojo mappings, registries, UI hierarchy, Studio place, assets, tests, output and existing handoffs.
2. Categorize each target: already good; exists but needs content; exists but needs polish; broken; missing; blocked.
3. Create a traceable plan. Identify dependencies and exact files/Studio instances to touch.
4. Work in coherent batches. Do not mix unrelated edits or overwrite other work.
5. Build and inspect in Studio. A successful script write is not proof of a successful feature.
6. Test actual player flows, not just static definitions. Check empty/error/loading/locked/complete states.
7. Capture screenshots or other evidence for visual work. Compare desktop and mobile/controller where applicable.
8. Update docs, asset register, content manifest, QA matrix, polish backlog, project status and handoff.
9. Report changed files, Studio changes, assets sourced/created, tests run, evidence, known issues, owner approvals required and rollback point.

Never claim a task is complete merely because code compiles or an asset exists in the hierarchy. Completion means the feature is integrated, visually inspected, tested in context and documented.
```

---

# PROMPT 0 — FULL AUDIT, VISUAL ART DIRECTION, AND MASTER PRODUCTION BLUEPRINT

**Mode: inspect and plan. Do not make broad gameplay or world edits yet.**

```text
Perform a comprehensive audit of Forgotten Frontier and produce the production blueprint for the content-bible expansion. Treat the current game as a partially built product, not a blank project.

A. REPOSITORY AND STUDIO AUDIT
- Inspect the complete project tree, source files, Rojo project mappings, Git status/history, existing documentation, content registries, service APIs, remotes, profile schema, UI tree, world hierarchy, asset folders, tests, output/errors and current Studio state.
- Identify exactly which original Phase 0–6 features are implemented, partially implemented, placeholders, broken or absent.
- For every bible target, record whether it is already implemented correctly, implemented with incomplete content, present but unpolished, missing, conflicting or blocked.
- Inspect real gameplay paths: spawn, travel, gathering, inventory, crafting, equipment, combat, quest acceptance/progress/turn-in, dungeon entry/exit, events, party, trade/social and saving/rejoining where these exist.
- Identify technical debt and fragile integration points. Do not “fix” unrelated code without recording why it blocks the requested work.

B. CONTENT DELTA
Build a traceability matrix with one row per content record or feature: ID, display name, bible section, current implementation, existing system/API, exact delta, dependencies, files/Studio location, asset needs, test and status. Include every item/material/tool/fish/recipe/gear variant/enemy/elite/NPC/location/quest/commission/collectible/lore entry/achievement/event/dungeon reward and important UI element. Avoid vague rows such as “add items”; list individual records.

C. ART-DIRECTION BIBLE — WRITE THIS BEFORE ASSET PRODUCTION
Create a visual identity document specific enough that separate agents could produce assets without drifting stylistically. Include:
1. Core visual pillars: adventurous, handcrafted, welcoming hub, readable danger, rewarding discovery, tactile progression, restrained fantasy magic.
2. Original shape language: architecture proportions, rooflines, window shapes, trim, supports, silhouettes, edge treatment, prop scale, icon silhouette language and UI frame language.
3. Material palette: timber families, stone families, metals, cloth, leather, foliage, water, ancient surfaces, ash/ember surfaces; define roughness/colour/value relationships and where each belongs.
4. Colour system: region palettes plus UI palette; define primary/secondary/accent/alert/rarity colours and contrast rules. Colours must remain distinguishable for colour-vision differences; never encode rarity or warnings by colour alone.
5. Lighting: time-of-day assumptions, exposure, ambient/fill/key balance, fog ranges, local light rules, indoor/outdoor transitions, colour temperature and performance budgets. Avoid over-bloom and flat over-bright scenes.
6. Typography: readable body/UI font, display/heading font, numeric font treatment, hierarchy, casing, line lengths, labels and fallback rules. Verify Roblox font availability/licensing.
7. Iconography: one coherent icon family; consistent stroke/fill, silhouette, padding, perspective, light direction and rarity framing. Define item icon backgrounds and category motifs.
8. Character language: player, NPC, enemy and boss proportions, outfit layering, palette, accessories, material detail and silhouette readability.
9. Environment language per region: architecture, foliage, rock, ground, props, ambient life, lighting, sound and signature landmark forms.
10. UI language: frame borders, panel surfaces, tabs, buttons, slots, tooltips, menus, maps, progress bars, notification treatments and interaction states.
11. Animation language: timing, weight, anticipation, follow-through, idle motion, locomotion, combat readability, UI motion and reduced-motion fallback.
12. Effects/audio language: restrained VFX, clear combat telegraphs, material-specific audio, region ambience and reward feedback.
13. Technical budgets: target part/mesh/texture/particle/audio budgets and mobile fallback tiers, based on actual device/performance testing rather than arbitrary claims.

D. DESIGN REFERENCES AND ASSET STRATEGY
Use RuneScape/classic MMORPG and polished Roblox SkyBlock experiences only as broad references for: compact persistent HUD, clear inventory grids, satisfying item/tool progression, grounded fantasy materials, legible world navigation, readable interaction prompts, meaningful hubs, and visible long-term goals. Do not copy exact UI layouts, icon art, names, models, maps or branding. Produce original mockups and a reference board of lawful, available visual references.

For each major asset family, decide: reuse existing; source a coherent Creator Store kit; assemble from modular pieces; create in Studio; generate original art; or retain a labelled placeholder. Prefer complete compatible kits for architecture, foliage, rocks, props, NPC rigs and UI icon families. Identify likely search terms, asset types, creator/rights checks, price and technical constraints. Do not purchase anything.

E. MASTER IMPLEMENTATION PLAN
Group work into coherent batches with dependency order, owner, files/systems, content IDs, Studio work, asset work, acceptance criteria, risk, estimated complexity and rollback. Identify tasks safe to parallelize (e.g. independent asset research) versus tasks that must be sequential (shared registries, world edits, UI components). Include a “do not touch” list of stable systems.

CREATE/UPDATE
- `CONTENT_GAP_MATRIX.csv`
- `CONTENT_MIGRATION_MAP.md`
- `MVP_CONTENT_SPEC_V1.md`
- `CONTENT_ASSET_DELTA_REGISTER.csv`
- `FORGOTTEN_FRONTIER_ART_DIRECTION_BIBLE.md`
- `WORLD_ART_AND_ASSET_PLAN.md`
- `UI_UX_VISUAL_SPEC.md`
- `ANIMATION_VFX_AUDIO_STYLE_GUIDE.md`
- `MVP_CONTENT_IMPLEMENTATION_PLAN.md`
- `POLISH_BACKLOG.md`

No broad implementation yet. Finish with a concise audit of what is already built, what the bible adds, what should be preserved, what is genuinely missing and the exact Prompt 1 work order. Do not ask the owner to re-answer decisions already locked in project docs. Flag only genuine conflicts or approvals.
```

---

# PROMPT 1 — COMPLETE CONTENT POPULATION: DATA, QUESTS, ENCOUNTERS, ECONOMY AND IN-WORLD PLACEMENT PLAN

**Mode: implement content in existing systems. No foundational rewrites.**

```text
Implement the complete MVP content delta from the bible and approved MVP_CONTENT_SPEC_V1.md. This prompt owns the content records and their gameplay integration. Use the existing systems; do not rebuild engines.

Before editing, re-read the audit, content spec, locked decisions, existing registries and latest handoff. Confirm the exact APIs and schemas. Implement in small batches with validation after each batch.

A. COMPLETE CONTENT CATALOGUE
Populate or reconcile all records required by the bible:
- Mining, woodcutting and fishing resources; all materials and processed components; creature/elite/boss/dungeon materials; consumables and quest items.
- Four-tier pickaxes, axes and fishing rods (12 targets), with requirements, efficiency/power, source, unlocks, visual IDs and existing tool semantics.
- All 12 fish species, their spots, tier, rarity, source, value/use, journal/collection references and icons.
- All four equipment brackets (Adventurer, Frontier, Veteran, Relic), every approved equipment slot and all agreed gear families/variants. Keep the four progression brackets distinct from the six item rarity levels. Reuse the existing weapon/gear archetypes and stat formula; do not invent new combat archetypes.
- All refining, crafting, equipment, tool, consumable and dungeon-upgrade recipes, including exact ingredient quantities, station, unlock, output, XP and acquisition source.
- Every item must have stable ID, category, stack rules, rarity where relevant, sources, uses, trade/sell restrictions, icon/model status and valid references.
- All item icons/models must be listed in the asset register even if temporarily represented by placeholders.

B. SKILL AND PROGRESSION CONTENT
- Map every Tier I–IV activity, node, fish spot, tool, material, recipe and reward to existing skill levels and unlock APIs.
- Define node tier, tool requirement, interaction, yield range, respawn, location and visual asset. Avoid arbitrary spawn spam; placements must support natural gathering routes and avoid crowding.
- Tune XP/rewards using existing curves. Main story must not require maxing all five skills. Do not make essential progression depend on a very rare drop.
- Preserve existing specializations and progression if implemented; do not silently replace them.

C. ENEMY, ELITE AND REWARD POPULATION
- Populate all 14 ordinary enemy types and four regional elite encounters from the bible, plus required dungeon enemies and boss variants.
- Each enemy record needs region/subarea, level band, role, behaviour configuration using the existing AI framework, spawn groups, respawn, aggro/leash rules, XP/coin/material reward table, first-clear reward, elite/boss flags and asset/animation references.
- Define drops with exact item IDs, quantities, rates and eligibility. Use guaranteed first-clear rewards for important milestones. Prevent AFK and out-of-range reward eligibility. Ensure drop tables do not create progression dead ends or economy inflation.
- Use existing attack/AI patterns. Do not create a unique bespoke AI system for every creature. Give each enemy a distinctive gameplay identity and silhouette/animation brief.

D. NPCS, QUESTS, DIALOGUE AND REPEATABLE CONTENT
- Populate all 12 named NPCs and ambient NPC variants, with exact location, role, service, quest links, outfit/prop/animation requirements, interaction distance and dialogue states.
- Author all 10 main story quests, 20 skill quests (four per skill), 8 side quests, 3 dungeon quests and 10 repeatable commission templates.
- Every quest must include ID, title, giver, prerequisites, objective sequence, exact objective target IDs/quantities, dialogue, optional branch/bonus if approved, rewards, unlocks, journal text, map marker, completion conditions and resume/rejoin behaviour.
- Dialogue must sound like a coherent authored game, not generic AI exposition. Give each character distinct vocabulary, priorities, rhythm and personality. Keep lines concise and purposeful. Avoid repetitive “Greetings, adventurer!” filler. Environmental lore should reward curiosity and not dump exposition.
- Ensure the main story has a satisfying opening, escalating mystery, regional progression, climax and resolution/hook. Keep the critical path clear and achievable without maxing every skill.
- Repeatable commissions must use bounded variations, visible refresh rules, sensible reward budgets, anti-farming controls and no attendance penalty.

E. WORLD CONTENT AND DISCOVERY DATA
- Populate all named locations, route unlocks, shortcuts, checkpoints, signs, landmarks, secrets, caches, journals, inscriptions, lore pages and collectible IDs from the bible.
- Define each placement with exact parent/location/region, coordinates or named placement marker, orientation, interaction type, unlock state, discovery radius, quest/map/journal linkage and asset ID. Do not scatter collectibles randomly.
- Define 12 landmark discoveries, 8–12 lore entries and 25–35 achievements, with clear criteria, rewards, titles and UI presentation. Achievement criteria must be server-verifiable and not trivially exploitable.

F. DUNGEON AND REGIONAL EVENT RECONCILIATION
- Inspect the existing Phase 5 dungeon and event framework. Reconcile it with Hollow Sanctum and the Blightwood Colossus from the bible. Preserve existing implementation where it already satisfies the design.
- Populate room/encounter content, enemy groups, miniboss/final boss data, quest hooks, rewards, event contribution milestones and guaranteed first-clear rewards. Do not create a second instance system or boss framework.
- Ensure solo and party paths remain viable, supported scaling is bounded, disconnect/teleport failures recover and rewards are idempotent.

G. ECONOMY CONTENT INTEGRATION
- Audit existing currency, merchant, storage, marketplace and direct-trade work. Implement only missing MVP transaction/content pieces, integrating with existing Phase 6 social/trade entry points.
- Populate Frontier Coins sources/sinks, merchant stock and prices, storage rules, fixed-price marketplace listings/fees/expiry/cancellation and secure direct trade confirmation. Keep transactions server-authoritative, atomic, idempotent, logged and duplication-resistant.
- Preserve the locked monetization boundaries: no paid progression, no paid randomized loot, no premium currency or unapproved purchases. Do not enable monetization.

H. CONTENT VALIDATION
- Create automated validation for missing IDs, duplicate IDs, broken references, invalid quantities, inaccessible requirements, missing icons/assets, impossible quest prerequisites, invalid reward items and orphaned content.
- Validate every quest chain from a new synthetic profile and every tier's acquisition loop.
- Ensure all rewards use the existing server transaction path and profile persistence.

OUTPUT
Update content registries/data, content manifest, item/recipe/enemy/NPC/quest/achievement catalogues, reward tables, quest dialogue, world placement manifest, economy definitions, validation tests and documentation. Provide a content coverage report with counts and IDs. Do not claim completion for any record that is not actually present and tested. Hand off exact world placements and asset requirements to Prompt 2.
```

---

# PROMPT 2 — WORLD ART, ENVIRONMENT DESIGN, ASSET SOURCING, CHARACTER/CREATURE ASSETS AND WORLD ANIMATION

**This is a major art-production prompt. The world must become genuinely attractive, coherent, memorable and well decorated—not merely populated with props.**

```text
Act as the lead environment art director and Roblox technical artist for Forgotten Frontier. Transform the existing hub and four-region world into a visually cohesive, beautiful, interesting and deliberately composed fantasy MMO environment. The existing world is a foundation: preserve working routes, gameplay spaces and authored work, and upgrade/extend them. Do not reset the map or build a disconnected showcase that breaks gameplay.

The target feeling is a handcrafted fantasy adventure world with the approachable, readable, item-rich atmosphere of classic MMORPGs and polished Roblox SkyBlock-style experiences. The visual execution must be original. It should feel like a world a thoughtful environment team decorated over time—not a generic AI fantasy map or a random collection of Toolbox models.

A. WORLD COMPOSITION BEFORE DETAIL
For the hub, each region, outpost, dungeon entrance and event arena:
- Establish a clear macro layout: entry, main route, loops, side branches, activity zones, landmarks, vistas, shortcuts, safe return routes and sightline hierarchy.
- Identify the player's first view on entering, the next visible landmark, the main destination, optional discoveries and visual cues that guide travel without UI overload.
- Create foreground/midground/background layers. Use framing, elevation, silhouettes, bridges, gates, tree lines, rock formations, buildings and lighting to create depth.
- Ensure each subarea has a distinct identity and a memorable “hero view” or landmark. Do not make four recolours of the same biome.
- Make routes readable through shape, ground material, lighting, signs, banners and prop language. Avoid invisible maze navigation.
- Keep resource and enemy areas purposeful: clear gathering clearings, readable node clusters, combat spaces with room to manoeuvre, safe fishing edges, and no obstructed interaction points.
- Design player-scale details: benches, doors, stairs, railings, ladders, bridges, work surfaces, signs and props must fit the avatar and camera.
- Add environmental storytelling: abandoned carts, repaired structures, camps, workstations, trail markers, supply caches, worn paths, broken expedition equipment, old shrines, signs of habitation and clues to past events. Each cluster should tell a small story.

B. FRONTIER HAVEN — MAKE THE HUB FEEL LIKE A REAL MMO TOWN
Create a strong central silhouette and a memorable arrival sequence. Build the 10 bible districts as connected, legible neighbourhoods rather than isolated service kiosks. Establish:
- Arrival Green/South Gate: readable spawn vista, welcome sign, gatehouse, guards, road signs, carts, crates, lanterns and a clear route into town.
- Town Square: a unique central landmark, gathering space, benches, banners, fountain/well or carved monument, readable paths and a natural social focal point.
- Blacksmith Row: forge exterior/interior, chimney, furnace glow, anvil, quenching trough, ingot/tool displays, stacked fuel, work surfaces, signage and believable clutter arranged with restraint.
- Market Lane: stalls with varied silhouettes, awnings, produce/supply props, crates/barrels, price boards, marketplace terminal and a coherent pedestrian flow.
- Adventurer's Hall: strong public building identity, map wall, quest board, trophy display, steward desk, seating, expedition notices and interior focal point.
- Storage House: shelves, labelled crates, ledger/quartermaster desk and visible storage identity.
- Training Yard: targets, dummies, weapon racks, fencing, instructor space and clear safe combat boundaries.
- Fishing Dock: coherent waterfront, piers, boats, ropes, nets, fishing props, water edge, varied fishing spots and readable access.
- Residential Edge: 3–5 homes with varied rooflines and footprints, gardens, fences, woodpiles, paths and lived-in detail.
- Town Exit: gate, signs, banners and visible direction toward the first wilderness routes.

Avoid making every building a copy-paste box. Use a consistent modular architecture kit but vary footprint, roofline, height, trim, porch, chimney, window placement and prop clusters. Create a coherent town silhouette visible from a distance. Make the hub warm, welcoming and memorable, with strong day/night lighting if the existing lighting setup supports it.

C. GREENVEIL WOODS
Distinctly lush, calm and welcoming at its edges, progressively older and more mysterious deeper in. Build Outerwood, Deepwood, Silvermere Lake and Ancient Grove with:
- Layered canopy and varied tree silhouettes; avoid identical tree spam and perfectly uniform spacing.
- Ground cover placed in readable clusters: ferns, grass, mushrooms, roots, fallen leaves, stones, logs and small flowers. Leave negative space around paths, nodes and combat.
- Streams, shallow water, bridges, banks, waterfalls/inlets and the lake with shoreline composition and fishing access.
- Woodland props: forester shelter, abandoned supply cart, lookout, wolf den, old campfire, shrine, hollow tree, field notes and hidden cache.
- A distinct Ancient Grove focal tree and stone ring with restrained magical accents; make the place feel ancient through scale, roots, weathering and composition, not particle spam.
- Clear visual difference between safe fishing dock, normal gathering clearings and enemy territory.

D. IRONRIDGE PASS
Make the mountain feel geological, rugged and traversable. Build Lower Pass, Old Mines, Upper Ridge and Deep Veins with:
- Strong mountain silhouettes, switchbacks, layered rock faces, exposed strata, mineral seams and distant vistas.
- Timber mine supports, shafts, rail tracks, mine carts, sorting areas, tool storage, lift structures, lanterns and believable mining debris.
- Distinct tunnel profiles and readable loops; avoid a repetitive corridor maze.
- Broken bridge and upper overlook with a strong view toward the Ruins; make the repaired bridge route legible.
- Mineral deposits embedded naturally in the environment, with controlled glow only for special materials. Avoid neon ore clusters that look pasted on.
- Mine Warden arena and elite spaces with readable combat footprints, cover/obstacles that do not trap players, and a clear visual identity.

E. FORGOTTEN RUINS
Create an ancient civilisation with coherent architectural rules: repeating motifs, stone dimensions, carved bands, columns, arches, reliefs, statues, broken masonry, old roads, drainage/water systems and runic details. Build Broken Causeway, Sunken Temple, Forgotten Library and Hollow Depths with:
- A readable approach and distant ruin silhouette.
- Ruined structures that look like they once belonged to one civilisation—not random temple asset packs mixed together.
- Selective intact architecture contrasted with collapsed sections; believable rubble placement and traversal.
- Temple puzzle markers that are visible and discoverable from nearby clues; no pixel-hunt switches.
- Library shelves, desks, map room, reading chamber, paper/scroll props and archive storytelling.
- Underground lift, crystal cavern, pool and sealed gate with controlled lighting and clear return navigation.
- Ancient Sentinel / Ruin Keeper encounter spaces with readable silhouettes and clear telegraph floor visibility.

F. ASHENWILDS
Create a dangerous, visually distinct endgame frontier without relying on constant red fog and particles. Use charcoal, ash, rust-red earth, ember orange and muted violet accents. Build Ashen Trail, Ember Caves, Cindered Grove and Shattered Basin with:
- Burnt trees, ash drifts, exposed roots, scorched expedition structures, broken wagons and distant ancient forms.
- Ember-lit cracks and mineral seams as selective accents, not full-screen glow.
- Caves with strong rock composition, readable paths, varied chamber scale and purposeful mineral pockets.
- Cindered Grove with one striking burnt ancient tree, root shapes, stone ring and seed chamber.
- Shattered Basin with a clear event/dungeon approach, arena readability, safe return and checkpoint identity.
- Tier IV resource clusters placed as deliberate destinations and not hidden behind unclear collision or excessive enemy density.

G. WAYFARER'S REST, DUNGEON AND EVENT AREAS
- Make Wayfarer's Rest feel like a small, functional, believable refuge: shelter, supplies, fire/lanterns, notice board, storage/supply identity if approved, NPC staging and route signs.
- Make Hollow Sanctum's entrance visually foreshadow its interior theme. Build a coherent modular dungeon kit with room-to-room progression, visual motifs, lighting rhythm, encounter arenas, readable gates, reward/exit chamber and clear navigation.
- Make the regional boss arena recognisable from approach, with an intentional silhouette, clear combat boundaries and enough environmental storytelling to justify the event.

H. ASSET RESEARCH AND ACQUISITION
Do real asset research where tools and access permit. Search Roblox Creator Store/Studio Toolbox and permitted libraries for modular medieval/fantasy town kits, stylized foliage, trees, rocks, terrain materials, props, mine kits, ruins kits, water assets, NPC rigs, creature rigs, weapons/tools, item icons, UI icon packs, VFX and audio. Prefer compatible, coherent sets from credible creators over a random assortment.

For every candidate:
1. Record asset name, asset ID, creator, source URL/location, price, permission/usage status and date checked.
2. Inspect screenshots/mesh/material quality, dimensions, pivot, collision, texture resolution, triangle/part count and compatibility with Roblox avatars and current scale.
3. Inspect model hierarchy and every script/module. Treat all imported scripts as untrusted; remove or isolate anything not required and understood. Never run unknown scripts.
4. Check dependencies, animations, sounds, textures and package links.
5. Test in a disposable copy or isolated area before placing in the main world.
6. Recolour/material-adjust only where allowed and where it helps unify the kit. Do not destructively alter source assets without a recoverable copy.
7. Register accepted/rejected assets and why. No asset enters production unreviewed.

Use Creator Store packages as modular starting points if they fit. A kit can be assembled and art-directed; do not assume a whole pack is good just because one preview image looks attractive. If no suitable kit exists, build a reusable original kit in Studio using consistent dimensions/materials. Use procedural placement only for background dressing and controlled variation; hand-place hero landmarks, buildings, main paths, quest spaces, combat arenas and important prop stories.

I. DECORATION AND SET-DRESSING QUALITY
For every space, perform a dedicated dressing pass after the main geometry:
- Add large/medium/small prop layers with a clear density rhythm. Do not fill every square metre.
- Create intentional clusters around function: blacksmith tools near forge, fishing gear near docks, mining equipment near shafts, expedition supplies near camps, archive objects near desks.
- Vary rotation, scale and grouping subtly without making props look randomly scattered.
- Add wear and age where justified: edge wear, moss, dust, soot, chipped stone, repaired wood, fabric variation and water staining. Avoid applying every effect everywhere.
- Add signage, banners, labels and navigation cues at decision points.
- Frame vistas and landmarks with foliage, architecture, rocks or light.
- Hide seams and asset boundaries; align modular pieces; check floating props, clipping, z-fighting, bad pivots, repetitive patterns, stretched textures and inconsistent scale.
- Ensure all interactable objects remain visible and reachable; dressing must not block collision, camera, combat or pathing.
- Give each region a small set of signature props and repeat them intentionally to establish identity.

J. CHARACTERS, NPCS, ENEMIES AND ITEM MODELS
- Create or source a consistent stylized character/creature family. Maintain compatible rig type and scale.
- Named NPCs need distinctive but economical silhouettes, outfit palettes, profession props and readable identity. Avoid 12 recolours of one generic NPC. Use shared base rigs with meaningful outfit/accessory/hair/hat/prop differences.
- Ambient NPCs should reuse a controlled set of variants, not appear as cloned crowds.
- Enemies need silhouettes readable at gameplay camera distance. Use shape, posture, proportions, colour blocks and movement identity. Keep the same material/render language across regions.
- Bosses need a clear silhouette and visual hierarchy over ordinary enemies without excessive scale or unreadable effects.
- Create tool/equipment/item world models where they appear in hands, on characters, in the world or on display. Ensure pivots, attachments, grip and scale are correct.
- Create a consistent item-icon pipeline; item icons should be recognisable at small sizes, use consistent camera angle, lighting, background, padding and rarity treatment.

K. WORLD ANIMATION AND AMBIENT LIFE
Create/source and integrate appropriate clips using compatible rigs. Required categories:
- Player gathering: mining pick swing, woodcutting axe swing, fishing cast, waiting/idle, bite reaction, reel/catch, catch success/failure if supported, smithing hammer/forge work, crafting interaction.
- NPC: idle breathing/weight shift, turn/look, walk, talk, short gesture, service interaction, work loops (smith, miner, fisher, archivist), sit/stand where used.
- Ambient world: birds or small wildlife if supported, subtle foliage/water movement, flags/banners, lantern/furnace/water ambience. Keep performance in mind.
- Enemy: idle, locomotion, turn, attack anticipation, attack, recovery, hit reaction, stagger, defeat. Boss adds phase transition and signature moves.
- Social: only the approved emotes/gestures already supported by the project.

Animation quality requirements: correct rig/retargeting; no broken joints; no foot sliding in locomotion; no weapon/tool clipping; no sudden root teleport; clear anticipation and follow-through; readable attack timing; natural idle variation; correct loop seams; sensible priority/blending; server/client replication tested; no animation spam. Do not import random animation IDs without checking ownership and permission. Record source/ID/rig and test results.

L. LIGHTING, TERRAIN, PERFORMANCE AND FINAL WORLD QA
- Establish a consistent lighting baseline and region-specific adjustments. Check interiors/exteriors, shadows, fog, colour grading and time-of-day. Keep UI and interactables readable.
- Use terrain and mesh collision deliberately. Validate slopes, stairs, bridges, doors, water edges, fall recovery, invisible walls, spawn positions and camera clipping.
- Test every main route and shortcut at player movement speed. Check no softlocks, blocked doors, unreachable resources or inaccessible collectibles.
- Profile part count, mesh complexity, texture memory, draw calls where available, streaming behaviour, particle counts and mobile performance. Use LOD/streaming/low-effects options where supported.
- Test with the actual target camera at common distances. A beautiful asset that obscures enemies, nodes or quest markers is not acceptable.

VISUAL REVIEW GATE
Before marking a region complete, inspect screenshots and walk through it in Studio. Evaluate: composition, visual identity, route clarity, scale, prop quality, clutter, repetition, lighting, materials, collision, performance and how well it fits the art-direction bible. Fix obvious AI/free-model giveaways: mismatched styles, inconsistent scale, overuse of glow, repeated assets, floating props, random clutter, low-quality textures, bad seams, empty flat areas, noisy lighting and disconnected landmarks.

OUTPUT
Deliver a polished world, accepted asset register, source/permission audit, world screenshots, placement map, NPC/enemy/item asset mapping, animation catalogue, performance report, unresolved placeholders and handoff to Prompt 3. Record assets that could not be sourced instead of pretending they were installed.
```

---

# PROMPT 3 — COMPLETE MMO UI/UX, DESIGN SYSTEM, ANIMATIONS, VFX, AUDIO AND ACCESSIBILITY

**This prompt has an unusually high visual quality bar. The UI must feel like a cohesive, professionally designed game—not a generic generated dashboard.**

```text
Act as the principal MMO UI/UX designer, interaction designer, motion designer, technical UI engineer and audio/VFX director for Forgotten Frontier. The game should have a polished, tactile, information-rich fantasy MMO interface with the clarity and progression readability of classic MMORPGs and well-designed Roblox SkyBlock-style games. Create an original design, not a clone.

Do not simply reskin every existing screen. Audit the current UI, identify what is good, preserve functioning interactions, then establish one consistent visual system and upgrade every MVP screen to it. Prioritize visual hierarchy, readable information density, compactness, responsiveness, fast interaction, consistency and satisfying feedback.

A. CORE UI ART DIRECTION
Create a UI that feels like a physical adventurer's toolkit / guild interface, not a web app. Use a restrained palette based on the game's world: deep charcoal/slate or dark stained wood for primary surfaces; warm parchment/ivory for readable text surfaces; muted brass/gold for important borders and selected states; teal/forest accents for navigation or positive information; controlled red/orange for warnings and danger. The final exact palette must be defined in tokens and contrast-tested.

Use:
- Thin, deliberate frame borders and corner/edge details inspired by crafted fantasy objects.
- Restrained material texture only where it improves identity; avoid noisy textures behind text.
- Subtle depth through layering and consistent shadows, not glass blur or heavy bevels.
- Crisp, consistent icons with a common visual family and consistent padding.
- Strong typographic hierarchy: compact readable labels, clear headings, legible numeric values, deliberate line spacing and restrained display type.
- A stable grid, consistent spacing scale, alignment rules and panel proportions.
- Clear selected, hover, pressed, disabled, locked, focused, loading, error, success and unavailable states.
- Tactile feedback: subtle press/release, item pickup, tab switch, slot highlight, tooltip reveal and confirmation motion.

Avoid:
- Generic AI dashboards, huge rounded cards, excessive gradients, neon purple/blue, glassmorphism, random glows, inconsistent border radii, oversized headings, decorative fake statistics, excessive empty space, tiny text, mixed icon styles, emoji as production icons, random fantasy glyphs and needless animation.
- Making every interface a grid of identical cards. Different tasks need different layouts: inventory is a slot grid; dialogue is a character interaction; map is geographic; crafting is recipe/input/output; party is a compact member list; marketplace is a searchable listing interface.
- Decorative frames that reduce usable area or readability.

B. DESIGN SYSTEM AND COMPONENT LIBRARY
Build reusable tokens and components using the existing UI architecture:
- Colour tokens, typography tokens, spacing scale, border thickness, corner treatment, shadows, icon sizes, animation timings and sound hooks.
- Primary/secondary/tertiary/destructive buttons with all interaction states.
- Tabs, segmented navigation, dropdowns, toggles, sliders, checkboxes, search/filter fields, stepper/quantity selectors and tooltips.
- Panels, windows, headers, footers, dividers, section labels, badges, item slots, rarity frames, item comparison rows, progress bars, XP bars, cooldowns, counters, notifications and context menus.
- Modal/confirmation patterns, loading/empty/error/unavailable states and controller focus visuals.
- Responsive constraints and layout variants for desktop, mobile/tablet and controller/TV safe areas.
- A consistent close/back/escape behaviour and modal priority/focus management.

Do not create a new framework if the existing one can be extended. Ensure reusable components are genuinely used across screens; do not duplicate visually similar components with slightly different styling.

C. HUD AND ALWAYS-AVAILABLE GAMEPLAY UI
Design a compact, carefully composed HUD that preserves world visibility:
- Health/resource/combat status using existing game stats.
- Adventurer XP/level and current skill feedback without covering the centre of the screen.
- Target/interaction prompt with clear action, distance/state and hold progress if relevant.
- Quest tracker with concise objective and progress; pin/unpin and collapse behaviour.
- Compass/region/important marker treatment if approved by the existing design.
- Party status, event/boss status and notifications that appear only when relevant.
- Contextual interaction prompts for NPCs, nodes, doors, stations, collectibles and quest objects.
- Clear feedback for inventory full, requirement unmet, tool tier too low, locked route, unavailable interaction and network/persistence errors.

HUD should be legible at common screen sizes, avoid overlap, respect mobile safe areas and allow the player to see combat telegraphs and resource nodes.

D. INVENTORY, EQUIPMENT AND ITEM PRESENTATION
This is a signature MMO screen and must be especially polished:
- Clear inventory slot grid with consistent slot size, spacing and item icon framing.
- Category/filter/sort/search controls where supported; stack counts, lock/quest markers, rarity, equipped state and new-item state.
- Tooltips with name, rarity, type, tier/bracket, requirements, stats, source/use and comparison to currently equipped item where relevant.
- Item detail panel with icon/model preview where supported, readable stat rows and concise flavour text.
- Equipment slots arranged in a clear character/loadout layout. Make equipped gear visually and textually obvious.
- Drag/drop only if robustly supported; otherwise use click/tap selection and context actions. Do not create unreliable drag behaviour.
- Clear item use/equip/unequip/sell/trade/lock actions with confirmation for destructive or valuable actions.
- Rarity treatment must use colour plus shape/symbol/border or label, never colour alone. Six rarity levels must be visually distinct without making the screen rainbow-coloured.
- Item icons must use one consistent art pipeline: same view angle, lighting, shadow direction, padding, background family and scale. Avoid mixing 3D renders, flat clip-art and unrelated marketplace icons.

E. SKILLS, PROGRESSION, CRAFTING AND FISHING UI
- Skills screen: five skill identities, level, XP progress, next milestone, unlocks, tier information, available activities and relevant tools. Keep information scannable.
- Skill detail: current/next requirements, what is unlocked, where to train and meaningful milestone rewards.
- Crafting/refining: station context, recipe list, ingredient availability, missing ingredient state, output preview, quantity, XP reward, craft action and success feedback. Make it obvious why a recipe is locked.
- Fishing: spot/tier context, cast/bite/reel feedback, catch reveal, fish journal, species discovery and collection progress. Avoid intrusive UI over the water.
- XP feedback: satisfying but restrained gain numbers, progress animation, milestone/unlock notification and optional reduced-motion behaviour.

F. QUEST, DIALOGUE, MAP, JOURNAL AND DISCOVERY UI
- Quest journal with main/side/skill/dungeon/repeatable grouping, clear active/completed/locked states, objective list, progress, rewards, location and concise descriptions.
- Compact pinned quest tracker; objective update animation must not obscure combat.
- Dialogue window with speaker name, portrait or character marker if available, readable lines, distinct choices and clear continue/close state. Keep line lengths manageable and avoid giant text boxes.
- World map with a clear geographic hierarchy, discovered/undiscovered states, player position, region labels, known routes, locked route explanation, quest markers, checkpoints and legend. Use original map art/geometry consistent with the actual world layout; do not use an unrelated fantasy parchment background as a substitute for a real map.
- Landmark/lore discovery presentation: concise title, small icon/illustration, short text and journal update. Avoid full-screen interruption for every tiny pickup.
- Achievement/bestiary/collection screens with completion progress, category filters, reward previews and meaningful empty states.

G. SOCIAL, PARTY, PROFILE, TRADE AND ECONOMY UI
Preserve existing Phase 6 systems and connect the UI to the actual APIs:
- Party member list, leader marker, member status, invite/accept/decline, leave/kick/transfer and privacy state.
- Friend/party transition and reconnect states that accurately reflect supported Roblox capabilities.
- Public profile with only approved fields, achievements, titles, collections and appearance; privacy controls.
- Group finder if approved and implemented; clear filters, listing states and safe joining flow.
- Merchant: buy/sell, quantity, price, inventory capacity and confirmation.
- Storage: clear inventory/storage separation, stack transfer, capacity and error states.
- Marketplace: browse/search/filter, listing detail, fixed price, seller display policy, fees, listing/cancel states, purchase confirmation and result. No auction/buy-order features unless explicitly approved.
- Direct trade: offer panels, item/quantity selection, ready/confirm states, clear final summary, changed-offer invalidation, cancel/timeout, completion and error handling. Prevent accidental confirmation of changed offers.
- Mute/block/report and settings: clear, accessible, safe, honest about what each control does.

H. VISUAL HIERARCHY AND INFORMATION DESIGN
For every screen answer: What is the player's primary task? What must be noticed first? What can be secondary? What is the next action? What is the state if unavailable? Use consistent alignment, grouping, contrast and proximity. Keep text concise. Do not cram every possible statistic into the first view; use progressive disclosure and tooltips. Keep high-frequency actions close to the cursor/thumb and avoid unnecessary nested menus.

I. MOTION DESIGN SYSTEM
Create a documented motion language with timings/easing/distance/scale and reduced-motion alternatives. Use motion to communicate state, not decorate empty space.
- Panel open/close: short, controlled fade/slide/scale with consistent origin and no bouncy overshoot.
- Tab switch: subtle underline/selection movement and content transition.
- Button press: tiny depth/scale/brightness feedback, quick release.
- Item pickup/equip: icon travel or concise slot highlight, no giant spinning reward explosion.
- Tooltip: quick, stable reveal with no jitter; delay only where needed.
- Quest update: compact tracker pulse/line change and brief notification.
- Level-up/unlock: distinctive but restrained celebratory sequence, sound cue and clear text.
- Error/denied: concise shake or border cue only if it does not impair accessibility.
- Map/marker: subtle highlight and clear selection transition.
- Trade confirmation: unmistakable state change; if offer changes, clear ready/confirm states and show why.
- Boss/event: readable phase/status transitions with no screen-covering animation.

Respect reduced motion, avoid long delays before interaction, do not animate every element at once, and avoid motion that hides information or creates nausea.

J. FULL CHARACTER AND GAMEPLAY ANIMATION CATALOGUE
Audit existing animation IDs and clips. Build a table of every required animation with rig, source, priority, loop status, duration target, trigger, blend behaviour, tool/weapon attachment and test result. Reuse compatible high-quality clips when permitted; create/refine missing clips. Do not use random mismatched animation packs.

PLAYER BASE
- Idle variations: neutral breathing, subtle weight shift, occasional head/shoulder movement; no exaggerated looping gestures.
- Walk/run/sprint: correct foot contact, stride length, turning, acceleration/deceleration and stop transitions.
- Jump/fall/land: anticipation, airborne pose, landing compression and recovery.
- Equip/unequip: readable hand/weapon/tool movement with correct attachment and no clipping.
- Hit reaction/dodge/guard/block if these actions exist; match actual combat mechanics.

GATHERING AND CRAFTING
- Mining: tool raise, anticipation, controlled strike, contact, follow-through, recovery; vary slightly by tool without random timing.
- Woodcutting: stable stance, axe arc, contact and recoil; tree feedback must align with impact.
- Fishing: cast, line settle, idle wait, bite reaction, reel/catch, success pose; line/rod alignment and timing must be tested.
- Smithing: hammer raise/strike, anvil contact, work loop, pause and completion; tool and hand alignment must be correct.
- Crafting/station interactions: brief, readable, non-repetitive service pose; avoid forcing long animations for quick UI actions.

COMBAT
- Every player attack family supported by the existing combat system: anticipation, active strike, follow-through, recovery and cancel/blend rules. Attack animation timing must match hit windows and server-authoritative gameplay.
- Enemy idle, locomotion, turn, attack anticipation, active attack, recovery, hit reaction, stagger and defeat.
- Elite variants need stronger posture/readability but can reuse base clips with deliberate modifications.
- Boss: idle/locomotion, each attack anticipation/attack/recovery, phase transition, stagger if supported, defeat and reward transition. Telegraph pose must clearly communicate danger and timing.
- Avoid animation-only hitboxes or client-trusted damage. Animation timing is presentation; server combat remains authoritative.

NPC AND AMBIENT
- NPC idle variations, turn/look, walk, talk, short gestures, service interaction and profession work loops.
- Ambient NPCs should not all play the same synchronized loop; stagger start times and use a controlled set of variations.
- Ambient wildlife/flags/foliage/water motions only where they add life and remain performant.

ANIMATION QUALITY CHECKLIST
- Correct rig type and retargeting; no joint collapse, twisting, stretched limbs or broken accessories.
- No foot sliding, hovering, sudden root jumps, weapon/tool clipping or mismatched grip.
- Loop seams are clean; timing feels weighted; anticipation and follow-through are readable.
- Animation priorities and blending do not interrupt controls or combat responsiveness.
- Network replication and ownership behave correctly in multiplayer.
- Low-end/mobile performance is acceptable; animation count and update frequency are controlled.
- Every animation has source/permission and a tested asset ID or is explicitly labelled placeholder.

K. VFX DESIGN
Create one consistent restrained effect language. Effects must communicate material, rarity, damage, status, event or discovery clearly. Build reusable effect templates rather than unique particle chaos.
- Gathering contact: small material-specific impact, restrained particles and node state feedback.
- Resource depleted/respawn: clear but brief state change; no huge explosion.
- Loot: rarity-appropriate pickup/reveal with high rarity reserved for genuinely special rewards.
- Skill XP/level: subtle progress effect and milestone cue.
- Combat: hit impact, block/parry if supported, damage/status indicators, enemy telegraphs, defeat effects and boss phase cues.
- Quest/discovery: small readable confirmation and landmark marker.
- Environment: controlled mist, embers, leaves, water movement and light shafts where they support atmosphere.
- Regional event/dungeon: clear start/phase/result effects with mobile-safe intensity.

Use particle budgets, cleanup, pooling where appropriate, low-effects mode and reduced-motion support. Never use colour alone to communicate attack type or rarity. Telegraphs must remain visible under low graphics settings.

L. AUDIO DESIGN
Create a cohesive sound palette and catalogue. Use original or appropriately licensed audio only; verify moderation and permissions. No copyrighted music or unlicensed sound rips.
- UI: soft, consistent click/select/back/confirm/error/tab/item/level/quest/trade sounds. Avoid harsh repeated pings.
- Hub: warm, safe, lightly populated ambience with subtle town activity, forge, market and water layers.
- Greenveil: birds, leaves, stream, gentle forest ambience; lake has distinct water/dock ambience.
- Ironridge: wind, distant mine activity, timber/metal creaks, pick impacts and cave ambience.
- Ruins: restrained wind, stone resonance, distant water, subtle ancient ambience; avoid generic horror drones.
- Ashenwilds: dry wind, distant ember crackle, sparse environmental details; no constant loud fire loops.
- Gathering: distinct wood/stone/ore/fishing/smithing material feedback.
- Combat: readable attack/impact/block/enemy cues, not excessive overlapping sounds.
- Boss/events/dungeon: signature stingers, phase cues, encounter ambience and result cues; preserve mix clarity.
- Music: original/licensed region and encounter themes if available. Use sensible volume and avoid abrupt loop seams.
- Independent volume controls for music, SFX and ambience; mute and low-volume states.

M. RESPONSIVE, ACCESSIBLE AND DEVICE-SPECIFIC QA
- Desktop: keyboard/mouse focus, hover states, tooltips, window placement and no excessive cursor travel.
- Mobile: touch targets, thumb reach, safe areas, compact layouts, no hover-only information, no tiny text, no accidental destructive taps.
- Controller: predictable focus order, visible focus, sensible tab navigation, back/close behaviour and no mouse-only interaction.
- Test common aspect ratios, UI scale settings and different text lengths. Use localization-ready layout.
- Ensure sufficient contrast, scalable text, non-colour-only status, readable numeric values, captions/subtitles where dialogue/audio carries essential information, reduced motion and effects settings.
- Make sure HUD/UI never obscures enemy telegraphs, gathering nodes or interaction targets.

N. VISUAL QA — BE RUTHLESS
Inspect every screen in Studio at real play resolution. Capture screenshots of HUD, inventory, equipment, skills, crafting, quest journal, dialogue, map, collections, merchant, storage, marketplace, trade, party, profile, settings, dungeon/event UI and mobile/controller layouts.

Review each for: hierarchy, spacing, alignment, readability, icon consistency, visual identity, visual noise, contrast, responsiveness, interaction clarity, empty/error states and animation quality. Remove anything that looks like an AI-generated template, generic web dashboard, mismatched icon pack, placeholder art pretending to be final, or decoration with no purpose. Refine until all screens feel like one product.

OUTPUT
Deliver design tokens, reusable UI components, upgraded screens, motion specification, animation catalogue, VFX catalogue, audio catalogue, accessibility/device QA evidence, screenshots, source/permission register, remaining placeholders and handoff to Prompt 4.
```

---

# PROMPT 4 — FULL MVP INTEGRATION, PLAYTHROUGH, POLISH AND RELEASE-READINESS AUDIT

```text
Act as the final integrated production and QA team. Your job is to verify that the content bible has become a coherent playable MVP in the actual Roblox experience. Do not merely inspect code or run unit tests. Play the game, inspect the world and UI, and fix the defects discovered.

A. CONTENT COMPLETENESS
- Compare every bible/spec record against the live registries and Studio place.
- Verify all five skills and four tiers have meaningful accessible activities, tools, materials, unlocks and rewards.
- Verify all gear brackets, approved slots, recipes, fish, items, drops, enemies, elites, NPCs, quests, commissions, collectibles, lore entries, achievements, dungeon content and event rewards exist and resolve.
- Verify every record has a valid icon/model/approved placeholder and asset register entry.
- Verify no duplicate, orphaned or inaccessible content remains.

B. FULL NEW-PLAYER PLAYTHROUGH
Use a fresh synthetic profile and play from first spawn through the main story and intended first dungeon completion. Test:
- onboarding and first hub navigation;
- first NPC interactions and quests;
- gathering, fishing, combat, inventory, crafting, equipment and progression;
- travel through all four regions and their named districts;
- unlocks, routes, shortcuts, checkpoints and return trips;
- regional elites and event boss;
- all quest objective types and rewards;
- dungeon entry, party/solo flow, encounters, boss, completion and exit;
- currency, merchant, storage, marketplace and direct trade where enabled;
- achievements, collections, lore and bestiary;
- save, leave, rejoin and recovery at meaningful milestones.
Record actual time and friction points. The bible's 2–4 hour target is a design target to evaluate, not a reason to artificially pad travel or grind.

C. MULTIPLAYER AND ECONOMY SAFETY
Test with multiple clients: party invites/privacy/leadership, party transitions, co-op objectives, event participation, dungeon scaling, profile privacy, social controls, trading, marketplace purchases/cancellations and disconnect cases. Attempt invalid client requests and duplicate transaction/reward claims. Confirm server validation, idempotency, atomicity, rate limits, eligibility and logs. Never use live player data.

D. WORLD AND ART REVIEW
Walk every region and inspect screenshots from actual player camera angles. Check composition, landmark identity, route clarity, scale, terrain, prop dressing, material consistency, lighting, asset seams, collision, enemy/node visibility, camera obstruction, repetition, clutter and performance. Check that hub districts feel inhabited and each region is visually distinct. Remove or replace low-quality/mismatched assets, random clutter, floating props, bad pivots, repeated prefab spam, noisy effects and generic AI-looking decoration. Verify every hero view and landmark.

E. UI/ANIMATION/AUDIO REVIEW
Inspect every UI screen at desktop, mobile and controller layouts. Test all interaction states. Check text size, contrast, spacing, hierarchy, icon consistency, responsive behaviour, focus navigation and safe areas. Inspect animations for foot sliding, clipping, timing, blending, loop seams, replication and responsiveness. Check VFX clarity and performance; verify audio balance, volume controls, loop seams and source permissions. Reduced-motion and low-effects settings must work.

F. PERFORMANCE AND STABILITY
Profile representative low-end mobile and desktop conditions. Inspect memory, loading, streaming, part/mesh/texture/particle counts, animation load, network traffic and server performance. Fix major spikes, long stalls, runaway effects, excessive replication and pathfinding issues. Confirm error handling for failed data load, teleport, remote request and transaction. Preserve backups and migration safety.

G. RELEASE BLOCKERS
Do not mark MVP ready if any of these remain: critical data loss/corruption; item/currency duplication; exploitable rewards or client authority; broken main story or core loop; inaccessible progression; serious player-safety gap; unusable mobile/controller experience if supported; severe performance issue; broken dungeon/event; unlicensed or malicious asset; major UI flow failure; or world geometry that traps/softlocks players.

H. FINAL DELIVERABLES
- Updated `CONTENT_GAP_MATRIX.csv` with every row resolved or explicitly deferred.
- `MVP_CONTENT_COMPLETION_REPORT.md` with counts, coverage and evidence.
- `MVP_PLAYTHROUGH_REPORT.md` with step-by-step playthrough and measured friction/time.
- `WORLD_ART_QA_REPORT.md` with region screenshots and issues/fixes.
- `UI_ANIMATION_AUDIO_QA_REPORT.md` with screen/device/animation/audio results.
- `PERFORMANCE_AND_SECURITY_REPORT.md`.
- Updated asset register with sources/permissions and final/placeholder status.
- Updated `POLISH_BACKLOG.md`, project status and agent handoff.
- Exact list of remaining blockers, owner approvals and recommended post-MVP work.

Give a clear final verdict: MVP ready for closed testing, not ready, or ready only after named blockers are resolved. Do not publish or change production settings.
```

---

# FINAL OWNER REVIEW CHECKLIST

Before considering the expansion complete, inspect these yourself in Studio:

- [ ] Frontier Haven looks like a designed town with a recognisable silhouette, not a collection of service boxes.
- [ ] Each of the four regions has a distinct identity, memorable landmark, coherent materials and intentional decoration.
- [ ] Main routes are obvious without being sterile; side paths and secrets reward exploration.
- [ ] No obvious free-model mashup, random asset styles, floating props, repeated clutter or generic AI fantasy decoration.
- [ ] NPCs and enemies have distinct silhouettes, profession/region identity and fitting animation.
- [ ] Gathering, fishing, smithing and combat animations look intentional, align with tools and feel responsive.
- [ ] Inventory, equipment, skills, crafting, quest, map, party and economy UI all look like one coherent MMO interface.
- [ ] UI is readable and attractive at desktop and mobile sizes, with controller navigation where supported.
- [ ] Item icons share one visual family and rarity is communicated by more than colour.
- [ ] Audio and VFX improve feedback without becoming noisy or obstructive.
- [ ] Every imported asset has been inspected, permission-checked, script-audited and registered.
- [ ] The complete new-player experience is playable and save/rejoin works.

**The quality target is not “all the features exist.” It is “the features belong to one cohesive, beautiful, playable game.”**
