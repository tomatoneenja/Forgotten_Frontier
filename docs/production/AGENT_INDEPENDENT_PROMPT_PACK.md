# FORGOTTEN FRONTIER

# Agent-Independent, Asset-Complete Cursor Production Prompt Pack

> **Historical pack — original Phases 0–6.** Current building and content work follow:
> - `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`
> - `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`
>
> Do not restart this pack’s original phase sequence. Use it only as history for the foundations those phases already built. Where this file names `POLISH_BACKLOG.md` or similar, the live placeholder backlog is `POLISH_UPDATE.md`.

**Version:** 2.0 --- Expanded production specification\
**Project root:** `D:\Forgotten_Frontier`\
**Rojo project:** `D:\Forgotten_Frontier\project-template`\
**Working title:** Forgotten Frontier (final public title remains an
owner approval)\
**Purpose:** Give separate Cursor agents enough context to execute each
phase without relying on conversation memory or another agent's hidden
context.

------------------------------------------------------------------------

# READ THIS FIRST --- HOW THIS PACK WORKS

This pack is deliberately designed for **separate agents with no shared
conversation memory**. Every phase prompt repeats the game premise,
locked design constraints, technical rules, asset workflow, handoff
requirements and definition of done. Never assume an agent has read an
earlier chat or knows what another agent did.

Use one phase prompt per agent/session. The agent must inspect the
actual repository and Studio place before changing anything. The agent
must read the project's source-of-truth documents, but it must also
receive enough context in its prompt to avoid making dangerous
assumptions if those files are missing.

## Recommended project files

Keep these files at the repository root. If some already exist, inspect
and update them; do not overwrite useful history.

``` text
D:\Forgotten_Frontier\
  AGENT_START_HERE.md
  Game_Design_Bible.md
  DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md
  decision_register.csv
  DECISION_RECONSTRUCTION_NOTES.md
  TECHNICAL_ARCHITECTURE.md
  PLAYER_DATA_SCHEMA.md
  CONTENT_BIBLE.md
  WORLD_AND_LEVEL_DESIGN.md
  QUEST_AND_NPC_CATALOGUE.md
  ITEM_RECIPE_AND_LOOT_CATALOGUE.md
  ENEMY_AND_BOSS_CATALOGUE.md
  UI_UX_SPECIFICATION.md
  ART_AND_ASSET_BIBLE.md
  ANIMATION_AUDIO_VFX_CATALOGUE.md
  ASSET_SOURCING_REGISTER.csv
  ASSET_ACCEPTANCE_CHECKLIST.md
  QA_AND_RELEASE_CHECKLIST.md
  MVP_TRACEABILITY.csv
  PROJECT_STATUS.md
  AGENT_HANDOFF.md
  TEST_EVIDENCE.md
  KNOWN_ISSUES.md
  SECURITY_REVIEW.md
  PERFORMANCE_BUDGET.md
  LIVE_OPERATIONS_RUNBOOK.md
  PUBLICITY_AND_COMMUNITY_PLAN.md
  /docs/phase-plans/
  /docs/phase-reports/
  /docs/agent-handoffs/
  /assets/references/
  /assets/source/
  /assets/exports/
  /assets/placeholders/
  /assets/licenses/
  /tests/
  /project-template/
```

If the existing repository uses different names or paths, preserve its
structure and document the mapping in `AGENT_START_HERE.md`. Do not
create duplicate competing versions of the same document.

## The repeatable agent protocol

Every agent, every phase:

1.  Read this prompt pack and all relevant project documents. If a
    required file is missing, reconstruct a concise, clearly labelled
    working brief from the source files that do exist. Never invent a
    locked decision.
2.  Inspect Git status, current branch, last known-good commit, Rojo
    mapping/build, actual code tree, Studio hierarchy, asset registry,
    test status and current phase report.
3.  Produce a **baseline audit** with statuses: `VERIFIED COMPLETE`,
    `IMPLEMENTED NOT VERIFIED`, `PARTIAL`, `MISSING`, `BLOCKED`,
    `POST-MVP`.
4.  Produce a phase plan with task IDs, dependencies, file/Studio-object
    targets, server/client/shared ownership, asset IDs, acceptance
    criteria and tests.
5.  Implement the next smallest coherent batch. Do not dump an entire
    phase into one giant script or one unreviewable Studio operation.
6.  Use tools that are actually connected. Discover the current Studio
    MCP tools at runtime; never assume a tool exists because an old
    prompt mentions it.
7.  Build/test after each coherent batch. Capture actual evidence. Never
    label an untested feature complete.
8.  Update the traceability register, asset register, project status,
    test evidence, known issues and handoff.
9.  Commit a known-good checkpoint after passing batches. Do not rewrite
    history or force-push.
10. Stop for owner approval at the approval gates below.

## Owner approval gates --- never bypass

Ask the owner before: - Publishing a place, opening public access,
changing production settings or production data. - Spending Robux,
buying Creator Store assets, installing paid plugins, creating paid
products or activating live monetization. - Adding dependencies/plugins
with broad permissions, granting
network/data-store/load-string/capability permissions, or running
unfamiliar code. - Deleting/replacing substantial authored Studio
content, bulk asset swaps or destructive refactors. - Changing locked
design decisions, scope, lore, monetization philosophy, player safety
rules or data schema in a breaking way. - Using external assets where
usage rights, attribution, redistribution, moderation or ownership are
unclear. - Announcing a release date or publishing public marketing
statements.

Routine, reversible work within approved scope can proceed without
asking about every line.

------------------------------------------------------------------------

# PART I --- CANONICAL GAME BRIEF (REPEATED FOR EVERY AGENT)

## 1. Product vision

Forgotten Frontier is a Roblox-first stylized fantasy adventure RPG with
MMORPG-like depth and satisfying short-session feedback. Players choose
among combat, gathering, crafting, exploration, quests, collections and
social play. Frequent small rewards feed longer-term skill mastery, gear
progression, discoveries, dungeons and community goals.

It must feel approachable and rewarding quickly, not like a slow, empty
MMORPG. A player should be able to play solo and still make meaningful
progress. Co-op adds convenience, shared experiences and modest bonuses
without making solo play second-class.

## 2. Core loop

Choose an activity → fight/gather/explore/interact → receive immediate,
readable feedback → gain XP/resources/currency/items → improve
skills/equipment/collection → unlock an activity, recipe, quest, area or
challenge → choose the next goal.

## 3. Locked MVP pillars and features

### Launch skills --- all five must have a complete basic gameplay loop

-   **Combat:** weapon-based encounters, enemy families, Combat
    progression and weapon mastery.
-   **Mining:** pickaxe/resource nodes, ore tiers, node state, rewards,
    Mining XP.
-   **Woodcutting:** axes/tree resource types, tool/skill requirements,
    regrowth, Woodcutting XP.
-   **Fishing:** rod/fishing spots, a distinct fishing interaction,
    catch tables, Fishing XP.
-   **Smithing:** refinement and crafting of weapons, armour and
    gathering tools; Smithing XP.

Each skill has individual XP/levels, milestones, unlocks, passive
benefits, contracts, discoveries and two compact launch specialization
paths. Specialization is additive. Switching is initially free once;
later switches cost in-game currency. Avoid creating a giant skill tree
that a solo developer cannot maintain.

### Character and progression

-   Overall Adventurer progression plus individual skill XP/levels and
    weapon mastery.
-   Relevant skill/tool/weapon requirements for selected advanced
    content.
-   Clear level-up rewards and unlock notifications.
-   Skill milestone progression and specialization path choices.
-   Progression must not depend on paid boosts.

### Items, equipment and loot

-   Item categories: weapons, armour, gathering tools, accessories,
    consumables, resources/materials and collectibles/special items.
-   Combat slots: two active weapon slots, helmet, chestplate, leggings,
    boots and two accessories. Gathering tools are separate.
-   Six rarity tiers: Common, Uncommon, Rare, Epic, Legendary, Mythic.
-   Named unique items sit outside ordinary rarity ladder; curated
    modifiers only where defined.
-   Sidegrades and specialized gear should coexist with tier upgrades.
-   Selected 2-piece/4-piece set bonuses; mixing remains viable.
-   Enhancement caps vary by tier; no item destruction. Enchantments are
    limited, choice-based and replaceable.
-   No equipment durability.
-   Eligible gear appearances unlock permanently for transmog. Multiple
    loadouts.
-   Common loot auto-collects; valuable rewards get special
    presentation.
-   Bosses give a relevant guaranteed reward plus rare opportunities.
    Eligibility uses meaningful contribution, not final hit. Publish
    important rare-drop odds in suitable UI and use transparent bad-luck
    protection for selected important drops.
-   Duplicate items have valid uses: keep, sell, dismantle or trade if
    eligible.

### World

-   One central **Magical Frontier Town** hub.
-   One medium, dense first adventure region called **Forgotten
    Frontier**.
-   Four recognizable subareas plus smaller hidden locations.
-   Main path with loops, branches, shortcuts and moderate verticality.
-   One small functional outpost.
-   Hub and outpost are safe; wilderness is dangerous.
-   Gathering districts, enemy camps/patrols/roaming elites, landmarks,
    secrets, lore, collectibles, journals and treasure.
-   Progressive map discovery, optional minimap, compass and objective
    tracking.
-   Day/night/weather can add atmosphere and selected event variations,
    but essential progression cannot require waiting.
-   One polished instanced dungeon with solo and flexible small-party
    scaling, one dungeon boss, one regional event boss and one or two
    repeatable regional event types.

### Quests and NPCs

-   Introductory main story arc resolves a local mystery and introduces
    a larger mystery.
-   Main storyline plus regional and side questlines.
-   Short scenes, concise NPC dialogue and environmental storytelling.
-   Small memorable named NPC cast plus ambient NPCs.
-   Bounded dialogue consequences; avoid branching the campaign into
    many independently maintained stories.
-   Reusable objective types across combat, gathering, crafting,
    delivery, exploration, investigation and cooperative tasks.
-   Unlimited quest acceptance; limited pinned objectives.
-   Abandoned quests generally resume with progress preserved.
-   Optional bonus objectives.
-   Party progress only for eligible participants and supported
    objectives.
-   Optional repeatable contracts, commissions and bounties;
    daily/weekly rotations must not punish absence.
-   Organized journal with progress, hints, locations and lore.

### Multiplayer and social

-   Public hub and region servers; reserved dungeon instances.
-   Moderate population tuned through testing.
-   Flexible small parties with configurable cap, invites, leadership,
    member controls and privacy: open/friends-only/invite-only.
-   Roblox friend integration where supported.
-   Party-aware transitions, leader transfer, rejoin where the
    activity/instance permits, optional ready check and optional group
    finder.
-   Server-validated cooperative progress and modest bonuses.
-   Player profiles: achievements, progression, collections and
    appearance with privacy controls.
-   Chat via Roblox-supported tools, quick signals, emotes and
    contextual interaction wheel.
-   Mute/block/report/privacy/safety controls.
-   Lightweight mentorship, commendations and community projects where
    practical.
-   Guilds and housing are post-MVP.
-   **Private servers are not in current feature set.**

### Economy and monetization

-   One primary in-game currency; a small number of account-bound
    special currencies only if already approved in the design.
-   NPC merchants with regional identity and stable reference prices.
-   Global fixed-price marketplace, partial stacks, listing durations,
    transparent fees, safeguards and relevant history/average price
    displays if included.
-   Secure direct player trading with double confirmation and
    atomic/recoverable exchange.
-   Buy orders and player crafting commissions are post-MVP.
-   Cosmetic-first monetization only.
-   No paid XP, damage, drop-rate, progression or competitive
    advantages.
-   No paid randomized rewards, no extra premium currency, no MVP
    subscription.
-   Earnable cosmetics must be desirable and visible.
-   Initial shop is small and curated; approximately 3--4 permanent
    cosmetic gamepasses, cosmetic products, outfits, weapon appearances,
    emotes, titles, cosmetic companions/pets, cosmetic effects and
    appearance presets only where approved.
-   Roblox Managed Pricing; retrieve current prices dynamically. Never
    hardcode assumptions about regional price.
-   Transparent genuine discounts and durations.
-   Controlled, recipient-bound gifting only if approved.
-   Server-side receipt processing, idempotency and recovery.
-   No live purchases or Robux spending without owner approval.

### Visual and UX direction

-   Stylized adventurous fantasy, Roblox-compatible proportions and
    readable silhouettes.
-   UI palette: dark slate + gold + teal, with warm readable neutral
    text.
-   Modern readable typography and restrained fantasy display headings.
-   Cohesive stylized icon system.
-   Rarity uses colour plus symbol, border and optional effects; never
    colour alone.
-   Distinct regional palettes while maintaining UI readability.
-   Modular handcrafted environment kits and recognizable NPC/enemy
    designs.
-   Short purposeful UI transitions; reduced-motion option.
-   Responsive safe-area-aware UI, touch-friendly mobile controls,
    controller navigation and device-aware interaction prompts.
-   English launch, localization-ready text.
-   Scalable VFX and graphics options; mobile performance matters.

### Technical direction

-   Modular server/client/shared architecture.
-   Server authoritative for combat outcomes, enemy state, XP,
    progression, inventory, currency, loot, crafting, quests,
    marketplace, trading and purchase receipts.
-   Centralized profile service and controlled APIs.
-   Persist durable progress; derive temporary state.
-   Versioned profiles/migrations, session locking, autosaves,
    checkpoints, retries, recovery and safe load failure (never
    overwrite valid data with defaults on load failure).
-   Centralized data-driven content definitions and asset registry.
-   Centralized validated transaction handling and duplicate protection.
-   Partially managed Rojo + Git: filesystem is source of truth for
    Rojo-managed code; Studio is source of truth for authored visual
    world assets.
-   One main Place plus reserved dungeon instances.
-   Progressive strict typing for core systems.
-   Least-privilege Cursor/tool permissions.
-   AI-generated assets: generate/source → inspect → test → optimize →
    approve → register.
