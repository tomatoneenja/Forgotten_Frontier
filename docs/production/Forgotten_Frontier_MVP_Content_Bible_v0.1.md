# FORGOTTEN FRONTIER — MVP CONTENT BIBLE

**Version:** 0.1 — proposed, not locked  
**Scope:** One hub, four major subareas, one outpost, five skills with four tiers each, four equipment brackets, one regional event boss, one instanced dungeon, and the launch social/economy systems.  
**Playtime target:** 2–4 hours for a first-time player following the main path, with optional exploration and replayable activities beyond that.

> This document is the proposed source of truth for MVP content. Existing locked decisions still take precedence. Where this document introduces a new specific name, quantity, recipe, or reward, treat it as a proposal until approved. Agents must not silently expand scope or invent conflicting content.

## How agents must use this bible

1. Inspect the repository, Studio place, current registries, and existing design documents before implementation. Never assume a listed feature is absent or present without checking.
2. Implement content through data-driven definitions wherever possible. Use stable IDs; display names may change without changing IDs.
3. Every item must define category, stack behavior, source, use, sell/trade rules, and UI icon status.
4. Every node must define location, skill tier, tool requirement, interaction, yield, respawn, and visual asset status.
5. Every enemy must define region, behavior profile, level band, reward table, and encounter purpose.
6. Every quest must define prerequisites, objectives, dialogue, rewards, and journal state.
7. Every recipe must define station, unlock, ingredients, output, and transaction behavior.
8. Never make essential progression depend on an extremely rare random drop. First clears and main-story rewards should be reliable.
9. Tier IV regional materials must be obtainable through regional skill activities; dungeon rewards add special crafting and upgrade options.
10. Do not make maxing all five skills a requirement for completing the main story.
11. Keep the six already-approved item rarity levels separate from the four equipment tiers.
12. Do not publish, monetize, spend Robux, alter production permissions, or make irreversible production changes without explicit owner approval.
13. Use placeholders when appropriate, but record every placeholder and deferred refinement in `POLISH_BACKLOG.md`.

### ID conventions

`mat_` material; `tool_` gathering tool; `gear_` equipment; `fish_` fish; `mob_` enemy; `npc_` NPC; `loc_` location; `quest_` quest; `recipe_` recipe; `collect_` collectible; `ach_` achievement; `event_` event; `dungeon_` dungeon.

---

# 1. MVP inventory and experience target

| Content | Target |
|---|---:|
| Main hub | 1 |
| Major subareas | 4 |
| Functional outpost | 1 |
| Named micro-locations/secrets | 8–12 |
| Skills | 5, four tiers each |
| Fish species | 12 |
| Gathering resource families | 20+ |
| Ordinary enemy types | 14 |
| Regional elite encounters | 4 |
| Regional event bosses | 1 |
| Instanced dungeons | 1 |
| Dungeon minibosses | 1 |
| Dungeon final bosses | 1 |
| Named NPCs | 12 |
| Main story quests | 10 |
| Skill quests | 20 (four per skill) |
| Side quests | 8 |
| Dungeon quests | 3 |
| Commission templates | 10 |
| Landmark discoveries | 12 |
| Achievements | 25–35 |

**First-playthrough pacing target:** hub/tutorial 10–15 min; Greenveil 20–30; Ironridge 25–35; Ruins 25–35; Ashenwilds 25–35; dungeon preparation 10–20; dungeon 25–40; optional discoveries 20–40. This should land around 2h40–3h40 for many engaged players, but actual completion time will vary.

---

# 2. World geography

## 2.1 Layout

- **South/central:** Frontier Haven, the starting settlement and service hub.
- **West/northwest:** Greenveil Woods, the woodland and fishing destination.
- **East:** Ironridge Pass, the mountain and mining destination.
- **Central north:** The Forgotten Ruins, the ancient exploration and combat district.
- **Far north:** Ashenwilds, the dangerous endgame region and dungeon approach.
- **Crossroads:** Wayfarer's Rest, the single functional wilderness outpost.

The wilderness routes should form a loop where possible. Do not make the entire world a straight corridor. Include main roads, readable signposts, optional branches, unlockable shortcuts, and safe return paths.

## 2.2 Route catalogue

| Route | Connects | Unlock |
|---|---|---|
| `route_haven_greenveil` | Haven–Greenveil | Open |
| `route_haven_ironridge` | Haven–Ironridge | Open |
| `route_greenveil_wayfarer` | Greenveil–outpost | Early regional milestone |
| `route_ironridge_wayfarer` | Ironridge–outpost | Open |
| `route_wayfarer_ruins` | Outpost–Ruins | Main story milestone |
| `route_greenveil_ruins` | Hidden woodland passage | Discover and open from Ruins side |
| `route_ironridge_ruins` | Mountain bridge/mine exit | Repair bridge during side quest |
| `route_ruins_ashenwilds` | Ancient northern passage | Main story seal quest |
| `route_ashenwilds_dungeon` | Dungeon entrance | Dungeon introduction quest |

**Shortcuts:** Rootbound Passage (Greenveil–Ruins); Old Mine Lift (upper/lower Ironridge); Repaired Bridge (Ironridge–Ruins); Ancient Seal Gate (Ruins–Ashenwilds); Ashenwilds Checkpoint. Checkpoints improve return trips but should not erase the feeling of travelling through a world.

## 2.3 Navigation features

Required: discovered-region world map, player marker, major named locations, quest markers, optional compass, locked-route explanations, checkpoint markers, map legend, journal, signposts at major forks. Optional: custom player pins and resource filters. Do not show undiscovered resource locations by default.

---

# 3. Frontier Haven — central hub

## Identity

Warm timber, pale stone, slate roofs, lanterns, banners, practical frontier buildings, a central landmark, visible shopfronts, and clear exits to the wilderness. Safe zone; no hostile enemy spawns.

## Districts and exact contents

1. **South Gate / Arrival Green:** spawn, welcome sign, tutorial guide, road sign, first notice board, two guards, carts, crates, lanterns.
2. **Town Square:** central old tree or carved monument, well/fountain, benches, flags, public gathering area, announcement board.
3. **Blacksmith Row:** forge building, furnace, anvil, cooling trough, ingot racks, tool displays, crafting station.
4. **Market Lane:** general merchant stall, marketplace access terminal, awnings, crates, barrels, signs.
5. **Adventurer's Hall:** steward desk, map wall, quest board, seating, trophy display.
6. **Storage House:** bank/storage interaction, shelves, labeled crates, quartermaster.
7. **Training Yard:** practice targets, tutorial dummies, combat instructor; no PvP.
8. **Fishing Dock:** beginner fishing spots, fish display, Angler NPC, boats and dock props.
9. **Residential Edge:** 3–5 small homes, gardens, firewood, ambient NPCs.
10. **Town Exit:** gatehouse and signposts to Greenveil and Ironridge.

## Hub services

Smithing/refining; merchant buy/sell; personal storage; quest board; main story; combat tutorial; fishing journal; global fixed-price marketplace; secure direct trade; party management; group finder; public player profile; settings and safety controls.

## Named NPCs

| ID / Name | Location | Role, personality, content |
|---|---|---|
| `npc_elara_steward` — Elara Venn | Adventurer's Hall | Frontier Steward; main story, regional unlocks, reputation. Calm, practical, protective. |
| `npc_bram_blacksmith` — Bram Ironhand | Blacksmith Row | Smithing, refining, recipes, equipment. Direct, proud of useful craft. |
| `npc_nessa_miner` — Nessa Flint | Supply shed; later Ironridge | Mining progression, ore commissions. Curious, competitive explorer. |
| `npc_tovin_forester` — Tovin Reed | Greenveil trailhead | Woodcutting quests, woodland lore. Patient, dry humour. |
| `npc_mira_angler` — Mira Tide | Fishing Dock; later Silvermere | Fishing tutorial, fish journal, deliveries. Calm and curious. |
| `npc_rowan_instructor` — Rowan Hale | Training Yard | Combat tutorial, enemy contracts. Encouraging and disciplined. |
| `npc_lyra_archivist` — Lyra Quill | Hall; later Library | Lore, inscriptions, collectibles, schematics. Curious scholar. |
| `npc_captain_orrin` — Captain Orrin Vale | Wayfarer's Rest; Ashenwilds | Dungeon introduction, expedition contracts. Experienced and cautious. |
| `npc_pella_merchant` — Pella Moss | Market Lane | General supplies, eligible sales. Friendly and quick-witted. |
| `npc_hobb_quartermaster` — Hobb Wren | Storage House | Bank/storage tutorial. Methodical and reassuring. |
| `npc_sella_outpost` — Sella Thorn | Wayfarer's Rest | Outpost restoration, supplies, regional board. Resourceful. |
| `npc_kael_scout` — Kael Ashford | Missing initially; found in Ruins | Lost expedition scout, story witness, northern route clue. Alert and determined. |

