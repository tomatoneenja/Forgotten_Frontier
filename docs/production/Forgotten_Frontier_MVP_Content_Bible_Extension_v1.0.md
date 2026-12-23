# FORGOTTEN FRONTIER — MVP CONTENT BIBLE EXTENSION

**Version:** 1.0 — proposed balance/content supplement, not silently locked  
**Companion:** `Forgotten_Frontier_MVP_Content_Bible_v0.1.md`  
**Purpose:** Extend the existing bible with interconnected gear progression, complete acquisition/use definitions, proposed reward/drop tables, repeatable endgame, creator features, leaderboards, and launch-economy boundaries.

> **Authority and compatibility:** This document supplements, and does not replace, MVP Content Bible v0.1, the locked Game Design Bible, or the actual implementation. Locked decisions and working stable IDs/APIs take precedence. All new numerical rates below are **PROPOSED / TUNABLE** until reviewed against live implementation telemetry and the existing balance curves. Do not rename existing IDs. Do not create duplicate items because an existing record uses a different display name. If an exact item or weapon family is absent from the current registry, record the discrepancy before adding it.

## 1. Design pillars and scope

1. The full Tier IV equipment set is a meaningful multi-session project, not a single-boss lottery.
2. All five skills contribute to endgame equipment and remain useful after the main story.
3. Random rewards add excitement; deterministic progress prevents bad-luck dead ends.
4. Every item has a source, purpose, sink, trade policy, stack policy, and progression relationship.
5. Existing six rarity levels remain independent of the four equipment brackets (Adventurer, Frontier, Veteran, Relic).
6. Main story remains completable without maxing all five skills, without a low-probability drop, and without mandatory daily attendance.
7. Tier IV regional materials remain obtainable through their regional skill activities. Dungeon materials unlock special variants and upgrades, not the only path to ordinary Tier IV equipment.
8. No paid XP, damage, drop-rate, gear, or progression advantages; no paid randomized loot.
9. MVP remains one hub, four regions, one outpost, one regional event boss, one dungeon, five skills, and the existing approved combat families. No new region, class tree, guild, housing, raid, auction bidding, or complex cooking system is introduced here.

## 2. Core loop: Relic Gear Projects

Bram's Forge gains a **Gear Projects** tab. Every major equipment recipe is represented as a persistent, resumable project with: blueprint source; unlocks; target item; required components; skill requirements; exact ingredient counts; source locations; completed component state; current progress; coin fee; and final output. Project progress must be derived from actual inventory/recipe transactions, not client-side UI state.

### 2.1 Skill contribution map

| Skill | Endgame contribution | Typical material outputs | Long-term reason to train |
|---|---|---|---|
| Mining | Metals, crystals, alloy inputs | Starsteel Ore, Emberstone, Ancient Crystal, refined bars/inlays | Gear frames, plates, tool heads, Masterwork reinforcement |
| Woodcutting | Handles, cores, reinforcement and specialist timber | Heartwood, Emberwood, high-tier timber components, charcoal/resin only if already approved | Weapons/tools, grips, structural gear components |
| Fishing | Tempering and specialist biological materials | Fish, scales/oils/essences only where explicitly represented by approved recipes | Weapon temper, accessory components, collection milestones |
| Combat | Creature components, elite trophies, boss/dungeon rewards | Brute Hide, Champion Mark, Colossus materials, Sanctum Shards | Advanced recipes, unique inlays, Masterwork capstones |
| Smithing | Converts every stream into usable components and equipment | Bars, components, inlays, finished gear | Required production skill for all crafted gear and enhancements |

**Rule:** The whole Relic set must require meaningful contributions from all five skills. Individual pieces should have varied recipe identities; do not force the same five-ingredient bundle into every item merely to tick five boxes. A player may specialize in an activity, but cannot complete the entire top-end crafted set while ignoring the other skill economies.

### 2.2 Project flow

1. Discover or earn blueprint (quest, skill certification, regional discovery, elite first-clear, dungeon schematic).
2. Gather raw materials in their intended region.
3. Refine mining/wood/fish/creature materials into components through existing stations/recipes.
4. Complete subcomponents; Gear Projects UI records completed steps.
5. Pay transparent Frontier Coin fee and assemble at Bram's Forge.
6. Equip, compare stats, record in collection, and unlock the next project or optional Masterwork path.

Recipes never randomly fail. No gear destruction, enhancement roulette, paid rerolls, or hidden ingredient substitution.

## 3. Canonical item families — source, use, and sinks

The records below preserve the v0.1 IDs where given. For items whose v0.1 bible names but does not assign an ID, use the suggested ID only after checking the live registry for an existing canonical key.

### 3.1 Mining materials

