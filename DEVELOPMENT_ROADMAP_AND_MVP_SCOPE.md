# Forgotten Frontier — Development Roadmap, MVP Scope & Release Checklist

**Document type:** Production roadmap and release-scope reference  
**Status:** Working production baseline  
**Project:** Forgotten Frontier (working title; final title is not yet locked)  
**Audience:** Project owner, Cursor, developers, testers and content contributors

**Current development note (2026-12-22):** Original Phases 0–6 established the foundations. Current building and content to add follow `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` and `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md` (Prompts 0–4). This roadmap remains the launch-scope, original-phase history, and release-gate reference. Do not restart original Phases 0–6.

---

## 1. Purpose of this document

This document translates the Forgotten Frontier design direction into an actionable production roadmap. It defines:

- The recommended order in which to build the game.
- The systems and deliverables expected in each development phase.
- The acceptance criteria required before moving between major phases.
- The intended scope of the first public MVP.
- A comprehensive pre-launch checklist covering gameplay, content, technology, UX, safety, operations and publicity.
- The ongoing development process to use with Cursor.
- The initial post-launch update strategy.

This is a planning and scope-control document. It is not permission to implement every listed feature in one task or to expand the MVP without approval.

The target is a **small but complete, enjoyable, reliable first release** that demonstrates the game's core identity and leaves room for future updates. The target is not to build the entire long-term MMORPG vision before launch.

## 2. Project direction and design principles

Forgotten Frontier is a Roblox-first, fantasy adventure RPG inspired by the long-term progression, skills, collections and social play of MMORPGs, combined with short, satisfying gameplay loops and accessible moment-to-moment feedback.

The game should:

1. Be fun and understandable within the first few minutes.
2. Give players satisfying short-term rewards and meaningful long-term goals.
3. Support several playstyles: combat, gathering, crafting, quests, exploration, collecting and multiplayer.
4. Be enjoyable solo while making cooperative play worthwhile.
5. Create healthy reasons to return without punishing players for missing days.
6. Use cosmetic-first, non-competitive monetization.
7. Be feasible for a solo developer through modular systems, reusable content and careful automation.
8. Be designed for Roblox's supported devices and social-safety environment.

### Core launch skills

The five core skills are:

- Combat
- Mining
- Woodcutting
- Fishing
- Smithing

All five should have complete basic gameplay loops at public MVP launch. Build reusable foundations rather than five unrelated systems. Prove one representative gathering-to-crafting loop first, then adapt the architecture to the other skills.

### Initial world target

The MVP world is intended to contain:

- One central magical frontier town serving as the main hub.
- One first region, the Forgotten Frontier, with four recognizable subareas and a handful of small hidden locations.
- Gathering districts, enemy camps, patrols, roaming enemies, elite encounters, an outpost, shortcuts, secrets, landmarks and collectibles.
- One polished instanced dungeon with solo and flexible party support.
- One dungeon boss.
- One regional event boss and one or two repeatable regional event types.

Exact region names, lore details and the final visual identity should follow the Game Design Bible and the current approved decision register. Do not invent locked lore or rename established content without approval.

### Monetization direction

The current design direction is cosmetic-first:

- Earnable cosmetics should exist alongside paid cosmetics.
- Paid purchases must not provide XP, damage, drop-rate or other competitive progression advantages.
- No paid randomized loot.
- No additional premium currency or MVP subscription is planned.
- A small curated shop may launch after core gameplay is tested.
- Cosmetic gifting, if included, must be recipient-bound and protected against abuse.
- Purchase processing must be server-side, idempotent and recoverable.

Private servers are not in the current planned feature scope. Treat that as excluded unless the project owner deliberately reopens the decision.

---

## 3. Source-of-truth and scope rules for Cursor

Before planning or implementing work, inspect the relevant project documentation and existing code.

Use the project documents in this order:

1. **Latest explicit owner instruction or approval.**
2. **Decision Register** — source of truth for recorded design decisions and selected options. Some earliest historical decisions were reconstructed; treat marked reconstructions as working defaults, not recovered verbatim history.
3. **Game Design Bible** — source of truth for the intended player experience, features, world, items, progression and design constraints.
4. **Technical Architecture** — source of truth for technical boundaries, services, data ownership and implementation patterns.
5. **MVP Content Bible** (`docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`) — main authored guide for MVP content to add.
6. **MVP Content Expansion Prompt Pack v3** (`docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`) — current production sequence (Prompts 0–4).
7. **This Development Roadmap and MVP Scope** — launch scope, original phase history, delivery gates and release checklist.
8. **QA and Release Checklist** — testing and release verification requirements.

`docs/production/AGENT_INDEPENDENT_PROMPT_PACK.md` is historical for original Phases 0–6.

If these documents conflict:

- Do not silently choose an interpretation.
- Identify the exact conflict and cite the relevant document sections or decision numbers.
- Prefer the latest explicit project-owner decision over an older inferred or provisional note.
- Propose the smallest safe resolution and ask the project owner before changing locked design.
- Update affected project documents after an approved change.

### Scope-control rules

- Do not silently add new currencies, skills, regions, monetization systems, paid boosts, private servers or other major systems.
- Do not expand MVP scope because an idea seems attractive. Record it as a post-MVP candidate unless the owner approves it for launch.
- Do not implement a large system in one unreviewed pass. Break it into services, features and small tasks.
- Build reusable foundations only when they serve a real near-term need. Avoid speculative frameworks.
- Prefer a working end-to-end slice over many disconnected placeholders.
- Preserve existing functionality and inspect dependencies before changing shared systems.
- Never publish, spend Robux, change live settings, delete substantial content or modify production player data without explicit human approval.
- Never use real player data for experiments. Use isolated test data and a separate development place/environment.

---

# Part I — Development roadmap

## Phase 0 — Development foundation and project architecture

**Objective:** Establish a reliable development environment, project structure and safe iteration process before building gameplay on top of it.

### 0.1 Development environment

- [ ] Cursor project opens from the permanent project folder.
- [ ] Roblox Studio development place is created and opens correctly.
- [ ] Git repository is initialized.
- [ ] Remote repository or another off-device backup is configured.
- [ ] Initial project commit is created.
- [ ] Rojo and its Studio plugin are installed and working.
- [ ] Studio MCP is configured for the development place, if available and approved.
- [ ] Cursor project rules are loaded.
- [ ] Project documentation is accessible to Cursor.
- [ ] Development and production places/environments are kept separate.
- [ ] Studio place and asset backup process is documented; Git alone does not back up every Studio-authored asset.

### 0.2 Project architecture

