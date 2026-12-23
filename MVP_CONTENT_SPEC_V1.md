# MVP Content Spec v1 — Forgotten Frontier

**Date:** 2026-12-22  
**Status:** Prompt 0 working spec. Bible v0.1 quantities/names remain proposals. Live IDs in this spec are the implementation keys.  
**Sources:** Content Bible v0.1, live registries, `CONTENT_MIGRATION_MAP.md`, `CONTENT_GAP_MATRIX.csv`.

This spec tells Prompt 1 **what to add or reconcile**. It does not authorise engine rewrites.

---

## 1. Scope lock

Keep: one hub, four major subareas, one outpost, one dungeon, one regional boss, five skills, existing social systems.  
Do not add: extra regions, guilds, housing, private servers, raids, advanced PvP, paid boosts.

Owner expanded Prompt 1 to include marketplace and direct trade. Storage/bank is locked by Decision 40 and is implemented as an additive `inventory.bank` service. Inventory stays 20.

---

## 2. Canonical ID policy

- Use live IDs listed in the migration map.  
- New records use bible IDs (`mat_tin_ore`, `mob_thornling`, `quest_mining_002`, …) when no live equivalent exists.  
- Every new item needs: category, stack, rarity if relevant, tradable/sellable, sources, uses, iconKey, bind rules.

---

## 3. Skills and tiers

Existing: five skills, max level 50, two specializations each, prototype curve `100 * level`.

Proposed bible bands (not locked): T1 1–9, T2 10–19, T3 20–29, T4 30–39.  
Current unlocks fire much earlier (`mining_level_3` unlocks iron). Prompt 1 may map content onto current unlocks first, then propose a curve retune. Do not silently replace specializations.

Main story must remain completable without maxing all five skills.

---

## 4. Gathering and fishing targets

### Nodes to keep
`node_copper_vein_01`, `node_copper_vein_rare`, `node_iron_vein_01`, `node_softwood_tree_01`, `node_oak_tree_01`.

### Nodes to add
Stone, Coal, Tin, Lumen, Silver, Gold, Azure, Starsteel, Emberstone, Ancient Crystal, Birch, Bark, Elderwood, Silverwood, Heartwood, Emberwood, plus Ancient/Hollow/Corrupted/Blessed tree variants as node variants, not new systems.

### Spots to keep
`spot_pond_01`, `spot_lake_deep_01`.

### Spots to add
Haven Dock, Greenveil Stream, Silvermere Dock, Reed Bank, Waterfall Inlet, Ironridge River, Island Pool, Library Pool, Hollow Depths, hidden Ruins water, Ashen Lake, Basin Inlet, Starwater Pool.

### Fish
Keep `fish_minnow`, `fish_trout`, `fish_golden`. Add carp, silverfin, golden perch, bluegill, moonfish, crystal koi, deepwater eel, emberfin, ancient sturgeon, starwater.

### Tools
Keep copper tools + `tool_iron_pickaxe` + smithing hammer. Add remaining T2–T4 axe/rod/pickaxe records. Tool tier gates nodes.

---

## 5. Smithing

Keep existing 15 recipes and copper Adventurer set.

Add:
- Refine tin/silver/gold/azure/starsteel/emberstone/ancient/ancient alloy  
- Steel component path (bible lists Steel Component; no steel ore — document the conversion recipe explicitly in Prompt 1)  
- Remaining tools  
- Frontier / Veteran / Relic gear recipes  
- Consumable recipes where craftable  
- Dungeon schematics: sanctum alloy, guardian core inlay, relic warden chest, relic explorer accessory, colossus bark component  

Current smelt recipes omit Coal. Adding Coal is a content change, not an engine change. Log proposed quantities in `DECISION_LOG.md`.

---

## 6. Equipment

