# WORLD REBUILD SEQUENCE — Forgotten Frontier

**Status:** Owner approved Prompt A with footprint/travel-time overrides on 2026-12-22. Gate 1 Stage 1 is implemented and waiting for owner review. Hub dressing and region production remain blocked.  
**Date:** 2026-12-22  
**Place:** development only `105526720975275`. Do not publish.  
**Current world:** rejected. See `WORLD_FORENSIC_AUDIT.md`.

This sequence is deliberately gated. The failed Prompt 2 pass dressed a parking lot. The rebuild corrects geography first, then proves the hub, then builds one region at a time.

---

## Approval gates

| Gate | Owner decision | Blocks |
|---|---|---|
| A0 | Accept or revise this Prompt A pack | Any Studio world edit |
| A1 | Approve corrected macro map and footprints | Stage 2–3 terrain/region moves |
| A2 | Approve Haven street plan and style-proof block | Full hub and region dressing |
| A3 | Approve hub after 12 player-camera shots | Full region production |
| A4 | Approve each region before the next | Subsequent region |
| A5 | Approve paid asset purchases, if any | Any Robux spend |
| A6 | Approve backup/duplicate place | Destructive or bulk edits |

No purchase, publish, permission change, or live-data use is authorised.

---

## Stage 1 — Backup and isolated working copy

**Touch:** development place save / duplicate only. No art changes.  
**Do:** record current place version; create rollback save; optionally duplicate a working copy if the owner wants isolation.  
**Acceptance:** rollback ID recorded; connected place confirmed as development.  
**Screenshots:** current overview, spawn, hub top-down, one shot per region. Re-export named files; Prompt A could not persist MCP captures.  
**Rollback:** restore the recorded place version.  
**Gate:** A6.

Prompt 2 rollback remains version 72; Prompt 2 handoff save was version 88. Confirm the live version before Prompt B.

---

## Stage 2 — Correct macro geography and region footprints

**Touch:** `Workspace.Terrain` extents only as needed; `World.Art` region folders; checkpoint/node/NPC/discovery instances moved with IDs preserved.  
**Do:** implement approved centres, irregular footprints, and route graph from `WORLD_MASTERPLAN.md`.  
**Do not:** create a second world, duplicate spawn, or four equal pads.  
**Acceptance:** top-down matches approved map; Greenveil west, Ironridge east, Ruins central-north and wide, Ashen far-north, Wayfarer a crossroads; live IDs intact.  
**Screenshots:** top-down world; player-height at each entrance.  
**Rollback:** Stage 1 backup.  
**Gate:** A1 before starting; owner review of Gate 1 screenshots before Stage 3.

---

## Stage 3 — Terrain, elevation, natural transitions

**Touch:** Terrain materials/heights; water; region transition buffers.  
**Do:** Haven shelf, Greenveil slopes/stream, Silvermere banks, Ironridge ridge/switchbacks, ruins terrace, ashen basin, seal approach, dungeon landmark approach.  
**Acceptance:** Ironridge reads as a mountain; lakes have banks; ruins-ashen gap is an authored passage; no rectangular water pits.  
**Screenshots:** ridge silhouette, lake shore, basin, dungeon approach at player height.  
**Rollback:** Stage 1 backup.  
**Gate:** visual review before architecture.

---

## Stage 4 — Hub street plan and one complete town block

**Touch:** Haven terrain grade, streets, square, hall front, one stall, one varied house.  
**Do:** style-proof block from `HUB_MASTERPLAN.md`.  
**Acceptance:** street plan readable; no cloned-house row; player-camera proof shots.  
**Screenshots:** arrival, square, hall front, market edge, house, street.  
**Rollback:** Stage 1 or pre-hub save.  
**Gate:** A2.

---

## Stage 5 — Complete hub architecture and districts

**Touch:** all Haven districts; move live service markers with IDs.  
**Do:** Arrival Green, Square, Blacksmith Row, Market Lane, Hall, Storage, Training Yard, Dock, 3–5 varied homes, Town Exit.  
**Acceptance:** one town, readable skyline, services discoverable by architecture.  
**Screenshots (minimum 12):** arrival, square, forge exterior/interior, market, hall exterior/interior, storage, training yard, dock, residential lane, town exit, distant skyline.  
**Rollback:** pre-hub save.  
**Gate:** A3. Do not start full region dressing until the hub is accepted or the owner lists allowed exceptions.