Ambient NPC target: 8–12 reusable town residents, guards, apprentice smith, porter, dock worker, townsfolk, traveller and courier. Simple idle, walk, turn and short dialogue; no complex schedules.

---

# 4. Greenveil Woods — woodcutting and fishing

## Visual and audio identity

Lush broadleaf trees, mossy rocks, ferns, winding streams, wooden bridges, filtered sunlight and light mist. Palette: deep green, warm brown, soft gold, river blue. Ambient birds, leaves, stream, distant wildlife. Keep effects restrained.

## Districts

### `loc_greenveil_outerwood` — The Outerwood

- **Purpose:** first wilderness and Tier I gathering.
- **Landmarks:** trailhead sign, split-log bridge, abandoned supply cart, first resource clearing.
- **Terrain:** broad readable path, shallow slopes, small side clearings.
- **Resources:** Oak Tree, Softwood Sapling, Stone Deposit, Copper Vein, Coal Seam.
- **Enemies:** Forest Slime, Wild Boar; occasional Thornling off the path.
- **Quests:** first woodcutting, first gathering, first combat task.
- **Secrets:** torn field note, old campfire, small cache.
- **Teaching goal:** gathering, inventory, XP, safe combat feedback.

### `loc_greenveil_deepwood` — The Deepwood

- **Purpose:** Tier II woodcutting and early danger.
- **Landmarks:** fallen giant tree, forester shelter, wolf den, lookout.
- **Terrain:** winding narrow trails, roots, logs, small ravines.
- **Resources:** Birch Tree, Hardened Bark Tree; limited Copper/Coal.
- **Enemies:** Thornling, Forest Wolf, Wild Boar.
- **Quests:** recover forester tools; clear trail; gather bark.
- **Secrets:** hollow tree, woodland shrine, hidden cache.

### `loc_silvermere_lake` — Silvermere Lake

- **Purpose:** primary fishing destination, within Greenveil rather than a fifth region.
- **Landmarks:** main dock, reed bank, small island, fishing hut, waterfall inlet.
- **Fishing spots:** Dock Pool, Reed Bank, Waterfall Inlet, Island Pool.
- **Fish:** Minnow, River Trout, Common Carp, Silverfin, Golden Perch, Bluegill.
- **Other resources:** small Oak/Birch clusters and limited Stone.
- **Enemies:** none at safe dock; occasional low-threat wildlife away from dock.
- **Quests:** first catch; requested fish delivery; discover local spots.
- **Secrets:** fisher's journal page, island cache, old boat marker.

### `loc_ancient_grove` — The Ancient Grove

- **Purpose:** optional discovery and Tier III woodcutting.
- **Landmarks:** giant ancient tree, stone ring, overgrown shrine, root tunnel.
- **Resources:** Elderwood; rare Silverwood if progression permits.
- **Enemies:** Thornling group and optional Grove Guardian elite.
- **Quests:** investigate ancient tree; optional shrine restoration.
- **Secrets:** inscription, recipe note, collectible seed.

## Greenveil enemies

| ID / Name | Behavior identity | Location | Drops |
|---|---|---|---|
| `mob_forest_slime` Forest Slime | Slow approach, simple close attack, recovery pause | Outerwood | Slime Gel; small coin reward |
| `mob_wild_boar` Wild Boar | Wanders, notices player, readable charge, recovery | Outerwood/Deepwood | Boar Tusk, Tough Hide |
| `mob_thornling` Thornling | Short swipe, retreat, visible special cue | Deepwood/Grove | Thorn Fiber, Verdant Essence |
| `mob_forest_wolf` Forest Wolf | Circles briefly, lunges, repositions; small packs | Deepwood | Wolf Pelt, Wolf Fang |
| `mob_grove_guardian` Grove Guardian (elite) | Slow readable attacks, area pulse, recovery windows | Ancient Grove | Guaranteed first-clear Guardian Bark; chance Grove Sigil |

---

# 5. Ironridge Pass — mining and mountain exploration

## Visual identity

Rugged mountain corridor, grey stone, exposed mineral veins, timber mine structures, rope bridges, rail tracks, mine carts and mountain streams. Palette: slate, steel grey, muted pine, mineral blue and lantern orange.

## Districts

### `loc_ironridge_lower_pass` — Lower Pass
- **Purpose:** Mining introduction.
- **Landmarks:** mountain gate, ore cart, switchback trail, miner camp.
- **Resources:** Copper, Stone, Coal, limited Iron.
- **Enemies:** Mountain Wolf; Cave Crawler near mine entrance.
- **Quests:** Nessa's ore sample; clear trail; inspect blocked mine.
- **Secrets:** field note, abandoned pack, overlook.

### `loc_old_mines` — The Old Mines
- **Purpose:** Tier II mining hub.
- **Landmarks:** main shaft, sorting room, collapsed tunnel, lift, tool store.
- **Terrain:** short connected tunnels, one loop, clear return route.
- **Resources:** Iron, Tin, Lumen Shard, Coal, Stone.
- **Enemies:** Cave Crawler, Rock Golem, occasional Bandit Scout.
- **Quests:** restore lift; collect Iron; investigate missing supplies.
- **Secrets:** side chamber, mining ledger, rich vein.

### `loc_upper_ridge` — Upper Ridge
- **Purpose:** Tier III mining and danger.
- **Landmarks:** broken bridge, overlook, crystal seam, ruined watch post.
- **Resources:** Silver, Gold, Azure Crystal, Iron.
- **Enemies:** Mountain Wolf, Bandit Scout, Rock Golem, Mine Warden elite.
- **Quests:** recover survey marker; reach upper vein; defeat or bypass Warden.
- **Secrets:** surveyor cache, rare mineral pocket, view of Ruins.

### `loc_deep_veins` — The Deep Veins
- **Purpose:** optional underground resource pocket.
- **Landmarks:** crystal chamber, old lift station, water seep, collapsed rail.
- **Resources:** Silver, Gold, Azure Crystal; no Tier IV materials.
- **Enemies:** Cave Crawler, Rock Golem.
- **Quests:** Nessa follow-up; sample for Lyra.
- **Secrets:** mineral catalogue page, rare deposit, cache.

## Ironridge enemies

| ID / Name | Behavior identity | Location | Drops |
|---|---|---|---|
| `mob_cave_crawler` Cave Crawler | Slow movement, short approach, simple attack | Old Mines/Deep Veins | Crawler Chitin, Cave Dust |
| `mob_mountain_wolf` Mountain Wolf | Forest Wolf variant with more durability | Lower Pass/Upper Ridge | Mountain Pelt, Wolf Fang |
| `mob_bandit_scout` Bandit Scout | Stylized ranged game attack with visible wind-up | Old Mines/Upper Ridge | Scout Token, Worn Supply Pouch |
| `mob_rock_golem` Rock Golem | Slow, durable, large telegraph, recovery | Mines/Deep Veins/Ridge | Golem Fragment, Stone Core |
| `mob_mine_warden` Mine Warden (elite) | 2–3 readable patterns, vulnerability windows | Upper Ridge | Guaranteed first-clear Warden Core; chance Ironridge Sigil |

---

# 6. The Forgotten Ruins — exploration, lore and combat

## Visual identity

Pale ancient stone overtaken by roots and moss, cracked statues, carved reliefs, collapsed bridges, blue-green runic light and quiet interior chambers. Palette: aged ivory, moss, muted teal, weathered gold and deep shadow. Mysterious, not graphic or horror-focused.