| Canonical ID / name | Tier; source | Refining / use | Other sinks and rules |
|---|---|---|---|
| `mat_copper_ore` Copper Ore | I; Copper Veins, Outerwood/Lower Pass | 3 + Coal → Copper Bar (`recipe_refine_copper`) | Basic tools/Adventurer gear; common merchant sale; stackable |
| `mat_stone` Stone | I; Stone Deposits, early regions | Basic components where current recipes require | Starter commissions; low-value sale; stackable |
| `mat_coal` Coal | I; Coal Seams, Lower Pass/Old Mines | Fuel for metal refining | Smithing recipes; common sale; stackable |
| `mat_iron_ore` Iron Ore | II; Old Mines | 3 + Coal → Iron Bar | Reinforced tools/Frontier gear; commissions; stackable |
| `mat_tin_ore` Tin Ore | II; Old Mines | 3 + Coal → Tin Component | Reinforced components; commissions; stackable |
| `mat_lumen_shard` Lumen Shard | II; Old Mines | Component input only where registered recipe calls for it | Quest/commission/special component; not a mandatory story RNG gate |
| `mat_silver_ore` Silver Ore | III; Upper Ridge/Deep Veins/Ruins pockets | 3 + Coal → Silver Bar | Veteran gear/accessories; commissions; stackable |
| `mat_gold_ore` Gold Ore | III; Upper Ridge/Deep Veins | 3 + Coal → Gold Component | Veteran recipes and selected vendor value; stackable |
| `mat_azure_crystal` Azure Crystal | III; Ridge/Ruins deposits | 2 → Azure Inlay | Veteran gear, rods, accessories; stackable |
| `mat_starsteel_ore` Starsteel Ore | IV; Ember Caves | 3 + 2 Coal → Starsteel Bar | Relic gear/tool frames and Masterwork; stackable |
| `mat_emberstone` Emberstone | IV; Ember Caves | 2 → Emberstone Component | Relic equipment, tool components, Masterwork; stackable |
| `mat_ancient_crystal` Ancient Crystal | IV; Ember Caves/Basin edge | 2 → Ancient Inlay | Relic recipes and Masterwork; stackable |

### 3.2 Wood materials

| ID / name | Tier; source | Uses | Rules |
|---|---|---|---|
| `mat_oak_logs` Oak Logs | I; Outerwood | Basic tool handles, rods, components | Stackable; common sale/commissions |
| `mat_softwood` Softwood | I; Outerwood | Basic rod/handle components | Stackable |
| `mat_birch_logs` Birch Logs | II; Deepwood | Reinforced tools and equipment components | Stackable |
| `mat_hardened_bark` Hardened Bark | II; Deepwood | Reinforced components and specialist recipes | Stackable |
| `mat_elderwood` Elderwood | III; Ancient Grove | Steel tool handles, Veteran components | Stackable; region collection |
| `mat_silverwood` Silverwood | III; Ancient Grove | Steel Fishing Rod and advanced components | Stackable |
| `mat_heartwood` Heartwood | IV; Cindered Grove | Masterwork tools, Relic components, Masterwork | Stackable; no random-only acquisition |
| `mat_emberwood` Emberwood | IV; Ashen Trail/Cindered Grove | Relic components, selected Masterwork recipes | Stackable |

### 3.3 Creature, elite, event and dungeon materials

| ID / name | Source | Primary uses | Drop class / protection |
|---|---|---|---|
| `mat_slime_gel` Slime Gel | Forest Slime | Early component, beginner commissions | Common; stackable |
| `mat_boar_tusk` Boar Tusk | Wild Boar | Starter weapon/tool component, commissions | Common/uncommon; stackable |
| `mat_tough_hide` Tough Hide | Wild Boar | Adventurer gear component | Common; stackable |
| `mat_thorn_fiber` Thorn Fiber | Thornling | Greenveil component | Common; stackable |
| `mat_verdant_essence` Verdant Essence | Thornling | Special component/collection | Uncommon; stackable |
| `mat_wolf_pelt` Wolf Pelt | Forest/Mountain Wolf | Gear component, commissions | Common; stackable |
| `mat_wolf_fang` Wolf Fang | Forest/Mountain Wolf | Weapon/accessory component | Uncommon; stackable |
| `mat_crawler_chitin` Crawler Chitin | Cave Crawler | Frontier gear component | Common; stackable |
| `mat_cave_dust` Cave Dust | Cave Crawler | Refining/component recipe | Common; stackable |
| `mat_scout_token` Scout Token | Bandit Scout | Quest/commission proof | Common; stackable, low sale value |
| `mat_worn_supply_pouch` Worn Supply Pouch | Bandit Scout | Opens into bounded ordinary supplies | Uncommon; stackable; server-controlled contents |
| `mat_golem_fragment` Golem Fragment | Rock Golem | Reinforced Smithing component | Common; stackable |
| `mat_stone_core` Stone Core | Rock Golem | Frontier/advanced component | Uncommon; stackable |
| `mat_ruin_fragment` Ruin Fragment | Ruin Stalker | Ancient component | Common; stackable |
| `mat_tarnished_token` Tarnished Token | Ruin Stalker | Collection/commission | Common; stackable |
| `mat_sentinel_plate` Sentinel Plate | Ancient Sentinel | Veteran armour component | Uncommon; stackable |
| `mat_ancient_dust` Ancient Dust | Ancient Sentinel | Refining component | Common; stackable |
| `mat_corrupted_essence` Corrupted Essence | Corrupted Guardian | Advanced component | Uncommon; stackable |
| `mat_guardian_fragment` Guardian Fragment | Corrupted Guardian | Advanced gear component | Uncommon; stackable |
| `mat_wraith_essence` Wraith Essence | Hollow Wraith | Special component | Uncommon; stackable |
| `mat_faded_memory` Faded Memory | Hollow Wraith | Lore-related crafting/collection | Common; stackable |
| `mat_brute_hide` Brute Hide | Ashen Brute | Tier IV gear component | Common; stackable |
| `mat_ember_fragment` Ember Fragment | Ashen Brute | Tier IV refining | Common; stackable |
| `mat_ember_essence` Ember Essence | Ember Wraith | Tier IV component | Uncommon; stackable |
| `mat_wraith_memory` Wraith Memory | Ember Wraith | Relic component | Uncommon; stackable |
| `mat_corrupted_hide` Corrupted Hide | Corrupted Beast | Tier IV gear component | Common; stackable |
| `mat_beast_claw` Beast Claw | Corrupted Beast | Relic weapon/accessory component | Uncommon; stackable |
| `mat_champion_mark` Champion Mark | Ancient Champion | Advanced recipe/commission | Uncommon; stackable |
| `mat_ancient_alloy_fragment` Ancient Alloy Fragment | Ancient Champion/dungeon | Ancient Alloy recipe | Rare; stackable; deterministic fallback available |
| `mat_guardian_bark` Guardian Bark | Grove Guardian | Woodcraft recipe | Elite reward; stackable; first clear guaranteed |
| `mat_warden_core` Warden Core | Mine Warden | Mining/Smithing recipe | Elite reward; first clear guaranteed |
| `mat_keeper_sigil` Keeper Sigil | Ruin Keeper | Collection/recipe unlock | Elite reward; first clear guaranteed |
| `mat_colossus_bark` Colossus Bark | Blightwood Colossus | Special woodcraft upgrade | Event cache; guaranteed progress route |
| `mat_colossus_core` Colossus Core | Blightwood Colossus | Rare Tier IV upgrade/Masterwork | Rare bonus; deterministic fragment exchange prevents bad-luck wall |
| `mat_sanctum_shard` Sanctum Shard | Hollow Sanctum rooms/clears | Dungeon recipes and Masterwork | Guaranteed per eligible clear; stackable |
| `mat_guardian_core` Guardian Core | Hollow Guardian | High-end inlay/gear project | First clear guaranteed; repeat reward has progress fallback |
| `mat_ancient_alloy` Ancient Alloy | Smithing via schematic | Special Relic variants and upgrades | Crafted; never a direct paid item |
| `mat_relic_fragment` Relic Fragment | Dungeon side alcoves/exploration/cache | Relic collection/recipes | Guaranteed on first discovery; optional repeat cache |

