# MVP Content Implementation Plan — Forgotten Frontier

**Date:** 2026-12-22  
**From:** Expansion Pack Prompt 0  
**Next:** Prompt 1 content population  
**Rollback:** Git `2899dbd` plus uncommitted Prompt 0 docs. No Studio world edits were made in Prompt 0.

This plan extends existing engines. It does not restart Phases 0–6.

---

## 1. Do not touch (stable systems)

- ProfileService session/load/save/fail-closed path  
- RemoteGate / rate limits / RemoteNames unless adding a validated storage remote later  
- GatheringService / FishingService / CraftingService loops  
- CombatService authority and four weapon families  
- EnemyService AI framework  
- QuestService / QuestLogic objective engine  
- WorldService checkpoint/discovery/shortcut engine  
- DungeonService instance lifecycle, reserved hop, contribution/idempotent rewards  
- EventService scheduler/contribution  
- PartyService / SocialService  
- Rojo mappings and `src/` ownership  
- Development DataStore names `FF_Dev_*`  
- Existing live content IDs listed in `CONTENT_MIGRATION_MAP.md`

KI-007: do not MCP-edit Rojo scripts while `rojo serve` is connected.

---

## 2. Genuine flags (not re-asking locked decisions)

| ID | Flag | Needed from owner? |
|----|------|-------------------|
| F1 | Bible v0.1 names/quantities are proposed; live `[PH]` names also unlocked | Yes, before locking display names |
| F2 | World compass layout vs current skill spokes | Yes, before Prompt 2 moves regions. Prompt 1 can proceed with ID mapping |
| F3 | Marketplace/trade deferred by owner; bible and some roadmap gates still list them | Yes, only if Prompt 1 should implement them |
| F4 | Storage/bank is locked and missing | No design re-ask; Prompt 1 may implement storage on existing APIs |
| F5 | Boots exist; bible slot list omitted them | No; preserve Boots |
| F6 | Oak node tier and smelt-without-coal differ from bible | Prompt 1 may propose retune; do not silently treat bible numbers as locked |
| F7 | Working tree docs dirty; last commit `2899dbd` | Owner git checkpoint optional |

Do not re-ask: five skills, four weapon families, six rarities, server authority, no private servers, no paid boosts.

---

## 3. Sequential vs parallel

**Sequential (shared contracts):**
1. ID/alias tables and content validation tests  
2. Items → nodes/spots → recipes → enemies/loot → NPCs/dialogue → quests → world data → dungeon/event rewards → achievements  
3. Any profile schema additive field  
4. Studio world dressing (Prompt 2) after placement data  
5. UI restyle (Prompt 3) after content IDs exist  

**Parallel-safe after art bible:**
- Creator Store / original kit research  
- Icon pipeline experiments in isolation  
- Audio search  
- Animation catalogue research  

Do not run parallel agents on Items.luau, Quests.luau, or Workspace.World.

---

## 4. Batches

### Prompt 1 — Content population

| Batch | Owner | Files / systems | Content | Acceptance | Risk | Complexity | Rollback |
|-------|-------|-----------------|---------|------------|------|------------|----------|
| P1.0 Validation harness | Engineer | new tests + existing registries | missing/duplicate/orphan refs | tests fail on broken refs | low | S | revert test files |
| P1.1 Items/materials/tools/fish | Content + engineer | `Items.luau` | missing mats, tools, fish, consumables, drops | every spec item exists; live IDs unchanged | medium | M | git revert Items |
| P1.2 Nodes/spots | Content | `Nodes.luau` `FishingSpots.luau` + labelled world markers only if needed | T2–T4 resources | gates/yields resolve | medium | M | revert defs; remove new markers |
| P1.3 Recipes/gear | Content | `Recipes.luau` `Sets.luau` `Unlocks.luau` | refine + 3 brackets | craft paths exist; Boots kept | medium | L | revert defs |
| P1.4 Enemies/loot | Content | `Enemies.luau` `LootTables.luau` spawns | 14+elites+dungeon | kill grants bible-mapped drops | medium | L | revert defs/spawns |
| P1.5 NPCs/dialogue | Content | `Npcs.luau` `Dialogue.luau` | missing roles; keep IDs | talk works; no duplicate stewards | medium | M | revert |
| P1.6 Quests/commissions | Content | `Quests.luau` `Contracts.luau` | missing skill/side/dungeon/commissions; preserve live main IDs | chain + rejoin | high | L | revert quests |
| P1.7 World data | Content | `WorldCatalog.luau` | landmarks/lore/routes data | discoveries persist | medium | M | revert catalog |
| P1.8 Dungeon/event content | Content | Dungeons/Encounters/Bosses/Events/loot | Hollow Sanctum / Colossus content on live IDs | solo run + first-clear reward | high | L | revert content defs |
| P1.9 Achievements | Engineer | profile grants + defs | 25–35 | server grant once | medium | M | revert |
| P1.10 Storage | Engineer | new StorageService + profile bank + BankKiosk | Decision 40 | deposit/withdraw/full | high | M | revert service/schema additive |
| P1.11 Merchant stock | Content | `Merchants.luau` | bible merchant list | buy/sell | low | S | revert |
| P1.12 Marketplace/trade | — | — | deferred | do not start unless owner expands scope | — | — | — |

Prompt 1 does **not** dress the world or restyle UI beyond data hooks.

### Prompt 2 — World / assets
Follow `WORLD_ART_AND_ASSET_PLAN.md`. One region batch at a time. Save place after each region. No reset.

### Prompt 3 — UI / animation / VFX / audio
Follow `UI_UX_VISUAL_SPEC.md` and animation guide. Restyle existing `FF_*` screens; add missing screens whose data now exists.

### Prompt 4 — Integration
Full playthrough, two-client leftovers, performance, polish backlog closeout.

---

## 5. Exact Prompt 1 work order

1. Re-read this plan, migration map, spec, gap matrix, locked decisions.  
2. Add content validation tests against current registries.  
3. Add missing item records; alias, do not duplicate, live IDs.  
4. Add nodes, spots, tools tiers.  
5. Add recipes and Frontier/Veteran/Relic gear using existing slots/families.  
6. Add enemy/loot records; keep AI.  
7. Add missing NPCs; keep live NPC IDs.  
8. Add missing quests/commissions without rewriting completed live quest IDs.  
9. Add discovery/lore/achievement data.  
10. Recontent dungeon/event on existing frameworks.  
11. Expand merchants; implement storage; leave marketplace/trade deferred.  
12. Validate every chain on a synthetic profile. Hand world placements to Prompt 2.

---

## 6. Verification expected in later prompts

- Unit + content validation  
- Play Solo paths: spawn, gather, craft, combat, quest, dungeon, event, save/rejoin  
- Two-client party leftovers still open from Phase 6  
- Desktop + compact UI  
- No production publish  