## Districts

### `loc_broken_causeway` — Broken Causeway
- Broken stone road, toppled statue, expedition camp, damaged bridge.
- Limited Silver Ore and Elderwood pockets; not a major gathering loop.
- Enemies: Ruin Stalker, Hollow Wraith.
- Quest: find Kael's trail, recover field journal, inspect sealed gate.
- Discoveries: Expedition Marker 1, damaged inscription, supply cache.

### `loc_sunken_temple` — Sunken Temple
- Entry hall, flooded side chamber, symbol floor, sealed treasury.
- Azure Crystal pocket; optional safe fishing spot if implemented.
- Enemies: Ancient Sentinel, Ruin Stalker, Corrupted Guardian.
- Quest: restore temple mechanism and recover first seal fragment.
- Puzzle: activate three visible markers in an order revealed by nearby clues. No pixel hunting.
- Reward: access to Forgotten Library route.

### `loc_forgotten_library` — Forgotten Library
- Central archive, broken shelves, map room, sealed reading chamber.
- No main gathering loop; one optional Azure Crystal deposit.
- Enemies: Hollow Wraith, Ancient Sentinel.
- Quest: translate archive, find three pages, reveal old frontier map.
- Discoveries: three lore pages, schematic fragment, hidden chamber.
- Reward: special Smithing schematic and route clue.

### `loc_hollow_depths` — Hollow Depths
- Ancient lift, crystal cavern, underground pool, sealed northern gate.
- Resources: Silver, Gold, Azure Crystal; Tier III pocket.
- Enemies: Corrupted Guardian, Hollow Wraith, Ruin Keeper elite.
- Quest: recover second seal fragment, activate lift, open northern passage.
- Discoveries: machinery note, cache, underground fishing journal entry.

## Ruins enemies

| ID / Name | Behavior identity | Location | Drops |
|---|---|---|---|
| `mob_ruin_stalker` Ruin Stalker | Patrol, quick readable attack, recovery | Causeway/Temple | Ruin Fragment, Tarnished Token |
| `mob_ancient_sentinel` Ancient Sentinel | Slow guardian, obvious heavy attack wind-up | Temple/Library | Sentinel Plate, Ancient Dust |
| `mob_corrupted_guardian` Corrupted Guardian | Close pattern and visible area pulse | Temple/Depths | Corrupted Essence, Guardian Fragment |
| `mob_hollow_wraith` Hollow Wraith | Visible magical attack cue, cooldown | Causeway/Library/Depths | Wraith Essence, Faded Memory |
| `mob_ruin_keeper` Ruin Keeper (elite) | Three readable patterns, recovery windows | Hollow Depths | Guaranteed first-clear Keeper Sigil; chance Ancient Core |

---

# 7. Ashenwilds — Tier IV gathering and regional endgame

## Visual identity

Ash-covered woodland, rust-red earth, ember-lit roots, dark trees, orange mineral glow, abandoned expedition structures and distant ancient architecture. Palette: charcoal, rust red, ember orange, muted violet and pale ash. Avoid constant particles and overbright lava-like surfaces.

## Districts

### `loc_ashen_trail` — Ashen Trail
- Expedition gate, abandoned camp, scorched tree line, broken wagon.
- Resources: Emberwood, Heartwood pockets, limited Emberstone.
- Enemies: Ashen Brute, Corrupted Beast.
- Quest: find expedition camp, establish checkpoint, report corruption.
- Discoveries: expedition journal, cache, distant boss silhouette.

### `loc_ember_caves` — Ember Caves
- Emberstone chamber, Starsteel seam, Ancient Crystal pocket, collapsed tunnel.
- Resources: Starsteel Ore, Emberstone, Ancient Crystal.
- Enemies: Ember Wraith, Ancient Champion, Ashen Brute.
- Quest: collect Starsteel sample, investigate crystal, recover mining instrument.
- Discoveries: mineral record, hidden cache, cave inscription.

### `loc_cindered_grove` — Cindered Grove
- Burnt ancient tree, ember-root grove, stone ring, hidden seed chamber.
- Resources: Heartwood, Emberwood.
- Enemies: Corrupted Beast, Ember Wraith.
- Quest: investigate corruption and gather Heartwood sample.
- Discoveries: inscription, rare seed collectible, cache.

### `loc_shattered_basin` — Shattered Basin
- Ashen lake, broken causeway, boss approach, dungeon gate.
- Fish: Emberfin, Ancient Sturgeon, Starwater Fish.
- Enemies: Ashen Brute, Ember Wraith, Ancient Champion.
- Quest: investigate basin, find dungeon, prepare regional event.
- Discoveries: Basin Lore, island cache, boss arena inscription.

## Ashenwilds enemies

| ID / Name | Behavior identity | Location | Drops |
|---|---|---|---|
| `mob_ashen_brute` Ashen Brute | Slow approach, large readable attack, recovery | Trail/Caves/Basin | Brute Hide, Ember Fragment |
| `mob_ember_wraith` Ember Wraith | Visible charge, short magical attack, cooldown | Caves/Basin | Ember Essence, Wraith Memory |
| `mob_corrupted_beast` Corrupted Beast | Short pursuit, readable lunge, recovery | Trail/Grove | Corrupted Hide, Beast Claw |
| `mob_ancient_champion` Ancient Champion | Deliberate pattern, clear telegraphs | Caves/Basin | Champion Mark, Ancient Alloy Fragment |

## Regional event boss: `mob_blightwood_colossus` — Blightwood Colossus

- **Arena:** Shattered Basin event clearing.
- **Event warning:** announce the event and allow time for players to arrive.
- **Phase 1 — Awakening:** arrival animation and first readable attack.
- **Phase 2 — Root Sweep:** marked ground zone, attack resolves, recovery window.
- **Phase 3 — Corruption Pulse:** visible marked zones and safe areas.
- **Phase 4 — Guardian Call:** small add group; players can handle adds or continue objectives.
- **Phase 5 — Final Stand:** faster pattern variation but no unavoidable attack chain.
- **Eligibility:** meaningful participation; supported damage, support, and objective actions count.
- **Rewards:** guaranteed Regional Cache for eligible players; chance Colossus Bark, Colossus Core, cosmetic, or title progress.
- **Repeatability:** predictable schedule or activity trigger; no mandatory daily login.

---

# 8. Five skills — four-tier content and unlocks

## Shared tier rules

Proposed skill level bands: Tier I 1–9; Tier II 10–19; Tier III 20–29; Tier IV 30–39. These are tuning proposals, not locked values. Each tier may require level, short quest/certification, region access, and appropriate tool. Never require every skill to be maxed for main-story completion.

## 8.1 Mining

| Tier | Nodes/materials | Region | Tool | Unlocks |
|---|---|---|---|---|
| I Novice | Copper Vein → Copper Ore; Stone Deposit → Stone; Coal Seam → Coal | Outerwood, Lower Pass | Basic Pickaxe | Copper Bar, basic components |
| II Apprentice | Iron Vein → Iron Ore; Tin Vein → Tin Ore; Lumen Cluster → Lumen Shard | Old Mines | Reinforced Pickaxe | Iron Bar, Tin Component, Tier II gear |
| III Adept | Silver Vein → Silver Ore; Gold Vein → Gold Ore; Azure Cluster → Azure Crystal | Upper Ridge, Deep Veins, Ruins pockets | Steel Pickaxe | Silver/Gold components, Azure Inlay, Tier III gear |
| IV Master | Starsteel Vein → Starsteel Ore; Emberstone Deposit → Emberstone; Ancient Crystal → Ancient Crystal | Ember Caves, Basin edge | Masterwork Pickaxe | Starsteel Bar, Emberstone Component, Ancient Inlay, Tier IV gear |

- `quest_mining_001`: 5 Copper Ore + 3 Stone; reward Mining XP, coins, starter supplies.
- `quest_mining_002`: 8 Iron Ore + 4 Tin Ore and inspect restored lift; reward Reinforced Pickaxe schematic.
- `quest_mining_003`: 5 Silver Ore + 3 Gold Ore + 2 Azure Crystal; reward Azure Inlay recipe.
- `quest_mining_004`: discover each Tier IV deposit and return samples; reward Master Miner title progress and Tier IV recipe access.