### 3.4 Refined components

All components must have their own stable IDs after registry reconciliation, icon, stack limit, recipe, output quantity, station, unlock, and reverse-reference list of consuming recipes.

| Component | Inputs | Output | Consumed by |
|---|---|---:|---|
| Copper Bar | 3 Copper Ore + 1 Coal | 1 | Basic tools, Adventurer equipment |
| Iron Bar | 3 Iron Ore + 1 Coal | 1 | Reinforced tools, Frontier equipment |
| Tin Component | 3 Tin Ore + 1 Coal | 1 | Frontier components/accessories |
| Silver Bar | 3 Silver Ore + 1 Coal | 1 | Veteran equipment |
| Gold Component | 3 Gold Ore + 1 Coal | 1 | Veteran accessories and advanced recipes |
| Steel Component | Existing approved iron/coal alloy recipe; if absent propose 2 Iron Bars + 1 Coal | 1 | Steel tools, Veteran equipment |
| Azure Inlay | 2 Azure Crystal | 1 | Veteran gear, Steel Rod |
| Starsteel Bar | 3 Starsteel Ore + 2 Coal | 1 | Relic gear, Masterwork |
| Emberstone Component | 2 Emberstone | 1 | Relic gear and tools |
| Ancient Inlay | 2 Ancient Crystal | 1 | Relic gear and Masterwork |
| Ancient Alloy | Starsteel Bars + Ancient Alloy Fragments + Emberstone Components | 1 batch | Dungeon schematic recipes |

**Proposed Ancient Alloy batch:** 3 Starsteel Bars + 2 Ancient Alloy Fragments + 2 Emberstone Components → 1 Ancient Alloy. Mark PROPOSED/TUNABLE; use existing recipe if already implemented.

### 3.5 Fish registry — catch, sale, collection and crafting roles

The v0.1 bible lists 12 species. Catch chances below are **per successful catch roll**, not per second or per cast. Each valid spot has a tier-appropriate table; player rod tier must meet the fish's requirement. The table percentages sum to 100% for each illustrative spot pool. Fish are guaranteed to produce one fish on a successful bite interaction; failure to hit an optional timing bonus does not consume bait or create a harsh penalty.

| ID / fish | Tier / habitat | Base use | Special use |
|---|---|---|---|
| `fish_minnow` Minnow | I; Haven Dock/stream | Sell, starter delivery | Starter collection |
| `fish_river_trout` River Trout | I; Greenveil stream | Sell, ingredient | Basic tempering trial recipe only if approved |
| `fish_common_carp` Common Carp | I; Silvermere Dock | Sell, ingredient | Starter delivery |
| `fish_silverfin` Silverfin | II; Reed Bank | Sell, ingredient | Refined temper component |
| `fish_golden_perch` Golden Perch | II; Waterfall Inlet | Sell, delivery | Specialist oil input if registered |
| `fish_bluegill` Bluegill | II; Ironridge river | Sell, ingredient | Mid-tier component |
| `fish_moonfish` Moonfish | III; Ruins pool | Special ingredient | Relic temper project |
| `fish_crystal_koi` Crystal Koi | III; Library pool | Ingredient, journal | Azure-infused component |
| `fish_deepwater_eel` Deepwater Eel | III; Hollow Depths | Special ingredient | Conductive/tempering component |
| `fish_emberfin` Emberfin | IV; Ashen Lake | Tier IV ingredient | Ember temper component |
| `fish_ancient_sturgeon` Ancient Sturgeon | IV; Basin Inlet | High-value delivery | Relic reinforcement ingredient |
| `fish_starwater` Starwater Fish | IV; Starwater Pool | Rare collection, ingredient | Starwater temper; server rare-drop announcement |

Fish must not be sold into a dead end: every fish has a merchant price, at least one delivery/collection use, and only the specialist fish have recipes. The same individual fish can be sold or consumed, never both.

### 3.6 Consumables

