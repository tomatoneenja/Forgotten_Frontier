# Phase 2 Environment Implementation Plan

**Status:** Proposed. Prompt B starts only after owner approval.  
**Place:** Forgotten Frontier — Development `105526720975275`.  
**Scope of Prompt B:** Frontier Haven only.  
**Scope of Prompt C:** regions, after Haven is approved.

## 1. Pre-flight

1. Confirm the connected Studio place is `105526720975275`.
2. Record Git state. Current HEAD is `2899dbd` with a dirty tree. Ask the owner whether to checkpoint source before art work.
3. Save a new development-place backup named `FF_Phase2Rebuild_PreB_<date>`. Record the resulting PlaceVersion. Live `PlaceVersion` was 174 during this audit, while older notes cite 193 and 199.
4. Clone `Workspace.World.Art` into `ServerStorage.FF_Phase2RebuildBackup_<date>`.
5. Do not publish.

### Rollback

| Failure | Rollback |
|---|---|
| One district fails | Delete only the new district art and restore that folder from `ServerStorage.FF_Phase2RebuildBackup_<date>` |
| Haven fails | Restore the whole archived Art.Haven folder |
| Place is badly damaged | Reopen the named backup place version |
| Source files change unexpectedly | Restore from Git `2899dbd` or the owner's later checkpoint |

Never destroy the archived failed art until the replacement district has passed its visual gate.

## 2. Kit production before placement

Build and approve a style-proof set in a storage area, not in the live town:

- One cottage
- One street bay: paving, plinth, lantern, fence
- One tree family of three
- One rock family of three
- Waystone maquette

Gate: owner accepts the style proof before any live district is replaced.

## 3. Prompt B — Frontier Haven

| Batch | Area | Asset groups | Preserved | Replaced | Visual gate |
|---|---|---|---|---|---|
| B1 | Arrival and streets | Street paving, south gatehouse, arrival green, dock lane | SpawnLocation, HubGround, SpawnPlaza, mara | Art.Haven.Streets, Art.Haven.Arrival | Arrival view shows gate, green and hall arcade |
| B2 | Square and hall | Waystone, square paving, arcade hall, quest porch | TownBeacon_PH, Checkpoint_Hub, boards, discoveries | Art.Haven.Plaza, Art.Haven.Hall | Waystone visible from arrival; boards usable |
| B3 | Forge and market | Open-bay forge, yard, stalls, storefront | ForgeAnvil_PH, market markers | Art.Haven.Forge, Art.Haven.Market | Forge reads as a workplace; market reads as trade |
| B4 | Storage, training, north gate | Warehouse, training yard, north gatehouse, exit signs | Bank kiosk, TestDummy, RegionGateMarker | Storage, Training, Gate | Services identifiable from 40 studs |
| B5 | Residences and dock | Five homes, fish hut, landing, pier | HavenDock_PH | Residences, Dock | Homes differ; dock reaches the fishing spot |
| B6 | Dressing and marker skins | Prop clusters, node and checkpoint skins, lighting | Marker instances | Dressing | No floating props; paths clear |

After B6, stop for owner review. Do not start regions.

## 4. Prompt C — regions

| Batch | Area | Asset groups | Preserved | Replaced |
|---|---|---|---|---|
| C0 | Route junctions | Signs, edge dressing | Terrain roads | New edge art only |
| C1 | Greenveil | Foliage, bridge, shelter, Silvermere, grove | All Greenveil markers | Art.Greenveil |
| C2 | Ironridge and Wayfarer | Mine kit, ridge, outpost | Ironridge and outpost markers | Art.Ironridge, Art.Wayfarer |
| C3 | Forgotten Ruins | Ancient kit | Ruin markers | Art.Ruins |
| C4 | Ashenwilds | Ash kit and arena perimeter | Ashen markers and event floor | Art.Ashenwilds |
| C5 | Sanctum approach | Ruins-language gate | Dungeon markers | Art.SanctumApproach |

Each regional batch ends with player-height captures and a dependency check.

## 5. Per-batch procedure

1. Inspect the district and its gameplay markers.
2. Move the old art folder contents into the backup hold.
3. Place new art around the untouched markers.
4. Check collision, grounding and clearance.
5. Capture aerial and player-height views.
6. Run a short Play check of nearby interactions.
7. Record defects and polish rows.

## 6. Decisions needed before Prompt B

1. Approve this art direction and Haven plan.
2. Approve custom-kit production.
3. Approve the arcade hall.
4. Decide whether any paid marketplace candidate may be purchased. Default is no.
5. Decide whether terrain materials may be recoloured later. Default is no.