Node behavior: visible resource model, clear interaction prompt, tool animation, progress feedback, guaranteed base yield on success, cooldown/respawn, optional small bonus yield challenge. Do not make bonus timing essential.

## 8.2 Woodcutting

| Tier | Nodes/materials | Region | Tool | Unlocks |
|---|---|---|---|---|
| I Novice | Oak Tree → Oak Logs; Softwood Sapling → Softwood | Outerwood | Basic Axe | Basic handles and rod components |
| II Apprentice | Birch Tree → Birch Logs; Bark Tree → Hardened Bark | Deepwood, limited Ironridge | Reinforced Axe | Reinforced components |
| III Adept | Elderwood Tree → Elderwood; Silverwood Tree → Silverwood | Ancient Grove, Ruins edge | Steel Axe | Advanced handles and Tier III components |
| IV Master | Heartwood Tree → Heartwood; Emberwood Tree → Emberwood | Cindered Grove, Ashen Trail | Masterwork Axe | Tier IV regional components |

- `quest_wood_001`: 6 Oak Logs + 4 Softwood; reward Woodcutting XP and coins.
- `quest_wood_002`: 6 Birch Logs + 3 Hardened Bark; reward Reinforced Axe schematic.
- `quest_wood_003`: find Ancient Grove, gather 3 Elderwood + 2 Silverwood; reward Grove Keeper title progress.
- `quest_wood_004`: gather Heartwood and Emberwood samples; reward Master Forester title progress.

Special tree discoveries: Ancient Tree (rare material); Hollow Tree (cache/collectible); Corrupted Tree (guarded node); Blessed Tree (optional gathering event). These are variants of existing node systems, not four new systems.

## 8.3 Fishing

Fishing loop: equip rod → choose valid spot → cast → wait for readable bite cue → complete forgiving timing/reaction interaction → receive fish → register journal → earn XP. Rod tier gates selected spots/fish tables and can modestly improve interaction forgiveness. Do not require perfect timing or punish repeated attempts harshly.

| Tier | Fish | Spots | Rod | Unlocks |
|---|---|---|---|---|
| I | Minnow, River Trout, Common Carp | Haven Dock, Greenveil Stream, Silvermere Dock | Basic Rod | Fish sales, journal, beginner deliveries |
| II | Silverfin, Golden Perch, Bluegill | Reed Bank, Waterfall Inlet, Ironridge river | Reinforced Rod | Improved fish tables, deliveries |
| III | Moonfish, Crystal Koi, Deepwater Eel | Library pool, Hollow Depths, hidden Ruins water | Steel Rod | Special ingredients and collection |
| IV | Emberfin, Ancient Sturgeon, Starwater Fish | Ashen Lake, Basin Inlet, Starwater Pool | Masterwork Rod | Tier IV deliveries and rare collection |

Fish registry:

| ID | Name | Tier | Main location | Use |
|---|---|---:|---|---|
| `fish_minnow` | Minnow | I | Haven/stream | Sell, beginner delivery |
| `fish_river_trout` | River Trout | I | Greenveil stream | Sell, ingredient |
| `fish_common_carp` | Common Carp | I | Silvermere Dock | Sell, ingredient |
| `fish_silverfin` | Silverfin | II | Reed Bank | Sell, ingredient |
| `fish_golden_perch` | Golden Perch | II | Waterfall Inlet | Sell, delivery |
| `fish_bluegill` | Bluegill | II | Ironridge river | Sell, ingredient |
| `fish_moonfish` | Moonfish | III | Ruins pool | Special ingredient |
| `fish_crystal_koi` | Crystal Koi | III | Library pool | Ingredient, journal |
| `fish_deepwater_eel` | Deepwater Eel | III | Hollow Depths | Special ingredient |
| `fish_emberfin` | Emberfin | IV | Ashen Lake | Tier IV ingredient |
| `fish_ancient_sturgeon` | Ancient Sturgeon | IV | Basin Inlet | High-value delivery |
| `fish_starwater` | Starwater Fish | IV | Starwater Pool | Rare collection, ingredient |

## 8.4 Smithing

Smithing is the central conversion skill at Bram's forge. Loop: gather ore/wood/creature components → refine → craft tools/equipment → equip or store. Standard recipes are guaranteed and should not randomly fail.

| Tier | Materials | Crafting access |
|---|---|---|
| I | Copper Bar, Oak/Softwood components | Basic tools, basic equipment, simple components |
| II | Iron Bar, Tin Component, Birch, Hardened Bark | Reinforced tools and Frontier equipment |
| III | Steel Component, Silver Bar, Gold Component, Azure Inlay, Elderwood/Silverwood | Steel tools, Veteran equipment, accessories |
| IV | Starsteel Bar, Emberstone Component, Ancient Inlay, Heartwood/Emberwood | Masterwork tools, Relic regional equipment, special upgrade components |

Smithing quests:
- `quest_smith_001`: refine Copper Bar and craft a component.
- `quest_smith_002`: refine Iron and Tin and craft a reinforced component.
- `quest_smith_003`: produce Silver and Azure components.
- `quest_smith_004`: refine Starsteel and shape Ancient Inlay.

## 8.5 Combat

Combat progression has four encounter bands rather than a separate gathering loop:
- Tier I Field Ready: Greenveil wildlife and simple enemies.
- Tier II Frontier Defender: mine/mountain enemies and first elites.
- Tier III Ruin Delver: ancient guardians and advanced patterns.
- Tier IV Ashenwilds Veteran: high-tier regional enemies, event boss and dungeon.

Combat unlocks enemy challenge bands, equipment eligibility, achievements, titles and weapon mastery only to the extent supported by the existing approved combat architecture. Do not add an unapproved class system or sprawling skill tree. All attacks must be readable, server validated and age-appropriate in presentation.

Combat quests:
- `quest_combat_001`: complete Training Yard tutorial.
- `quest_combat_002`: defeat a small mix of Ironridge enemies.
- `quest_combat_003`: complete a Ruins guardian encounter.
- `quest_combat_004`: complete an Ashenwilds elite encounter and participate in event or dungeon.

---

# 9. Resource and material registry

## Mining resources

| ID | Name | Tier | Source | Use |
|---|---|---:|---|---|
| `mat_copper_ore` | Copper Ore | I | Outerwood/Lower Pass | Copper Bars |
| `mat_stone` | Stone | I | Early rock nodes | Basic components |
| `mat_coal` | Coal | I | Lower Pass/Old Mines | Refining ingredient |
| `mat_iron_ore` | Iron Ore | II | Old Mines | Iron Bars |
| `mat_tin_ore` | Tin Ore | II | Old Mines | Tin Components |
| `mat_lumen_shard` | Lumen Shard | II | Old Mines | Special components |
| `mat_silver_ore` | Silver Ore | III | Upper Ridge/Deep Veins | Silver Bars |
| `mat_gold_ore` | Gold Ore | III | Upper Ridge/Deep Veins | Gold Components |
| `mat_azure_crystal` | Azure Crystal | III | Ridge/Ruins | Azure Inlays |
| `mat_starsteel_ore` | Starsteel Ore | IV | Ember Caves | Starsteel Bars |
| `mat_emberstone` | Emberstone | IV | Ember Caves | Tier IV components |
| `mat_ancient_crystal` | Ancient Crystal | IV | Ember Caves/Basin edge | Ancient Inlays |

## Wood resources

| ID | Name | Tier | Source | Use |
|---|---|---:|---|---|
| `mat_oak_logs` | Oak Logs | I | Outerwood | Basic components |
| `mat_softwood` | Softwood | I | Outerwood | Rods/components |
| `mat_birch_logs` | Birch Logs | II | Deepwood | Reinforced components |
| `mat_hardened_bark` | Hardened Bark | II | Deepwood | Tool/equipment components |
| `mat_elderwood` | Elderwood | III | Ancient Grove | Advanced components |
| `mat_silverwood` | Silverwood | III | Ancient Grove | Special components |
| `mat_heartwood` | Heartwood | IV | Cindered Grove | Tier IV components |
| `mat_emberwood` | Emberwood | IV | Ashen Trail/Grove | Tier IV components |