-   Small scoped AI tasks with acceptance criteria and completion
    reports.
-   Continuous multiplayer, mobile, controller and regression testing.

## 4. Scope exclusions

Do not add these to MVP unless the owner explicitly reopens scope: -
Guild implementation. - Player housing. - Private servers. - Additional
regions, dungeons or launch skills. - Advanced marketplace buy orders. -
Paid progression advantages. - Paid randomized rewards. - Additional
premium currency. - MVP subscription. - Large procedural world systems
that replace handcrafted content. - Unbounded branching narrative or
huge NPC schedules. - Complex crafting commissions or other systems
explicitly marked post-MVP.

## 5. Unknowns must remain labelled as unknown

Do not fabricate: the exact historic wording for early decisions 1--31
and decision 35; final public title; final lore/currency names; exact
subarea names/map coordinates; final enemy and boss names; quest prose;
exact item/recipe catalogue; XP curves, stats, drop rates, prices,
marketplace fees, event timing, server caps or device performance
targets. Propose compact options and request owner approval where a
decision materially affects the game. Otherwise use clearly marked
temporary IDs and tune through tests.

------------------------------------------------------------------------

# PART II --- ASSET-FIRST PRODUCTION SYSTEM

Every agent must use this system. It is not acceptable to leave vague
tasks like "add art", "polish UI" or "make animations".

## 1. Asset sourcing hierarchy

For each asset requirement, choose and document one path:

1.  **Existing project asset:** reuse if it is actually present,
    functional and approved.
2.  **Roblox Creator Store / Toolbox:** search for an appropriate model,
    mesh, material, UI, sound, image, animation or package. Prefer
    verified/credible creators, clear descriptions, good fit, reasonable
    update history and assets whose scripts are not needed.
3.  **Owner/group inventory:** use assets the project owner already
    controls and has permission to use.
4.  **Generate in Roblox Studio:** use currently available Studio MCP
    capabilities such as procedural models, meshes, materials, R15
    animation generation or avatars, only after checking current tool
    availability and output quality.
5.  **Create in project workflow:** use Blender or another appropriate
    DCC workflow if already installed and approved; create original
    assets or placeholders.
6.  **Placeholder:** if no safe, suitable asset is available, create a
    deliberate, labelled, visually coherent placeholder with exact
    dimensions, pivot, collision, attachments and replacement notes.

Do not scrape/rip assets from other games, extract private content, use
unlicensed music, copy protected character designs/logos, or assume that
an online image/mesh/animation is free to use. External non-Roblox asset
packs require clear commercial/game-use rights compatible with Roblox
distribution and documented attribution/redistribution conditions.

## 2. Creator Store and third-party asset safety

Before inserting any third-party model/package/plugin: - Record asset
name, numeric asset ID, creator, source URL, date checked, price,
terms/permission evidence and intended use in
`ASSET_SOURCING_REGISTER.csv`. - Ask owner approval before any paid
purchase. - Inspect the complete hierarchy and every Script,
LocalScript, ModuleScript, plugin script, package dependency and
external require. - Prefer assets without scripts. If scripts are
unnecessary, remove/disable them after confirming the model still
works. - Reject obfuscated code, unexpected remote calls, hidden admin
commands, arbitrary `require(assetId)`, load-string use, unexpected
data/network access, suspicious event listeners, hidden parts, unwanted
UI or unrelated dependencies. - Never grant broad network, DataStore,
asset-require, load-string or capability permissions to an asset just to
make it work. - Test imported assets in a separate development copy
before integration. - Check scale, pivot, orientation, collision,
physics, materials, texture memory, part count, LOD/streaming behaviour
and mobile performance. - Confirm the asset loads for the actual
experience and is permitted for the intended use. - Preserve
source/version information and a rollback path. - If provenance,
permission or script safety cannot be verified, reject it or use a
placeholder.

## 3. Asset selection scorecard

Score candidates from 1--5: - Visual fit with Forgotten Frontier
identity. - Technical compatibility (rig, scale, format, hierarchy,
attachments). - Performance (triangles/parts/textures/audio length). -
Editability/reusability. - Creator/source confidence and permission
clarity. - Integration effort. - Consistency with neighbouring assets.

Do not select an asset just because it looks impressive. A consistent
modular kit is better than a collection of unrelated high-detail models.

## 4. Placeholder standard

A placeholder must: - Be visibly labelled in Studio and in
`CONTENT_ASSET_REGISTER.md`. - Use final intended footprint, pivot,
attachment positions, interaction points and approximate silhouette. -
Have collision and navigation behaviour representative of the final
asset. - Use the intended palette family and readable visual language. -
Include a `PLACEHOLDER` attribute/tag or naming suffix. - Have a
replacement brief: reference, dimensions, materials, animation hooks,
interaction hooks, performance budget and acceptance criteria. - Never
be mistaken for finished launch art in a phase report.

## 5. Asset register fields

`ASSET_SOURCING_REGISTER.csv` must include:
`AssetKey, DisplayName, Category, Subcategory, Phase, Priority, SourceType, Creator, AssetId, SourceURL, DateChecked, Price, RightsStatus, Attribution, ScriptsPresent, ScriptsReviewed, Dependencies, RigOrFormat, Scale, Pivot, Collision, TextureOrAudioBudget, PerformanceStatus, ApprovalStatus, StudioPath, PlaceholderPath, ReplacementBrief, TestEvidence, Notes`.

## 6. Required asset catalogues

The agent must create/update `ART_AND_ASSET_BIBLE.md`,
`ANIMATION_AUDIO_VFX_CATALOGUE.md`, `UI_UX_SPECIFICATION.md`,
`CONTENT_ASSET_REGISTER.md` and `ASSET_SOURCING_REGISTER.csv`.

### A. World and environment asset inventory

**Hub --- Magical Frontier Town** - Town entry arch/gate and sign. -
Central plaza/notice board/landmark fountain or magical beacon. - Main
road, secondary lanes, stairs/ramps and safe spawn area. - Building
shells and modular wall/roof/door/window kits. - Inn/rest area exterior
and interior if used. - Blacksmith exterior, forge interior, anvil,
furnace, bellows, tool racks. - General merchant stall/shop interior,
display counters, shelves, signage. - Fishing access/waterfront if hub
includes it. - Bank/storage building or kiosk if approved. - Marketplace
access kiosk/board. - Quest/contract board. - Training area/target
dummies. - Skill station props. - Party/social gathering area. - NPC
homes/workstations. - Lanterns, banners, flags, crates, barrels, carts,
benches, planters, fences, bridges, lamps, signs and clutter props. -
Hub ambient NPC paths/idle spots. - Hub background skyline and distant
mountains. - Spawn VFX, safe-zone marker and travel portal/gate.

**Forgotten Frontier --- four subareas (names provisional until
approved)** For each subarea, create: - One dominant landmark
silhouette. - One subarea entrance/transition landmark. - One main path
and at least two loops/branches. - One shortcut or traversal unlock. -
One resource district for one or more skills. - One enemy encounter
space/camp/patrol route. - One exploration collectible/lore landmark. -
One secret/hidden location. - One environmental storytelling vignette. -
A distinct but compatible palette/material/foliage set. - A local
ambient audio bed. - Navigation signage/landmarks. - Out-of-bounds
boundary treatment. - Day/night lighting response. - Performance pass
and mobile readability pass.

**Outpost** - Exterior structure and signage. - Safe-zone visual
boundary. - NPC/service point(s) approved for MVP. -
Restock/quest/contract functionality only if approved. -
Storage/merchant services only if explicitly in design. -
Spawn/respawn/checkpoint marker. - Ambient props, lighting and local
audio.

**Shared environment kit** - Modular floor, wall, corner, pillar, arch,
stairs, ramp, platform, bridge, rail, fence, roof, trim, door, window,
beam and support pieces. - Rock/cliff formations, ground/terrain
materials, path pieces, rubble, roots, grass, shrubs, trees, flowers,
mushrooms, vines, stumps, fallen logs, water edges, shallow water,
waterfalls if used, cave pieces, crystals, ore deposits, fishing spot
props. - Common prop families: crates, barrels, sacks, baskets, tools,
signs, torches, lanterns, chains, ropes, carts, campfires, tents,
tables, chairs, books, scrolls, jars, bottles, clutter. - Lighting
fixtures, particles, decals, ambient emitters and sound emitters. -
Collision proxies, invisible interaction anchors and navigation markers.

### B. Player, NPC, enemy and equipment asset inventory

**Player avatar presentation** - R15-compatible default movement
baseline. - Starter adventurer outfit/accessory placeholder or approved
visual. - Weapon/tool grip attachments and hand alignment. - Two active
weapon display states if visible. - Equipment attachment points for
helmet, chest, legs, boots, accessories. - Cosmetic companion
attachment/follow offset if pets launch. - Character
nameplate/health/status display rules. - Appearance preview
mannequin/viewport scene. - Optional transmog preview rig.

**NPCs** Create one reusable NPC base rig and style guide, then each
named NPC needs: - Unique silhouette/accessory/colour cue. -
Face/appearance description and outfit kit. - Idle, talk, gesture and
service interaction animation. - Nameplate and role indicator. -
Interaction anchor and dialogue camera framing if scenes are used. -
Correct collision, pathing and idle location. - Dialogue portrait/icon
if the UI uses portraits. - Service-specific prop (hammer/anvil,
merchant goods, fishing gear, books/maps, etc.). - Ambient NPC generic
variants using shared rigs and outfit palettes. - Avoid building a huge
bespoke skeleton per NPC.

**Enemy families** For every launch enemy type: - Base rig/mesh/model. -
Distinct silhouette readable at gameplay camera distance. - Idle,
locomotion, turn, alert, attack wind-up, attack, recovery, hit reaction,
stagger, defeat and spawn/despawn animation. - Health bar/elite
marker/status effects as applicable. - Weapon/held prop attachments if
used. - VFX hooks for telegraphs and attacks. -
Footstep/attack/hit/defeat audio hooks. - Hitbox and navigation
validation. - At least one visual variant only if it can be supported
without excessive art burden. - Bosses additionally need phase
transition, signature move, vulnerability/recovery and defeat
presentation.

**Equipment and item icons** - Weapon families with clear silhouettes. -
Armour set silhouettes for helmet/chest/legs/boots. - Accessories. -
Pickaxe, axe, fishing rod and smithing tools. - Consumables and
materials. - Ore, wood, fish and refined ingot icons. - Quest items,
collectibles, artifacts, journals, keys and boss tokens. - Six rarity
treatments with symbol/border/colour. - Named unique item icon frame. -
Inventory slot backgrounds, equipped/locked/favourite markers. - 3D
preview mannequin or item viewport where supported.

### C. UI asset and component inventory

**Global system** - Shared colour tokens: dark slate surfaces, gold
primary accent, teal secondary accent, readable neutral text,
danger/warning/success states. - Typography scale and text styles. -
Spacing, corner radius, borders, shadows, focus/hover/pressed/disabled
states. - UI icon family with consistent stroke/filled style. - Panel,
modal, tooltip, tab, button, segmented control, slider, toggle,
checkbox, dropdown, scroll list, grid, badge, progress bar,
notification, empty state, loading state, error state and confirmation
dialog components. - UI sound family and short transition animations. -
Safe-area layout rules and responsive constraints.

**Screens** - Loading/connecting/reconnecting screen. - First-time
onboarding prompts and tutorial objective. - Main HUD: health, relevant
resources, currency, XP/progression, activity state and compact
objective tracking. - Skill XP/level-up notification. - Interaction
prompt, hold progress and unavailable reason. - Inventory with category
filters, sorting, search if feasible, stack count, compare,
equip/use/sell/dismantle/trade eligibility, favourite/lock and
confirmation. - Equipment/loadout screen with slots, stats, weapon swap
and appearance preview. - Skills screen with five skills, XP bars,
milestones, unlocks and specialization paths. - Combat hotbar/action UI
and cooldown feedback. - Quest journal: main/side/repeatable tabs,
status, objectives, hints, lore and locations. - Pinned objective
tracker. - Dialogue panel with bounded choices. - Map, discovered
regions, legend, player marker, objective markers, compass/minimap
toggle. - Crafting/refining screen with recipe list, ingredients,
quantity, output preview and batch crafting. - Merchant/shop screen with
item details, reference prices, purchase confirmation and wallet
check. - Bank/storage screen if included. - Marketplace
browse/search/filter/listing/details/sell/cancel/expiry/transaction
result screens. - Direct trade offer, item selection, currency offer if
allowed, partner confirmation, changed-offer warning, final confirm and
receipt/history. - Party panel, invite, privacy, member controls, leader
transfer, ready check and transition state. - Group finder only if
approved and implemented. - Player profile and privacy controls. -
Collections/achievement/title display. - Cosmetic wardrobe, pet
appearance, emote selection and cosmetic preview. - Settings: audio,
graphics/effects, UI scale, reduced motion, camera/control options as
appropriate. - Social interaction wheel, emotes and quick signals. -
Notifications, event announcement, boss contribution/result, dungeon
completion/failure. - Report/mute/block UI and confirmation. - In-game
news/update panel. - Error/retry/offline/unavailable state for every
network-dependent screen. - Purchase preview/confirmation/receipt result
only if paid cosmetics are enabled.

### D. Animation inventory

**Player locomotion** - Idle, alternate idle, walk, run, jump, fall,
land, climb/swim if used by world. - Tool idle/hold for pickaxe, axe,
fishing rod and smithing interaction. - Weapon idle for each broad
weapon family. - Equip/unequip and weapon swap. - Emote/quick social
gestures.

**Gathering and crafting** - Mining wind-up, strike, recovery and
optional node feedback. - Woodcutting wind-up, chop, recovery. - Fishing
cast, wait/idle, bite/reaction, reel/catch and fail/empty response. -
Smithing hammering, refining/workstation interaction, crafting
completion. - Collect/pickup and chest/open interaction. - NPC
service/talk gestures.