| ID / name | Acquisition | Effect/use | Limits |
|---|---|---|---|
| `cons_small_healing_tonic` Small Healing Tonic | Pella merchant; basic craft if existing | Modest fixed health recovery | Cooldown/stack limits; not mandatory for story |
| `cons_field_ration` Field Ration | Merchant/optional recipe | Small out-of-combat recovery or convenience | No combat power spike; no required use |
| `cons_gathering_snack` Gathering Snack | Optional Smithing/crafting/commission reward | Short, modest gathering convenience (e.g. +5% interaction progress, not yield duplication) | Earnable only; no premium variant |
| `cons_fishing_bait` Fishing Bait | Merchant/quest | Enables ordinary fishing | No bait loss on failed timing interaction |
| `cons_advanced_bait` Advanced Bait | Tier III Fishing recipe/commission | Unlocks designated alternate fish table at named spots | Does not guarantee rare fish; no paid luck multiplier |
| `cons_dungeon_supply` Dungeon Supply | Orrin/optional craft | Bounded preparation utility | Never required to enter/complete dungeon |

### 3.7 Gathering tools

| ID / tool | Tier and skill | Proposed recipe | Function/upgrade |
|---|---|---|---|
| `tool_basic_pickaxe` Basic Pickaxe | Mining I | 2 Copper Bars + 2 Oak Logs | Tier I nodes; baseline gathering speed |
| `tool_reinforced_pickaxe` Reinforced Pickaxe | Mining II | 3 Iron Bars + 2 Birch Logs | Tier II nodes; modest speed improvement |
| `tool_steel_pickaxe` Steel Pickaxe | Mining III | 4 Steel Components + 2 Elderwood | Tier III nodes; modest speed improvement |
| `tool_masterwork_pickaxe` Masterwork Pickaxe | Mining IV | 4 Starsteel Bars + 2 Heartwood + 1 Ancient Inlay | Tier IV nodes; bounded convenience bonus |
| `tool_basic_axe` Basic Axe | Woodcutting I | 2 Copper Bars + 2 Oak Logs | Tier I trees |
| `tool_reinforced_axe` Reinforced Axe | Woodcutting II | 3 Iron Bars + 2 Birch Logs | Tier II trees |
| `tool_steel_axe` Steel Axe | Woodcutting III | 4 Steel Components + 2 Silverwood | Tier III trees |
| `tool_masterwork_axe` Masterwork Axe | Woodcutting IV | 4 Starsteel Bars + 2 Heartwood + 1 Emberstone Component | Tier IV trees |
| `tool_basic_rod` Basic Fishing Rod | Fishing I | 3 Oak Logs + 1 Softwood + 1 Copper Component | Tier I spots |
| `tool_reinforced_rod` Reinforced Fishing Rod | Fishing II | 3 Birch Logs + 2 Iron Components | Tier II spots; forgiving bite window |
| `tool_steel_rod` Steel Fishing Rod | Fishing III | 3 Silverwood + 2 Steel Components + 1 Azure Inlay | Tier III spots; modest interaction forgiveness |
| `tool_masterwork_rod` Masterwork Fishing Rod | Fishing IV | 3 Heartwood + 2 Starsteel Components + 1 Ancient Inlay | Tier IV spots; modest interaction forgiveness |

Tool upgrades improve access and convenience, not raw resource multiplication without bounds. Never let a tool produce unlimited extra resources or bypass skill tier gates.

## 4. Equipment progression and gear project catalogue

### 4.1 Four brackets vs six rarity levels

The four brackets are progression bands, not rarity. Preserve the six existing rarity names and ordering from the live registry/locked design. Do not infer or rename rarity tiers from this document. Rarity controls item identity/affixes/visual treatment only within approved formulas; bracket controls progression band and base-stat budget. A Relic bracket item can have different rarities if the existing design supports that distinction. Do not use rarity as a substitute for tier.

Slots: main-hand, head, chest, legs, accessory 1, accessory 2, and gathering tool selection. Off-hand only if already supported by locked combat architecture. Use only approved weapon families; do not add a new family.

| Bracket | Name | Typical source | Gear identity | Progression role |
|---|---|---|---|---|
| I | Adventurer | Starter quest, merchant, Copper recipes | Practical leather/cloth and simple metal | First 30–45 minutes; teaches upgrade loop |
| II | Frontier | Ironridge quests, Iron/Tin recipes | Reinforced frontier guard/explorer | First meaningful build choices |
| III | Veteran | Ruins/upper regions, Silver/Gold/Azure recipes | Expedition-grade equipment | Pre-endgame readiness |
| IV | Relic | Ashenwilds materials, dungeon schematics for variants | Ancient/ember craftwork | Main MVP long-term equipment chase |

### 4.2 Recipe identity matrix

The matrix describes ingredient families and skill contribution, not new weapon-family permissions. Exact per-item stat records and item IDs must map to the supported combat/equipment registry.

| Equipment piece | Primary materials | Skills represented | Additional source |
|---|---|---|---|
| Relic main-hand (each existing approved weapon family) | Starsteel Bar, Heartwood/Silverwood component, specialist fish temper, elite trophy, Ancient Inlay | Mining, Woodcutting, Fishing, Combat, Smithing | Tier IV blueprint/Smithing IV |
| Relic head | Starsteel Bar, Ancient Inlay, Corrupted Hide or Sentinel Plate | Mining, Combat, Smithing | Ruins/Ashenwilds |
| Relic chest | Starsteel Bar, Emberstone Component, Heartwood reinforcement, Guardian/Champion material | Mining, Woodcutting, Combat, Smithing | Elite/dungeon component where variant requires |
| Relic legs | Starsteel Bar, Emberwood, Beast Claw or Brute Hide | Mining, Woodcutting, Combat, Smithing | Ashenwilds |
| Relic gloves (if supported slot) | Emberstone Component, Heartwood, refined fish temper | Mining, Woodcutting, Fishing, Smithing | Cindered Grove/Silvermere-to-Ashenwater chain |
| Relic boots (if supported slot) | Ancient Inlay, Emberwood, Corrupted Hide | Mining, Woodcutting, Combat, Smithing | Ashenwilds |
| Relic accessory A | Ancient Inlay, Crystal Koi/Moonfish temper component, Keeper Sigil | Mining, Fishing, Combat, Smithing | Library/Depths |
| Relic accessory B | Emberstone Component, Starwater temper component, Colossus Bark/Core progress | Mining, Fishing, Woodcutting, Combat, Smithing | Basin event + Starwater Pool |