- [ ] Server, client and shared code have clear ownership boundaries.
- [ ] Server and client bootstrapping are implemented.
- [ ] Service initialization order and dependencies are explicit.
- [ ] Shared configuration and constants are centralized.
- [ ] Central item definitions/registry exist.
- [ ] Central asset registry/catalogue exists.
- [ ] Remote event and function definitions are organized.
- [ ] Shared type definitions are available.
- [ ] Logging and error-reporting utilities exist.
- [ ] Reusable utility modules are limited to genuine shared needs.
- [ ] A basic testing strategy exists for important pure logic and service behavior.

### 0.3 Player lifecycle and data foundation

- [ ] Player join and leave lifecycle is handled.
- [ ] Player profile loading and saving are centralized.
- [ ] Data schema is versioned.
- [ ] Durable progress is separated from temporary/session state.
- [ ] Session locking is implemented.
- [ ] Autosave and shutdown-save paths are implemented.
- [ ] Retry and recovery behavior is defined.
- [ ] Failed or unavailable data loads fail safely; unknown data must never be overwritten with a blank default profile.
- [ ] Development data is isolated from production data.
- [ ] Basic loading and error states are visible to players.

### 0.4 Security and networking foundation

- [ ] Server is authoritative for critical gameplay outcomes.
- [ ] Client requests are treated as untrusted input.
- [ ] Server validates interaction range, ownership, quantities, cooldowns and prerequisites where relevant.
- [ ] Remote calls have sensible rate limits and validation.
- [ ] Currency, inventory, rewards and progression changes happen through controlled server APIs.
- [ ] Important transactions are designed to be atomic or recoverable.

### Phase 0 exit gate

A development build opens, initializes, spawns a player and supports a basic server/client interaction. A test profile can be loaded, modified, saved and restored without known data corruption. Rojo, Git and the chosen Studio workflow work reliably. No core gameplay feature should be built on an unstable persistence or networking foundation.

---

## Phase 1 — First playable vertical slice

**Objective:** Prove the core reward loop with the smallest complete feature set. This is the first major gameplay milestone and should be fun to test repeatedly.

### 1.1 Player interaction

- [ ] Interaction detection and prompts.
- [ ] Context-sensitive prompts for resource nodes and workstations.
- [ ] Server-side distance and interaction validation.
- [ ] Interaction cooldowns and invalid-state handling.
- [ ] Basic NPC interaction foundation.

### 1.2 Mining prototype

- [ ] Resource-node definitions.
- [ ] A small initial selection of ore/resource types.
- [ ] Node interaction and progress feedback.
- [ ] Tool requirements and mining speed.
- [ ] Successful resource rewards.
- [ ] Mining XP and progress feedback.
- [ ] Node depletion and regeneration.
- [ ] Server-side reward validation.
- [ ] Clear feedback for failure, cooldown and success.

### 1.3 Inventory prototype

- [ ] Item definitions and stable item identifiers.
- [ ] Stackable material handling.
- [ ] Non-stackable/equipment instance handling where required.
- [ ] Add, remove, count and transfer operations through a central inventory service.
- [ ] Inventory capacity rules.
- [ ] Basic inventory interface.
- [ ] Item icons, names, rarity and descriptions for prototype items.
- [ ] Inventory persistence.
- [ ] Handling for full inventory and invalid item requests.

### 1.4 Progression prototype

- [ ] XP award API.
- [ ] Level calculation and XP requirements.
- [ ] Mining skill progression.
- [ ] Level-up feedback.
- [ ] Basic unlock/reward example.
- [ ] Progress persistence.
- [ ] Server-side validation of XP grants.

### 1.5 Smithing/crafting prototype

- [ ] Central recipe definitions.
- [ ] Material and quantity requirements.
- [ ] Workstation interaction.
- [ ] Crafting validation on the server.
- [ ] Atomic material consumption and item output.
- [ ] Basic crafting interface.
- [ ] Crafting feedback and error states.
- [ ] Crafted item persistence.

### 1.6 Equipment prototype

- [ ] Initial equipment slot model.
- [ ] Equip and unequip operations.
- [ ] Equipment-derived statistic calculations.
- [ ] One meaningful craftable upgrade.
- [ ] Equipment interface and comparison basics.
- [ ] Equipment persistence.

### 1.7 Vertical-slice persistence test

- [ ] Save inventory and material quantities.
- [ ] Save player and skill XP/levels.
- [ ] Save equipment.
- [ ] Save relevant unlocks.
- [ ] Rejoin and restore the same state.
- [ ] Test abrupt disconnects and failed save scenarios in isolated development data.
- [ ] Confirm that a failed load never creates and saves a blank replacement profile.

### Phase 1 exit gate

A new player can spawn, find a resource node, gather ore, receive XP and feedback, see the resource in inventory, use it in a recipe, craft and equip an upgrade, leave, rejoin and retain their progress. The loop must be understandable without a developer explaining it. Test with unfamiliar players and improve any confusing or unsatisfying steps before moving on.

---

## Phase 2 — Complete core RPG systems

**Objective:** Turn the vertical slice into connected RPG gameplay with combat, enemies, equipment, loot, the five core skills and the foundations of the economy.

### 2.1 Combat system

- [ ] Basic weapon attack framework.
- [ ] Weapon definitions and attack properties.
- [ ] Hit detection and server-side damage validation.
- [ ] Damage/stat calculation rules.
- [ ] Player health and defeat handling.
- [ ] Enemy health and damage handling.
- [ ] Cooldowns and attack-state validation.
- [ ] Attack animations and readable hit feedback.
- [ ] Combat XP and reward framework.
- [ ] Respawn behavior and safe recovery.
- [ ] Basic combat balance pass.

### 2.2 Enemy framework

- [ ] Data-driven enemy definitions.
- [ ] Health, damage, movement and reward configuration.
- [ ] AI states for idle, patrol, alert, chase, attack, return and defeat as appropriate.
- [ ] Target selection and aggro rules.
- [ ] Attack patterns and telegraphs.
- [ ] Enemy movement and navigation.
- [ ] Spawn/despawn and respawn handling.
- [ ] Loot/drop tables.
- [ ] Distinct enemy families and variants.
- [ ] Elite enemy configuration.
- [ ] Difficulty and group-scaling hooks where needed.

### 2.3 Equipment and loot

- [ ] Six standard rarity tiers: Common, Uncommon, Rare, Epic, Legendary and Mythic.
- [ ] Named unique items handled outside the standard rarity ladder where appropriate.
- [ ] Weapons, armour, accessories, gathering tools and consumables.
- [ ] Equipment slots follow the approved design: two active weapon slots, helmet, chest, legs, boots and two accessory slots; gathering tools are separate.
- [ ] Stable item instance identifiers for unique equipment.
- [ ] Item statistics and requirements.
- [ ] Tier-based upgrades with defined caps.
- [ ] No item durability system.
- [ ] No item destruction on failed upgrades.
- [ ] Enchantments with limited slots and replaceable choices.
- [ ] Equipment/set bonuses.
- [ ] Multiple loadouts if included in the approved MVP scope.
- [ ] Permanent transmog unlock foundation if included in MVP scope.
- [ ] Personal/hybrid loot rules.
- [ ] Meaningful boss/event participation eligibility.
- [ ] Reward eligibility, guaranteed relevant rewards and selected bad-luck protection.
- [ ] Distinct feedback for rare/special drops.