**Combat** - Weapon-family basic attacks and combos where approved. -
Heavy/charged attack if in design. - Block/guard/dodge/roll only if
those mechanics exist in locked combat design. - Hit reaction, stagger,
knockback recovery, defeat/respawn. - Enemy idle, patrol, alert, attack
wind-up, attack, recovery, hit, stagger, defeat. - Boss signature moves
and phase changes. - Victory/loot celebration where suitable.

**Animation production rules** - Use the correct R15 rig and compatible
animation asset ownership. - Prefer a coherent existing pack if it fits
and is legally/technically usable. - Studio MCP generated R15 animations
may be used if the tool exists and quality passes review. - Never assume
generated animation is production-ready: inspect foot sliding, joint
deformation, timing, weapon alignment, root motion, loop seams,
readability and mobile/network behaviour. - Record AnimationId, rig,
source, owner/permission, duration, priority, loop setting, markers and
test result. - Create fallback animations/placeholders if final clips
are not ready. - Avoid one unique animation for every enemy if shared
rigs and variants work.

### E. VFX inventory

-   Gathering hit spark/dust, node depleted, resource respawn.
-   Wood chips/leaves.
-   Fishing water ripple/bite splash/catch reveal.
-   Smithing sparks/forge glow/refining success.
-   Combat hit impact by damage family, critical cue if applicable,
    block/deflect cue if applicable, defeat effect.
-   Skill XP gain, level-up, milestone unlock, specialization selection.
-   Loot drop, rarity reveal, valuable pickup, chest open.
-   Quest accepted/objective updated/completed.
-   Rare discovery/landmark/artifact.
-   Boss spawn/phase change/telegraph/defeat.
-   Regional event start/contribution/milestone/result.
-   Dungeon entry/exit/complete.
-   Teleport/travel.
-   Cosmetic pet/emote effects.
-   UI hover/click/confirm/error/loading.
-   Every effect needs low-cost fallback, lifetime cap, cleanup and
    reduced-effects option.

### F. Audio inventory

-   Hub ambience and subarea ambience (one distinct loop/bed per area).
-   Interior ambience, forge ambience, water ambience, cave/forest/wind
    ambience as applicable.
-   Player footsteps by broad surface families.
-   UI open/close/click/confirm/back/error.
-   Interaction prompt feedback.
-   Mining strike/node depletion/respawn.
-   Woodcutting chop/tree fall/wood pickup.
-   Fishing cast/bite/reel/catch.
-   Smithing hammer/refine/craft success/failure.
-   Combat swings, impacts, enemy alerts, enemy attacks, hit reactions,
    defeat.
-   XP gain, level-up, unlock, quest accept/update/complete.
-   Loot rarity stingers with restraint.
-   Boss warning/phase/attack/defeat.
-   Event announcement/result.
-   Dungeon entry/encounter/complete.
-   Party invite/ready check/trade confirmation.
-   Music: hub theme, region theme(s), combat layer, dungeon/boss layer,
    optional event theme.
-   Settings for music, SFX and ambience volume; safe default levels;
    avoid audio spam and overlapping loops.
-   Use original, commissioned, or appropriately licensed audio. Do not
    rip soundtrack/music from another game.

### G. Marketing asset inventory (pre-release phase only)

-   Approved game logo/emblem and wordmark.
-   Roblox experience icon.
-   Thumbnail set showing actual gameplay.
-   Accurate short gameplay trailer.
-   Screenshot set: hub, region, one skill loop, combat, dungeon/boss,
    party/social, cosmetics.
-   Short feature descriptions and store-page copy.
-   Community rules, update-note template, bug-report instructions.
-   Do not create fake gameplay images or promise features not present
    in the release build.

------------------------------------------------------------------------

# PART III --- PHASE-BY-PHASE PROMPTS

Each prompt below is intended to be copied into a **fresh Cursor
agent/session**. It repeats enough context to stand alone. Give the
agent access to this file and repository. The agent must read the
canonical project documents before implementation.

------------------------------------------------------------------------

# PROMPT 0 --- MASTER PROJECT AUDIT, AGENT BOOTSTRAP AND SHARED CONTRACTS

``` text
You are the independent foundation agent for Forgotten Frontier. You have no reliable memory of previous Cursor agents or chats. Treat the repository and this prompt as your only starting context.

GAME BRIEF
Forgotten Frontier is a Roblox fantasy adventure RPG with five launch skills (Combat, Mining, Woodcutting, Fishing, Smithing), one central magical town, one medium dense four-subarea first region, introductory story/quests, one instanced dungeon, dungeon boss, regional event boss, one or two repeatable events, inventory/equipment/crafting/progression, multiplayer parties, player safety, a fixed-price marketplace, secure trading and optional cosmetic-only monetization. Solo play must remain viable. The game is built for Roblox PC, mobile and controller.

DESIGN CONSTRAINTS
Use the complete canonical game brief and locked decisions in this pack. Core palette is dark slate + gold + teal. Stylized readable fantasy. All five skills must be functional in MVP. One main Place plus reserved dungeon instances. Guilds, housing, private servers, extra regions/skills/dungeons, buy orders, paid progression and paid randomized rewards are out of MVP. No paid XP/damage/drop-rate advantages, no additional premium currency or MVP subscription. No production publishing or Robux spending without explicit owner approval.

YOUR TASK
1. Audit the full repository and active Studio place. Identify the exact current project root, Rojo project file, place/Universe context available, Git branch/status/last commit, MCP tools available, project documents, scripts, remotes, data stores/configuration, assets and test coverage.
2. Verify whether the project is already initialized and functional. Do not recreate it if it is.
3. Create or reconcile the project document system listed in this pack.
4. Create an `AGENT_START_HERE.md` containing:
   - game premise and MVP scope;
   - current branch/commit and Rojo commands;
   - folder map;
   - source-of-truth documents;
   - Studio MCP connection expectations;
   - code-vs-Studio ownership rules;
   - safety/approval gates;
   - current phase and exact next task.
5. Create `AGENT_HANDOFF.md` as the standard cross-agent handoff contract.
6. Create `MVP_TRACEABILITY.csv` with unique requirement IDs. Include every gameplay, content, asset, UI, audio, animation, VFX, security, operations, testing and launch requirement in the roadmap. Do not collapse all art into one generic line.
7. Create `ASSET_SOURCING_REGISTER.csv` and seed it with every asset category in Part II. Use status `NOT SOURCED` until a specific candidate is recorded.
8. Create a `CONTENT_ASSET_REGISTER.md` and placeholders catalogue.
9. Create `PROJECT_STATUS.md`, `TEST_EVIDENCE.md`, `KNOWN_ISSUES.md`, `SECURITY_REVIEW.md` and `PERFORMANCE_BUDGET.md`.
10. Audit locked decisions and note unresolved early decisions without guessing.

TECHNICAL SAFETY
- Server-authoritative gameplay and economy.
- Central profile service; versioned data, migrations, session lock, autosave, retry/recovery and safe load failures.
- Rojo filesystem owns synced code; Studio owns authored visual world assets.
- Never edit a Rojo-managed script in Studio and filesystem simultaneously.
- All remote requests are untrusted; validate on server and rate limit.
- Keep development and production data isolated.
- Never publish, change production settings/data, spend Robux or activate monetization.

IMPLEMENTATION
Do not build game features in this phase unless a minimal repair is required to make the existing development workflow work. Focus on establishing a trustworthy baseline and cross-agent contracts. Run Rojo build and available tests. Inspect Studio MCP tool availability rather than assuming it.

DELIVERABLES
- `AGENT_START_HERE.md`
- `AGENT_HANDOFF.md`
- `PROJECT_STATUS.md`
- `MVP_TRACEABILITY.csv`
- `ASSET_SOURCING_REGISTER.csv`
- `CONTENT_ASSET_REGISTER.md`
- `TEST_EVIDENCE.md`
- `KNOWN_ISSUES.md`
- `SECURITY_REVIEW.md`
- `PERFORMANCE_BUDGET.md`
- Phase 0 audit report and next-task recommendation.

EXIT GATE
A new independent agent can open the repo, understand the project, identify what is actually done, build the project, connect to the development place and select the next task without relying on conversation memory. No false completion statuses.
```

------------------------------------------------------------------------

# PROMPT 1 --- PHASE 0: PROJECT FOUNDATION AND RUNTIME ARCHITECTURE

``` text
You are a new independent Cursor agent. You have no conversation memory from earlier agents. Read `AGENT_START_HERE.md`, this complete prompt pack, Game_Design_Bible.md, TECHNICAL_ARCHITECTURE.md, PLAYER_DATA_SCHEMA.md, DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md, decision_register.csv, PROJECT_STATUS.md, AGENT_HANDOFF.md and relevant code before editing.

GAME CONTEXT
Forgotten Frontier is a stylized Roblox fantasy adventure RPG. Launch skills: Combat, Mining, Woodcutting, Fishing, Smithing. One hub, one four-subarea region, quests/NPCs, one dungeon and bosses/events, parties/social, economy, responsive PC/mobile/controller UI. Server authority and data integrity are mandatory. Solo developer maintainability is a major constraint.

GOAL
Make the project boot reliably and establish reusable, testable foundations. Do not build full gameplay systems yet.

SUBPHASE 1.1 — PROJECT AND TOOLCHAIN
- Verify Windows paths, Git repository, branch, ignore rules and clean working tree.
- Verify Rojo version and `default.project.json` syntax/mapping.
- Verify `rojo build` output and `rojo serve` connection.
- Verify Studio Rojo plugin connection and Studio MCP connection.
- Inspect available MCP tools and tool schemas. Record unavailable capabilities.
- Verify separate development/test place and data-store naming/configuration.
- Create reproducible setup/build/test instructions.

SUBPHASE 1.2 — REPOSITORY ARCHITECTURE
Create or reconcile a clear structure similar to:
- `src/server/` for server bootstrap/services.
- `src/client/` for client bootstrap/controllers.
- `src/shared/` for types, constants, definitions, utilities and remote contracts.
- `src/shared/definitions/` for data-driven content.
- `tests/` for unit/integration test scripts.
- `docs/` for architecture, phase plans and reports.
Preserve existing conventions where sensible. Do not rename everything for aesthetic reasons.

SUBPHASE 1.3 — RUNTIME BOOTSTRAP
Implement or verify:
- Server bootstrap and deterministic service initialization.
- Client bootstrap and controller initialization.
- Shared configuration and environment detection.
- Service registration/dependency boundaries.
- Structured logging with levels/categories and useful context.
- Error handling that does not silently swallow failures.
- Cleanup/lifecycle utility for connections, tasks and instances.
- Basic feature flags/config toggles for development-only diagnostics.
- No hidden admin backdoor.

SUBPHASE 1.4 — REMOTE CONTRACTS
- Central remote registry/folder.
- Typed request/response contracts.
- Server-side validators for type, size, range, state and rate.
- Per-player/per-action rate limiting.
- Error/result conventions that avoid leaking sensitive server details.
- No client-trusted currency, XP, item, damage or quest reward payloads.
- Log suspicious malformed requests without logging sensitive personal data.

SUBPHASE 1.5 — TEST AND DEBUG FOUNDATIONS
- Unit test conventions.
- Integration test harness or repeatable Studio test scenarios.
- Test fixtures for player/profile/service dependencies.
- Development-only debug panel/commands if useful, permission-gated and disabled in production.
- Build/static validation commands.
- Error and warning review procedure.

REQUIRED PLACEHOLDER/ASSET OUTPUT
Create a labelled `Workspace/Development/Blockout` or equivalent only if it helps. Add a minimal spawn/test floor, neutral test dummy, simple interaction marker and clearly labelled test objects. These are development fixtures, not launch art. Add a simple temporary loading/error UI only if required to validate client startup. Register every fixture.

ACCEPTANCE TESTS
- Rojo build succeeds.
- Studio receives expected instances in correct services.
- Server and client bootstrap exactly once.
- Initialization order is deterministic.
- PlayerAdded/PlayerRemoving lifecycle works.
- Remotes reject malformed/oversized/unexpected requests.
- Rate limiter works.
- Connections/instances are cleaned up.
- No production data is touched by development tests.
- Errors are visible and actionable.
- A second developer/agent can follow setup docs.

OUTPUT
Implement in small batches. Provide changed-file list, Studio hierarchy changes, build/test output, screenshots or console evidence where available, unresolved risks and next agent handoff. Update all tracking documents. Do not proceed to gameplay if the foundation is unstable.
```

------------------------------------------------------------------------

# PROMPT 2 --- PHASE 1: FIRST PLAYABLE VERTICAL SLICE, PLAYER DATA AND CORE LOOP

