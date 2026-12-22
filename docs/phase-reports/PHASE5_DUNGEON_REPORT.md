# Phase 5 Report — Dungeon, Boss, and Regional Events

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Evidence:** `TE-2026-12-22-PHASE5`, `TE-2026-12-22-PHASE5-BLOCKERS`  
**Lifecycle:** `docs/INSTANCE_LIFECYCLE_REPORT.md`  
**Status:** PARTIAL — reserved hop/rejoin verified on one client; two-client gate-group and owner `[PH]` lock remain

## Delivered

- Provisional specs: `docs/DUNGEON_DESIGN.md`, `ENCOUNTER_TABLES.md`, `BOSS_SPEC.md`, `EVENT_SPECS.md`, `PHASE5_BALANCE_ASSUMPTIONS.md`, `INSTANCE_LIFECYCLE_REPORT.md`
- Data-driven defs and `EncounterLogic` unit tests
- `DungeonService` eligibility, gate-group, Studio in-place run, reserved `TeleportAsync` + `ReservedServerId` path, wipe/abandon/success-exit cleanup, rewards, profile save/lock handoff
- Encounter stages, owned spawns, doors, contribution ledger, dungeon death/wipe, progress UI
- The Bound Warden `[PH]` with telegraphed attacks and a 50% phase shift
- Frontier Muster `[PH]` and Lock Surge `[PH]` on the public Oldwatch event ground
- `quest_side_dungeon_interior` unlocked; `contribute_event` requires live event contribution

## Studio vs live instances

Studio MCP Play can host `TeleportAsync` reserved hops after the development place is saved. Destination servers load the last saved place, not unsaved Rojo edits. Studio Test leaves `PrivateServerId` empty on reserved destinations; instance detection uses validated dungeon arrival rather than that flag. Normal Studio gate entry still uses the in-place interior.

## Verified in this closeout

- Success exit cleans the run the same way abandon does
- Journal grant is durable once
- Guaranteed boss iron auto-grants; rares stay pending with pity
- Party-size 2 slime count 4 and boss HP 651
- Event `announceSeconds` delay and Lock Surge solo HP 520
- Reserved hop, arrival, return to `checkpoint_dungeon`, and 37s rejoin

## Remaining

- Two-client gate-group confirm and party reward comparison
- Live `TeleportInitFailed` injection and unauthorized second-player reserved join
- Natural event scheduler window
- Placeholder art/audio replacement
- Owner lock of `[PH]` names and playtest numbers