## Creature and dungeon materials

| ID | Name | Source | Use |
|---|---|---|---|
| `mat_slime_gel` | Slime Gel | Forest Slime | Basic crafting/commission |
| `mat_boar_tusk` | Boar Tusk | Wild Boar | Component/commission |
| `mat_tough_hide` | Tough Hide | Wild Boar | Basic equipment component |
| `mat_thorn_fiber` | Thorn Fiber | Thornling | Component |
| `mat_verdant_essence` | Verdant Essence | Thornling | Special component |
| `mat_wolf_pelt` | Wolf Pelt | Forest/Mountain Wolf | Equipment component |
| `mat_wolf_fang` | Wolf Fang | Wolves | Component |
| `mat_crawler_chitin` | Crawler Chitin | Cave Crawler | Equipment component |
| `mat_cave_dust` | Cave Dust | Cave Crawler | Refining component |
| `mat_scout_token` | Scout Token | Bandit Scout | Quest/commission |
| `mat_worn_supply_pouch` | Worn Supply Pouch | Bandit Scout | Bounded ordinary supplies |
| `mat_golem_fragment` | Golem Fragment | Rock Golem | Smithing component |
| `mat_stone_core` | Stone Core | Rock Golem | Reinforced crafting |
| `mat_ruin_fragment` | Ruin Fragment | Ruin Stalker | Ancient component |
| `mat_tarnished_token` | Tarnished Token | Ruin Stalker | Collection/commission |
| `mat_sentinel_plate` | Sentinel Plate | Ancient Sentinel | Advanced component |
| `mat_ancient_dust` | Ancient Dust | Ancient Sentinel | Refining component |
| `mat_corrupted_essence` | Corrupted Essence | Corrupted Guardian | Special crafting |
| `mat_faded_memory` | Faded Memory | Hollow Wraith | Lore-related crafting |
| `mat_brute_hide` | Brute Hide | Ashen Brute | Tier IV component |
| `mat_ember_fragment` | Ember Fragment | Ashen Brute | Tier IV refining |
| `mat_ember_essence` | Ember Essence | Ember Wraith | Tier IV component |
| `mat_wraith_memory` | Wraith Memory | Ember Wraith | Relic component |
| `mat_corrupted_hide` | Corrupted Hide | Corrupted Beast | Tier IV component |
| `mat_beast_claw` | Beast Claw | Corrupted Beast | Tier IV component |
| `mat_champion_mark` | Champion Mark | Ancient Champion | Advanced recipe |
| `mat_ancient_alloy_fragment` | Ancient Alloy Fragment | Ancient Champion | Upgrade ingredient |
| `mat_guardian_bark` | Guardian Bark | Grove Guardian | Woodcraft recipe |
| `mat_warden_core` | Warden Core | Mine Warden | Mining recipe |
| `mat_keeper_sigil` | Keeper Sigil | Ruin Keeper | Collection/recipe |
| `mat_colossus_bark` | Colossus Bark | Regional boss | Special woodcraft upgrade |
| `mat_colossus_core` | Colossus Core | Regional boss | Rare Tier IV upgrade |
| `mat_sanctum_shard` | Sanctum Shard | Dungeon | Dungeon recipes |
| `mat_guardian_core` | Guardian Core | Dungeon boss | High-end upgrade |
| `mat_ancient_alloy` | Ancient Alloy | Dungeon crafting | Special equipment |
| `mat_relic_fragment` | Relic Fragment | Dungeon/exploration | Relic collection/recipes |

## Refined components

Copper Bar; Iron Bar; Tin Component; Silver Bar; Gold Component; Steel Component; Azure Inlay; Starsteel Bar; Emberstone Component; Ancient Inlay; Ancient Alloy. Every component must have one canonical ID, icon, recipe, output count, and list of uses.

## Consumables

- `cons_small_healing_tonic` — modest health restoration; merchant/basic craft.
- `cons_field_ration` — small utility/recovery effect; merchant or optional recipe.
- `cons_gathering_snack` — short modest gathering convenience bonus; craft/commission.
- `cons_fishing_bait` — basic bait; merchant/fishing quest.
- `cons_advanced_bait` — modest access bonus at designated fishing spots; Tier III fishing recipe.
- `cons_dungeon_supply` — bounded preparation utility; dungeon NPC/craft.

Consumables must not be mandatory for ordinary quest completion. No premium currency, paid boosts, paid randomized loot, or paid progression advantage.

---

# 10. Gathering tools

| ID | Name | Skill/tier | Proposed ingredients |
|---|---|---|---|
| `tool_basic_pickaxe` | Basic Pickaxe | Mining I | 2 Copper Bars + 2 Oak Logs |
| `tool_reinforced_pickaxe` | Reinforced Pickaxe | Mining II | 3 Iron Bars + 2 Birch Logs |
| `tool_steel_pickaxe` | Steel Pickaxe | Mining III | 4 Steel Components + 2 Elderwood |
| `tool_masterwork_pickaxe` | Masterwork Pickaxe | Mining IV | 4 Starsteel Bars + 2 Heartwood + 1 Ancient Inlay |
| `tool_basic_axe` | Basic Axe | Woodcutting I | 2 Copper Bars + 2 Oak Logs |
| `tool_reinforced_axe` | Reinforced Axe | Woodcutting II | 3 Iron Bars + 2 Birch Logs |
| `tool_steel_axe` | Steel Axe | Woodcutting III | 4 Steel Components + 2 Silverwood |
| `tool_masterwork_axe` | Masterwork Axe | Woodcutting IV | 4 Starsteel Bars + 2 Heartwood + 1 Emberstone Component |
| `tool_basic_rod` | Basic Fishing Rod | Fishing I | 3 Oak Logs + 1 Softwood + 1 Copper Component |
| `tool_reinforced_rod` | Reinforced Fishing Rod | Fishing II | 3 Birch Logs + 2 Iron Components |
| `tool_steel_rod` | Steel Fishing Rod | Fishing III | 3 Silverwood + 2 Steel Components + 1 Azure Inlay |
| `tool_masterwork_rod` | Masterwork Fishing Rod | Fishing IV | 3 Heartwood + 2 Starsteel Components + 1 Ancient Inlay |

Ingredient names must be normalized to canonical registry IDs before coding. Tool tier gates node access; upgrades may improve speed/yield within bounded balance.

---

# 11. Smithing recipes

## Refining recipes

| Recipe ID | Inputs | Output | Unlock |
|---|---|---|---|
| `recipe_refine_copper` | 3 Copper Ore + 1 Coal | 1 Copper Bar | Smithing I |
| `recipe_refine_iron` | 3 Iron Ore + 1 Coal | 1 Iron Bar | Smithing II |
| `recipe_refine_tin` | 3 Tin Ore + 1 Coal | 1 Tin Component | Smithing II |
| `recipe_refine_silver` | 3 Silver Ore + 1 Coal | 1 Silver Bar | Smithing III |
| `recipe_refine_gold` | 3 Gold Ore + 1 Coal | 1 Gold Component | Smithing III |
| `recipe_refine_azure` | 2 Azure Crystal | 1 Azure Inlay | Smithing III |
| `recipe_refine_starsteel` | 3 Starsteel Ore + 2 Coal | 1 Starsteel Bar | Smithing IV |
| `recipe_refine_emberstone` | 2 Emberstone | 1 Emberstone Component | Smithing IV |
| `recipe_refine_ancient` | 2 Ancient Crystal | 1 Ancient Inlay | Smithing IV |
| `recipe_refine_ancient_alloy` | Starsteel Bars + Ancient Alloy Fragments + Emberstone Components | Ancient Alloy | Dungeon schematic |

## Equipment recipe targets

Each equipment bracket needs a coherent crafted set: at minimum one head item, one chest item, one leg item, two accessory recipes across the bracket, and at least one item per supported weapon family if the existing combat design supports it. Use reusable visual templates and shared material families. Do not invent new weapon families during implementation.

## Dungeon schematics