``` text
You are a new independent Cursor agent with no previous-agent memory. Read AGENT_START_HERE.md, this prompt pack, Game_Design_Bible.md, TECHNICAL_ARCHITECTURE.md, PLAYER_DATA_SCHEMA.md, item/recipe docs, QA checklist, decision register, PROJECT_STATUS.md and AGENT_HANDOFF.md. Inspect the real code and Studio place. Reuse existing systems.

GAME CONTEXT
Forgotten Frontier is a Roblox fantasy adventure RPG. MVP includes five skills; this phase proves the shared loop with Mining first: join → receive objective → mine → obtain ore and XP → craft/refine a basic item → equip it → leave/rejoin with progress saved. All outcomes are server authoritative.

SUBPHASE 2.1 — PLAYER PROFILE SCHEMA
Implement or verify:
- Profile schema version.
- Stable user/profile identity handling through Roblox services.
- Durable fields vs derived/transient state separation.
- Overall level/XP, five skill levels/XP, specialization selections, inventory, equipment/loadouts, currency, quests, discoveries, collections, settings, achievements and cosmetic ownership fields as agreed.
- Defaults validated against schema.
- Migration functions for version changes.
- Session locking and duplicate session protection.
- Load retries with backoff.
- If load fails, do not create and save a fresh default over potentially valid existing data.
- Autosave schedule, save-on-important-checkpoint, PlayerRemoving save and BindToClose save.
- Retry and recovery behavior, dirty-state tracking and save status.
- Data validation/clamping and corruption handling.
- Separate development/test keys/place/universe.
- Observability for load/save latency/failure without sensitive data.

SUBPHASE 2.2 — INTERACTION FRAMEWORK
- Reusable interaction component/registry.
- Prompt UI and hold progress.
- Device-aware input prompts (keyboard, touch, controller).
- Server validation for range, line of sight where appropriate, cooldown, character state, target state and prerequisites.
- Cancellation/interruption.
- Interaction feedback and error states.
- No client-authoritative reward.

SUBPHASE 2.3 — ITEM REGISTRY AND INVENTORY
- Stable item IDs and definitions.
- Category, display name, description, icon key, rarity, stack limit, tradable/sellable/dismantle eligibility, equip slot and metadata.
- Inventory add/remove/query/move/stack/split APIs.
- Capacity rules and full-inventory response.
- Server authority and duplicate request protection.
- UI grid, category filters, stack counts, selection, tooltip, equip/use/sell eligibility and empty/loading/error states.
- Test malformed item IDs, impossible quantity, duplicate add, overflow and invalid transfer.

SUBPHASE 2.4 — MINING LOOP
- One starter pickaxe and at least one starter ore node.
- Node identity, tier, tool/skill requirement, health/progress, active/depleted state, respawn, drop table and interaction radius.
- Mining interaction/animation placeholder, impact VFX/audio placeholder and progress feedback.
- Server validates node existence, distance, tool, skill, cooldown, alive state, node state and reward eligibility.
- Grant ore and Mining XP from server definitions.
- Node depleted/respawn visuals and sound hooks.
- Add one short tutorial/quest objective using the mining event.

SUBPHASE 2.5 — XP AND PROGRESSION
- Reusable XP/level curve interface with values in data definitions, not hardcoded across scripts.
- Mining XP and level-up.
- Overall Adventurer XP integration only according to approved rules.
- Level progress UI, level-up notification, milestone hook and unlock event.
- Prevent XP duplication and impossible negative/overflow values.

SUBPHASE 2.6 — REFINING/SMITHING PROTOTYPE
- One forge/anvil interaction station.
- One ore-to-ingot recipe and one basic equipment recipe.
- Recipe definition: ingredients, output, requirements, duration/quality only if approved.
- Ingredient validation and atomic consume/grant.
- Batch quantity if the system supports it safely.
- Recipe list, ingredient availability, output preview and confirmation.
- Failure states for missing materials, wrong station, invalid recipe and full inventory.

SUBPHASE 2.7 — EQUIPMENT
- One basic equipment item.
- Slot validation, equip/unequip, stat aggregation, comparison and UI.
- Server validates ownership and compatible slot.
- Durable equipped state and derived stats after reconnect.
- Do not implement a full gear catalogue in this phase.

SUBPHASE 2.8 — FIRST SESSION UX
- Spawn into safe test hub area.
- One concise introduction objective.
- Show one interaction, one reward, XP feedback and next step.
- Minimal HUD: health if present, XP/level, currency, objective and interaction prompt.
- Keep screen usable on desktop and mobile.

ASSET REQUIREMENTS FOR THIS PHASE
- Mining node model placeholder with final footprint and interaction anchor.
- Pickaxe tool placeholder with grip attachment.
- Ore pickup icon and ore 3D placeholder.
- Forge/anvil/workstation placeholder.
- Ingot icon/mesh placeholder.
- Basic equipment icon/model placeholder.
- Mining swing animation or clearly labelled fallback.
- Node hit spark, depletion effect and respawn cue placeholders.
- Mining hit, pickup, XP/level-up and forge sounds or licensed/source-registered replacements.
- Inventory, equipment, recipe, tooltip, interaction prompt and XP notification UI.
- Every placeholder has a replacement brief and is registered.

ACCEPTANCE TESTS
- New profile loads safely.
- Player mines within range and cannot mine from far away.
- Tool/skill requirements are enforced.
- Duplicate/rapid remote calls do not duplicate ore or XP.
- Depleted nodes cannot be farmed.
- Inventory stacks/capacity behave correctly.
- Recipe consumes exactly the required materials once.
- Invalid recipes and insufficient ingredients fail safely.
- Equipment slot/ownership is validated.
- Leave/rejoin restores inventory, XP, equipment and quest state.
- Simultaneous players do not share private profile state.
- Save/load failure does not overwrite valid data.
- Mobile interaction is usable.

OUTPUT
Include schema and migration notes, all item/recipe definitions, Studio assets and paths, exact test evidence, known limitations, traceability updates and handoff instructions. This is the reference pattern for later skill loops.
```

------------------------------------------------------------------------

# PROMPT 3 --- PHASE 2: FULL RPG SYSTEMS, FIVE SKILLS, COMBAT, ENEMIES, ITEMS AND LOOT

``` text
You are a new independent gameplay-systems agent. You have no previous conversation memory. Read the source documents and inspect the actual implementation before editing. Reuse the vertical-slice patterns from the project; do not rewrite them.

GAME CONTEXT
Forgotten Frontier has five launch skills: Combat, Mining, Woodcutting, Fishing and Smithing. It is a stylized fantasy RPG with server-authoritative progression, inventory, loot, crafting and equipment. Solo play is viable. All five skills must have a complete basic loop before MVP.

SUBPHASE 3.1 — SHARED PROGRESSION
- Overall Adventurer XP/level.
- Five skill XP/level tracks.
- Skill milestone definitions.
- Unlock definitions and requirements.
- Two compact specialization paths per skill, with meaningful milestone rewards.
- One free specialization switch, later currency cost.
- Weapon mastery.
- Progression UI and notification events.
- Data-driven curves and unlock tables.
- Anti-duplication and server validation.

SUBPHASE 3.2 — COMBAT FOUNDATION
- Weapon definition schema and starter weapon.
- Weapon equip/active slot swap.
- Server-authoritative attack request and cooldown.
- Server-side hit validation, hitbox/range/angle/state validation.
- Damage calculation, defense/stat modifiers and damage types only if defined.
- Health, death/defeat, respawn and invulnerability rules.
- Enemy aggro and target selection.
- Hit feedback, damage numbers only if readable, health bars and combat state.
- Attack telegraphs that are visible and fair.
- Combat XP and weapon mastery awards.
- Prevent client spoofing of damage, target, critical chance or reward.

SUBPHASE 3.3 — ENEMY FRAMEWORK
Create data-driven enemy templates with:
- ID, display name, family, tier, health, movement speed, attack range, attack timing, damage, defense, XP reward, drop table, respawn settings, aggro radius, leash radius, navigation settings and audiovisual references.
- State machine: idle, patrol, alert, chase, attack wind-up, attack, recovery, return/leash, defeated, respawn.
- Spawn points/regions and population caps.
- Cleanup for dead/despawned enemies and disconnected players.
- Pathfinding fallback and stuck detection.
- Multiple-player targeting rules.
- Elite modifiers and controlled variants.
- Enemy nameplate/health/elite indicator.
- Server-side hit and reward handling.

SUBPHASE 3.4 — GEAR, ITEM CATALOGUE AND LOOT
- Complete item definition structure.
- Six rarity tiers and accessible rarity visuals.
- Weapon categories that match the design bible; do not invent complex weapon families without approval.
- Armour pieces for helmet/chest/legs/boots.
- Two accessory slots.
- Separate gathering tools.
- Consumables/materials/collectibles/quest items.
- Set bonuses, sidegrades, named unique items, curated modifiers, enhancement/enchantment hooks only to the degree specified by design and MVP scope.
- No durability.
- Transmog unlocks for eligible obtained gear and multiple loadouts.
- Loot tables with rarity, quantity, source, eligibility and protection metadata.
- Common auto-collect; valuable reward presentation.
- Guaranteed relevant boss reward and meaningful participation.
- Duplicate-item choices: keep, sell, dismantle, trade if eligible.
- Drop odds/collection log information for important rare rewards.

SUBPHASE 3.5 — MINING COMPLETION
- Several resource tiers appropriate to first-region progression.
- Node variants, tool/skill requirements, spawn regions, drop tables and respawn rules.
- Clear node visual family and icons.
- Rare resource locations and collection discovery hooks.

SUBPHASE 3.6 — WOODCUTTING
- Starter axe and tool progression.
- Multiple tree/resource types appropriate to MVP.
- Server-authoritative chop timing/progress.
- Tree health/depletion and regrowth.
- Logs/wood drops and XP.
- Tree silhouettes/foliage variations and stumps/regrowth states.
- Chop animation, wood-chip/leaf VFX and audio.
- Quest/contract/collection integration.

SUBPHASE 3.7 — FISHING
- Starter rod and progression.
- Fishing spot definitions and availability.
- Distinct loop: cast → wait/bite cue → reel/catch interaction → reward/fail.
- Server validates spot, rod, distance, timing window, state and catch table.
- Catch tables, fish tiers, rare finds and XP.
- Fishing spot props, water ripples, bite cue, catch reveal.
- Cast/reel animations and audio.
- Avoid requiring long idle waiting; make session loop satisfying.

SUBPHASE 3.8 — SMITHING
- Refining and crafting levels.
- Ore-to-ingot and material processing.
- Weapon/armour/tool recipes for launch progression.
- Recipe unlock/discovery.
- Batch crafting.
- Optional advanced quality mechanic only if approved and not a blocker.
- Workstation types and requirements.
- Smithing XP and milestone rewards.
- Crafting animations/VFX/audio.

SUBPHASE 3.9 — SKILL CONTRACTS AND DISCOVERIES
- Reusable contract objective definitions for all five skills.
- Milestone/collection/discovery integration.
- Rewards are server granted and do not create infinite exploit loops.
- Optional challenges, not attendance punishment.

ASSET DELIVERABLES
**Player/tools:** pickaxe family, axe family, fishing rod family, smithing hammer/tool, starter weapons, armour slot visuals, accessories and item icons.
**Resource nodes:** ore node variants, tree variants, fishing spot variants, forge/anvil/furnace props.
**Enemies:** at least the minimum distinct launch enemy families needed for first-region pacing; each with base mesh/rig, silhouette, idle/move/alert/attack/hit/defeat animation hooks, attack VFX and audio.
**Loot:** material, ore, wood, fish, ingot, weapon, armour, accessory, consumable, collectible and rarity icon set.
**Animation:** player idle/move/tool use/gather/fish/craft/equip/attack/hit/defeat; enemy idle/patrol/alert/attack/hit/defeat; boss-ready hooks.
**VFX/audio:** gather impacts, tree leaves/chips, fishing water cues, forge sparks, weapon trails/impacts, damage, enemy alert/defeat, XP/level-up, loot rarity.
**UI:** skill overview, XP bars, milestone/unlock display, specialization choice, weapon mastery, enemy health, loot reward, equipment compare, crafting recipe list, fishing interaction and gathering progress.

Use reusable rigs, animation sets, material variants and modular asset families. Every asset is either source-verified, generated and approved, or a labelled placeholder.

ACCEPTANCE TESTS
- Each of five skills can be started and completed by a new player.
- Each skill grants correct XP and rewards exactly once.
- Tool and skill requirements are enforced.
- Combat is server authoritative and cannot be spoofed.
- Enemy AI has bounded population and cleans up.
- Loot tables and eligibility are server-side.
- Inventory full/stack edge cases are handled.
- Specialization switching follows rules and persists.
- Equipment stats and set bonuses calculate correctly.
- Rejoin preserves all durable progression.
- Multiplayer does not duplicate or misattribute rewards.
- PC/mobile/controller interaction paths are usable.

OUTPUT
Provide complete content data catalogue, changed code, assets and asset IDs, animation register, test evidence, balance assumptions clearly marked temporary, unresolved gaps and next phase handoff.
```

------------------------------------------------------------------------

# PROMPT 4 --- PHASE 3: HUB, FORGOTTEN FRONTIER REGION, WORLD LAYOUT AND EXPLORATION

