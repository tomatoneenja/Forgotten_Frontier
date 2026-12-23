# FORGOTTEN FRONTIER — GAME DESIGN BIBLE

**Version:** 2.0 — reconstructed production baseline  
**Decision register:** 415 decisions  
**Project status:** Ready for development setup and first vertical-slice work  
**Working title:** Forgotten Frontier (provisional; not final branding)

> This document is the current product-behaviour source of truth. It defines the direction and boundaries of the game; it does not pretend that every quest, item, price, enemy, map coordinate or balance value has already been authored.
>
> **Current authored content guide:** `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`, produced through `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`. Locked decisions and this bible still outrank the Content Bible. Use the Content Bible for the specific MVP records to add.

## Document control and recovery note

The prior development pack and decision ledger were recovered from the project Library. The early record was incomplete: the surviving summary preserved the opening selections **B + D**, **combine all four**, **hybrid**, one choice deferred to the recommended option, and the desired player feeling, plus the recorded onboarding selections **3 = B, 4 = B, 5 = A**. The exact original prompts and option wording for decisions 1–31 are not available. This version therefore fills the missing rows with recommended operational choices based on the established game direction and labels them as reconstructed in `decision_register.csv`. They are now the working defaults because you asked for recommended choices to be selected automatically; they are not presented as verbatim historical selections.

Decision 35 also retains its recorded Option C but its original subject is not recoverable. Later explicit decisions supersede two earlier conflicts: Decision 257 means private servers are not in the current planned feature set, superseding 217; Decisions 272/274 mean paid gameplay boosts are not allowed, superseding conflicting wording in 266. The register preserves these historical conflicts and marks the authoritative choices.

## 1. Executive vision

Build a Roblox-first multiplayer fantasy adventure with the long-term progression, mastery and collection appeal of an MMORPG, combined with short, responsive activity loops that feel rewarding in a few minutes. The game should feel approachable rather than like a slow, intimidating traditional MMO. It must have its own world, characters, names, progression systems and visual identity.

The target reaction is that players quickly find something fun to do, understand why the next reward matters, and discover another optional goal. This should come from good pacing and meaningful content—not pressure, artificial scarcity or punitive attendance systems.

### 1.1 Product promise

- **First minutes:** the player gains control quickly, performs a real activity, sees clear reward feedback and understands the next objective.
- **First session:** the player completes a small quest/activity loop, learns the basic progression screens and sees more than one possible activity.
- **Return session:** the player has several optional goals across skills, equipment, quests, collections, crafting, exploration and social play.
- **Long term:** mastery, rare discoveries, builds, dungeons, events, market participation, collections and community recognition.
- **Healthy business:** paid products are optional cosmetics and noncompetitive customization only.

### 1.2 Design pillars

1. **Fast feedback, lasting depth:** frequent small rewards connect to durable progression and longer goals.
2. **Variety that reinforces itself:** combat, gathering, crafting, quests, exploration, collections and social play support one another.
3. **Solo-friendly, co-op-positive:** players can progress alone; group play creates meaningful but modest benefits.
4. **Readable and responsive:** clear objectives, fair encounters, understandable menus and cross-device usability.
5. **Fair systems:** server-authoritative rewards, safe transactions, transparent odds and ethical monetization.
6. **Solo-developer feasibility:** data-driven content, reusable frameworks, modular assets, AI-assisted production and staged scope.

## 2. Core gameplay loop and pacing

**Choose an activity → interact, fight or gather → receive immediate feedback → gain XP, resources or items → improve a skill or equipment → unlock another activity, area, recipe or quest → choose the next goal.**

Longer loops connect skills, region access, equipment tiers, crafting, reputation, collections, bosses, events and the player marketplace. A short session should still feel worthwhile. A long session should reveal deeper goals rather than simply repeat the same low-value action.

Do not make every activity require a long setup. Use concise objectives, clear reward feedback and fast transitions between activities. Avoid repetitive mandatory chores, excessive loading and systems that force players to switch to one optimal activity.

## 3. First-session experience and onboarding

The onboarding direction is a short guided introduction followed by player freedom. Teach movement, one interaction, one starter activity, reward feedback, progression visibility and how to choose the next objective. Do not front-load every skill, menu and social system.

The starter loadout should be sufficient to act immediately. The first activity should be hands-on, easy to understand and rewarding. The exact first enemy, resource node, NPC and starter item are content decisions—not locked names.

**First-session target:** spawn in the hub, meet one guide NPC, complete one brief objective, perform a simple encounter or gathering activity, receive XP/resources or an item, equip or use an upgrade, and discover at least two follow-up options. Saving and rejoining must preserve durable progress.

## 4. Character and skill progression