### 4.3 Proposed concrete Relic project recipes

These are initial balancing proposals; if the existing item list contains other pieces, map the materials to existing IDs rather than duplicate the item.

| Project | Proposed ingredient bundle | Unlock | Output |
|---|---|---|---|
| Relic Main-hand | 8 Starsteel Bars, 4 Heartwood, 2 Starwater Temper (crafted from Starwater Fish + Ancient Sturgeon), 2 Champion Marks, 1 Ancient Inlay | Smithing IV, matching weapon blueprint, Ashenwilds access | One approved-family Relic weapon |
| Relic Head | 5 Starsteel Bars, 2 Emberstone Components, 2 Sentinel Plates, 1 Ancient Inlay | Relic armour blueprint | Relic head item |
| Relic Chest | 10 Starsteel Bars, 4 Heartwood, 3 Emberstone Components, 1 Guardian Core progress token | Relic armour blueprint + Hollow Sanctum first clear or equivalent unlock | Relic chest item |
| Relic Legs | 7 Starsteel Bars, 3 Emberwood, 2 Corrupted Hides, 1 Ancient Inlay | Relic armour blueprint | Relic legs item |
| Relic Accessory A | 2 Ancient Inlays, 2 Crystal Koi Temper, 1 Keeper Sigil | Library/Depths schematic | Relic accessory |
| Relic Accessory B | 2 Emberstone Components, 1 Starwater Temper, 2 Colossus Bark | Colossus event milestone + Fishing IV | Relic accessory |

The example bundles intentionally spread acquisition across the five skills. Tune quantities so a complete set is a multi-session goal, but no single piece requires a punishing amount of one resource. Track expected acquisition time per item and for the full set. The first Relic piece should arrive before the entire set; partial milestones must feel useful.

### 4.4 Equipment upgrades

- **Ordinary crafting:** deterministic; no failure; ingredient consumption and output are one server-authoritative transaction.
- **Recraft/replace:** avoid destroying prior gear; allow salvage only if the existing economy supports it and the player confirms.
- **Masterwork:** optional +1 to +5 per item, proposed cumulative +1% primary-stat budget per rank, capped at +5% per item. This is deliberately lower than 2–3% each rank to limit full-loadout power creep. Rebalance from actual combat TTK and enemy scaling.
- **Visual progression:** +1 subtle trim; +2 material detailing; +3 restrained glow accent; +4 animated rune detail; +5 signature aura/trail. Effects are cosmetic/readability-safe and can be reduced/disabled.
- **No breakage:** enhancement never destroys, downgrades, or consumes the item being upgraded.

## 5. Masterwork forging — all-skill endgame sink

Bram's Masterwork station accepts only eligible Tier IV equipment. Each rank costs coins plus materials from multiple skills. The exact bundle is visible before confirmation.

| Rank | Proposed per-item cost | Reward |
|---|---|---|
| +1 | 3 Starsteel Bars, 2 Ember Fragments, 500 Frontier Coins | +1% primary stat; refined trim |
| +2 | 3 Starsteel Bars, 2 Heartwood, 2 Hardened/elite timber component, 750 Coins | +2% cumulative; improved detailing |
| +3 | 2 Ancient Inlays, 2 Silverfin/Moonfish Temper components, 2 Sentinel Plates, 1,000 Coins | +3% cumulative; subtle glow |
| +4 | 3 Sanctum Shards, 1 Guardian Core Progress Token, 2 Champion Marks, 1,500 Coins | +4% cumulative; rune detail |
| +5 | 4 Starsteel Bars, 2 Ancient Inlays, 2 Colossus Bark, 1 Starwater Temper, 2,000 Coins | +5% cumulative; signature cosmetic finish |

All rates and quantities are proposed. Do not let +5 be required for story, standard dungeon completion, or access to other content. Provide a repeatable deterministic path to every ingredient. A rare Colossus Core may accelerate +5 but must not be the only route.

## 6. Drop chance and reward framework

### 6.1 Probability language

- Percentages are **per eligible reward roll** unless explicitly described as per successful fish catch.
- Independent drop rolls may result in multiple drops; where a table is a weighted exclusive table, its entries must sum to 100% and the implementation must state that it is exclusive.
- First-clear guarantees are separate from repeatable random rolls.
- Server must roll rewards; client never chooses item IDs, quantities, odds, or eligibility.
- Use a pity/progress counter for rare progression materials, but disclose it in the Codex/loot tooltip as “progress toward guaranteed material” rather than pretending a random chance is fully random.
- Drop tables are not paid, boosted by Robux, or increased by purchases.

### 6.2 Ordinary enemy independent drop rolls (PROPOSED)

Every ordinary enemy grants its defined small Frontier Coin range and Adventurer/Combat XP. The following are independent material rolls per defeat. If the named common material is the core expected drop, set its chance high enough that a short farming session produces a predictable supply.