### 2.4 Complete the five core skills

All five skills require a complete basic loop: activity, tool or equipment as appropriate, rewards, XP, progression, unlocks, feedback, persistence and at least a small progression ladder.

**Mining**
- [ ] Multiple ore/resource types and tiers.
- [ ] Tool requirements and speed progression.
- [ ] Skill XP and unlocks.
- [ ] Resource locations and selected rare discoveries.

**Woodcutting**
- [ ] Multiple tree types and tiers.
- [ ] Tool requirements and speed progression.
- [ ] Wood resources and skill XP.
- [ ] Unlocks and selected rare discoveries.

**Fishing**
- [ ] Multiple fishing locations.
- [ ] Fish varieties and location-specific catches.
- [ ] Rod requirements/progression.
- [ ] Fishing XP and reward feedback.
- [ ] Rare catches and discoveries.

**Smithing**
- [ ] Ore processing/refining.
- [ ] Ingots and intermediate materials.
- [ ] Equipment and tool recipes.
- [ ] Smithing progression and unlocks.
- [ ] Batch crafting for supported recipes.

**Combat**
- [ ] Enemy progression appropriate to the first region.
- [ ] Combat XP and unlocks.
- [ ] Weapon progression and build choices.
- [ ] Multiple enemy types and difficulty tiers.

### 2.5 Economy foundations

- [ ] One primary currency; final name is a design/content decision and must be approved.
- [ ] Small number of specialized account-bound, non-tradeable currencies only where justified by the design.
- [ ] Currency reward sources and optional sinks.
- [ ] No mandatory upkeep costs.
- [ ] NPC merchant framework and regional pricing/reference values.
- [ ] Central transaction service.
- [ ] Server-side transaction validation and logging.
- [ ] Basic economy safeguards.

### 2.6 Player progression and collection foundations

- [ ] Player level and progression.
- [ ] Individual skill levels.
- [ ] Equipment and item progression.
- [ ] Content unlock prerequisites.
- [ ] Collection/region discovery tracking.
- [ ] Basic player profile display.
- [ ] Achievement/title framework where practical.

### Phase 2 exit gate

Players can fight, gather through all five skills, craft, upgrade equipment, collect loot and make visible progression. Systems use shared services and data definitions rather than duplicated feature-specific implementations. The core gameplay loops are balanced enough for broader world-content production.

---

## Phase 3 — Hub, first region and exploration

**Objective:** Give players a coherent place to explore and enough environmental variety to support the core loops.

### 3.1 Central hub

- [x] Main town layout and spawn point.
- [x] Distinctive magical landmark.
- [ ] Main NPC locations.
- [x] Blacksmith and relevant workstations.
- [ ] Merchant and bank/storage access.
- [ ] Marketplace access point.
- [x] Skill activity/training areas where appropriate.
- [ ] Portals/travel points.
- [x] Clear signage, landmarks and navigation.
- [x] Social/gathering spaces.
- [ ] Ambient sounds, lighting and visual effects.

### 3.2 First region: Forgotten Frontier

- [x] Region entrance and clear transition from hub.
- [x] Four recognizable subareas with distinct visual identity and gameplay purpose.
- [x] Resource-gathering districts for the core skills.
- [ ] Enemy camps and patrol routes.
- [ ] Roaming enemies and selected elite encounters.
- [x] Outpost or secondary point of interest.
- [x] Small hidden locations and secrets.
- [x] Looping and branching paths, shortcuts and some verticality.
- [ ] Landmarks and environmental storytelling.
- [x] Collectibles and exploration rewards.
- [x] Region discovery/journal tracking.

### 3.3 World interaction and navigation

- [x] Resource regeneration rules.
- [x] NPC interaction points.
- [ ] Quest and objective locations.
- [x] Chests/discoveries where appropriate.
- [x] Travel/return-to-hub path.
- [ ] Unlockable area access and prerequisites.
- [x] Region boundaries and safe transitions.
- [x] Server/world-state handling for repeatable content.

### 3.4 Environmental art and performance

- [x] Reusable modular environment kits.
- [ ] Handcrafted combinations and recognizable points of interest.
- [ ] Terrain and landscaping.
- [ ] Trees, plants, rocks, buildings and props.
- [ ] Lighting and atmospheric effects.
- [ ] Environmental animation.
- [ ] Ambient audio.
- [x] Visual navigation cues.
- [ ] Streaming/performance review for target devices.
- [ ] Remove unused assets and unnecessary instances.

### Phase 3 exit gate

A new player can navigate the hub and first region, find activities, understand where to go, discover points of interest, gather resources and encounter enemies without developer assistance. The world supports the gameplay rather than functioning only as decoration.

---

## Phase 4 — Story, quests, NPCs and repeatable progression content

**Objective:** Give players direction, narrative context and several ways to pursue rewards.

### 4.1 Main story

- [ ] Clear opening premise and player introduction.
- [ ] Short onboarding/introductory quest arc.
- [ ] Regional mystery and local stakes.
- [ ] Recognizable NPC cast with distinct roles.
- [ ] Short, readable dialogue and environmental lore.
- [ ] Main first-region questline.
- [ ] A satisfying local conclusion.
- [ ] A larger mystery or future-content hook without requiring a sequel to feel complete.

### 4.2 Side quests and NPC content

- [ ] Gathering quests.
- [ ] Combat quests.
- [ ] Crafting quests.
- [ ] Exploration quests.
- [ ] NPC-specific questlines.
- [ ] Multi-stage quests where appropriate.
- [ ] Optional rewards and unlocks.
- [ ] Quest completion feedback.
- [ ] Dialogue skip/advance behavior that is clear and reliable.

### 4.3 Quest system requirements

- [ ] Data-driven quest definitions.
- [ ] Objective types and progress tracking.
- [ ] Quest prerequisites and stages.
- [ ] Quest journal and active tracking.
- [ ] World markers/prompts where useful.
- [ ] Server-authoritative objective completion.
- [ ] Reward validation and delivery.
- [ ] Quest state persistence.
- [ ] Party objective sharing with meaningful participation validation.
- [ ] Recovery from disconnects or interrupted interactions.

### 4.4 Repeatable activities

- [ ] Regional contracts.
- [ ] Gathering objectives.
- [ ] Combat bounties.
- [ ] Optional daily welcome/activity reward or objective structure.
- [ ] Weekly objectives.
- [ ] Rotating bonus activities.
- [ ] Participation-based event rewards.
- [ ] No punitive attendance streak or loss for missing days.

