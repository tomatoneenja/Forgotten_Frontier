# Prompt 2 backup and inventory

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Studio mode:** Edit  
**Backup save:** place version **193**, notes `Prompt 2 pre-dressing backup of accepted empty terrain`  
**Git:** working tree dirty; last commit `2899dbd`. No commit created (owner did not request one).

## Owner decisions used

- Empty Prompt 1 terrain accepted for Prompt 2 dressing.
- Compact Frontier Haven layout authorized. Live IDs stay. Gameplay markers move with the town.

## Safety holds kept

- `ServerStorage.FF_PreRebuildArchive_20261222`
- `ServerStorage.FF_Prompt1GameplayHold_20261222` (tagged interactable copies; do not delete)

## Workspace classification

| Object | Class | Action |
|---|---|---|
| `Workspace.World` folders | Gameplay + empty Art | Preserve names and IDs |
| `Workspace.World.Art.*` | Empty region folders | Dress here |
| `Workspace.Terrain` | Approved geography | Do not clear or casually reshape |
| `Workspace.SpawnLocation` | Gameplay | Keep |
| `Workspace.Baseplate` | Hidden placeholder | Leave |
| `Workspace.SafetyPlate_*` | Fall recovery | Leave |
| `Workspace.Development` | Dev fixtures | Do not delete |
| Unknown objects | None found at inventory | Do not run unbounded deletes |

## Live Haven anchors before move

| Marker | Position | ID / note |
|---|---|---|
| SpawnLocation | `(0, 24.75, -80)` | Keep spawn identity |
| Checkpoint_Hub | `(0, 23.86, -40)` | `checkpoint_hub` |
| TownBeacon_PH | `(0, 31.27, 6)` | `landmark_hub_beacon` query |
| QuestBoard_PH | `(-48, 26.0, 32)` | `quest_board` |
| ContractBoard_PH | `(-28, 25.5, 32)` | `contract_board` |
| ForgeAnvil_PH | `(-190, 45.17, -16)` | `craft_forge_01`; keep `Anvil` |
| MerchantStall_PH | `(188, 43.31, -8)` | `merchant_frontier_blockout` |
| MarketKioskTalk_PH | `(168, 40.93, 18)` | `marketplace_kiosk` |
| BankKioskTalk_PH | `(208, 46.36, 28)` | `storage_bank_kiosk` |
| TrainingYard | `(-40, 26.8, -24)` | includes TestDummy |
| PartyGatherPad_PH | `(-18, 24.1, -8)` | plaza gather |
| RegionGateMarker | `(0, 41.34, 168)` | compass fallback |
| HavenDock_PH | `(18, 8.59, -360)` | `spot_haven_dock`; water query |
| CopperVein_PH | `(-28, 25.04, 24)` | `node_copper_vein_01` |
| Discover_HubBeacon | `(0, 24.47, 6)` | `landmark_hub_beacon` |
| Discover_collect_haven_old_tree | `(18, 24.31, 14)` | keep plaza tree discovery |
| Discover_lore_first_settlement | `(-16, 24.71, 8)` | plaza lore |
| SafeZone_Hub | `(0, 68.57, -20)` size `480×90×580` | keep; must not swallow Outerwood |

## Compact-district ground probes

| District | XZ | Ground Y | Material |
|---|---|---|---|
| Plaza | `(0, 0)` | 23.48 | Grass |
| Arrival | `(0, -90)` | 24.46 | Grass |
| Hall | `(0, -42)` | 23.56 | Grass |
| Forge | `(-70, 10)` | 25.71 | Grass |
| Market | `(70, 8)` | 23.93 | Grass |
| Storage | `(62, 62)` | 23.48 | Grass |
| Training | `(-68, 64)` | 25.01 | Grass |
| North gate target | `(0, 110)` | 27.52 | Grass |
| Live gate marker | `(0, 168)` | 41.14 | Grass |
| Dock path | `(8, -200)` | 28.38 | Grass |
| Shore grass | `(18, -260)` | 11.19 | Grass |
| Cove water | `(18, -280)` | 8.19 | Water |

Old forge/market shelves remain at Y 44.5 / 41.8. Compact districts sit on the plaza shelf around Y 23.5–25.7.

## Dock geography

Masterplan dock `z ≈ -200` is still dry grass. Live water begins near `z ≈ -280`. Dock art will meet the approved cove, with fishing query kept at `HavenDock_PH`.

## Rollback

1. Restore place version **193** from Studio version history.
2. Do not restore from production.
3. Gameplay hold and pre-rebuild archive remain in ServerStorage.
4. Revert `Npcs.luau` spawn XYZ if a later catalog edit must be undone.