| Enemy | Core material roll | Secondary roll | Bonus pouch/rare roll |
|---|---|---|---|
| Forest Slime | Slime Gel 70% (1–2) | — | Small supply cache 2% |
| Wild Boar | Tough Hide 55% (1); Boar Tusk 30% (1) | — | Boar Tusk bonus 5% |
| Thornling | Thorn Fiber 60% (1–2) | Verdant Essence 12% (1) | Grove cache 2% |
| Forest Wolf | Wolf Pelt 55% (1); Wolf Fang 25% (1) | — | Wolf Fang bonus 5% |
| Cave Crawler | Crawler Chitin 60% (1); Cave Dust 35% (1) | — | Supply pouch 2% |
| Mountain Wolf | Mountain Pelt 55% (1); Wolf Fang 30% (1) | — | Wolf Fang bonus 6% |
| Bandit Scout | Scout Token 65% (1) | Worn Supply Pouch 18% (1) | — |
| Rock Golem | Golem Fragment 60% (1); Stone Core 18% (1) | — | Mineral cache 3% |
| Ruin Stalker | Ruin Fragment 60% (1); Tarnished Token 25% (1) | — | Relic Fragment 2% |
| Ancient Sentinel | Sentinel Plate 45% (1); Ancient Dust 45% (1) | — | Ancient Alloy Fragment 3% |
| Corrupted Guardian | Corrupted Essence 40% (1); Guardian Fragment 35% (1) | — | Ancient Alloy Fragment 5% |
| Hollow Wraith | Wraith Essence 45% (1); Faded Memory 40% (1) | — | Relic Fragment 3% |
| Ashen Brute | Brute Hide 50% (1); Ember Fragment 55% (1) | — | Ancient Alloy Fragment 4% |
| Ember Wraith | Ember Essence 45% (1); Wraith Memory 35% (1) | — | Ancient Alloy Fragment 6% |
| Corrupted Beast | Corrupted Hide 50% (1); Beast Claw 25% (1) | — | Ancient Alloy Fragment 5% |
| Ancient Champion | Champion Mark 35% (1); Ancient Alloy Fragment 20% (1) | — | Relic Fragment 5% |

For enemy types with two core rolls, rolls are independent. The listed percentages are proposed initial rates, not a promise that every defeat yields all listed items. Tune coin/XP values separately so enemies are not the best coin farm compared with commissions/dungeons.

### 6.3 Elite encounter rewards

| Elite | First clear (guaranteed) | Repeat clear guaranteed | Bonus roll |
|---|---|---|---|
| Grove Guardian | 1 Guardian Bark + Grove Sigil unlock/record | 1 Guardian Bark Progress | Grove Sigil 12%; extra Verdant Essence bundle 25% |
| Mine Warden | 1 Warden Core + mining schematic/record | 1 Warden Core Fragment | Ironridge Sigil 12%; Ancient Alloy Fragment 8% |
| Ruin Keeper | 1 Keeper Sigil + recipe/collection unlock | 1 Keeper Sigil Progress | Ancient Core/Alloy Fragment 10%; Relic Fragment 12% |
| Ancient Champion elite variant | 1 Champion Mark bundle + first-clear achievement | 1 Champion Mark guaranteed | Ancient Alloy Fragment 15%; cosmetic token 2% |

First-clear rewards must be account-bound where they unlock progress and claimed exactly once. Repeat clear rewards use encounter lockout/cooldown appropriate to the current architecture. Do not duplicate first-clear reward on reconnect/retry.

### 6.4 Blightwood Colossus event rewards

Eligible participation requires meaningful validated contribution (damage, supported support action, or event objective action); merely entering/leaving the arena is not enough. Every eligible player receives:
- Guaranteed Regional Cache: Frontier Coins, XP, and one deterministic Colossus Progress item.
- Guaranteed small Colossus Bark quantity or Bark Progress (initially 1 per eligible event clear; tune to expected event cadence).
- Independent bonus rolls: Colossus Bark extra bundle 25%; Colossus Core 4%; cosmetic token 2%; title progress always on first eligible completion.
- Colossus Core bad-luck protection: each eligible clear without a Core grants 1 Core Fragment; 10 Fragments exchange for 1 Core. Direct Core drop does not reset fragments to zero; it can be used for another upgrade or exchange if duplicates are useful.

The event must have a predictable activity cadence, not a daily attendance requirement. Announcements are server-local, rate-limited, and do not reveal player location or sensitive information.

### 6.5 Hollow Sanctum reward tables

| Source | Guaranteed reward | Proposed bonus rolls |
|---|---|---|
| Forgotten Gate chest | Coins + basic dungeon materials | Relic Fragment 8%; ordinary material bundle 25% |
| Shattered Halls completion | 2 Sanctum Shards per eligible player | Extra 1–2 Shards 30%; Relic Fragment 8% |
| Rune bonus objective | 1–2 additional Sanctum Shards | Relic Fragment 12%; cosmetic token 2% |
| Ancient Forge / Sanctum Warden | First clear: schematic fragment guaranteed; repeat: 2 Shards + Ancient Alloy Fragment Progress | Ancient Alloy Fragment 15%; cosmetic token 2% |
| Hollow Guardian first clear | Guardian Core guaranteed, first-clear cache, achievement/story completion | Cosmetic token 3%; optional equipment schematic 10% (never essential) |
| Hollow Guardian repeat clear | 3 Sanctum Shards + Guardian Core Fragment progress | Guardian Core 3%; Relic Fragment 10%; cosmetic token 3% |

Guardian Core progress: each eligible repeat clear without a direct Guardian Core grants 1 Core Fragment; 8 fragments exchange for 1 Core. The first clear always grants the Core directly. A clear is eligible only when the server validates the encounter completion and player's participation.

### 6.6 Fishing catch tables — proposed spot-specific weighted pools

These are exclusive weighted pools per successful catch. The exact spot pool is selected by location and rod tier. Advanced bait may select an approved alternate pool; it must not multiply rare odds invisibly.