### Phase 4 exit gate

Players have a clear introduction, a main progression path and optional alternatives. They can understand objectives, track them, complete them and receive rewards reliably. Repeatable tasks provide variety without making daily attendance feel mandatory.

---

## Phase 5 — Dungeon, bosses and repeatable encounters

**Objective:** Add more demanding activities that reward preparation, mastery, progression and cooperation.

### 5.1 First instanced dungeon

- [ ] Dungeon entrance and requirements.
- [ ] Reserved/private instance creation using the approved Roblox architecture.
- [ ] Solo and flexible party entry.
- [ ] Party-size rules and clear readiness checks as appropriate.
- [ ] Difficulty/scaling rules that preserve solo viability.
- [ ] Dungeon layout and navigation.
- [ ] Encounter progression and checkpoints if required.
- [ ] Enemy groups and encounter mechanics.
- [ ] Reward and completion conditions.
- [ ] Failure, reset and re-entry rules.
- [ ] Instance cleanup and server lifecycle handling.
- [ ] Reconnect behavior where feasible and supported.

### 5.2 Dungeon boss

- [ ] Distinct visual identity and readable silhouette.
- [ ] Clearly communicated attack patterns and telegraphs.
- [ ] More than one meaningful encounter behavior/phase where appropriate.
- [ ] Server-authoritative damage and completion handling.
- [ ] Solo/party tuning.
- [ ] Defeat conditions and reward distribution.
- [ ] Replayability and clear re-entry rules.

### 5.3 Regional events

- [ ] Reusable event framework.
- [ ] One or two regional event types.
- [ ] Event announcements and clear start/end state.
- [ ] Participation tracking and anti-AFK reward validation.
- [ ] Contribution/participation reward rules.
- [ ] One regional event boss.
- [ ] Predictable event windows or clear scheduling.
- [ ] Event cooldown and reset behavior.

### 5.4 Reward balance

- [ ] Guaranteed relevant participation rewards where designed.
- [ ] Rare drops with disclosed/understandable reward rules where appropriate.
- [ ] Eligibility based on meaningful contribution.
- [ ] Selected bad-luck protection.
- [ ] No rewards for passive AFK participation alone.
- [ ] Solo and group rewards are reasonably fair.
- [ ] Rewards do not invalidate the rest of the progression curve.

### Phase 5 exit gate

The first dungeon and regional event content are repeatable, stable and rewarding. Players can complete encounters solo or cooperatively within the intended design. Rewards are validated and delivered correctly, and instances clean up reliably.

---

## Phase 6 — Multiplayer and social foundations

**Objective:** Make the world feel populated and make cooperation valuable without making solo play inferior.

### 6.1 Party system

- [ ] Party creation and disbanding.
- [ ] Party invitations, accept and decline.
- [ ] Party member list and status.
- [ ] Party leader and leader transfer.
- [ ] Joining/leaving behavior.
- [ ] Privacy and invitation settings.
- [ ] Ready checks where useful.
- [ ] Dungeon party entry.
- [ ] Shared objective progress with participation validation.
- [ ] Modest cooperative bonuses.
- [ ] Reconnect handling where practical.

### 6.2 Player interaction and social features

- [ ] Player profiles and progression display.
- [ ] Titles and selected achievements.
- [ ] Roblox friends integration as supported.
- [ ] Player inspection.
- [ ] Secure direct trading.
- [ ] Marketplace interactions.
- [ ] Leaderboards if included in the launch scope.
- [ ] Mute/block controls.
- [ ] Report pathway and moderation process.
- [ ] Privacy controls appropriate to the experience.
- [ ] Use Roblox-supported chat and safety features; do not create unsafe workarounds.

### 6.3 Future social systems

Guilds, player housing and larger social systems are post-MVP candidates. Do not build them before the first release unless the project owner explicitly changes the scope.

### Phase 6 exit gate

Players can form and manage parties, complete cooperative activities, trade safely and use basic social tools. Solo progression remains viable. Social functions have been tested with multiple Studio clients and real closed-beta users.

---

## Phase 7 — UX, visual identity, animation, audio and polish

**Objective:** Turn functional systems and environments into a coherent, readable and satisfying game experience.

### 7.1 Core user interfaces

- [ ] Loading screen and loading/error states.
- [ ] Main HUD.
- [ ] Health and relevant combat state display.
- [ ] Currency display.
- [ ] XP and skill progression display.
- [ ] Hotbar/action controls where appropriate.
- [ ] Inventory UI.
- [ ] Equipment UI.
- [ ] Skill menu.
- [ ] Quest journal and objective tracking.
- [ ] Map/navigation or equivalent region navigation UI.
- [ ] Player profile UI.
- [ ] Settings UI.
- [ ] Notifications and reward feedback.
- [ ] Dialogue UI.
- [ ] Crafting/refining UI.
- [ ] Trading UI.
- [ ] Marketplace UI.
- [ ] Dungeon/event interface and announcements.

### 7.2 Item and reward presentation

- [ ] Consistent item icon style.
- [ ] Rarity colours plus symbols/borders so rarity is not communicated by colour alone.
- [ ] Readable tooltips and descriptions.
- [ ] Equipment comparison.
- [ ] Reward notifications.
- [ ] Loot presentation and special drop feedback.
- [ ] Upgrade feedback.
- [ ] Collection log presentation.

### 7.3 Visual identity and content art

- [ ] Final logo after world identity is sufficiently established.
- [ ] Consistent colour palette and typography.
- [ ] Shared fantasy design language with distinct regional identities.
- [ ] Finished hub and first-region art pass.
- [ ] Recognizable NPC designs.
- [ ] Distinct enemy silhouettes and visual families.
- [ ] Weapons, armour, tools and item icons.
- [ ] Gathering and combat VFX.
- [ ] UI iconography and visual feedback.
- [ ] Consistent lighting and material treatment.

### 7.4 Animation and sound

- [ ] Player gathering animations.
- [ ] Core combat animations.
- [ ] Crafting/workstation animations where useful.
- [ ] Enemy movement and attack animations.
- [ ] Boss animations and readable cues.
- [ ] Core VFX timing aligned with gameplay.
- [ ] Hub and regional ambience.
- [ ] Gathering, combat, crafting and UI sound effects.
- [ ] Level-up and reward sounds.
- [ ] Music for hub, region and combat where appropriate.
- [ ] Volume controls and sensible default audio levels.

### 7.5 Accessibility and device usability

- [ ] Readable text sizing and contrast.
- [ ] Clear interaction prompts.
- [ ] Rarity is not colour-only.
- [ ] Adjustable music and effects volume.
- [ ] Camera settings where appropriate.
- [ ] Responsive UI scaling.
- [ ] Mobile interaction and combat controls.
- [ ] Controller navigation and interactions.
- [ ] Touch targets are large enough on supported mobile screens.
- [ ] Localization-ready text is kept separate from code where practical.

