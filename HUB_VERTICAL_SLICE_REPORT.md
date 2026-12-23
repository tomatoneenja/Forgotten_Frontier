# Frontier Haven vertical slice — Prompt 2

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275`  
**Saved place version:** 199  
**Rollback:** place version 193  
**Owner visual approval:** pending

## Layout

Compact town on the south shelf. Art lives in `Workspace.World.Art.Haven`.

| District | Live centre |
|---|---|
| Arrival | Spawn `(0, 24.75, -80)` |
| Plaza | Monument near `(0, 6)` |
| Hall | Quest and contract boards at `z = -56` |
| Forge | `ForgeAnvil_PH` `(-64, 26.53, 14)` |
| Market | `MerchantStall_PH` `(70, 26.13, 6)` |
| Storage | `BankKioskTalk_PH` `(62, 25.56, 50)` |
| Training | `TrainingYard` `(-68, 27.51, 64)` |
| North gate | `RegionGateMarker` `(0, 27.92, 110)` |
| Dock | `HavenDock_PH` `(18, 8.59, -360)` |

## What was built

- Arrival arch and compass stone.
- Plaza standing-stone monument. `TownBeacon_PH` remains queryable and fully transparent.
- Hall, forge, market stalls and hall, storage, training yard, and residences from original Part modules.
- North stone gate.
- South cobble path that follows the slope, a shore landing, and a pier into the live cove.

## Gameplay preservation

Stable IDs stayed. Markers moved with the compact town. `Npcs.luau` Haven spawns were updated on disk. `ForgeAnvil_PH.Anvil` remains. Copper tutorial node remains at `(-28, 25.04, 24)`.

## Traversal

Play Solo reached spawn, plaza, hall front, forge, market, storage, north gate, and the south path. The player stood on the quest board after a navigation hop onto that marker. A later navigation hop toward the pier ended in the water beside the dock. The shore landing was then added so the path meets the pier head.

## Quality

The town reads as one compact settlement. Buildings are still Part-built draft architecture. Service markers, nodes, and NPCs remain placeholders. Owner review of the Haven look is still open.