| Spot | Catch pool (weights sum 100%) |
|---|---|
| Haven Dock | Minnow 55%; River Trout 30%; Common Carp 15% |
| Greenveil Stream | Minnow 35%; River Trout 45%; Common Carp 20% |
| Silvermere Dock | Minnow 25%; River Trout 25%; Common Carp 35%; Silverfin 10%; Golden Perch 5% |
| Reed Bank | River Trout 15%; Common Carp 20%; Silverfin 40%; Bluegill 20%; Golden Perch 5% |
| Waterfall Inlet | Silverfin 20%; Golden Perch 40%; Bluegill 30%; Crystal Koi 10% only if rod/quest permits |
| Ironridge River | Silverfin 20%; Bluegill 65%; Golden Perch 15% |
| Library Pool | Moonfish 35%; Crystal Koi 45%; Deepwater Eel 20% |
| Hollow Depths Pool | Moonfish 25%; Crystal Koi 25%; Deepwater Eel 50% |
| Ashen Lake | Emberfin 65%; Ancient Sturgeon 25%; Starwater Fish 10% |
| Basin Inlet | Emberfin 40%; Ancient Sturgeon 50%; Starwater Fish 10% |
| Starwater Pool | Emberfin 20%; Ancient Sturgeon 35%; Starwater Fish 45% |

The 10% Starwater Fish chance at ordinary Ashen Lake/Basin Inlet and 45% at the designated rare pool are intentionally different. If Starwater Fish is too common/too scarce in playtests, tune the pool weight; do not secretly alter it per player. Every fish table must remain accessible and show the fish families in the Fishing Journal once discovered. A successful fishing interaction yields one fish; the bite mini-game changes XP/quality bonus only within a small bounded range, never determines whether a player loses their bait or receives nothing repeatedly.

### 6.7 Exploration caches, pouches and collectibles

- First-time landmark discovery: guaranteed journal entry + small Adventurer XP + first-discovery cache where the location design specifies one.
- Repeat cache: fixed low-value materials/coins; no endless high-tier farming from a one-time chest.
- Worn Supply Pouch: exclusive contents: 60% small coin bundle; 25% common material bundle; 10% basic consumable bundle; 5% mixed uncommon component bundle. One outcome per pouch.
- Hidden cache bonus: 70% common regional materials; 20% uncommon regional component; 8% coins/consumables; 2% cosmetic token. First discovery reward separate and guaranteed.
- Lore pages and landmark records are deterministic, account-bound, and never random drops.

### 6.8 Global rare-drop chat announcements

Trigger for `mat_colossus_core`, `mat_guardian_core` and `fish_starwater` when granted through a qualifying rare bonus roll or eligible discovery. Use a fixed server-generated message, e.g. `[RARE DROP] PlayerName found a Colossus Core!`. Do not announce ordinary guaranteed first-clear Guardian Core unless the product decision explicitly wants first-clear celebrations; otherwise it would make the “rare” label misleading. Rate-limit duplicate announcements, sanitize display-name rendering through platform-supported text handling, and never accept arbitrary client-provided announcement strings.

## 7. Repeatable content and endgame loops

### 7.1 Regional contracts and expeditions

Use the existing ten commission templates. A player can hold a small number at once; they may abandon without penalty. Refresh on a predictable cadence but never expire core progress or punish missed days. Contracts should rotate activity types so a player is not repeatedly asked to do the same action. Rewards: Frontier Coins, relevant skill XP, guaranteed common material bundle, small bonus uncommon roll. No contract requires a rare random drop unless the contract also grants deterministic progress material.

### 7.2 Hollow Sanctum replay variation

Keep the same authored dungeon and encounter framework. Repeat runs vary one or two optional bonus objectives/room modifiers (e.g. which rune pair is active, which side-cache route is open, or a bounded hazard arrangement). Do not randomize core navigation, obscure telegraphs, or create impossible combinations. Reward extra Sanctum Shards for optional objectives. First-clear story rewards remain distinct from repeat loot.

### 7.3 Blightwood Colossus repeat loop

Predictable event cycle; clear warning; arrival; phases; meaningful participation; guaranteed regional cache; rare bonus; progress fragments; event achievement/title. Contribution rewards should be fair to solo and party players and avoid rewarding only top damage. Use validated support/objective contribution where existing combat architecture supports it.

### 7.4 Skill mastery and Codex

After Tier IV, each skill gets optional mastery milestones that reward titles, cosmetic tool finishes, collection completion, and small coin/material bundles—not large combat-stat advantages. Examples:
- Mining: discover all listed mineral families; complete a set number of successful Tier IV nodes; locate Deep Veins/Ember Cave survey records.
- Woodcutting: register all tree families; discover Ancient/Hollow/Corrupted/Blessed variants; complete regional timber commissions.
- Fishing: register all 12 fish; catch a Starwater Fish; complete deliveries from all four fish tiers.
- Smithing: refine every component; craft one item in each bracket; complete Masterwork ranks.
- Combat: discover all MVP bestiary entries; defeat each elite; complete event/dungeon challenges.

### 7.5 Leaderboards — Frontier Haven Town Square

Three physical boards, readable from a distance and interactable for full lists:
1. **Greatest Adventurers:** highest Adventurer Level (tie-breaker: earliest timestamp reaching that level, then total XP if privacy policy permits).
2. **Hollow Sanctum Champions:** weekly best challenge score/clear record, with lifetime clears as a secondary stat. If challenge score does not exist in MVP, use weekly eligible clears and show the rules transparently.
3. **Frontier Mastery:** combined skill mastery/Codex completion score, with transparent formula and no hidden weighted monetization.

Richest Frontier Coins may be an optional secondary statistic, but should not be the flagship prestige board because it rewards hoarding more than play variety. All leaderboard values are server-verified, rate-limited, cached, and refreshed on a sensible interval. Do not query persistent storage every frame. Offer privacy/visibility controls where appropriate and follow Roblox policies.