### 4.1 Five launch skills

- **Combat:** encounters, enemy knowledge, combat progression and weapon mastery.
- **Mining:** pickaxe-based resource nodes, ore tiers and discovery opportunities.
- **Woodcutting:** distinct tree/resource types and tool progression.
- **Fishing:** rod progression and a distinct, readable gathering interaction.
- **Smithing:** equipment and tool creation, refining and crafting progression.

Every skill must have a complete basic loop at MVP: activity, eligibility rules, feedback, XP, reward and saved progress. Build one reference gathering skill first, validate the framework, then adapt it to the other gathering skills. Smithing and Combat get their own loops using shared progression foundations.

### 4.2 Progression layers

- **Adventurer progression:** broad character growth and milestone access.
- **Skill progression:** individual XP, levels, unlocks and skill milestones.
- **Weapon mastery:** focused mastery growth associated with equipment categories.
- **Attributes and specializations:** optional build identity; keep the initial paths compact and understandable.
- **Collections and reputation:** account-level discovery and regional recognition.

Progression must be additive. Do not require every player to max every skill. Advanced gear and areas may use a combination of Adventurer level, relevant skill, tool and mastery requirements when that requirement makes sense.

### 4.3 Specialization and respec

Launch specialization choices should be compact and meaningful, with two approachable directions per skill where already specified by the design. A first switch can be forgiving; any later respec cost should use in-game currency and be communicated clearly. Exact numerical costs and paths remain open balance/content work.

## 5. Items, equipment and loot

### 5.1 Item families and slots

Item families: fantasy combat equipment, armour, gathering tools, accessories, consumables, materials/resources, collectibles and special items. The planned equipment layout is two active equipment slots for combat loadout, four armour slots (head, chest, legs, boots) and two accessories. Gathering tools are managed separately from combat equipment.

### 5.2 Rarity and identity

Six standard rarity tiers: **Common, Uncommon, Rare, Epic, Legendary and Mythic**. Named unique items sit outside the normal ladder. Rarity must use colour plus shape, symbol, border or other non-colour cues. Important drops receive readable presentation; routine items should not interrupt the activity loop.

### 5.3 Equipment progression

- No durability or repair chores.
- Enhancement caps are tier-based; enhancing must not destroy the item.
- Enchantments use limited category/tier-appropriate slots; incompatible combinations are blocked and replacements are understandable.
- Set bonuses and multiple loadouts support different builds and activities.
- Eligible acquired appearances permanently unlock for compatible items (transmog/appearance collection).
- Requirements combine Adventurer level, relevant skill and weapon mastery where appropriate.
- Item definitions and individual item instances are separate; each owned item has a stable instance ID.

### 5.4 Loot rules

Common loot auto-collects. Rare or special loot gets a clearer visual or interaction. Boss rewards require meaningful participation, with anti-AFK eligibility checks. Bosses provide a relevant guaranteed reward plus chances at rare or unique items. Important rare drop odds are disclosed, and selected items may use transparent bad-luck protection. Duplicate items can be kept, sold, dismantled or traded when their binding rules permit.

## 6. Economy and crafting

### 6.1 Currency

Use one custom-named primary currency plus a small number of specialized currencies for meaningful regional, boss or event purposes. Specialized currencies should be limited and clearly explained. Currency names remain a lore/content decision.

Currencies have multiple earn sources and sensible optional sinks. Never make mandatory upkeep the reason a player must log in. NPC merchants provide regional stock and reference prices.

### 6.2 Player marketplace and direct trade

Launch direction is a global fixed-price marketplace, subject to completing the core loop and transaction safeguards. Listings support partial stacks, configurable duration, transparent fees, price history/averages and anti-manipulation protections. Buy orders are post-launch. Auctions, if ever used, are reserved for selected special events rather than the default market.

Direct player trade uses a secure confirmation flow. Any offer change invalidates the other player's prior confirmation; both parties must confirm the final offer. Bound items and invalid quantities cannot be traded. Every transfer is server-authoritative and transactionally logged.

### 6.3 Crafting

Use a hybrid crafting model: simple recipes are quick and predictable; advanced refining may use an optional brief quality interaction. Batch crafting and quantity selection are required. Recipe scrolls may be tradeable and consumed to learn permanent recipes. Crafting from a bank is optional and requires clear material confirmation. Selected recipes may produce useful byproducts. Player crafting commissions and buy orders are post-MVP.

## 7. World and exploration

### 7.1 Hub and MVP region

The hub is a **Magical Frontier Town** built around a distinctive magical landmark, with main services, crafting areas, merchants, markets, portals and social space. The first adventure region is the **Forgotten Frontier**: medium-sized, dense and connected, with four subareas plus smaller hidden locations. The four subarea names, map dimensions and exact landmarks are not locked.