``` text
You are a new independent world-building agent with no previous-agent memory. Read this prompt pack, AGENT_START_HERE.md, Game_Design_Bible.md, WORLD_AND_LEVEL_DESIGN.md, ART_AND_ASSET_BIBLE.md, CONTENT_ASSET_REGISTER.md, roadmap, decisions and latest handoff. Inspect the actual Studio world before editing. Preserve existing authored work.

GAME CONTEXT
Create one safe central Magical Frontier Town and one medium-sized, densely designed Forgotten Frontier region with four subareas plus hidden locations. The region must demonstrate Combat, Mining, Woodcutting, Fishing and Smithing. Hub/outpost are safe; wilderness is dangerous. One small functional outpost exists. Paths include a main route, loops, branches and shortcuts. Exploration includes artifacts, lore, landmarks, journals, collectibles and discoveries. One dungeon entrance has a physical presence and introductory quest. Checkpoints are safe and unlockable.

SUBPHASE 4.1 — WORLD BLOCKOUT AND NAVIGATION
- Inspect scale and character movement.
- Create a world map/blockout with spawn, hub service layout, region gate, four subareas, outpost, gathering districts, enemy camps, landmarks, dungeon entrance, event spaces and return paths.
- Set approximate travel times by playtest, not arbitrary assumptions.
- Establish navigation landmarks and readable route hierarchy.
- Add collision boundaries, fall recovery, safe spawn locations and anti-softlock routes.
- Create a path/shortcut unlock framework if required by design.
- Add checkpoints with server-validated unlock state.
- Verify solo and party travel.

SUBPHASE 4.2 — HUB: MAGICAL FRONTIER TOWN
Create and wire:
- Safe spawn plaza.
- Main landmark/emblem.
- Main road and readable district layout.
- Blacksmith/forge station.
- General merchant.
- Quest-giver NPC locations.
- Quest/contract board.
- Marketplace access.
- Bank/storage only if confirmed in the locked feature set.
- Skill training/interaction points.
- Party/social gathering area.
- Travel gate/region transition.
- Notice/news board.
- Ambient NPC points.
- Safe-zone visual identity.
- Clear onboarding route from spawn to first task.
For each building/prop, use a modular kit with reusable wall/roof/door/window/corner/trim pieces. Do not create one giant monolithic building mesh if modular reuse is feasible.

SUBPHASE 4.3 — FOUR SUBAREAS
Names are provisional pending owner approval. For each area:
- Establish theme, palette, silhouette, landmarks, ambience and gameplay identity.
- Define main route, side loops, branch, shortcut, hidden location and checkpoint.
- Place at least one appropriate resource activity and one enemy space.
- Add exploration collectibles, lore clues, journal pages and landmark discovery.
- Add a safe return route.
- Add signs/visual navigation without overloading UI.
- Establish enemy spawn caps and resource node density.
- Ensure all five skills are represented across the overall region.
- Ensure players can identify where to gather, fight, explore and travel.
- Create a small number of high-quality handcrafted set pieces rather than broad empty terrain.

SUBPHASE 4.4 — OUTPOST AND CHECKPOINTS
- One small functional outpost with approved services.
- Safe-zone boundary and clear visual cues.
- Checkpoint unlock/respawn behavior.
- Server-side unlock persistence.
- Avoid granting a free bypass around intended progression.

SUBPHASE 4.5 — EXPLORATION SYSTEMS
- Discoverable map reveal.
- Landmark discovery events.
- Artifact/collectible registry.
- Journal/lore entries.
- Hidden chest/secret location framework.
- Discovery reward rules and anti-duplicate claims.
- Compass/objective markers/map pins as approved.
- Environmental storytelling placements.
- Optional day/night/weather presentation; never block essential content behind wait timers.
- Hazards only if signposted and approved.

SUBPHASE 4.6 — WORLD ASSET PRODUCTION
Use the Part II asset list. Specifically create/source:
- Modular hub architecture kit.
- Four subarea environment kits and palette/material sets.
- Terrain/ground/rock/foliage sets.
- Resource nodes and gathering props.
- Enemy camps and patrol props.
- Outpost kit.
- Dungeon entrance exterior.
- Landmark and collectible props.
- Signs, banners, lanterns, furniture, crates, barrels, fences, bridges, clutter and ambience props.
- Lighting, atmosphere, particles and area sound beds.
- Collision/navigation proxies.
- Minimap/map icon set and world marker set.

For each asset, record scale, pivot, collision, material, texture budget, source and replacement path. Use packages for reusable modular kits where suitable. Avoid script-bearing environment assets unless required and audited.

SUBPHASE 4.7 — OPTIMIZATION
- Part/mesh/texture budget.
- Streaming/visibility review.
- Reuse and instancing.
- Collision simplification.
- Lighting and shadow budget.
- Particle and sound emitter count.
- Mobile test pass.
- Spawn and navigation performance.
- NPC pathfinding load.

ACCEPTANCE TESTS
- Spawn into safe hub and identify first task without coaching.
- Reach all four subareas.
- Complete at least one representative activity in each of five skills across the region.
- Reach outpost and use its approved functionality.
- Discover landmarks/collectibles and journal entries.
- Unlock and use checkpoints.
- Find dungeon entrance and receive intro quest.
- No critical collision traps, invisible walls, softlocks or confusing dead ends.
- Region remains readable and performant on mobile.
- Every major art asset is final, sourced, generated-approved or clearly labelled placeholder.

OUTPUT
World map/blockout diagram, Studio hierarchy, asset inventory, asset source report, navigation test evidence, performance notes, unresolved art placeholders and next-agent handoff.
```

------------------------------------------------------------------------

# PROMPT 5 --- PHASE 4: STORY, NPC CAST, QUEST ENGINE, QUEST CONTENT AND JOURNAL

``` text
You are a new independent narrative/content agent. You have no memory of previous agents. Read the Game Design Bible, decision register, quest/NPC catalogue, world design, item/reward definitions, roadmap, latest handoff and this pack. Inspect current quest code and Studio NPCs before editing.

GAME CONTEXT
Tone: adventurous fantasy, mystery and humor. Player is a customizable adventurer with an established role. MVP contains a complete introductory arc that resolves a local mystery while introducing a larger mystery. Main storyline plus regional/side questlines. Short scenes, concise dialogue and environmental lore. Small memorable named cast plus ambient NPCs. Dialogue choices have bounded consequences. Quests span all major game activities and cooperative objectives. Repeatables are optional and use handcrafted templates with controlled variations. Journal includes progress, hints, locations and lore.

SUBPHASE 5.1 — NARRATIVE CONTENT BIBLE
- Define the local mystery and the larger mystery hook consistent with locked lore.
- Establish beginning, escalation, discovery, climax and resolution for the introductory arc.
- Create character roles, motivations, relationships and voice notes.
- Ensure player agency is clear without creating unmanageable branches.
- Mark all provisional names and ask owner approval before locking names/lore.
- Create quest dependency map and content pacing plan.

SUBPHASE 5.2 — NPC CATALOGUE
For each named NPC define:
- Stable NPC ID and display name.
- Role/service.
- Personality and dialogue voice.
- Appearance silhouette, outfit, palette and signature prop.
- Hub/region location and schedule (mostly stable).
- Interaction range and prompt.
- Dialogue nodes and choices.
- Quest/merchant/service hooks.
- Milestone/relationship memory fields only where needed.
- Animation set: idle, talk, gesture, service.
- Voice/audio direction if voice is ever approved; do not assume voice acting.
Create ambient NPC variants from shared rigs and outfits. Do not author a huge unique schedule system.

SUBPHASE 5.3 — QUEST ENGINE
Implement/verify:
- Stable quest ID, type, title, description, giver, region, prerequisites, stages, objective list, reward definitions, repeatability, expiry/rotation and party rules.
- Objective types: kill, gather, craft, refine, deliver, discover, interact, talk, investigate, visit, complete dungeon, contribute to event, assist party.
- Event-driven progress from authoritative services.
- Eligibility and participation checks.
- Pinned objective limit.
- Unlimited acceptance.
- Resume abandoned quest with progress.
- Optional bonus objectives.
- Bounded dialogue outcome state.
- Completion/reward idempotency.
- Quest state persistence and migration.
- Journal and objective tracker.
- Quest markers/map hints optional and user-controllable.

SUBPHASE 5.4 — AUTHOR THE MVP MAIN ARC
- Complete opening onboarding.
- First task and first meaningful reward.
- Introduce core skills naturally.
- Introduce first NPC relationships.
- Reveal local mystery.
- Provide an actual climax and satisfying resolution.
- Introduce larger mystery hook.
- Include clear rewards and next steps.
- Test entire arc from new profile through final step.
Do not leave the climax or final quest as a design note.

SUBPHASE 5.5 — SIDE QUESTS AND REGIONAL STORIES
- Build a compact set of authored quests covering combat, each gathering skill, smithing/crafting, exploration, lore and NPC stories.
- Each quest must have distinct player purpose and reward.
- Use existing systems; do not create a one-off mechanic for every quest.
- Include optional bonus objectives where appropriate.
- Ensure quests can be discovered from NPCs, boards, environmental discoveries and notifications.

SUBPHASE 5.6 — REPEATABLE CONTENT
- Optional contracts, commissions and bounties.
- Daily/weekly rotation definitions.
- Multiple opportunities and no attendance penalty.
- Handcrafted templates with bounded variations.
- Reward budgets and anti-farming limits.
- Player-visible refresh explanation.
- Keep permanent core quests/content available.

SUBPHASE 5.7 — JOURNAL AND QUEST UI
- Main/side/repeatable grouping.
- Status, stage, objective count, hints, location, lore.
- Pin/unpin and objective tracker.
- Clear accepted/updated/completed feedback.
- Dialogue panel and bounded choices.
- Map/compass markers.
- Empty, unavailable, completed and failed states.
- Mobile/controller navigation.

ASSET REQUIREMENTS
- Named NPC rig/mesh/outfit/prop for each approved NPC.
- Shared ambient NPC variants.
- NPC idle/talk/gesture/service animations.
- Dialogue UI panels, choices, portraits if used.
- Quest giver/available/turn-in icons.
- Quest journal, tracker, objective markers, map icons.
- Quest accepted/objective updated/completed VFX/audio.
- Environmental lore props: journals, notes, artifacts, clues, signs and interactive set pieces.
- Every quest item icon/model and collectible icon.
- Intro cinematic staging props/camera markers if short scenes are used.
- Placeholder dialogue portrait and character art must be labelled.

ACCEPTANCE TESTS
- Main story can be completed end-to-end on a new profile.
- Side quests and repeatables are all authored and have valid rewards.
- Every objective type used by content has a test.
- Party objectives validate participation.
- Abandoned quest resumes correctly.
- Quest reward cannot be claimed twice.
- Dialogue choices follow bounded consequence design.
- Journal and markers update correctly.
- Quest content does not softlock if a player leaves/rejoins.
- No quest references missing NPCs, items, locations or enemy IDs.

OUTPUT
Quest catalogue, NPC catalogue, narrative outline, dialogue/content files, asset register, quest dependency graph, test evidence, remaining content gaps and handoff.
```

------------------------------------------------------------------------

# PROMPT 6 --- PHASE 5: DUNGEON, BOSSES, REGIONAL EVENTS AND ENCOUNTER CONTENT

``` text
You are a new independent encounter/content agent. You have no prior-agent memory. Read all canonical project documents and latest handoff. Inspect instance architecture, combat, enemies, party, teleport and reward systems before editing.

GAME CONTEXT
MVP includes one physical dungeon entrance and introductory quest, one polished instanced dungeon, solo and flexible small-party scaling, one dungeon boss, one regional event boss and one or two recurring regional event types. Events are drop-in and contribution-based. Rewards include guaranteed participation baseline, milestones and rare discoveries. No AFK reward eligibility. Solo play remains viable.

SUBPHASE 6.1 — DUNGEON DESIGN
- Create a concise dungeon design with theme, narrative reason, layout, encounter order, pacing, difficulty, expected duration target to be playtested, solo route and party scaling.
- Define entrance requirements and quest unlock.
- Define return/exit and failure route.
- Use reusable room/encounter modules.
- Avoid excessive unique mechanics that cannot be maintained.

SUBPHASE 6.2 — INSTANCE LIFECYCLE
- Validate player/party eligibility.
- Reserve/create dungeon instance.
- Transition party members safely.
- Handle partial teleport failures and retry/return behavior.
- Track instance owner/party and run state.
- Manage player disconnect/rejoin where supported.
- Reset after wipe/abandonment.
- Complete and return.
- Clean up instance and temporary state.
- Ensure instance state is not confused with profile durable state.
- Prevent unauthorized joins and reward claims.

SUBPHASE 6.3 — ENCOUNTER FRAMEWORK
- Encounter definitions and stages.
- Enemy spawn groups and caps.
- Objective triggers and doors/gates.
- Reset and failure state.
- Boss gate/arena trigger.
- Encounter UI and progress.
- Rewards and completion idempotency.
- Party size/difficulty scaling with tested bounds.

SUBPHASE 6.4 — DUNGEON ROOMS AND CONTENT
- Entrance chamber.
- Traversal/transition spaces.
- At least the minimum number of distinct encounters needed for a complete dungeon experience.
- Clear enemy group roles and readable combat spaces.
- One environmental interaction or discovery if it adds value.
- Boss arena with readable layout.
- Reward/exit chamber.
- Lighting, ambience, navigation and checkpoints only as designed.

SUBPHASE 6.5 — DUNGEON BOSS
- Approved boss identity and lore.
- Silhouette and scale distinct from regular enemies.
- Health/phase definitions.
- Telegraphs with sufficient reaction readability.
- Signature attacks and recovery windows.
- Targeting and scaling rules.
- Phase transition animation/VFX/audio.
- Damage/hit/defeat states.
- Participation and reward eligibility.
- Guaranteed reward plus rare opportunity.
- No untelegraphed unavoidable attacks.

SUBPHASE 6.6 — REGIONAL EVENTS AND BOSS
- One or two reusable event templates.
- Recurring and activity-triggered activation.
- Public announcement and map/compass marker.
- Drop-in participation.
- Objective/contribution tracking.
- Boss encounter lifecycle.
- Success/failure/timeout resolution.
- Guaranteed baseline rewards and milestone rewards.
- Rare discovery rewards with eligibility.
- Event reset and cooldown.
- Avoid excessive event frequency or attendance pressure.

SUBPHASE 6.7 — VISUAL/AUDIO/ANIMATION ASSETS
- Dungeon environment modular kit: walls, floors, doors, arches, props, traps/hazards if approved, lights, signage, arena set pieces.
- Boss model/rig, signature attachments, material/texture set.
- Boss idle, locomotion, attack wind-ups, attacks, recovery, hit, phase transition, defeat animations.
- Enemy variants needed for dungeon encounters.
- Telegraph decals/ground indicators/particles.
- Dungeon ambient loops, encounter stingers, boss music, attack/impact/phase sounds.
- Event start/result announcements, boss spawn/defeat VFX and UI.
- Dungeon minimap/map or stage progress UI.
- Reward chest/loot reveal.
- All imported/generated assets must be registered and optimized.

ACCEPTANCE TESTS
- Solo player can enter, complete and exit.
- Intended party size can enter together.
- Failed teleport does not strand the party.
- Disconnect/rejoin follows supported policy.
- Dungeon resets and cleans up.
- Boss phases and telegraphs function.
- Event triggers and resolves.
- Rewards are not duplicated.
- AFK/non-participating users do not qualify as full contributors.
- Solo and party reward scaling is fair.
- No major performance spikes or pathing failures.

OUTPUT
Dungeon design map, encounter tables, boss spec, event specs, asset register, test evidence, instance lifecycle report, balance assumptions and next handoff.
```