## 8. Creator and viral features

### 8.1 Redeemable codes

Day-1 HUD button labelled **Codes** opens a compact redeem panel. `/codes` may be a supported chat shortcut but the button is the primary discoverable entry point. Initial example codes: `LAUNCH`, `FRONTIER`, `HOLIDAY` (only activate codes that the owner has actually configured and approved). Creator-specific codes use the same system and can be attributed for analytics.

Requirements:
- Server-side code validation and reward grant.
- One claim per account per code; atomic claim + reward transaction.
- Expiry/start time, global/per-code redemption cap if needed, reward bundle, creator attribution, and active status stored centrally.
- Rate-limit attempts; generic safe errors; no client-supplied item IDs/amounts.
- Codes cannot grant exclusive power, rare endgame gear, paid currency, or bypass skill/quest progression.
- Reward examples: small coins, basic supplies, modest consumables, cosmetic title/vanity item. Creator codes should be balanced and time-bounded without FOMO pressure.
- UI states: empty, typing, validating, success, already redeemed, invalid, expired, unavailable, network error, rate limited.

### 8.2 Rare-drop announcements

Server-only announcements for qualifying Colossus Core, Guardian Core (repeat rare bonus only), and Starwater Fish drops. Use fixed templates and a cooldown. Announcement should identify the item and player display name, not reveal exact coordinates or invite harassment. No user-authored arbitrary text in this feature.

## 9. Launch store and monetization boundaries

The MVP content economy is earned through play. No premium currency, paid stats, XP, damage, drop-rate, resource yield, paid randomized loot, or paid progression skip.

| Proposed product | Original idea | Recommendation / guardrail |
|---|---|---|
| Wayfarer's Pack (149 R$ proposed) | Extra backpack/town storage | Convenience only; modest cap; provide an earnable equivalent or ensure base storage is generous; no exclusive materials |
| Dye & Aura Studio (199 R$ proposed) | Armour palettes and subtle trails | Keep; cosmetic-only; accessible visual settings and reduced effects |
| Founder/VIP (399–499 R$ proposed) | Tag, cloak, title, idle pose | Keep cosmetic/status-only; no queue priority, stats, income, or loot advantage |
| Town Billboard / Server Shout (49 R$ proposed) | Custom message/avatar pedestal | Prefer preset/filter-safe messages and avatar showcase; if user text exists, use Roblox filtering and rate limits; never unfiltered broadcast |
| Cosmetic crate (99 R$ proposed) | Random skin crate | Replace with direct-purchase catalogue. Avoid paid random item mechanics and probability-policy complexity |
| Server-wide blessing (149–199 R$ proposed) | +20% XP or rare luck | Replace with cosmetic **Frontier Festival**: music, ambient lighting, fireworks, banner and shared celebration; no stat/loot modifier |

Prices are illustrative and require owner approval and Roblox policy review. No Robux purchases or publishing actions are authorized by this document. Check current Roblox policies before implementation, especially paid random item rules, text filtering, virtual item disclosures, and regional eligibility.

## 10. Balance principles and acceptance criteria

- A typical active player should receive a meaningful guaranteed reward every short activity loop; rare rolls are bonus.
- No essential quest, region access, or first completion depends on Colossus Core, Starwater Fish, Guardian Core repeat drop, or any other low-chance item.
- Every rare progression material has a deterministic fragment/progress exchange route.
- Every material has at least one intended source and one real use; every recipe input is reachable before the recipe is needed.
- No material should have only one extremely slow source if multiple gear recipes consume it; balance supply against total set demand.
- Player should be able to stop mid-project and resume later with no loss.
- Gear power must be tested against enemy TTK, dungeon completion, solo/party scaling, and the five-slot/approved-slot loadout.
- Proposed drop tables must be simulated over 100, 500, and 1,000 eligible rolls; inspect median, 90th percentile and worst-case acquisition time.
- Validate duplicate reward claims, reconnects, party reward eligibility, event leavers, full inventory, transaction failure, and exploit attempts.

## 11. Required data deliverables

Create/update, without duplicating existing documents:
- `MVP_CONTENT_BUILD_SPEC.md` — normalized full record set and recipes.
- `CONTENT_RECORD_CATALOG.csv` — one row per canonical item, tool, fish, gear, enemy, NPC, quest, recipe, location, reward, collectible and achievement.
- `DROP_TABLES.csv` — source ID, item ID, roll type, chance, quantity min/max, guaranteed/first-clear flags, pity/progress rule, eligible conditions.
- `PROGRESSION_DEPENDENCY_GRAPH.md` — source → refinement → recipe → equipment → unlock path.
- `BALANCE_DEFAULTS.md` — every proposed number, rationale, status and test evidence.
- `GEAR_PROJECTS.md` — every piece, blueprint, component tree, skills, ingredients and output.
- `ENDGAME_LOOP_SPEC.md` — contracts, event, dungeon replay, mastery and leaderboards.
- `CREATOR_FEATURES_SPEC.md` — codes and announcements.
- `MONETIZATION_GUARDRAILS.md` — approved cosmetic/convenience scope and policy checks.

## 12. Final content validation

Before implementation is marked complete, lint every stable ID/reference; verify every item has source/use/stack/trade/sell/rarity/icon; every recipe has valid ingredients/output/station/unlock; every reward references an existing item; every rare material has deterministic fallback; every fish table sums to 100%; every enemy reward table is correctly interpreted as independent or exclusive; all first-clear claims are idempotent; and every player-facing probability/progress disclosure matches server config.

All numbers in this extension are PROPOSED/TUNABLE. Preserve v0.1 and the locked register. Update decision log with conflicts and recommendations. No publishing, spending Robux, or irreversible profile migration.