A small outpost provides limited services. The hub and outposts are safe spaces; the wilderness contains PvE encounters and gathering areas.

### 7.2 Exploration design

Use semi-open routes with loops, branches, shortcuts, moderate verticality, resource districts, enemy camps/patrols, roaming elites, landmarks, secrets, lore, collectibles and regional discoveries. A discovered world map, optional minimap, compass and objective tracking should help without turning exploration into a checklist simulator.

Day/night and weather may add atmosphere or selected event variations, but essential progression must not require waiting for a time-of-day or weather condition. Hazards in advanced areas should be signposted and fair.

### 7.3 MVP world boundary

Build one polished hub and one substantial region—not multiple empty continents. The region demonstrates all five skills, enemy families, resource routes, an outpost, a region journal, secrets, one or two repeatable regional events, one open-world event boss and one polished instanced dungeon with its own boss. The dungeon supports solo and flexible-party scaling. Older areas should remain relevant through resources, quests, collections, secrets or later progression hooks.

## 8. Quests, narrative and NPCs

Use a main storyline plus regional and side questlines. The first region resolves a local mystery while introducing a larger mystery. Dialogue is concise, with short scenes and environmental lore. Create a small recognizable cast with strong silhouettes, clear roles and memorable personalities; NPC names and dialogue remain content work.

Quest objectives can involve combat, gathering, crafting, delivery, exploration, investigation, bosses and cooperative tasks. Support unlimited quest acceptance with a manageable pinned list. Abandoned quests can generally be resumed. Bonus objectives are optional. Party progress is shared only for supported objectives and eligible participants; rewards remain individually validated. Keep consequences bounded so the narrative does not branch into many expensive world states.

Repeatable content can use handcrafted templates with controlled variations: contracts, regional commissions, skill assignments, rotating bounties and event tasks.

## 9. Multiplayer and social systems

Use public hub and region servers with reserved instances for dungeon runs. Flexible small parties support open, friends-only and invite-only settings, leader transfer, party-aware transitions, rejoin where the instance/activity supports it, optional group finding and optional ready checks. The party cap is set through playtesting, not guessed now.

Co-op bonuses should be modest and should not make solo play feel inefficient. Boss and shared quest rewards require participation validation. Player profiles can display curated progression, titles, achievements, collections and appearance, with privacy controls. Roblox friend integration, emotes, interaction signals and lightweight social activities are in scope.

Use Roblox-supported communication and safety systems. Provide in-game mute, block, report and privacy controls where supported. Guilds and housing are post-MVP. **Private servers are not in the current planned feature set** unless deliberately revisited later.

## 10. Retention and live operations

Use layered optional goals, optional daily welcome/activity rewards, varied weekly challenges, rotating bonus activities, predictable event windows, drop-in participation rewards, reasonable seasonal returns and progress recaps for returning players. Permanent character progression remains independent from seasonal participation.

Do not punish missed days, create mandatory streaks, or use excessive FOMO. Content cadence should be sustainable for a solo developer: small regular improvements and larger updates only when they are ready. Track onboarding completion, return rates, satisfaction signals, progression bottlenecks, event participation, economy health and performance. Use player feedback to prioritize improvements.

## 11. Monetization and fairness

Cosmetic-first and noncompetitive customization only. **No paid XP, damage, drop-rate, progression or power boosts. No paid randomized reward systems. No additional premium currency. No MVP subscription. No private-server product in the current plan.** Earnable cosmetics remain desirable and visible.

Open a small curated shop at public MVP launch only after the core game has passed testing. Start with a small set of cohesive permanent cosmetic passes and optional cosmetics: outfits, appearance variations, emotes, titles, cosmetic pet appearances, weapon/equipment appearances, cosmetic presets and temporary visual effects or transformations. Paid and earnable cosmetic pets can coexist, but pets provide no gameplay bonuses.

Use Roblox-supported purchase flows and current user-specific pricing where applicable. Never hardcode regional price assumptions. Sales and bundles must be genuine and transparent. Gifting is controlled and recipient-bound; gifted items cannot be resold. Receipt processing and ownership grants are server-side, idempotent and recoverable. Product IDs and Robux prices are intentionally not fixed in this bible.

## 12. UI, UX and visual identity

Use a stylized, polished fantasy look with Roblox-compatible proportions and readable silhouettes. The current UI direction uses dark slate, gold, teal and warm ivory. Pair readable modern body type with restrained fantasy display headings. Rarity uses symbols and borders as well as colour. The logo direction is a unique world-specific emblem plus wordmark; final design follows lore development.