- `recipe_sanctum_ancient_alloy` — unlocked in Ancient Forge side room.
- `recipe_guardian_core_inlay` — first final-boss clear.
- `recipe_relic_warden_chest` — challenge cache or guaranteed milestone, not an essential low-probability drop.
- `recipe_relic_explorer_accessory` — optional side-room reward.
- `recipe_colossus_bark_component` — regional boss first-clear reward.

---

# 12. Equipment progression

Four brackets: **I Adventurer**, **II Frontier**, **III Veteran**, **IV Relic**. These are progression brackets, not rarity levels. Preserve the six approved rarity levels independently.

- **Adventurer:** starter equipment, Copper components, merchant alternatives; first 30–45 minutes.
- **Frontier:** Iron/reinforced equipment, first meaningful upgrade choices; Ironridge and early Ruins.
- **Veteran:** Steel/Silver/Gold/Azure components; advanced regional gear; Ruins and Ashenwilds preparation.
- **Relic:** Starsteel/Emberstone/Ancient Inlay; regional Tier IV gear craftable from regional materials; dungeon materials add special variants and upgrades.

MVP equipment slots: main-hand, head, chest, legs, accessory 1, accessory 2, gathering-tool selection. Off-hand only if already supported by approved combat architecture.

Set identities: Adventurer's Set (starter leather/cloth); Frontier Guard Set (reinforced frontier styling); Veteran Explorer Set (practical expedition aesthetic); Relic Warden Set (ancient/ember styling). Every item needs ID, stat profile, requirement, source, rarity, bracket, trade/sell policy, icon, model, and tooltip. Avoid near-identical filler items.

The exact weapon families and combat equipment roster must follow the locked combat decisions. All items are fictional game content; no real-world weapon construction details belong in this document.

---

# 13. Enemy registry — full MVP roster

The regional roster contains 14 ordinary types plus four regional elite encounters and the regional event boss. Dungeon has four ordinary types, one miniboss and one final boss; some archetypes may reuse rigs but need dungeon-specific definitions.

| ID | Name | Region | Role | Reward family |
|---|---|---|---|---|
| `mob_forest_slime` | Forest Slime | Greenveil | Intro enemy | Slime Gel, coins |
| `mob_wild_boar` | Wild Boar | Greenveil | Aggressive wildlife | Boar Tusk, Tough Hide |
| `mob_thornling` | Thornling | Greenveil | Small magical enemy | Thorn Fiber, Verdant Essence |
| `mob_forest_wolf` | Forest Wolf | Greenveil | Fast pack enemy | Wolf Pelt, Wolf Fang |
| `mob_cave_crawler` | Cave Crawler | Ironridge | Mine enemy | Crawler Chitin, Cave Dust |
| `mob_mountain_wolf` | Mountain Wolf | Ironridge | Mountain wildlife | Mountain Pelt, Wolf Fang |
| `mob_bandit_scout` | Bandit Scout | Ironridge | Humanoid regional enemy | Scout Token, Worn Supply Pouch |
| `mob_rock_golem` | Rock Golem | Ironridge | Heavy guardian | Golem Fragment, Stone Core |
| `mob_ruin_stalker` | Ruin Stalker | Ruins | Standard ancient enemy | Ruin Fragment, Tarnished Token |
| `mob_ancient_sentinel` | Ancient Sentinel | Ruins | Armoured guardian | Sentinel Plate, Ancient Dust |
| `mob_corrupted_guardian` | Corrupted Guardian | Ruins | Advanced guardian | Corrupted Essence, Guardian Fragment |
| `mob_hollow_wraith` | Hollow Wraith | Ruins | Magical enemy | Wraith Essence, Faded Memory |
| `mob_ashen_brute` | Ashen Brute | Ashenwilds | Heavy regional enemy | Brute Hide, Ember Fragment |
| `mob_ember_wraith` | Ember Wraith | Ashenwilds | Magical regional enemy | Ember Essence, Wraith Memory |
| `mob_corrupted_beast` | Corrupted Beast | Ashenwilds | Aggressive wildlife | Corrupted Hide, Beast Claw |
| `mob_ancient_champion` | Ancient Champion | Ashenwilds | High-tier guardian | Champion Mark, Ancient Alloy Fragment |

**Regional elites:** `mob_grove_guardian` (Ancient Grove; Guardian Bark); `mob_mine_warden` (Upper Ridge; Warden Core); `mob_ruin_keeper` (Hollow Depths; Keeper Sigil); Ashenwilds Ancient Champion can serve as a named elite variant if the separate elite count is needed. Avoid adding a fifth unique elite solely to satisfy a count.

**Enemy behavior standard:** every enemy has idle, patrol/roam if applicable, notice, approach, readable wind-up, attack, recovery, hit reaction, defeat, reward. Elites have 2–3 readable patterns. Attacks must have visible cues, fair recovery windows, and server-authoritative hit validation. No unavoidable chain attacks.

---

# 14. Regional event boss

`event_blightwood_colossus` — Blightwood Colossus, Shattered Basin.

- Warning message and arrival cue.
- Phase 1: Awakening; readable initial attack.
- Phase 2: Root Sweep; marked ground area, attack, recovery.
- Phase 3: Corruption Pulse; marked zones and safe spaces.
- Phase 4: Guardian Call; small add group and shared objective.
- Phase 5: Final Stand; faster variation but still readable.
- Eligible participation includes supported damage, support, and objective actions.
- Guaranteed Regional Cache for eligible players; chance Colossus Bark, Colossus Core, cosmetic, title progress.
- Event should recur on a predictable schedule or activity trigger, not require daily attendance.

---

# 15. The Hollow Sanctum — instanced dungeon

## Story

An ancient structure beneath Ashenwilds once contained and regulated an ancient source of energy. Its seal is failing, and the spreading corruption is connected to it. The player discovers clues in the Ruins, follows the expedition trail, and reaches the entrance after the Ashenwilds milestone.

## Access

Complete main story passage milestone and `quest_dungeon_001` with Captain Orrin. Solo and flexible small-party entry. Do not require maxing all five skills. Recommended equipment band is a tuning hint, not a grind wall.

## Rooms

### 1. The Forgotten Gate
- Entry hall, ancient gate, story relief.
- Two small Sentinel encounters.
- One guaranteed basic chest.
- Teaches objective markers and room completion.
- Side alcove: first Relic Fragment.

### 2. The Shattered Halls
- Broken pillars, suspended walkways, marked floor hazards.
- Encounter groups: Stalkers and Acolytes.
- Optional side room with small cache.
- Visible hazard warning and resolution.
- Bonus objective: activate two stabilizing runes.
- Reward: Sanctum Shards and bounded bonus cache.

### 3. The Ancient Forge
- Forge chamber, inactive machinery, central anvil.
- Ancient Defenders and Corrupted Acolytes.
- Restore forge by activating three visible mechanisms.
- Miniboss: Sanctum Warden.
- Guaranteed first-clear schematic fragment.
- Reward: Ancient Alloy Fragment and Sanctum Shards.

### 4. The Guardian's Sanctum
- Large readable arena and safe entry area.
- Final boss: The Hollow Guardian.
- Phase 1 Awakening; Phase 2 Seal Fracture with marked zones/adds; Phase 3 Core Exposure with short vulnerability window; Phase 4 Final Guard with faster but readable pattern.
- No voice chat or fixed party size requirement.
- Solo and party scaling must be tested.
- Reward: Guardian Core, Sanctum Shards, first-clear reward, chance cosmetic/equipment.

## Dungeon enemy roster

- `mob_sanctum_sentinel`: basic guardian; clear wind-up and recovery.
- `mob_corrupted_acolyte`: ranged magical enemy; visible attack cue.
- `mob_hollow_stalker`: fast enemy; short reposition and readable attack.
- `mob_ancient_defender`: heavy defender; slower durable pattern.
- `mob_sanctum_warden`: miniboss; three readable patterns and recovery windows.
- `mob_hollow_guardian`: final boss; phased encounter above.

## Rewards

Every eligible clear: dungeon XP, Frontier Coins, Sanctum Shards, bounded ordinary materials cache. First clear: Guardian Core, guaranteed schematic/fragment, achievement, story completion. Bonus room/objective: extra shards, Relic Fragment, modest cosmetic chance. Repeat clears: materials, coins, rotating bonus objective, bounded rare rewards. Essential progression never depends on a low-probability drop.