### Phase 7 exit gate

A new player can understand and operate all essential interfaces on supported devices. The world and systems feel visually coherent. Core feedback is readable, responsive and satisfying. No required screen is unfinished or unusable.

---

## Phase 8 — Economy completion, monetization, analytics and live operations

**Objective:** Prepare the experience to run as a persistent online game with safe transactions, measurable outcomes and an update process.

### 8.1 Economy completion

- [ ] Approve the primary currency name and final currency rules.
- [ ] Confirm sources and sinks for all currencies.
- [ ] Confirm regional NPC merchant/reference pricing.
- [ ] Implement global fixed-price marketplace for launch.
- [ ] Support partial stacks where designed.
- [ ] Configure listing fees and transparent transaction fees.
- [ ] Show listing state and transaction outcomes clearly.
- [ ] Price history/average display if in launch scope.
- [ ] Direct trade with double confirmation.
- [ ] Recipient/quantity confirmation and trade-change invalidation.
- [ ] Transaction logs and recovery path.
- [ ] Safeguards against duplication, spoofed values and replayed requests.
- [ ] Account-bound specialized currencies where required.
- [ ] Buy orders remain post-MVP unless separately approved.

### 8.2 Cosmetic monetization

- [ ] Small curated shop, introduced only after core gameplay testing.
- [ ] Earnable cosmetics available through play.
- [ ] Cosmetic outfits.
- [ ] Weapon appearances.
- [ ] Emotes.
- [ ] Titles.
- [ ] Cosmetic pet items/appearances where implemented.
- [ ] Temporary visual effects/transformations where implemented.
- [ ] Cosmetic presets/loadouts where implemented.
- [ ] Three or four cohesive permanent cosmetic gamepasses if justified by the content.
- [ ] Controlled recipient-bound cosmetic gifting if included.
- [ ] Clear product names, descriptions and prices.
- [ ] Secure server-side purchase receipt processing.
- [ ] Idempotent receipt handling and purchase recovery.
- [ ] Test purchases in the correct test environment.
- [ ] No paid XP, damage, drop-rate or competitive progression boosts.
- [ ] No paid randomized loot.
- [ ] No misleading urgency or opaque bundle presentation.

### 8.3 Analytics and telemetry

Track only what is useful for improving the experience and handle data according to platform/privacy requirements.

- [ ] First-session completion milestones.
- [ ] Tutorial/introduction completion.
- [ ] Time/reach to first meaningful reward.
- [ ] Skill activity and progression distribution.
- [ ] Quest start/completion and abandonment points.
- [ ] Dungeon/event participation and completion.
- [ ] Session duration and return rates.
- [ ] Menu/UI friction where measurable.
- [ ] Marketplace and economy activity.
- [ ] Purchase outcomes if monetization is enabled.
- [ ] Error rates and critical system failures.
- [ ] A documented process for reviewing analytics and turning findings into tasks.

Do not optimize solely for session length or compulsive return behavior. Prioritize enjoyment, clarity, fair progression and player trust.

### 8.4 Live operations

- [ ] Basic event scheduling/configuration process.
- [ ] Content configuration approach that does not require risky code changes for every small adjustment.
- [ ] Update and deployment procedure.
- [ ] Server/error monitoring.
- [ ] Bug-report process.
- [ ] Player feedback process.
- [ ] Community moderation procedure.
- [ ] Update announcement process.
- [ ] Rollback procedure.
- [ ] Incident response plan for data, economy or security issues.
- [ ] Staff/developer permissions kept restricted.

### Phase 8 exit gate

Economy transactions are secure and understandable. If monetization is enabled, purchases and recovery have been tested end-to-end. Analytics can answer basic product questions. There is a practical way to monitor, support, moderate and update the experience after release.

---

## Phase 9 — QA, closed beta and public release

**Objective:** Verify that the game is genuinely ready for players who have never seen it before.

### 9.1 Internal functional QA

- [ ] Test every core skill loop.
- [ ] Test combat, enemy behavior and defeat/respawn.
- [ ] Test XP, levels and unlocks.
- [ ] Test every launch quest and objective type.
- [ ] Test crafting and refining recipes.
- [ ] Test inventory limits, stacking, item removal and transfers.
- [ ] Test equipment, upgrades, enchantments and loadouts included in MVP.
- [ ] Test loot and reward eligibility.
- [ ] Test currency sources/sinks.
- [ ] Test NPC shops.
- [ ] Test marketplace listings and purchases.
- [ ] Test direct trading, confirmation and cancellation.
- [ ] Test dungeon creation, completion, failure and cleanup.
- [ ] Test dungeon boss and regional event boss.
- [ ] Test regional events and contribution tracking.
- [ ] Test parties, shared objectives and party changes.
- [ ] Test profile save/load, session locks, autosave and shutdown.
- [ ] Test disconnect/reconnect and failed network/data scenarios.
- [ ] Test purchase receipt retries and recovery if monetization is enabled.

### 9.2 Security and abuse QA

- [ ] Client cannot directly award itself currency, XP, items or quest completion.
- [ ] Server checks distance, ownership, prerequisites and quantities.
- [ ] Duplicate/replayed requests do not duplicate rewards or transactions.
- [ ] Invalid item identifiers and quantities are rejected safely.
- [ ] Trading cannot be changed after confirmation without re-confirmation.
- [ ] Marketplace operations are atomic/recoverable.
- [ ] AFK participation does not receive meaningful event rewards.
- [ ] Rate limits and suspicious behavior handling are tested.
- [ ] Data-load failures cannot overwrite existing profiles.
- [ ] Permission boundaries for developer/admin operations are checked.

### 9.3 Compatibility and performance QA

- [ ] Test with multiple Studio clients.
- [ ] Test on desktop.
- [ ] Test on supported mobile device sizes/performance tiers.
- [ ] Test controller behavior.
- [ ] Profile server frame time and client frame rate in representative areas.
- [ ] Check memory and instance growth over longer sessions.
- [ ] Check effects, NPCs, resource nodes and projectile cleanup.
- [ ] Test streaming/world loading behavior if enabled.
- [ ] Check slow network and disconnect behavior.
- [ ] Fix critical performance regressions.

### 9.4 Closed beta and external playtesting

Invite a small, moderated group of testers who have not been closely involved in development. Ask them to attempt the experience without step-by-step guidance.

Observe:

- Where players get confused or lost.
- Whether they understand the first objective.
- Whether the first reward feels worthwhile.
- Which activities they naturally choose.
- Whether the different skills feel distinct.
- Whether crafting and equipment upgrades are understandable.
- Whether players find reasons to explore.
- Whether solo and group play both work.
- Whether players want to continue or return voluntarily.
- What bugs or exploits they discover.