Locked/implemented:
- Rarity: Common → Mythic (6)  
- Brackets: Adventurer / Frontier / Veteran / Relic (4) — independent of rarity  
- Weapon families: Melee, Heavy, Ranged, Mage  
- Slots: Tool, Weapon1, Weapon2, Helmet, Chest, Legs, **Boots**, Accessory1, Accessory2  

Bible slot list omitted Boots and treated off-hand as optional. Spec decision for Prompt 1: **preserve implemented slots**.

Minimum per new bracket: head, chest, legs, boots, two accessories, one weapon per family. Use existing stat fields. Exact numbers stay proposed.

Sets: keep `set_copper`; add one set per later bracket.

---

## 7. Enemies and rewards

Keep live enemy IDs. Recontent slimes/boars/bandits/dungeon trash/bosses toward bible identities.

Add missing ordinary, elite, ashen, and sanctum enemies from the gap matrix.

Drops must use real item IDs. First-clear elite/boss/dungeon rewards are guaranteed. Current loot still drops copper ore, salves, and Frontier Charm — replace with region-appropriate tables without breaking pickup.

AFK / out-of-range contribution rules already exist; reuse them.

---

## 8. NPCs and quests

Keep all live NPC and quest IDs.

Prompt 1 quest work:
1. Map live main arc to bible beats in copy only after owner name lock, or keep current story if owner prefers Phase 4 narrative.  
2. Add missing skill-tier quests that are not duplicates.  
3. Add missing bible sides, dungeon forge/guardian quests, and 10 commissions.  
4. Extend, do not fork, the main arc if Hollow Sanctum becomes the climax. Append new IDs after `quest_main_resolution` or attach dungeon quests.

Dialogue must stay character-specific. Current `[PH]` names stay until owner lock.

---

## 9. World content

Prompt 1 defines placement **data**: location IDs, node/NPC/quest markers, unlocks. Prompt 2 dresses the world.

Keep WorldCatalog IDs. Add missing landmarks, lore, routes, and Ashenwilds checkpoints as data, with Studio markers only where a safe labelled placeholder is required.

12 bible landmarks map onto existing discoveries where equivalent (`CONTENT_MIGRATION_MAP.md`).

---

## 10. Dungeon and event

Keep `dungeon_sealed_watch`, encounter framework, reserved-hop lifecycle, Bound Warden / Lock Surge IDs.

Reconcile rooms toward: Forgotten Gate, Shattered Halls, Ancient Forge + miniboss, Guardian Sanctum. Add sanctum enemies and rewards: Sanctum Shards, Guardian Core, first-clear schematic.

Keep contribution floors and idempotent rewards.

---

## 11. Economy

Currency: live wallet `primary` presents as coins; bible name Frontier Coins is a display proposal.

Merchant: expand `merchant_frontier_01` / `merchant_outpost_01`.

Storage: missing service + likely missing profile bank collection. Prompt 1 may add storage **if** it stays inside Profile/Transaction APIs. This is in bible MVP and Decision 40, unlike marketplace.

Marketplace and direct trade: blocked pending owner scope.

No premium currency. Cooking remains unapproved; consumables are merchant/craft only.

---

## 12. Achievements, lore, collections

Profile already has `achievements`, `collections`, `selectedTitleId`. Add catalogues and server grants. 25–35 achievements from the bible named list. Titles are cosmetic.

Bestiary entries bind to live enemy IDs.

---

## 13. Open values — do not treat as locked

From bible §24 plus this audit:
- exact XP curve / tier levels  
- drop rates / respawns  
- inventory/storage capacity (live inventory cap is 20)  
- marketplace fees (and whether marketplace is in this expansion)  
- dungeon scaling numbers  
- exact gear stats  
- whether all four elites are mandatory  
- hub/region display names  
- world compass reorientation vs name mapping  

---

## 14. Definition of done for a content record

A record is done only when it exists in the live registry, resolves through the existing service, grants through the server transaction path, persists if durable, appears in UI/journal where relevant, and has test evidence. Placeholder art is allowed only with a polish row.