------------------------------------------------------------------------

# PROMPT 7 --- PHASE 6: MULTIPLAYER, PARTY, FRIENDS, PROFILES, SOCIAL AND SAFETY

``` text
You are a new independent multiplayer/social agent with no previous conversation memory. Read all canonical project documents and latest handoff. Inspect server architecture, party/instance code, Roblox APIs currently supported and existing UI. Do not invent platform capabilities.

GAME CONTEXT
Public hub and region servers, reserved dungeon instances, moderate playtest-tuned populations, flexible small parties, invites/leadership/member controls/privacy, Roblox friend integration, party-aware transitions, party persistence through supported transitions, optional group finder, optional ready check, leadership transfer and rejoin where supported. Profiles show achievements/progression/collections/appearance with privacy controls. Communication uses supported chat, quick signals and emotes. Guilds/housing/private servers are not MVP.

SUBPHASE 7.1 — PARTY CORE
- Create/disband.
- Invite, accept, decline, expire and cancel.
- Leave and leader kick controls.
- Leadership transfer and disconnect handling.
- Member state and activity state.
- Open/friends-only/invite-only privacy.
- Configurable party cap with owner-approved default.
- Party UI and notifications.
- Server-side validation for all membership changes.
- Prevent stale invite replay and unauthorized party control.

SUBPHASE 7.2 — FRIENDS AND INSTANCE TRANSITIONS
- Roblox friend integration where supported and permitted.
- Graceful unavailable/private states.
- Join friend/party flow.
- Party-aware region/dungeon transition.
- Partial failure handling.
- Preserve party through supported transitions.
- Rejoin when activity and instance permit.
- No private account data exposure.

SUBPHASE 7.3 — COOPERATIVE PROGRESSION
- Shared eligible quest progress.
- Participation checks.
- Selected cooperative objective scaling.
- Modest co-op bonuses.
- Group achievements.
- Event contribution integration.
- Solo equivalent progression path.
- Anti-AFK and reward sharing safeguards.

SUBPHASE 7.4 — PROFILES AND RECOGNITION
- Curated public profile fields.
- Privacy settings.
- Achievements, collections, titles, appearance and progression.
- Leaderboard categories only where integrity can be maintained.
- Server validation and monitoring for leaderboard values.
- Optional commendations after supported activities.
- Mentorship/newcomer assistance only if lightweight.

SUBPHASE 7.5 — COMMUNICATION AND INTERACTION
- Roblox-supported chat integration.
- Quick signal wheel.
- Emote wheel.
- Contextual interaction wheel.
- Player inspect/profile action.
- Mute/block/report UI and behavior.
- Privacy controls and safe defaults.
- Respect platform settings and moderation restrictions.

SUBPHASE 7.6 — SAFETY AND MODERATION
- Use Roblox-supported report mechanisms where available.
- Explain what in-game controls do and do not do.
- Avoid collecting sensitive information.
- Restricted admin/moderation permission model.
- Report triage procedure and incident log.
- Anti-harassment controls and interaction limits.
- No unmoderated user-generated text/content systems beyond approved platform capabilities.

ASSET REQUIREMENTS
- Party panel, member cards, leader icon, invite modal, privacy selector, ready check, transition status, rejoin prompt.
- Friend join/invite indicators.
- Profile card, achievement/title badges, collection display, leaderboard screen if approved.
- Interaction wheel, quick signal icons, emote wheel and emote animations.
- Mute/block/report menus and confirmations.
- Party invite/accept/decline/ready/commendation audio/UI cues.
- Social area props in hub and lightweight activity placeholders if included.
- Clear unavailable/error states for Roblox privacy restrictions.

ACCEPTANCE TESTS
- Party lifecycle works with multiple clients.
- Unauthorized actions are rejected.
- Invite expiry/replay is safe.
- Leader disconnect transfers leadership or preserves party per rules.
- Party survives supported transitions.
- Partial teleport failure recovers.
- Shared objectives require eligible participation.
- Solo progression remains valid.
- Profiles expose only approved fields.
- Mute/block/report controls are discoverable and behave as described.
- Controller/mobile UI works.

OUTPUT
Party state model, API contracts, social UI assets, safety report, test matrix with multi-client evidence, limitations imposed by Roblox platform and handoff.
```

------------------------------------------------------------------------

# PROMPT 8 --- PHASE 7: COMPLETE UI/UX, WORLD ART, CHARACTER ART, ANIMATION, VFX, AUDIO AND ACCESSIBILITY

``` text
You are a new independent art/UI/animation/audio integration agent. You have no prior conversation memory. Read this prompt pack, AGENT_START_HERE.md, UI_UX_SPECIFICATION.md, ART_AND_ASSET_BIBLE.md, ANIMATION_AUDIO_VFX_CATALOGUE.md, content/asset registers, Game Design Bible, roadmap and latest handoff. Inspect the real place and code. Do not replace functioning work blindly.

GAME CONTEXT
Forgotten Frontier is stylized adventurous fantasy with Roblox-compatible proportions. UI palette dark slate + gold + teal; modern readable typography with restrained fantasy display headings; coherent iconography; six rarity tiers distinguished by colour, symbol and border/effect. Environment is modular and handcrafted. Enemy/equipment silhouettes are readable. UI is responsive, touch-friendly, safe-area-aware, localization-ready, with reduced motion and performance options.

IMPORTANT
This phase must not become an unbounded art rewrite. Build a complete, consistent MVP art direction and asset set using reusable kits and carefully selected Creator Store assets where appropriate. Every asset must be registered, permission-checked, inspected, tested and optimized. Paid purchases require owner approval.

SUBPHASE 8.1 — VISUAL AUDIT AND STYLE GUIDE
- Audit every current asset and classify final/reuse/replace/placeholder.
- Establish palette, material families, lighting, shape language, proportions, scale and detail density.
- Establish environment kit rules, NPC style, enemy silhouette language, item icon style, rarity language and UI icon style.
- Create reference boards using assets the project may lawfully use.
- Define mobile camera readability and contrast.
- Define triangle/part/texture/particle budgets.

SUBPHASE 8.2 — UI DESIGN SYSTEM
Create reusable:
- Design tokens and theme module.
- Typography hierarchy.
- Buttons and button states.
- Panels/cards/modals.
- Tabs, dropdowns, toggles, sliders and checkboxes.
- Tooltips and context menus.
- Item slots, rarity frames and badges.
- Progress bars, XP bars, cooldown indicators.
- Notification/toast stack.
- Loading, empty, error, offline and confirmation states.
- Focus/navigation and controller selection states.
- Responsive layout helpers and safe-area handling.
- UI sound and animation hooks.
- Reduced-motion setting.

SUBPHASE 8.3 — IMPLEMENT EVERY REQUIRED SCREEN
Audit and implement:
1. Loading/connect/reconnect.
2. First-time onboarding/tutorial.
3. Main HUD.
4. Health/combat state.
5. XP/level/skill notifications.
6. Interaction prompt/hold progress.
7. Inventory.
8. Equipment/loadouts/appearance.
9. Skills and specialization.
10. Combat action bar.
11. Quest journal and pinned tracker.
12. Dialogue and bounded choices.
13. Map/minimap/compass.
14. Crafting/refining.
15. NPC merchant.
16. Bank/storage if in approved MVP.
17. Marketplace browse/listing/detail/sell/cancel/result.
18. Direct trade offer/confirm/result/history.
19. Party/invite/privacy/ready check.
20. Group finder only if approved.
21. Player profile/privacy.
22. Achievements/collections/titles.
23. Cosmetic wardrobe/preview/emotes/pets.
24. Settings/audio/graphics/reduced motion.
25. Social interaction wheel.
26. Event/boss contribution/result.
27. Dungeon progress/completion/failure.
28. Report/mute/block.
29. News/update panel.
30. Purchase preview/confirmation/result only if approved and enabled.
Every screen must include loading, empty, error and unavailable states where relevant.

SUBPHASE 8.4 — WORLD ART PASS
- Replace/upgrade hub blockout into coherent modular environment.
- Complete four subarea art identities.
- Create/assemble reusable building/terrain/foliage/prop kits.
- Improve landmarks, outpost, dungeon entrance, event spaces and gathering districts.
- Add signs, banners, lighting, ambient props and visual storytelling.
- Ensure collision and navigation are correct.
- Do not destroy world gameplay paths to improve screenshots.

SUBPHASE 8.5 — CHARACTER/ENEMY/EQUIPMENT ART
- Standardize player/avatar presentation and attachments.
- Create/upgrade named NPCs using reusable rig foundations.
- Create/upgrade enemy families with distinct silhouettes.
- Create/upgrade boss.
- Create equipment and tool models.
- Create icon catalogue for all launch items and collectibles.
- Check rig, scale, pivot, attachment and animation compatibility.

SUBPHASE 8.6 — ANIMATION
Implement/source/placeholder every animation in Part II:
- Locomotion states.
- Gathering loops.
- Fishing sequence.
- Smithing interaction.
- Weapon equip/swap and attack families.
- Enemy locomotion/attack/hit/defeat.
- Boss attacks/phase/defeat.
- NPC idle/talk/gesture/service.
- Emotes/social gestures.
For each clip test loop seam, foot sliding, timing, rig deformation, weapon alignment, root movement, network replication and gameplay readability. Use compatible Creator Store animation assets or Studio MCP generated R15 animations only after inspection. Record IDs and ownership/permission.

SUBPHASE 8.7 — VFX
Implement the complete effect list from Part II with:
- Consistent shape/colour language.
- Limited lifetime and particle count.
- Cleanup.
- Low-effects fallback.
- Reduced motion/effects compatibility.
- No critical gameplay information communicated only by colour or particles.

SUBPHASE 8.8 — AUDIO
Implement/source all Part II audio categories:
- Hub/region ambience.
- Footsteps.
- UI.
- Gathering/crafting.
- Combat/enemy/boss.
- XP/quest/loot.
- Dungeon/events.
- Party/social.
- Music themes and layers.
Use only original or appropriately licensed audio. Verify asset permissions and moderation. Add independent volume controls for music, SFX and ambience. Prevent repeated loops and excessive stingers.

SUBPHASE 8.9 — ACCESSIBILITY AND DEVICE QA
- Readable text at common device sizes.
- Contrast and colour-independent rarity/status.
- Touch target sizing and layout.
- Controller navigation and focus.
- Keyboard shortcuts only where documented.
- Safe areas and different aspect ratios.
- UI scaling.
- Reduced motion.
- Effects/graphics settings.
- Audio settings.
- Localization-ready text.
- Performance under low-end mobile conditions.

ASSET SOURCING
Search Creator Store/Toolbox for suitable models, meshes, materials, UI, audio, fonts, packages and animations. Prefer coherent kits from credible creators. For every candidate:
- log asset ID/creator/source/price/permission;
- inspect scripts and dependencies;
- remove/disable unneeded scripts;
- reject obfuscated or suspicious code;
- test in isolated place;
- validate scale/pivot/collision/performance;
- get owner approval for paid purchases;
- record final decision and fallback.
Use packages for modular reusable kits when useful. If no asset passes, create an original placeholder with replacement brief. Do not import a random asset simply to tick a box.

ACCEPTANCE TESTS
- All essential screens are functional and wired to real systems.
- No dead buttons or decorative inert controls.
- All required asset categories have a final asset or explicitly tracked placeholder.
- Desktop, mobile and controller flows work.
- Rarity/status readable without colour alone.
- Animations align with character rigs and gameplay.
- VFX do not obscure telegraphs or overwhelm mobile.
- Audio settings work and no loops leak.
- Reduced motion and graphics settings work.
- No imported asset introduces unsafe scripts/dependencies.
- Performance budgets are met or documented with remediation tasks.

OUTPUT
Final asset bible, screen inventory with paths, animation register, VFX/audio register, source/permission register, visual screenshots, mobile/controller QA, performance report, placeholders still outstanding and handoff.
```

------------------------------------------------------------------------

# PROMPT 9 --- PHASE 8: ECONOMY, MARKETPLACE, DIRECT TRADE, COSMETICS, MONETIZATION AND LIVE OPS