Do not treat a small beta sample as statistically conclusive. Combine observation, direct feedback, analytics and repeated testing.

### 9.5 Release preparation

- [ ] Final public-facing game name and identity approved.
- [ ] Game icon created and tested at small sizes.
- [ ] High-quality thumbnails/screenshots prepared.
- [ ] Gameplay trailer made from representative real gameplay.
- [ ] Experience description accurately explains the game.
- [ ] Roblox experience settings and access settings reviewed.
- [ ] Privacy, age-appropriate and platform settings reviewed.
- [ ] Community rules and moderation process prepared.
- [ ] Bug report/support route prepared.
- [ ] Beta blockers resolved or explicitly accepted by the owner.
- [ ] Launch announcement prepared.
- [ ] First post-launch update scope selected.
- [ ] Launch-day monitoring plan ready.
- [ ] Rollback-ready build/version preserved.
- [ ] Final release build tested independently of the development place.

### Phase 9 exit gate

Release only when there are no known critical data-loss, transaction duplication, security, player-safety or core-gameplay blockers; supported-device usability is acceptable; the first-session experience has been tested by unfamiliar players; and monitoring, moderation and rollback procedures are ready. Optional features may be missing. Critical foundations may not.

---

# Part II — Public MVP scope and feature inventory

Use the priorities below as scope guidance. **Must have** means necessary for the intended MVP to feel complete and operate safely. **Should have** means strongly recommended but eligible for simplification if time or quality requires it. **Post-MVP** means deliberately deferred. A priority label does not override a more specific locked design decision.

## A. Gameplay and progression

| Feature | MVP priority | Notes |
|---|---|---|
| Player movement and interaction | Must have | Responsive and reliable on supported devices. |
| Core combat | Must have | Server-authoritative critical outcomes. |
| Mining | Must have | Complete basic loop and progression. |
| Woodcutting | Must have | Complete basic loop and progression. |
| Fishing | Must have | Complete basic loop and progression. |
| Smithing | Must have | Refining/crafting progression. |
| Combat skill progression | Must have | Connected to enemy progression and rewards. |
| Player XP/level | Must have | Clear feedback and persistence. |
| Inventory and equipment | Must have | Centralized services and reliable persistence. |
| Crafting/refining | Must have | Core recipes and validation. |
| Item rarity and drops | Must have | Six standard rarity tiers. |
| Enemy progression | Must have | Suitable for first region and dungeon. |
| Equipment upgrades | Must have | Defined limits and no item destruction. |
| Main/side quests | Must have | A complete introduction and first-region story path. |
| Collections/discoveries | Should have | Strongly supports long-term goals. |
| Achievements/titles | Should have | A small initial selection is sufficient. |
| Multiple loadouts | Should have | Include if implementation is stable and useful. |
| Transmog unlocks | Should have | Cosmetic collection system; can be reduced. |
| Advanced mastery systems | Post-MVP | Do not delay core launch. |
| Additional skills | Post-MVP | Beyond the five core skills. |

## B. World and content

| Feature | MVP priority | Notes |
|---|---|---|
| Central magical hub | Must have | Finished and understandable. |
| One complete first region | Must have | Four recognizable subareas. |
| Gathering locations | Must have | Supports all core gathering skills. |
| Enemy camps/patrols | Must have | Supports combat progression. |
| NPC cast | Must have | Distinct useful roles and story context. |
| Main storyline | Must have | Complete first-region arc. |
| Side quests | Must have | Enough variety to support different activities. |
| One dungeon | Must have | Solo and group capable. |
| One dungeon boss | Must have | Complete encounter and rewards. |
| One regional event boss | Must have | Participation validated. |
| One or two regional events | Must have | Repeatable and stable. |
| Hidden discoveries | Should have | Small number of meaningful secrets. |
| Regional collectibles/journal | Should have | Supports exploration. |
| Additional regions | Post-MVP | Expand after first region performs well. |
| Additional dungeons | Post-MVP | Future content cadence. |
| Housing | Post-MVP | Not a launch requirement. |
| Guilds | Post-MVP | Not a launch requirement. |

## C. Economy, items and trading

| Feature | MVP priority | Notes |
|---|---|---|
| Primary currency | Must have | One principal currency; name to be approved. |
| NPC merchants | Must have | Regional stock/reference prices as designed. |
| Core recipes | Must have | Support essential gear progression. |
| Central item registry | Must have | Stable identifiers and definitions. |
| Six rarity tiers | Must have | Common through Mythic. |
| Equipment slot system | Must have | Follow approved slot layout. |
| Personal/hybrid loot rules | Must have | Participation validation for group rewards. |
| Global fixed-price marketplace | Must have | Secure listing and transaction flow. |
| Secure direct trading | Must have | Double confirmation and exploit safeguards. |
| Inventory filters/search | Should have | Improve usability as item count grows. |
| Bank/storage | Should have | Include a sensible baseline. |
| Marketplace price history | Should have | Helpful for transparent trading. |
| Advanced buy orders | Post-MVP | Explicitly deferred. |
| Crafting commissions | Post-MVP | Explicitly deferred. |
| Additional economic currencies/systems | Post-MVP | Only add with a demonstrated need. |

## D. Multiplayer and social

| Feature | MVP priority | Notes |
|---|---|---|
| Public hub servers | Must have | Stable capacity and spawn handling. |
| Public region servers | Must have | Region travel and player lifecycle. |
| Instanced dungeon servers | Must have | Cleanup and entry validation. |
| Solo dungeon support | Must have | Solo viability matters. |
| Party system | Must have | Basic invitations, membership and leader. |
| Shared objective validation | Must have | No passive reward exploitation. |
| Friends integration | Must have | Use Roblox-supported capabilities. |
| Basic player profiles | Must have | Avoid exposing private data. |
| Secure trading | Must have | Same transaction safeguards as economy. |
| Mute/block controls | Must have | Player safety. |
| Reporting/moderation pathway | Must have | Operationally supported. |
| Group finder | Should have | Can be omitted if party formation is manageable. |
| Leaderboards | Should have | Only if fair and abuse-resistant. |
| Guilds | Post-MVP | Defer. |
| Housing/social spaces | Post-MVP | Defer. |
| Private servers | Excluded from current scope | Reopen only by explicit decision. |

## E. UI and user experience

