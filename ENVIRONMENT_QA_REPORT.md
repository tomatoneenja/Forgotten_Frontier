# Environment QA report — Prompt 2

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Saved place version:** 199  
**Rollback:** 193  
**Git:** `2899dbd`, working tree dirty, no commit created

## Structural checks

| Check | Result |
|---|---|
| Place ID | `105526720975275` |
| Resource nodes | 48 |
| Enemy spawns | 30 |
| Discoverables | 49 |
| Checkpoints | 8 |
| Haven IDs | `craft_forge_01`, `merchant_frontier_01`, `storage_bank_kiosk`, `marketplace_kiosk`, `quest_board`, `contract_board`, `landmark_hub_beacon` present |
| Named queries | `TownBeacon_PH`, `RegionGateMarker`, `ForgeAnvil_PH.Anvil`, `DungeonGateTalk_PH` present |
| Event marker | `EventService` creates `EventMarker_PH` at runtime at `(40, 14.1, 3600)` |
| Holds | `FF_PreRebuildArchive_20261222` and `FF_Prompt1GameplayHold_20261222` kept |
| Art anchoring | 0 unanchored Art BaseParts |
| Art scripts | 0 |
| Region model seating | 316 leaf models checked before the last small additions; no floaters over 2.5 studs and no burials over 4 studs in that scan |

## Playtest

Studio Play Solo on the development place.

- Profile load succeeded.
- NpcService spawned 25 NPCs.
- Interaction registry settled at 139.
- WorldService started 8 checkpoints, 8 safe zones, 4 shortcuts.
- EnemyService started 30 spawn points.

Walked or navigation-reached:

| Stop | Observed position |
|---|---|
| Spawn | `(0.51, 29.08, -79.55)` |
| Plaza | `(0.88, 27.65, -0.19)` |
| Forge | earlier hop reached `(-58, 27, 10)` |
| Market | `(69.52, 27.74, 8.69)` |
| Storage | `(62.01, 27.42, 49.72)` |
| North gate | `(0.05, 31.62, 109.36)` |
| South path | `(7.32, 34.02, -199.52)` |
| Greenveil Outerwood | `(-459.66, 53.44, 139.42)` |
| Ironridge Lower Pass | `(459.37, 24.12, 100.45)` |
| Wayfarer | `(60.37, 35.28, 1678.89)` |
| Ruins | `(-0.19, 45.93, 2359.31)` |
| Ashenwilds trail | `(19.57, 59.44, 2919.56)` |
| Sanctum gate | `(19.62, 29.73, 3717.20)` |

Dialogue with Market Hand opened at the market. Marketplace and Storage panels were already open during the market visit and did not close through the X control or Escape. Those panels were hidden only for the client session so the town could be seen.

## Not run

- Dungeon instance entry and interior walkthrough.
- Fishing cast and reel.
- Forge craft transaction.
- Two-client play.
- Mid-mobile FPS measurement.
- Persisted screenshot image files. Captures were reviewed in the Studio session and indexed in `ENVIRONMENT_SCREENSHOT_INDEX.md`.

## Open issues

- Owner visual approval of Haven and the regions is still open.
- Part architecture and generated meshes remain drafts.
- Ambience audio is absent.
- `SafeZone_AshenwildsCP` and `SafeZone_DungeonCP` remain at older coordinates.
- Economy UI close control did not respond during this Play session.