---

# 16. Quest catalogue

## Main story — 10 quests

1. `quest_main_001` **A New Arrival** — Elara. Speak to Elara, visit Blacksmith, visit Adventurer's Hall board. Rewards: coins, Adventurer XP, basic supplies.
2. `quest_main_002` **First Steps Beyond the Gate** — Elara/Tovin. Travel to Greenveil, gather Oak Logs, handle/avoid low-threat enemy, return. Rewards: coins, skill XP, map discovery.
3. `quest_main_003` **The Missing Supply Cart** — Tovin. Follow tracks, inspect cart, recover supplies, deal with nearby wildlife. Rewards: materials, coins, Woodcutting XP.
4. `quest_main_004` **A Mountain of Trouble** — Elara/Nessa. Reach Ironridge, mine Copper and Stone, inspect blocked mine. Rewards: coins, Mining XP, supplies.
5. `quest_main_005` **The Old Mine** — Nessa. Collect Iron Ore, inspect lift, recover ledger, activate lift. Rewards: Iron materials, coins, shortcut.
6. `quest_main_006` **Echoes in Stone** — Elara/Lyra. Reach Broken Causeway, inspect three inscriptions, recover expedition evidence. Rewards: coins, lore, Ruins milestone.
7. `quest_main_007` **The Lost Expedition** — Lyra/Kael. Find Kael, collect three journal pages, translate clue. Rewards: schematic fragment, lore, story XP.
8. `quest_main_008` **The Northern Passage** — Elara/Lyra. Recover seal fragments, activate mechanism, open passage. Rewards: coins, Ashenwilds access.
9. `quest_main_009` **Ashes on the Wind** — Captain Orrin. Establish checkpoint, collect Tier IV samples, investigate corruption. Rewards: coins, Tier IV recipe access, checkpoint.
10. `quest_main_010` **The Hollow Sanctum** — Orrin/Elara. Find entrance, complete introductory dungeon, defeat Hollow Guardian. Rewards: Guardian Core, first-clear cache, achievement, story completion.

## Skill quests — 20

**Mining:** `quest_mining_001` Copper Samples (5 Copper Ore, 3 Stone); `_002` Iron and Tin (8 Iron Ore, 4 Tin Ore, inspect lift); `_003` Crystal Survey (5 Silver, 3 Gold, 2 Azure); `_004` Master Mineralist (discover Starsteel, Emberstone, Ancient Crystal and return samples).

**Woodcutting:** `quest_wood_001` First Timber (6 Oak, 4 Softwood); `_002` Deepwood Survey (6 Birch, 3 Hardened Bark); `_003` Ancient Grove (discover grove, 3 Elderwood, 2 Silverwood); `_004` Cindered Specimens (Heartwood and Emberwood samples).

**Fishing:** `quest_fish_001` First Catch (Minnow, Trout, Carp); `_002` Silvermere Collection (Silverfin and Golden Perch); `_003` Waters Below (discover underground pool, catch Moonfish, Crystal Koi, Eel); `_004` Ashen Waters (catch Emberfin, Ancient Sturgeon, Starwater Fish).

**Smithing:** `quest_smith_001` First Refining (Copper Bar and component); `_002` Stronger Components (Iron and Tin); `_003` Advanced Alloy (Silver and Azure); `_004` Masterwork (Starsteel and Ancient Inlay).

**Combat:** `quest_combat_001` Training Yard; `_002` Frontier Threats (Ironridge enemy mix); `_003` Guardians of the Past (Ruins guardian); `_004` Ashenwilds Veteran (elite and event/dungeon participation).

## Side quests — 8

1. `quest_side_001` The Hollow Tree — investigate Deepwood hollow; collectible and coins.
2. `quest_side_002` The Angler's Request — requested Silvermere fish; bait and Fishing XP.
3. `quest_side_003` A Miner's Ledger — recover Old Mines ledger; coins and materials.
4. `quest_side_004` The Broken Bridge — gather repair materials and restore route; shortcut.
5. `quest_side_005` The Forgotten Inscription — find/interpret inscription; lore and recipe fragment.
6. `quest_side_006` The Sealed Chamber — solve visible rune puzzle; Relic Fragment.
7. `quest_side_007` Expedition Supplies — recover Ashen Trail supplies; coins/checkpoint progress.
8. `quest_side_008` The Colossus Warning — discover event signs and report; event introduction/title progress.

## Dungeon quests — 3

- `quest_dungeon_001` Beneath the Ashenwilds — discover entrance and speak to Orrin.
- `quest_dungeon_002` The Ancient Forge — restore forge during a run.
- `quest_dungeon_003` Guardian of the Seal — defeat Hollow Guardian and report.

## Repeatable commissions — 10 templates

1. Gather common wood bundle.
2. Gather ore bundle.
3. Deliver requested fish.
4. Refine bars/components.
5. Defeat specified enemy family.
6. Defeat regional elite.
7. Discover landmark.
8. Complete regional event.
9. Complete dungeon run.
10. Deliver mixed material bundle.

Commissions can be abandoned, do not punish missed days, and do not require rare random drops unless there is a guaranteed source. Rewards: coins, XP and modest materials.

---

# 17. Collectibles, lore, bestiary and achievements

## Landmark discoveries — 12

1. `collect_haven_old_tree` Old Frontier Tree — Town Square.
2. `collect_greenveil_camp` Abandoned Woodland Camp.
3. `collect_greenveil_shrine` Rootbound Shrine.
4. `collect_silvermere_marker` Silvermere Fishing Marker.
5. `collect_ironridge_ledger` Old Mine Ledger.
6. `collect_ironridge_overlook` Upper Ridge Survey Point.
7. `collect_ironridge_vein` Deep Veins Crystal Chamber.
8. `collect_ruins_causeway` Broken Causeway Inscription.
9. `collect_ruins_library` Forgotten Library Archive.
10. `collect_ruins_temple` Sunken Temple Seal.
11. `collect_ashen_expedition` Lost Expedition Camp.
12. `collect_ashen_basin` Shattered Basin Monument.

Each discovery displays a short title/description, adds a journal entry, grants small Adventurer XP or exploration progress, and may contribute to an achievement.

## Lore entries — 8–12

Cover the Hollow Sanctum's original purpose, ancient seal, first frontier settlement, lost expedition, Ashenwilds transformation, regional guardian, Ruins connection to dungeon, and old outpost. Keep entries short and optional; never block main story on reading every fragment.

## Bestiary

Each enemy entry stores name, image, first discovery, defeated count, region, short lore, known reward families, and achievement progress.

## Achievement targets

Exploration: First Steps, Into the Mountains, Echoes of the Past, Beyond the Frontier, Cartographer (12 landmarks), Hidden Places (5 secrets). Gathering: Novice Miner, Master Mineralist, Forester, Master Forester, First Catch, Master Angler (12 fish), Skilled Smith, Master Smith. Combat: First Victory, Frontier Defender, Guardian's Challenge, Colossus Challenger, Bestiary Beginner (7 enemy types), Bestiary Keeper (all MVP enemies). Dungeon: Into the Sanctum, Forge Restored, Seal Guardian, First Expedition, Relic Seeker, Repeat Explorer. Craft/social: First Refinement, First Craft, Frontier Merchant, Helpful Adventurer, Party of Explorers.

Titles are cosmetic identity rewards only; no large stat advantage.

---

# 18. Economy, storage, marketplace and trading

## Currency

One primary currency: **Frontier Coins**. Earned through quests, eligible enemy rewards, gathering deliveries, merchants, achievements, regional event and dungeon. Spent on supplies, selected equipment, and approved marketplace fees. No premium currency in MVP; no paid progression boosts or paid randomized loot.

## Merchant

Sells basic bait, basic healing/utility consumables, starter supplies, limited low-tier materials and starter equipment. Buys eligible fish, common materials, selected enemy materials and duplicate ordinary equipment. Prevent sale of quest-critical unique items, equipped items and bound first-clear rewards.

## Storage

Personal storage with documented capacity, deposit/withdraw, material stacking, protected quest/equipped items, server-authoritative changes, clear full-storage feedback, and no silent deletion.

