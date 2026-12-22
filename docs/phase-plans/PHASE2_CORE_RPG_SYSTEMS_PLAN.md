# Phase 2 — Core RPG Systems Plan (Prompt 3 / Subphases 3.1–3.9)

**Date:** 2026-12-21  
**Goal:** Connected RPG gameplay — progression, combat, enemies, gear/loot, five skill loops, contracts.  
**Owner locks:** Weapon categories Melee/Heavy/Ranged/Mage; dual balanced specializations; Option A depth.

See the approved Cursor plan and `POLISH_UPDATE.md` for the full backlog. Implementation lives under `src/` with data-driven definitions in `src/shared/definitions/`.

## Subphase status (implementation pass)

| ID | Subphase | Status |
|----|----------|--------|
| 3.1 | Shared progression | Implemented (code) |
| 3.2 | Combat foundation | Implemented (code + placeholder AV) |
| 3.3 | Enemy framework | Implemented (procedural PLACEHOLDER models) |
| 3.4 | Gear / loot | Implemented (catalogue + LootService) |
| 3.5 | Mining completion | Implemented (iron + rare vein defs) |
| 3.6 | Woodcutting | Implemented (defs + Chop channel) |
| 3.7 | Fishing | Implemented (cast/bite/reel) |
| 3.8 | Smithing expansion | Implemented (recipes + unlock gate) |
| 3.9 | Contracts / discoveries | Implemented |

## Temporary balance

Marked in `Config.luau` and specialization modifiers — retune after playtests.