Keep the HUD compact. Menus use consistent modular navigation and quick shortcuts. Inventory uses a responsive categorized grid with sorting, filters, search, favourites/locks and smart comparisons. The map combines a discovered world map with optional minimap/compass. Context prompts adapt to touch, keyboard/mouse and controller inputs.

Accessibility includes UI scaling, readable text, reduced motion, adjustable screen shake, audio settings and colour-independent information. Launch in English but keep text/content localization-ready. All UI must be validated on actual mobile devices, not only Studio emulation.

## 13. Technical architecture and AI production rules

- Modular **server / client / shared** architecture.
- Server-authoritative combat outcomes, XP, item ownership, inventory, currency, loot, crafting, trading, marketplace settlement, quests and purchase grants.
- Central profile service owns durable player data, schema versioning, migrations, session locks, controlled reads/writes, autosaves and recovery.
- Central transaction service validates and applies important economic changes with idempotency and reconciliation.
- Data-driven registries for items, enemies, skills, tools, recipes, quests, rewards, assets and interactables.
- Partially managed Rojo + Git: filesystem is source of truth for managed code/config; Roblox Studio remains the source of truth for authored environment, Terrain and placements.
- One main Place plus reserved dungeon instances initially. Split Places only when testing or technical constraints justify it.
- Cursor is the primary AI production operator through local project access and Roblox Studio MCP, but its access is bounded by approvals and current tool support.
- Generated models, animations, audio, UI and other assets are drafts until inspected, tested, optimized, approved and registered.
- Sensitive actions—publishing, deleting major content, modifying live data, changing permissions or monetization—require explicit creator approval.

## 14. MVP definition

The MVP is a complete and polished introduction, not the entire long-term MMO roadmap.

**Required for MVP:**
- One central Magical Frontier Town hub.
- One dense Forgotten Frontier region with four provisional subareas and a small outpost.
- Short first-session intro quest and readable quest flow.
- Combat loop and all five basic skills: Combat, Mining, Woodcutting, Fishing and Smithing.
- Adventurer progression, skill progression and a compact equipment upgrade loop.
- Inventory, bank, equipment, loot feedback, basic crafting and currency.
- Data persistence, safe save/load, session ownership and rejoin recovery.
- One instanced dungeon with its own boss and solo/flexible-party scaling.
- One regional event boss and one or two repeatable events.
- Basic party/friend/social essentials and player safety controls.
- Responsive UI, accessibility basics and measured mobile performance.
- Small cosmetic shop only after core testing and explicit approval.

**Post-MVP:** additional regions, many more dungeons, advanced specialization depth, guilds, housing, crafting commissions, buy orders, expanded seasonal tracks, larger cosmetic catalogue and other large live-ops systems.

## 15. Vertical-slice acceptance criteria

1. Player joins a separate development experience and spawns correctly.
2. Player understands the first objective without developer explanation.
3. Player performs one simple encounter or gathering action using validated server logic.
4. Player receives correct XP, resources, currency or an item and understands the result.
5. Player can equip or use a meaningful upgrade.
6. Player data saves, leaves and rejoins without losing durable progress.
7. Replayed or duplicated requests do not duplicate rewards or transactions.
8. A basic multiplayer test confirms client/server authority and valid party behavior.
9. UI works on a representative lower-end mobile device.
10. No unresolved critical data-loss, security or progression-blocking issue remains.

## 16. Open items—not silently finalized

- Final title, lore, currency names, logo and exact subarea identities.
- Exact map dimensions, route layout, NPC roster, enemy roster, boss patterns, quest text and resource distribution.
- Item names, stats, ability values, XP curves, level thresholds, drop rates, pity thresholds, crafting recipes, fees and prices.
- Party cap, server population, mobile baseline device and concrete performance budgets.
- Final asset catalogue, product catalogue, product IDs and dynamic price presentation.
- Detailed specializations, balance and content after basic skill loops are playtested.

These are intentional production tasks. Cursor should not invent high-impact game balance or lore decisions without presenting a proposal and recording the accepted choice.

## Appendix — current technical references

- Roblox Studio MCP: https://create.roblox.com/docs/studio/mcp
- Roblox Rojo overview: https://create.roblox.com/docs/projects/rojo
- Roblox file-based workflow comparison: https://create.roblox.com/docs/projects/file-based-workflows
- Roblox security tactics: https://create.roblox.com/docs/scripting/security/security-tactics
- Roblox data stores: https://create.roblox.com/docs/cloud-services/data-stores
- Roblox testing modes: https://create.roblox.com/docs/studio/testing-modes
- Roblox MicroProfiler: https://create.roblox.com/docs/performance-optimization/microprofiler
- Cursor MCP guide: https://cursor.com/guides/coding-agent-mcp