## Marketplace

Global fixed-price listings; search/filter by category/name; display item, rarity, quantity, price, seller identity subject to privacy, and expiry; confirmation before purchase; server validates listing/currency; configured fees/taxes; no bidding/auction in MVP.

## Direct trade

Both players explicitly accept; any offer change resets confirmations; final confirmation shows exact items/currency; server validates ownership, quantities, inventory space, and trade state; atomic transaction or neither side completes; rate limits/logs; blocked players cannot request trade; bound quest rewards cannot be traded.

---

# 19. Multiplayer and social features

Required: public hub/region servers; instanced dungeon; solo and flexible small-party play; invite/accept/decline/leave; leader transfer; ready check; friends integration where supported; basic group finder; reconnect handling where supported; curated public profile; titles and selected achievement display; Roblox-supported chat/quick signals/emotes; mute/block/report; secure trade; contribution-aware group rewards.

Post-MVP: guilds, housing, private servers (excluded by current locked decision), complex guild progression, player-run shops, large raids, advanced mentor systems, extensive PvP.

Safety: rely on Roblox platform safety systems; no unmoderated custom chat; no encouragement to share personal information; accessible block/report; no sensitive account data on public profiles; party/trade interactions are permission-based.

---

# 20. UI and player-facing features

## Always-visible HUD

Health; player level and XP; relevant skill XP feedback; Frontier Coins; hotbar/equipped tool; current quest objective; interaction prompt; area entry label; party status; mobile touch controls; controller input/focus support.

## Required screens

1. Loading/main menu.
2. First-time tutorial.
3. Inventory.
4. Equipment.
5. Skill overview.
6. Smithing/refining.
7. Merchant buy/sell.
8. Storage.
9. Quest journal.
10. World map.
11. Fishing journal.
12. Bestiary.
13. Collection/landmark journal.
14. Achievements.
15. Player profile.
16. Party panel.
17. Group finder.
18. Direct trade.
19. Marketplace.
20. Dungeon entry/ready check.
21. Settings.
22. Notifications/reward toasts.
23. Death/respawn feedback.
24. Event announcement and boss contribution feedback.

## UX rules

Visible hover/pressed/disabled states; feedback for every action; confirmation for destructive player actions; tooltips explain use, requirements, rarity and source; inventory sorting by category/rarity/name/recent; PC/mobile/controller scaling; do not rely on colour alone; readable text and contrast; reduced-motion support where practical; avoid excessive flashes/shake; no essential hover-only controls.

---

# 21. Animation, VFX, audio and art asset checklist

## Player animations

Idle, walk, run, jump/land, supported combat attacks, hit reaction, gathering with pickaxe, gathering with axe, fishing cast/wait/bite/catch, Smithing interaction, item pickup, inspect/interact, optional achievement gesture.

## Enemy animations

Idle, move, attack wind-up, attack, recovery, hit reaction, defeat, special telegraph for elite/boss. Reuse rigs where appropriate but retain distinct silhouettes and readable behaviors.

## Environment kits

- Haven: modular buildings, roofs, doors, windows, signs, fences, lanterns, carts, crates, barrels, benches, stalls, forge props.
- Greenveil: tree families, bushes, ferns, roots, mushrooms, rocks, streams, bridges, docks, fishing hut, shrine props.
- Ironridge: cliff modules, rock walls, ore nodes, mine supports, tracks, carts, ropes, bridges, lanterns, machinery.
- Ruins: wall/floor/arch/pillar modules, statues, runic props, bookshelves, scrolls, broken bridges, water chambers, mechanisms.
- Ashenwilds: scorched trees, ash ground, ember roots, mineral formations, expedition tents, ruined structures, event arena pieces.
- Dungeon: modular walls/floors, pillars, gates, forge, runic mechanisms, boss arena, treasure containers.

## VFX

Resource hit/depletion; rare resource discovery; XP gain; level-up; item pickup; crafting complete; fish bite/catch; enemy hit/defeat; enemy attack telegraphs; elite spawn; regional event warning; boss phase transition; dungeon seal activation; dungeon completion; achievement unlock; equipment upgrade.

## Audio

UI hover/click/confirm/cancel; inventory open/close; equip; pickup; coin reward; XP/level-up; mining and ore impact; woodcutting and tree impact; fishing cast/bite/catch; Smithing hammer/furnace/completion; footsteps by surface; regional ambience for hub and four regions; enemy idle/attack/defeat; boss warning/phase cues; dungeon ambience/completion. Use original or properly licensed audio. Provide volume controls.

All imported models/packages must be inspected for unexpected scripts, dependencies, and permissions before use. Use reusable packages and replaceable placeholders. Track each asset in `CONTENT_ASSET_REGISTER.md`.

---

# 22. Progression and reward rules

- Adventurer XP from quests, exploration, combat, gathering, crafting and dungeon milestones.
- Separate XP for each skill.
- Early levels should feel rewarding; XP curves are configuration-driven.
- Main story rewards guaranteed.
- First-clear dungeon and elite milestones guaranteed.
- Random drops add variety but never block essential progression.
- Gathering yields predictable and bounded.
- Event rewards require meaningful participation.
- Avoid inventory clutter from low-value drops.
- No daily-login penalty or mandatory attendance.

Death/failure: recoverable; no permanent loss of equipped gear; no harsh item deletion; respawn at safe checkpoint; boss/dungeon retry; clear re-entry feedback; preserve quest progress unless encounter rules explicitly require retry.

---

# 23. Explicitly excluded from MVP

Additional full regions; additional dungeons; guilds; housing; private servers; large-scale raids; auction bidding; player-run economy systems; extensive class trees; complex NPC daily schedules; procedural world generation replacing authored geography; premium currency; paid XP/damage/drop-rate/progression boosts; paid randomized loot; subscriptions; complex cooking unless separately approved; mounts unless already approved; large-scale PvP.

---

# 24. Open balance/design decisions — do not silently invent

1. Exact supported weapon families from the locked combat design.
2. Equipment stat formulas and rarity ranges.
3. Exact skill XP curve and tier level requirements.
4. Whether cooking is a launch feature or consumables are merchant/crafting-only.
5. Inventory and storage capacity.
6. Enemy drop chances and respawn timers.
7. Marketplace fee/tax values.
8. Dungeon recommended level band and party scaling formula.
9. Exact ordinary equipment variants per bracket.
10. Whether all four elite encounters are required or some become optional challenge encounters.

Agents may greybox and implement data structures while these are open, but must log any proposed value in `DECISION_LOG.md` and avoid treating it as locked.

---

# 25. Content implementation order

1. Create canonical registries for items, resources, enemies, NPCs, locations, quests, recipes, and achievements.
2. Greybox Haven and all four subareas with routes and landmarks.
3. Implement five skill definitions and shared gathering node framework.
4. Populate Tier I resources and first-session quests.
5. Implement Smithing refining and starter recipes.
6. Implement enemy framework and regional enemy definitions.
7. Populate Tier II and Tier III regional content.
8. Implement quest, journal, discovery, fishing journal and bestiary systems.
9. Populate Ashenwilds and Tier IV resources.
10. Implement regional boss event.
11. Implement Hollow Sanctum instance and reward flow.
12. Implement economy, storage, marketplace, party and trade content.
13. Add final visual/audio/animation assets and polish.
14. Run content completeness, progression, exploit, performance and device tests.

## Required tracking documents

Every phase agent updates `PROJECT_STATUS.md`, `MVP_TRACEABILITY.csv`, `CONTENT_ASSET_REGISTER.md`, `TEST_EVIDENCE.md`, `KNOWN_ISSUES.md`, `POLISH_BACKLOG.md`, and `DECISION_LOG.md`.

Every completed content record must include stable ID, display name, source/location, unlock requirements, inputs/outputs/rewards, related quest/system, implementation status, test evidence, asset status, and deferred polish notes.

**Definition of done:** The content exists, is reachable through intended progression, grants correct rewards, persists where appropriate, appears in relevant UI/journal, and has test evidence. A placeholder visual is acceptable only when explicitly recorded in the polish backlog.

---

# END — MVP CONTENT BIBLE v0.1