| Feature | MVP priority | Notes |
|---|---|---|
| Loading screen/states | Must have | Communicate loading and failures. |
| Main HUD | Must have | Clear, compact and responsive. |
| Inventory UI | Must have | Core item management. |
| Equipment UI | Must have | Equip, unequip and compare. |
| Skill UI | Must have | Levels and progression. |
| Quest journal/tracking | Must have | Clear objectives. |
| Crafting interface | Must have | Recipe costs and outputs. |
| Dialogue interface | Must have | Readable and reliable. |
| Interaction prompts | Must have | Contextual and accessible. |
| Settings | Must have | At minimum audio and basic preferences. |
| Item tooltips | Must have | Stats, rarity and description. |
| Notifications | Must have | Rewards, progression and errors. |
| Responsive mobile layout | Must have | Core play must work. |
| Controller usability | Must have | Core navigation and interactions. |
| Map/navigation UI | Should have | Could begin with clear region navigation. |
| Collection log UI | Should have | Supports collection goals. |
| Advanced UI customization | Post-MVP | Defer unless needed for usability. |

## F. Art, animation and audio

| Feature | MVP priority | Notes |
|---|---|---|
| Logo/identity | Must have | Public identity must be coherent. |
| Hub art pass | Must have | Presentable and readable. |
| First-region art pass | Must have | Distinct subareas. |
| Recognizable NPCs | Must have | Reusable foundations and distinct designs. |
| Distinct enemy visuals | Must have | Readable families and silhouettes. |
| Weapon/armour/tool visuals | Must have | Clear equipment identity. |
| Gathering animations | Must have | Core action feedback. |
| Combat animations | Must have | Readable attacks and reactions. |
| Core VFX | Must have | Combat, gathering, level-up and loot. |
| Core UI/audio feedback | Must have | Important actions need feedback. |
| Hub and region ambience | Should have | Strongly improves atmosphere. |
| Background music | Should have | Include if quality and licensing are resolved. |
| Cosmetic variety | Should have | Earnable and paid options. |
| Large alternate animation catalogue | Post-MVP | Expand over time. |

## G. Technical, safety and operations requirements

The following are release-critical rather than optional polish:

- [ ] Reliable profile loading and saving.
- [ ] Session locking and safe autosaving.
- [ ] Versioned schema and migration strategy.
- [ ] Safe handling of unavailable/failed data loads.
- [ ] Server-authoritative rewards and critical progression.
- [ ] Server-side currency, item and transaction validation.
- [ ] Secure trading and marketplace operations.
- [ ] Purchase receipt idempotency and recovery if purchases are enabled.
- [ ] Remote validation and sensible rate limits.
- [ ] Basic exploit resistance and abuse monitoring.
- [ ] Logging for important errors and transactions.
- [ ] Cleanup of temporary instances, effects and NPC resources.
- [ ] Disconnect and server-shutdown handling.
- [ ] Multi-client testing.
- [ ] Desktop, mobile and controller usability testing.
- [ ] Performance profiling in representative areas.
- [ ] Backup and rollback procedures.
- [ ] Reporting/moderation pathway and operational owner.
- [ ] Roblox platform, privacy and community-safety compliance.

## H. Launch and publicity requirements

- [ ] Final public-facing game name approved.
- [ ] Game icon.
- [ ] Several high-quality, accurate thumbnails/screenshots.
- [ ] Gameplay trailer made from real representative gameplay.
- [ ] Clear experience description and opening pitch.
- [ ] Public project/community presence with appropriate moderation.
- [ ] Community rules.
- [ ] Bug-report and feedback process.
- [ ] Closed-beta feedback reviewed and important blockers addressed.
- [ ] Release announcement.
- [ ] First post-launch update planned.
- [ ] Launch-day monitoring and response plan.
- [ ] No marketing claims about features that are not actually available.

---

# Part III — Publicity and audience-building plan

Publicity should start during development, not immediately before release. However, promotion must accurately represent what exists. Do not promise a release date or advertise unfinished features as if they are playable.

## Stage 1 — Early development visibility

Start once there is something visually or functionally interesting to show.

- Establish a project identity, using the final game name only once approved.
- Capture short clips as features become demonstrable.
- Share genuine progress such as the first working gathering loop, crafting, an upgrade, a new enemy or a world-area before/after.
- Aim for a sustainable initial cadence, such as one worthwhile update per week.
- Save high-quality screenshots and clips in an organized media folder.
- Do not expose personal contact information or private account details.

## Stage 2 — Build a small community

Once the game has a clear identity and regular progress to share:

- Establish an official project presence and an appropriately moderated community space.
- Publish development updates and clearly label experimental/unfinished content.
- Invite feedback on specific, answerable questions.
- Create basic community rules and a moderation process before inviting a large audience.
- Avoid private or unmoderated arrangements with strangers.
- Keep project communication separate from personal information.

## Stage 3 — Build anticipation through proof

As the MVP becomes playable, share evidence of its strongest features:

- Region reveals.
- Skill progression.
- Gathering and crafting loops.
- Rare loot and equipment.
- Combat and enemy previews.
- Dungeon and boss encounters.
- Cooperative events.
- Before/after improvements.

Every clip should show real or clearly labelled prototype gameplay. Prioritize an immediately understandable hook and strong visual feedback over vague promises.

## Stage 4 — Launch campaign

Prepare:

- Game icon and thumbnails that work at small sizes.
- A concise, accurate description.
- A short gameplay trailer.
- Screenshots that show the actual launch experience.
- Community announcement and launch messaging.
- A closed-beta tester group and resolved feedback.
- A launch-day monitoring plan.
- An initial post-launch update plan.

Do not spend on paid promotion until external playtests show that players enjoy the game and understand how to progress. Advertising can increase discovery; it cannot repair a weak first-session experience or poor retention.

## Ongoing publicity cadence

- Capture footage during development rather than trying to recreate it later.
- Share regular, sustainable progress updates.
- Show finished improvements and real gameplay, not only concepts.
- Respond constructively to feedback without promising every requested feature.
- Review which posts attract relevant interest and which gameplay moments communicate the game's appeal.
- Keep public expectations aligned with actual production capacity.

---

# Part IV — Cursor development workflow

## 1. Work hierarchy

Organize production work as:

**Phase → System → Feature → Task → Test**

Example:

- Phase: Core RPG systems.
- System: Combat.
- Feature: Basic weapon attacks.
- Tasks: define weapon config, validate attack on server, implement hit detection, calculate damage, connect animation/feedback.
- Tests: single-player, multiplayer, invalid range, cooldown, target state, disconnect and performance checks.

## 2. Required workflow for every substantial task

1. **Define:** State the intended player outcome and acceptance criteria.
2. **Inspect:** Ask Cursor to inspect existing files, services, dependencies and relevant documents.
3. **Plan:** Request a minimal implementation plan and list of files likely to change.
4. **Approve:** Review the plan before large or cross-system changes.
5. **Implement:** Make a small, coherent change using the established architecture.
6. **Test:** Run relevant tests and verify behavior in Studio, including multiple clients when needed.
7. **Review:** Inspect diffs, security implications, edge cases, performance and regressions.
8. **Document:** Update architecture, roadmap, decision register or known-issues log when the work changes them.
9. **Commit:** Save a known-working state in Git.
10. **Report:** Summarize changed files, test evidence, remaining issues and the next smallest useful task.