``` text
You are a new independent economy/monetization/live-ops agent with no previous-agent memory. Read all canonical docs, decision register, data schema, transaction architecture, monetization decisions and latest handoff. Inspect current code and tests before editing.

GAME CONTEXT
Primary currency, regional NPC merchants, global fixed-price player marketplace, partial stacks, listing duration, transparent fees and safeguards, secure direct trading. Buy orders and player crafting commissions are post-MVP. Monetization is cosmetic-only; no paid progression/power, randomized paid rewards, extra premium currency or subscription. Shop launches only after core game testing. Managed Pricing; dynamic price retrieval. Server-side receipt handling and recovery. Owner approval required for any purchase/live product/publishing.

SUBPHASE 9.1 — ECONOMY AUDIT
- Enumerate all currency sources and sinks.
- Define transaction IDs and ledger events.
- Define balance invariants.
- Identify inflation/exploit loops.
- Confirm wallet limits and history.
- Confirm account-bound vs tradeable currencies.
- Define NPC price catalogue and reference prices.
- Create economy telemetry definitions.

SUBPHASE 9.2 — NPC MERCHANTS
- Merchant catalogue and regional identity.
- Buy/sell eligibility.
- Price and stock rules.
- Confirmation and quantity UI.
- Wallet validation.
- Server transaction processing.
- Transaction log and failure recovery.
- No client-side balance changes.

SUBPHASE 9.3 — MARKETPLACE
- Listing creation and validation.
- Item ownership and tradeability checks.
- Listing fee.
- Fixed price.
- Partial stacks.
- Expiration/cancellation.
- Purchase settlement.
- Atomic/recoverable transfer.
- Listing status and history.
- Transparent fee disclosure.
- Price history/average display if approved.
- Search/category/filter/sort UI.
- Race-condition and concurrent purchase protection.
- Rate limits and suspicious listing monitoring.
- No buy orders in MVP.

SUBPHASE 9.4 — DIRECT TRADE
- Invite/trade session.
- Item selection and eligible currency if approved.
- Both sides see full offer.
- Double confirmation.
- Any offer change clears prior confirmation.
- Final server-side ownership/quantity validation.
- Atomic exchange or recovery-safe transaction.
- Disconnect/cancel/timeout behavior.
- Trade log and support record.
- Anti-duplication and replay protection.

SUBPHASE 9.5 — STORAGE
- Implement the approved baseline storage/bank feature if in MVP scope.
- Capacity/stack rules.
- Secure deposit/withdraw.
- Confirmation for bank-material crafting access.
- Recovery and audit trail.
- Do not invent unlimited storage.

SUBPHASE 9.6 — COSMETIC OWNERSHIP AND WARDROBE
- Earnable cosmetic unlocks from collection, exploration, mastery, events and achievements.
- Paid cosmetics only where approved.
- Outfits, weapon skins, emotes, titles, cosmetic companions, visual effects/transformations and presets only as confirmed in the decision register.
- Permanent unlock ownership.
- Temporary consumable expiry only when clearly disclosed.
- Preview before purchase.
- Collection UI and appearance equip.
- Cosmetic pets have no gameplay power.
- Earnable prestigious alternatives remain meaningful.

SUBPHASE 9.7 — PURCHASE SYSTEM (SAFE TEST ONLY)
- Product catalogue with IDs recorded as pending until owner creates/approves.
- Dynamic Managed Pricing retrieval.
- Clear price and content preview.
- Purchase confirmation.
- Server receipt processing.
- Idempotent grant.
- Retry/recovery.
- Ownership query and receipt audit.
- Eligibility and platform restrictions.
- Gifting only if approved, recipient-bound and safeguarded.
- Do not create or activate live products, spend Robux or publish without owner approval.

SUBPHASE 9.8 — ANALYTICS AND LIVE OPS
Track appropriate, minimal events:
- First session and onboarding milestones.
- First activity and first reward.
- Skill starts/completions/progression.
- Quest start/complete/abandon.
- Dungeon/event participation and outcomes.
- Return/session metrics.
- UI friction and errors.
- Economy sources/sinks, market listings, completed trades and anomalies.
- Purchase funnel only if enabled.
- Server/client errors and performance.
Create:
- Bug report intake.
- Feedback collection.
- Update checklist.
- Staged test/release/rollback runbook.
- Incident response and backup/recovery steps.
- Moderation/report triage.
- Small reusable event configuration templates.
Avoid dark patterns, punitive attendance, artificial urgency and manipulative notifications.

ASSET REQUIREMENTS
- Wallet and transaction history UI.
- Merchant UI.
- Marketplace list/detail/create/cancel/search/filter/transaction UI.
- Trade session and final confirmation UI.
- Bank/storage UI if included.
- Cosmetic catalogue/wardrobe/preview UI.
- Cosmetic item icons/models, pet models/animations, emotes and effects.
- Purchase confirmation/result UI only if enabled.
- Event configuration UI/admin-only tooling if approved.
- Economy dashboard/report templates.
- Audio/visual feedback for buy/sell/list/trade/purchase success/failure.

ACCEPTANCE TESTS
- Currency never changes client-side.
- Invalid transactions rejected.
- Duplicate/replayed requests cannot duplicate items/currency.
- Concurrent marketplace purchases settle once.
- Trade offer changes invalidate confirmation.
- Disconnect/retry cannot duplicate or destroy items.
- Receipt grants are idempotent and recoverable.
- Managed pricing is not hardcoded.
- No paid gameplay advantage exists.
- No live product or Robux spend occurs without approval.
- Analytics avoid unnecessary sensitive data.
- Rollback/incident steps are documented and rehearsed in test environment.

OUTPUT
Economy flow diagram, source/sink table, transaction invariants, marketplace/trade test matrix, cosmetic catalogue, purchase safety report, analytics event dictionary, live-ops runbook, asset register and handoff.
```

------------------------------------------------------------------------

# PROMPT 10 --- PHASE 9: INDEPENDENT QA, CLOSED TEST, PERFORMANCE, SECURITY AND RELEASE READINESS

``` text
You are a new independent QA/release agent. You have no memory of previous agents. Do not trust previous phase reports without checking. Read the design bible, roadmap, all phase reports, traceability, test evidence, known issues, security review, performance budget, data schema and latest handoff. Inspect actual code and Studio place.

GAME CONTEXT
Forgotten Frontier MVP: complete first-session path; all five skills; combat/enemies/gear/loot; hub and four-subarea region; story/side quests/repeatables; one dungeon and bosses/events; parties/social safety; inventory/crafting/equipment; currency, NPC merchants, marketplace and secure trading; responsive UI; persistence; cosmetic-only monetization if enabled. No excluded post-MVP systems.

SUBPHASE 10.1 — REQUIREMENT-BY-REQUIREMENT FUNCTIONAL QA
Test and record:
- New player join/spawn/onboarding.
- Movement, interaction and all input modes.
- Combat and enemy lifecycle.
- Mining, Woodcutting, Fishing, Smithing and Combat progression.
- Overall progression and specializations.
- Inventory, stacks, capacity, equipment, loadouts and transmog.
- Crafting/refining/batch recipes.
- Loot and rarity.
- Hub and all four subareas.
- Outpost, checkpoints, travel and hidden discoveries.
- Main story, every side quest and repeatable template.
- NPC dialogue and services.
- Dungeon solo/party, boss, wipe/reset/exit.
- Regional event and boss.
- Party/friends/social.
- Profile/privacy/mute/block/report.
- Currency, merchant, marketplace, trade, storage.
- Cosmetic collection/wardrobe/purchase test if enabled.
- Settings, news, feedback and notifications.
- Save/load/rejoin/shutdown recovery.

SUBPHASE 10.2 — SECURITY AND ABUSE TESTING
Attempt to:
- Spoof damage/target/attack speed.
- Grant XP/items/currency from client.
- Complete quests without prerequisites.
- Gather out of range or while invalid.
- Replay reward/transaction requests.
- Duplicate item grants or marketplace purchases.
- Trade items not owned or not tradeable.
- Change trade offer after confirmation.
- Race two buyers on one listing.
- Claim boss/event rewards without eligible participation.
- Join restricted dungeon/party instance.
- Access another profile's data.
- Exploit data load failure to overwrite profile.
- Spam remotes, prompts, invites, trades and UI actions.
Record every attempted exploit and server response.

SUBPHASE 10.3 — DATA INTEGRITY
- Fresh profile creation.
- Existing profile load.
- Session lock conflict.
- Retry/backoff.
- Migration from prior schema version.
- Invalid/corrupt field handling.
- Autosave.
- Checkpoint save.
- PlayerRemoving.
- BindToClose.
- Disconnect during transaction.
- Shutdown/restart.
- Recovery and backup restore test.
No test may touch production data.

SUBPHASE 10.4 — DEVICE AND PERFORMANCE QA
- PC keyboard/mouse.
- Common mobile aspect ratios and touch.
- Controller.
- Low graphics settings.
- Lower-end mobile baseline.
- Server/client frame performance.
- Memory growth over a sustained session.
- NPC/pathfinding load.
- Part/mesh/texture/particle budgets.
- Streaming/loading and teleport.
- Network latency/disconnect.
- UI readability and safe areas.
- Audio/VFX settings.

SUBPHASE 10.5 — CLOSED BETA
- Create a separate safe test build and data.
- Tester instructions and feedback channel.
- Observe new players without coaching.
- Track first objective completion, first reward, skill discovery, crafting comprehension, map navigation, solo/co-op viability and confusing UI.
- Prioritize severity and frequency, not loudest feedback.
- Do not expose unfinished paid products or production data.

SUBPHASE 10.6 — RELEASE READINESS
- Final title/logo approval.
- Icon and thumbnail assets.
- Accurate gameplay trailer and screenshots.
- Store page description and feature claims.
- Community rules and moderation response.
- Bug-report/support path.
- Update/maintenance/rollback plan.
- Monitoring dashboard/checklist.
- Launch announcement draft for owner approval.
- First post-launch update plan.
- Verify current Roblox platform settings/policies at release time.

CLASSIFICATION
Every checklist item must be `VERIFIED PASS`, `FAIL`, `NOT TESTED`, `NOT APPLICABLE`, `DEFERRED WITH OWNER APPROVAL`, or `POST-MVP`. Include evidence, environment, steps and build commit. An implemented script without a successful test is not a pass.

RELEASE BLOCKERS
Any critical data loss, item/currency duplication, remote exploit, broken core loop, severe mobile usability failure, severe crash/performance issue, serious safety gap or nonrecoverable transaction failure blocks release.

OUTPUT
Full test report, defect list with severity/reproduction, performance report, security report, beta findings, traceability update, known accepted risks, exact candidate commit/backup and list of actions requiring owner approval. Do not publish or announce launch.
```

------------------------------------------------------------------------

# PROMPT 11 --- FINAL INDEPENDENT MVP COMPLETENESS AUDIT AND GAP-CLOSURE AGENT

``` text
You are the final independent Forgotten Frontier audit agent. You have no previous-agent memory. Your job is to prove whether the agreed MVP is actually complete. Be skeptical. Read all source-of-truth documents, all phase reports, traceability, asset registers, test evidence and latest handoff. Inspect the real repository and active Studio place. Do not accept status labels without evidence.

GAME CONTEXT
Use the canonical brief in this prompt pack. MVP includes five skills, combat/enemies/gear/loot, progression, inventory/equipment/crafting, hub, four-subarea first region, exploration, story/quests/NPCs, one dungeon and boss, regional boss/events, parties/social safety, economy/marketplace/trading, essential UI, art/animation/VFX/audio, persistence/security, analytics/operations and launch QA. Cosmetic-only monetization is optional and only after owner approval. Respect all exclusions.

AUDIT 1 — GAMEPLAY
For every feature, verify player-facing behavior:
- First session.
- Combat.
- Mining.
- Woodcutting.
- Fishing.
- Smithing.
- XP/levels/specializations.
- Items/rarities/loot.
- Inventory/equipment/loadouts.
- Crafting/refining.
- NPC merchants/currency.
- Quests/story/NPC dialogue.
- Exploration/collections.
- Dungeon/boss.
- Regional boss/events.
- Party/friends/co-op.
- Profile/social safety.
- Marketplace/trading/storage.
- Cosmetics/shop if enabled.

AUDIT 2 — WORLD AND CONTENT
- Hub districts and all required services.
- Four subareas with distinct identity and meaningful paths.
- Outpost.
- Gathering districts for five skills.
- Enemy camps/patrols.
- Dungeon entrance and intro quest.
- Checkpoints and shortcuts.
- Landmarks, artifacts, journals, secrets and collectibles.
- NPCs and quest content.
- Dungeon spaces and event spaces.
No missing location, item, enemy, NPC, quest or recipe reference.

AUDIT 3 — ASSET COMPLETENESS
Compare Part II asset inventory against actual Studio assets and registers:
- Every hub environment asset family.
- Every four-subarea environment kit.
- Outpost and dungeon assets.
- Player/avatar presentation and tools.
- Named NPCs and ambient NPCs.
- Enemy families and boss.
- Weapons/armour/tools/accessories.
- Every item/collectible icon.
- Every essential UI component and screen.
- Player, NPC, enemy, boss and gathering animations.
- VFX list.
- Audio list.
- Map/compass/interaction/rarity icons.
- Marketing assets for release.
For every line: final approved asset, source-verified asset, generated-approved asset, placeholder with owner-approved deferral, or missing. Do not mark a placeholder as final. Reject unsafe or unlicensed imports.

AUDIT 4 — TECHNICAL/SECURITY/DATA
- Server authority.
- Remote validation/rate limits.
- Profile service/session lock/migrations/autosaves/recovery.
- Transaction idempotency and anti-duplication.
- Development/production isolation.
- Permissions and secrets.
- Performance and cleanup.
- Build/release process.
- Rollback and incident response.

AUDIT 5 — DEVICE/UX/SAFETY
- PC, mobile and controller.
- Accessibility/reduced motion/readability.
- Privacy/mute/block/report.
- Moderation.
- Clear purchase/monetization disclosures if enabled.
- No dark-pattern attendance pressure.
- No paid power or paid random rewards.

AUDIT 6 — EXCLUSIONS
Confirm post-MVP features did not creep in: guilds, housing, private servers, extra regions/dungeons/skills, buy orders, paid progression, paid randomized rewards, extra premium currency, subscription.

TRACEABILITY
Create/update `MVP_TRACEABILITY.csv` with a separate row for every requirement, including each individual asset category. Required fields:
`RequirementID, Requirement, SourceDocument, SourceSection, Priority, Phase, Subphase, ImplementationPath, StudioObjectPath, AssetKey, TestCaseID, EvidenceReference, Status, Blocker, OwnerApproval, Notes`.

GAP CLOSURE
Prioritize gaps by:
1. Critical data/security/safety/release blocker.
2. Missing core loop or progression.
3. Missing required world/content.
4. Missing essential UI/asset.
5. Performance/device support.
6. Polish.
Implement only bounded, approved gap-closure tasks. Re-run tests after each. Do not silently change scope.

FINAL OUTPUT
- Evidence-backed verdict: `MVP NOT READY`, `MVP CONDITIONALLY READY`, or `MVP READY FOR OWNER RELEASE REVIEW`.
- Complete traceability export.
- Missing/placeholder asset report.
- Open defects and accepted risks.
- Test evidence and device matrix.
- Exact Git commit and backup.
- Actions still requiring owner approval.
- Recommended first post-launch update, separate from MVP.
Never call the game complete if a Must Have is unverified.
```