---

## Stage 6 — Region terrain and landmark silhouettes

**Order:** Greenveil, Ironridge, Wayfarer, Ruins, Ashenwilds.  
**Touch:** one region at a time.  
**Acceptance:** region unmistakable from entrance; hero landmark visible.  
**Screenshots:** entrance, hero vista, centre reward.  
**Rollback:** pre-region save.  
**Gate:** A4 per region.

---

## Stage 7 — Region architecture and large structures

**Touch:** camps, mines, ruins, expedition structures, outpost, dungeon gate.  
**Acceptance:** each region has its own construction language.  
**Screenshots:** major and secondary landmarks.  
**Rollback:** pre-region save.

---

## Stage 8 — Curated foliage, rock, and water families

**Touch:** approved families only.  
**Acceptance:** no identical rows; no moss-ball geology; no water pits.  
**Screenshots:** gathering clearing, shore, ridge, grove.  
**Rollback:** pre-dressing save.

---

## Stage 9 — Intentional prop clusters and story beats

**Touch:** district and subarea clusters.  
**Acceptance:** every cluster has a use; walking lanes remain clear.  
**Screenshots:** one dressed cluster per district/subarea.  
**Rollback:** pre-prop save.

---

## Stage 10 — Lighting, atmosphere, decals, polish

**Touch:** Lighting, Atmosphere, lanterns, banners, signs.  
**Acceptance:** landmarks readable; ClockTime consistent Edit/Play; fog does not erase silhouettes.  
**Screenshots:** spawn, each entrance, night/lantern test if used.  
**Rollback:** pre-lighting save.

---

## Stage 11 — Route, collision, performance pass

**Touch:** paths, collision, streaming, light counts.  
**Tests:** walk every bible route; Silvermere path must not be blocked; dungeon gate visible from approach; mobile/device budget notes; interaction IDs still work.  
**Screenshots:** junctions, shortcuts, locked routes.  
**Rollback:** Stage 1 backup if the pass fails.

---

## Risks

| Risk | Mitigation |
|---|---|
| Moving markers breaks interactions | Keep IDs; move instances; regression walk |
| Terrain edits destroy graybox floors | Backup first; keep invisible collision until art is walkable |
| Paid kits bought without approval | Forbidden |
| Toolbox scripts | Inspect; strip; never run unknown scripts |
| Hub rebuilt before macro approval | Gate A1/A2 |
| Region dressing before hub proof | Gate A3 |
| Fog used to hide unfinished land | Landmark readability test |
| Stale pivots confuse future censuses | Reset pivots during rebuild |
| Prompt 3 UI marketplace spawn-open | Track KI-038 separately |

---

## Files and Studio areas

| Stage | Studio | Repo docs |
|---|---|---|
| 1 | place save / duplicate | TEST_EVIDENCE, this sequence |
| 2–3 | Terrain, World.Art, markers | WORLD_MASTERPLAN, defect register |
| 4–5 | Haven / Hub | HUB_MASTERPLAN, POLISH_UPDATE |
| 6–9 | one region folder at a time | REGION_DESIGN_SHEETS, CONTENT_ASSET_REGISTER |
| 10 | Lighting / Atmosphere | WORLD_ART_BIBLE |
| 11 | routes / collision | TEST_EVIDENCE, KNOWN_ISSUES |

Rojo `src/` should not be rewritten to solve art problems.

---

## What Prompt B must not do

- Start before owner review of Prompt A
- Delete the map or flatten terrain without approval
- Create duplicate regions or spawns
- Buy assets
- Publish
- Claim completion from object counts

---

## Owner decisions required now

1. Approve, revise, or reject the corrected macro layout and travel times.
2. Approve, revise, or reject the compact Haven street plan.
3. Choose asset strategy: custom kits first, or authorise specific paid tests. No purchase is requested as a default.
4. Authorise a development backup before any Prompt B edit.
5. Confirm live IDs stay.
6. Decide whether named screenshot re-export is required before Prompt B. This audit inspected the views but could not persist image files.