## 3. Cursor operating rules

- Read relevant project documents before planning a feature.
- Do not assume a system exists; inspect the current project.
- Do not duplicate an existing service or registry.
- Do not change shared interfaces without checking dependencies.
- Keep changes focused and reviewable.
- Use strict Luau typing for core systems where practical.
- Keep critical gameplay and transaction authority on the server.
- Treat every client request as untrusted.
- Never use live player data for tests.
- Never publish or modify production settings without explicit approval.
- Do not claim something was tested unless the test was actually run and the result observed.
- If Studio MCP or another tool is unavailable, state the limitation and provide a safe manual test procedure; do not pretend to have interacted with Studio.
- Ask before destructive changes, broad refactors, purchases, publishing or live data operations.

## 4. Suggested initial project-audit prompt

Use this only after Cursor is open in the project folder and the relevant documentation is present:

```text
You are the technical lead for Forgotten Frontier, a Roblox fantasy RPG.

Read the project documentation and applicable Cursor rules before taking action. At minimum inspect:
- Game Design Bible
- Decision Register
- Technical Architecture
- Development Roadmap and MVP Scope
- Player Data Schema
- QA and Release Checklist
- MVP Roadmap

Your first task is an AUDIT ONLY.
Do not modify files, create scripts, edit Studio, generate assets or publish anything.

Report:
1. Current file and folder structure.
2. Whether the Rojo project is correctly configured.
3. Whether the Studio MCP connection is available and what it can access.
4. Missing setup or configuration.
5. Contradictions or gaps between project documents.
6. Existing code/services and their current status.
7. The smallest recommended first implementation task.
8. Acceptance criteria and exact test procedure for that task.

Treat the Game Design Bible as the design authority, the Technical Architecture as the implementation authority, and the Development Roadmap and MVP Scope as the phase/scope authority.
Do not invent new game systems or silently alter locked decisions.
Ask before destructive changes or publishing.
```

## 5. Suggested feature implementation prompt

```text
Implement [FEATURE NAME] for Forgotten Frontier.

Before changing anything:
1. Read the relevant project documentation and Cursor rules.
2. Inspect existing code, services, types and dependencies.
3. Identify the smallest safe implementation scope.
4. List the files that need to change and explain why.
5. Define acceptance criteria and a test plan.
6. Report any conflict with a locked decision or architectural boundary.

Wait for approval before making changes.

After approval:
- Follow the established architecture and naming conventions.
- Reuse existing services and registries where appropriate.
- Keep critical gameplay, rewards, data and transactions server-authoritative.
- Validate all client-originated requests on the server.
- Use strict Luau typing for core logic where practical.
- Add suitable error handling and tests.
- Keep changes focused; do not refactor unrelated systems.
- Preserve existing behavior unless the approved task requires changing it.

After implementation:
1. Summarize what changed.
2. List changed files.
3. Explain how to test it in Studio.
4. Report tests actually run and their observed results.
5. Identify known limitations and unresolved issues.
6. Recommend the next smallest useful task.

Do not publish the experience or touch production data/settings.
```

## 6. Definition of done for an individual feature

A feature is not done merely because its code exists. It is done when:

- The intended player behavior works in Studio.
- The expected success and failure states are handled.
- Server-side validation exists for important outcomes.
- Data is saved/restored if the feature changes durable progress.
- Relevant edge cases have been tested.
- No known critical regression was introduced.
- UI/feedback is sufficient for a player to understand the result.
- Changed files and important decisions are documented.
- A Git commit preserves the working state.

---

# Part V — Release gates and post-launch strategy

## 1. Minimum public-release gates

The game may launch with some optional content deferred, but it should not launch with any of the following known blockers:

- Critical player-data loss or profile corruption.
- Critical currency/item duplication or transaction exploits.
- Critical server-authority/security failures affecting rewards or progression.
- Broken core skill loops.
- Unusable essential UI on supported devices.
- Unresolved serious player-safety or moderation failures.
- Dungeon/event systems that can corrupt rewards or strand players.
- Purchases that cannot be reliably granted/recovered, if purchases are enabled.
- Severe performance problems in normal play.
- A first-session flow that unfamiliar testers cannot understand.

A release decision should be based on documented test results and accepted risks, not simply on whether every roadmap checkbox is marked complete.

## 2. Post-launch operating rhythm

A sustainable cycle is:

1. Review errors, player feedback and analytics.
2. Identify the most important player pain point or opportunity.
3. Choose one major feature or improvement.
4. Break it into small Cursor tasks.
5. Implement, test and review.
6. Release when safe.
7. Capture and share the genuine improvement.
8. Review the effect and plan the next cycle.

For a solo developer, avoid promising fixed content cadence until production capacity is understood.

## 3. Candidate update sequence

These are illustrative possibilities, not promises or locked commitments:

- **Update 1:** Bug fixes, balance and quality-of-life improvements.
- **Update 2:** More quests, collectibles and regional activities.
- **Update 3:** Additional dungeon challenge or encounter variation.
- **Update 4:** More equipment, recipes and progression choices.
- **Update 5:** A second region.
- **Update 6:** Guilds or expanded social systems.
- **Update 7:** Larger seasonal content and world events.

Prioritize based on actual player feedback, observed friction, stability and the developer's capacity. Re-runs or returning seasonal content can help avoid making content permanently missable.

---

# Part VI — Recommended build order and immediate next steps

The recommended high-level implementation order is:

1. Development foundation and architecture.
2. Mining, inventory, XP and crafting vertical slice.
3. Persistence hardening and equipment.
4. Combat and enemies.
5. Complete the remaining core skill loops.
6. Hub and first region.
7. Main quests, NPCs and repeatable contracts.
8. Dungeon, bosses and regional events.
9. Marketplace, trading and multiplayer/social foundations.
10. UI, art, animation, audio and polish (with lightweight work beginning earlier where it does not distract from the core loop).
11. Analytics, monetization, moderation and live operations.
12. Closed beta, fixes, launch materials and public release.

### Immediate next actions

- [ ] Extract/open the project in a permanent local folder.
- [ ] Install/configure Cursor, Roblox Studio, Git, Rojo and the approved Studio MCP connection.
- [ ] Create a Git baseline commit and confirm Studio-place backup.
- [ ] Ask Cursor to perform the read-only project audit.
- [ ] Resolve missing setup and document conflicts before implementation.
- [ ] Approve the first small vertical-slice task.
- [ ] Build and test the mining-to-smithing loop end-to-end.
- [ ] Capture a genuine development clip once the first satisfying interaction works.

**The immediate target is not a huge world. It is one complete, satisfying, persistent gameplay loop.** Expand only after that loop has been tested and works reliably.