------------------------------------------------------------------------

# PART IV --- CROSS-AGENT HANDOFF CONTRACT

Every agent must append a completed handoff to
`docs/agent-handoffs/PHASE_<N>_HANDOFF.md` and update root
`AGENT_HANDOFF.md`.

## Required handoff template

``` text
# Forgotten Frontier — Agent Handoff

Agent/phase:
Date:
Working branch:
Start commit:
End commit:
Rojo build result:
Studio place/test environment:
MCP tools actually available:

## 1. What I inspected
- Documents read:
- Code/services inspected:
- Studio hierarchy inspected:
- Existing assets inspected:

## 2. What I changed
- Files changed:
- Studio objects changed:
- New services/modules:
- New content definitions:
- New assets inserted/generated:
- Asset IDs and sources:
- Assets rejected and why:

## 3. What is verified
For each task: acceptance criteria, test steps, result, evidence reference.

## 4. What is not verified
List all untested, partial or blocked features. Never hide them.

## 5. Data/schema impact
- Schema changes:
- Migration:
- Durable/transient state:
- Backward compatibility:
- Test data used:

## 6. Security/performance impact
- Remotes:
- Server validation:
- Transactions:
- Permissions:
- Performance budget:
- Risks:

## 7. Asset status
- Final:
- Reused/source verified:
- Generated and approved:
- Placeholder:
- Missing:
- Owner approval required:

## 8. Known issues
Issue ID, severity, reproduction, workaround, likely owner.

## 9. Decisions needed
Only decisions that genuinely require owner input. Include concise options and recommendation.

## 10. Exact next tasks
Task ID, dependencies, files/objects, acceptance criteria, tests.

## 11. Recovery
- Last known-good commit:
- Backup location:
- Rollback instructions:
```

## Cross-agent integration rules

-   One agent owns a phase at a time unless tasks are explicitly
    separated by files/systems.
-   Never let two agents edit the same core service or Studio hierarchy
    concurrently.
-   New agent begins by reading the handoff and independently verifying
    the claims.
-   Do not accept "done" without test evidence.
-   Schema/API changes require explicit compatibility notes.
-   New asset IDs must be registered and tested.
-   The next agent must not delete or replace previous work without
    documenting the reason and preserving rollback.
-   Update `PROJECT_STATUS.md` and `MVP_TRACEABILITY.csv` before handing
    off.
-   If a phase is incomplete, hand off the exact remaining tasks; do not
    advance by relabelling.

------------------------------------------------------------------------

# PART V --- REUSABLE MICRO-PROMPTS

## A. Expand one subphase into atomic implementation tasks

``` text
I am a fresh agent with no previous conversation memory. Read AGENT_START_HERE.md, this prompt pack, the source-of-truth docs and latest handoff. Inspect actual code and Studio state.

Expand subphase [ID + NAME] into atomic tasks. For every task give:
- Player-visible/system outcome.
- Dependencies and APIs.
- Files/Studio object paths.
- Server/client/shared responsibility.
- Data/schema impact.
- Asset requirements and exact asset keys.
- Source/search/generation/placeholder strategy.
- Security risks and validation.
- Acceptance criteria.
- Automated test and exact Studio test steps.
- Regression tests.
- Estimated complexity (S/M/L), not an invented time promise.
- Owner approval required? Why?

Return the next 5–8 tasks only and the full remaining outline. Do not implement yet.
```

## B. Source and safely integrate an asset

``` text
Source one asset family for Forgotten Frontier: [ASSET FAMILY].

Read the asset bible and inspect current assets. Search the Roblox Creator Store/Toolbox or approved owner inventory for reusable candidates. Do not purchase anything without owner approval. Do not scrape or rip content. For each candidate record asset ID, creator, source, price, permissions/terms evidence, script presence, dependencies, rig/format, scale, pivot and performance.

Inspect all scripts and dependencies before use. Reject obfuscated/unexpected code, hidden admin logic, unneeded remotes, external requires, unexplained network/data-store/load-string use or unclear rights. Test in an isolated copy. Compare candidates against visual style, technical fit, reuse, editability and performance. Select only a candidate that passes. If none passes, create a labelled placeholder and a replacement brief.

After integration, verify appearance, collision, pivot, scale, runtime loading, mobile performance and asset permissions. Register it. Report exact Studio path and evidence. Do not call it production-ready until all checks pass.
```

## C. Generate or refine a model

``` text
Create/refine asset [ASSET KEY] for Forgotten Frontier using the available approved Studio MCP generation tools or existing DCC workflow. First verify tool availability and inspect the target reference/style guide.

Requirements:
- Intended use and camera distance:
- Target dimensions/scale:
- Pivot/orientation:
- Collision requirements:
- Material/palette:
- Attachment/interaction points:
- Rig/animation requirements:
- Performance budget:
- LOD/streaming needs:
- Required variants:
- Asset registry key:

Generate a first version, inspect in Studio, test collision/scale/materials and compare to style guide. Refine only the parts that materially improve readability. Do not claim generated output is final without visual inspection and performance testing. If tool unavailable or quality fails, create a labelled placeholder and document manual production requirements.
```

## D. Create or integrate an animation

``` text
Implement animation [ANIMATION KEY] for [RIG/CHARACTER]. Inspect the rig, attachments and existing animation controller. Search approved animation packs/assets or use currently available Studio MCP R15 animation generation if compatible. Verify permission/ownership.

Specify:
- State and trigger.
- Rig type.
- Duration.
- Loop/non-loop.
- Priority.
- Key poses and timing.
- Weapon/tool alignment.
- Root movement policy.
- Animation markers/events.
- Interruptions/cancellation.
- Network replication expectation.

Test loop seam, foot sliding, joint deformation, timing, alignment, readability, replication and mobile performance. Record AnimationId/source/owner and evidence. If not acceptable, retain fallback and mark missing.
```

## E. Implement one feature end-to-end

``` text
Fresh agent: read project brief, source documents and latest handoff. Implement only [FEATURE/TASK ID].

Trace the feature through:
1. Data definition/schema.
2. Server service and authoritative rules.
3. Remote/API contract and validation.
4. Client controller/state.
5. UI and feedback.
6. World interaction/asset hooks.
7. Persistence/transactions if applicable.
8. Analytics/logging if applicable.
9. Automated tests.
10. Studio playtest and regression.
11. Documentation/traceability/handoff.

Do not implement only the UI or only the server module. Do not invent missing design rules. Stop for owner decision if needed. Report changed files/objects, tests and evidence, remaining gaps and rollback.
```

## F. Independent code/security review

``` text
Review [SYSTEM/PATH] as a skeptical independent reviewer. Do not modify files yet. Trace all client-to-server requests and state changes. Identify trust boundaries, authorization, ownership, range, cooldown, rate, replay, concurrency, persistence, transaction and error-recovery risks. Search for unsafe requires, loadstring, unexpected network calls, hidden admin logic, secrets and unbounded loops/connections. Check data migrations and rollback. Return findings ranked Critical/High/Medium/Low with exact file/line, exploit scenario at a high level, recommended fix and tests. Do not claim the system is secure merely because it uses RemoteEvents.
```

## G. Visual and UI review

``` text
Review [SCREEN/AREA/ASSET FAMILY] against the Forgotten Frontier style guide. Inspect it in Studio at gameplay camera distance and representative desktop/mobile/controller layouts. Check hierarchy, spacing, contrast, text size, focus, touch targets, safe areas, silhouette readability, colour-independent cues, animation, audio, performance and consistency. Return annotated issues and exact changes. Do not replace the whole system if targeted fixes are sufficient.
```

## H. Phase exit-gate audit

``` text
Independently audit phase [N]. Read requirements, inspect actual code/Studio content and rerun tests. Classify each subphase VERIFIED COMPLETE / IMPLEMENTED NOT VERIFIED / PARTIAL / MISSING / BLOCKED / POST-MVP. Check integrations, asset sources, permissions, mobile/controller, security, data, performance and regressions. Do not implement during audit. Update traceability and give a pass/fail recommendation with evidence.
```

------------------------------------------------------------------------

# PART VI --- OWNER WORKFLOW AND DEVELOPMENT STRATEGY

## Suggested agent assignment

-   Agent 0: project audit and contracts.
-   Agent 1: foundation/runtime.
-   Agent 2: vertical slice/data.
-   Agent 3: gameplay systems/five skills.
-   Agent 4: world building/exploration.
-   Agent 5: quests/NPCs.
-   Agent 6: dungeon/events.
-   Agent 7: multiplayer/social/safety.
-   Agent 8: art/UI/animation/audio.
-   Agent 9: economy/monetization/live operations.
-   Agent 10: QA/release.
-   Agent 11: independent final audit.

These are role boundaries, not a requirement to use 12 simultaneous
agents. A solo developer should run them sequentially or use parallel
agents only for isolated, non-overlapping tasks. Core systems should not
be concurrently edited.

## How the owner should review each batch

1.  Read the agent's plan.
2.  Confirm the work is in scope.
3.  Check the Git diff.
4.  Confirm any asset purchases/permissions before use.
5.  Run the build.
6.  Playtest the actual feature in Studio.
7.  Check mobile/controller if relevant.
8.  Confirm the agent updated traceability and handoff.
9.  Commit only a known-good state.
10. Start the next bounded task.

## Practical rule for asset production

Do not insist Cursor makes every mesh, icon, animation and sound from
scratch. A coherent, permission-cleared Creator Store kit or animation
pack can be a better use of solo-developer time. However, do not blindly
import complete games or script-heavy free models. Use individual assets
or clean modular packages, inspect scripts, validate rights, optimize
and unify their appearance. The asset register is mandatory.

## What "finished" means

A feature is finished only when: - the player-facing behaviour exists; -
server/client responsibilities are correct; - data and edge cases
work; - the UI and feedback are present; - required art/animation/audio
is final or explicitly owner-approved as a launch placeholder; -
PC/mobile/controller tests pass where applicable; - security/performance
checks pass; - documentation and traceability are updated; - the feature
has a known-good commit and evidence.

A folder, script stub, greybox, generated model, mock UI or Cursor
completion message alone is not proof.

------------------------------------------------------------------------

# PART VII --- CURRENT OFFICIAL REFERENCES TO CHECK

Roblox and Cursor tooling changes. Each agent must verify current docs
and installed tool availability rather than assuming this reference list
is exhaustive.

-   Roblox Studio MCP: https://create.roblox.com/docs/studio/mcp
-   Roblox AI/accelerated workflows:
    https://create.roblox.com/docs/ai/accelerated-workflows
-   Creator Store:
    https://create.roblox.com/docs/production/creator-store
-   Toolbox: https://create.roblox.com/docs/projects/assets/toolbox
-   Asset permissions and project assets:
    https://create.roblox.com/docs/projects/assets
-   Roblox third-party asset security:
    https://create.roblox.com/docs/scripting/security/third-party-vulnerabilities
-   Roblox packages:
    https://create.roblox.com/docs/projects/assets/packages
-   Roblox animation packs:
    https://create.roblox.com/docs/avatar/animation-packs
-   Rojo: https://rojo.space/docs/
-   Cursor: https://docs.cursor.com/

Roblox Studio MCP documentation currently describes capabilities such as
script read/edit/search, Luau execution, asset search/insertion, image
upload/storage, procedural model/mesh/material generation, R15 animation
generation, avatar generation, data-model inspection, playtesting,
simulated input and screenshots/video. Actual tool availability depends
on the installed Studio/client version. Verify at runtime.

Creator Store assets can include models, materials, plugins, UI, audio,
fonts, meshes, videos and packages. Some models contain scripts. Roblox
documentation warns that moderation is not a guarantee that every
malicious script is removed; inspect third-party scripts and avoid
unnecessary powerful capabilities. Packages can help reuse and version
modular kits. Confirm the current terms/permissions for each asset.

------------------------------------------------------------------------

# FINAL OWNER CHECKLIST

Before calling the public MVP complete, confirm: - \[ \] All five launch
skills have complete loops. - \[ \] Combat, enemies, loot and gear
progression work. - \[ \] Inventory, equipment, crafting/refining and
storage scope work. - \[ \] Hub and all four subareas are complete and
navigable. - \[ \] Outpost, checkpoints, secrets, artifacts and journals
work. - \[ \] Main introductory storyline is complete. - \[ \] Side
quests and repeatable contracts are implemented. - \[ \] Named NPCs and
services work. - \[ \] Dungeon, dungeon boss, regional boss and events
work. - \[ \] Solo and party activity paths work. - \[ \]
Party/friends/social safety functions work within Roblox platform
constraints. - \[ \] Economy, merchants, marketplace and direct trade
are secure. - \[ \] Essential UI screens are functional. - \[ \]
Required environment, character, enemy, item and UI assets are
present. - \[ \] Required animations, VFX and audio are present or
approved placeholders. - \[ \] Asset provenance/permissions/scripts have
been checked. - \[ \] Mobile and controller support are tested. - \[ \]
Persistence, migrations, session locks and recovery are tested. - \[ \]
Remote security, anti-duplication and transaction tests pass. - \[ \]
Moderation, feedback, analytics, monitoring and rollback are ready. - \[
\] Monetization respects cosmetic-only decisions and is tested safely if
enabled. - \[ \] Closed beta findings are triaged and critical issues
fixed. - \[ \] Marketing assets show real gameplay and make accurate
claims. - \[ \] Final candidate has a known-good commit and backup. - \[
\] Owner explicitly approves publishing and launch operations.

**Final principle:** build the smallest complete version of every
promised MVP system, make it cohesive and reliable, and defer
nonessential breadth. The goal is not the largest possible feature
count; it is a genuinely playable, attractive, fair and maintainable
first release.
