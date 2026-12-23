# CURRENT WORLD FAILURE REPORT — Forgotten Frontier

**Date:** 2026-12-22  
**Place:** Development `105526720975275`  
**Inspection:** Studio Edit, live MCP captures, raycast/grid measurements.  
**Play walk:** not re-run this prompt. Prior Play evidence remains TE-2026-12-22-ROUTE.

Screenshot persistence: MCP `screen_capture` images were inspected in-session. Named PNG/JPG files could not be written from that pipeline. Capture IDs below are the actual Studio views.

Evidence index: `docs/prompt0-forensic-screenshots/SCREENSHOT_INDEX.md`

---

## 1. Verdict

The current overworld is a connected Terrain island with temporary occupancy. It is walkable and still hosts live gameplay IDs. It does **not** meet the visual or geographic standard for Forgotten Frontier.

The failure is composition, scale, identity, and authored form. Relabelling checkpoints will not fix cloned houses, empty meadows, oval water, block ruins, or lollipop trees.

---

## 2. Measured current state

80-stud Terrain raycast grid, Y origin 250:

| Measure | Live value |
|---|---|
| Occupied samples | 1571 |
| Scan hit edges | x **-2560..2560**, z **-1800..4120** |
| Land/water height span | Y **4.0 .. 98.0** |
| Water hits | 46 |
| Dominant materials | Grass 501, LeafyGrass 310, Ground 265, Rock 208, Slate 201 |
| Spawn | `(0, 19.2, -70)` on Grass Y 18.7 |
| Plaza | Y 18.8 Grass |
| Silvermere sample `(-760, -80)` | Y 6.2 Water |
| Dungeon gate sample | Y 22.2 Ground |

The occupied scan reaching the probe limits means the bound box is still huge relative to dressed play space. Invisible walls sit near x `-1900/1880`, z `-700/4180`.

Art bounding boxes:

| Folder | Size X × Y × Z | Descendants |
|---|---|---|
| Haven | 472 × 50 × 530 | 1282 |
| Greenveil | 826 × 75 × 1021 | 1053 |
| Ironridge | 1013 × 58 × 447 | 516 |
| Ruins | **173** × 26 × 767 | 290 |
| Ashenwilds | 312 × 40 × 404 | 301 |
| Wayfarer | 167 × 24 × **749** | 100 |
| SanctumApproach | 98 × 17 × 114 | 56 |

Ruins remain a narrow corridor. Wayfarer art Z-span 749 means occupancy is stretched along the north road, not a compact 200 × 250 outpost.

Cave probes:

| Probe | Air voxels | Solid voxels | Reading |
|---|---:|---:|---|
| Old Mines `(720,20,180)` | 20 | 44 | Not a playable mine interior |
| Deep Veins | 0 | 80 | Solid fill |
| Rootbound | 16 | 48 | Not a passage volume |
| Hollow Depths | 0 | 80 | Solid fill |

Dungeon interior template remains **53 × 16.5 × 219** at about `z=8295`, far below the 500 × 700 planning range. That interior is not part of the overworld deletion allowlist.

---

## 3. Screenshot observations

| Capture ID | Camera | What is visibly wrong |
|---|---|---|
| `P0_TopDown_Overview` | `(0,2800,1100)` look `(0,20,1100)` | Island in ocean; large empty green; rectangular gray biome plates; oval lakes; straight pale cliff bands; occupancy as tiny clusters |
| `P0_Oblique_South` | `(0,420,-700)` look `(0,20,400)` | Flat grass basin; dark rock plate on the left; oval water on the right; occupancy scattered without town structure; white cliff strips |
| `P0_Hub_PlayerHeight` | `(0,24,-55)` look `(0,22,10)` | Identical cloned houses; neon-strip beacon; placeholder stalls; glass checkpoint slab; floating red cube; flat lawn; weak plaza |
| `P0_Haven_SouthCove` | `(0,28,-200)` look `(16,10,-400)` | Empty meadow to a simple water patch; one cloned house; primitive dock boards; no authored harbour |
| `P0_Greenveil_Ground` | `(-500,28,160)` look `(-620,24,220)` | Dark empty grass; stacked placeholder cubes; sparse repeated trees; one mound; no woodland density |
| `P0_Silvermere_Ground` | `(-700,20,-20)` look `(-780,8,-60)` | Camera inside foliage; trees standing in water; faceted pale bank; glass fishing discs; primitive dock |
| `P0_Ironridge_Ground` | `(450,32,60)` look `(720,30,180)` | Floating rock mesh; cloned house against a hard slate wall; placeholder cube; rope; weak mining identity |
| `P0_Wayfarer_Ground` | `(20,26,1180)` look `(20,22,1230)` | Two buildings on empty grass; primitive sign/lamp; no crossroads landform |
| `P0_Ruins_Ground` | `(0,30,2140)` look `(0,22,2300)` | White block walls and receding arches on gray ground; corridor composition; no ruin mass |
| `P0_Ashen_Ground` | `(20,22,3280)` look `(0,12,3500)` | Camera inside terrain/rock; lollipop trees; primitive boulders; gray void |
| `P0_DungeonGate_Ground` | `(0,28,3960)` look `(0,24,4020)` | Symmetric dark blocks, gold trim, white arch, two lamps; default-kit gate on flat gray ground |

---

## 4. Failure catalogue

| ID | Severity | Failure | Evidence |
|---|---|---|---|
| WF-01 | Critical | Hub reads as cloned kit houses on a lawn, not Frontier Haven | `P0_Hub_PlayerHeight`; 35 `House_Medieval` |
| WF-02 | Critical | Regions are occupancy clusters separated by empty grass | top-down and Greenveil/Wayfarer views |
| WF-03 | Critical | Ruins are a 173-stud white-block corridor | art box + `P0_Ruins_Ground` |
| WF-04 | Critical | Water is simple patches with faceted banks and trees in water | Silvermere / Haven cove views |
| WF-05 | High | Ashenwilds identity is lollipop trees and primitive rocks | `P0_Ashen_Ground` |
| WF-06 | High | Ironridge lacks a readable mountain town/mine composition; floating meshes | `P0_Ironridge_Ground` |
| WF-07 | High | Wayfarer's Rest is two buildings on a field, not a crossroads settlement | `P0_Wayfarer_Ground` |
| WF-08 | High | Dungeon approach is a symmetric block gate | `P0_DungeonGate_Ground` |
| WF-09 | High | No playable cave/mine volumes | voxel probes |
| WF-10 | High | Straight-line hub-to-dungeon 4060 studs / 254 s at WalkSpeed 16 | checkpoint distances |
| WF-11 | Medium | Placeholder gameplay cubes remain visible at player height | Greenveil / Ironridge / hub |
| WF-12 | Medium | Camera clipping into foliage, banks, and Ashen terrain | Silvermere / Ashen captures |
| WF-13 | Medium | Ambience anchors exist with no audio | 0 AudioPlayers |
| WF-14 | Medium | Event marker hardcoded to stale coordinates | EventService `(420,14,2100)` vs ground Y 46.6 |
| WF-15 | Medium | Kael scout catalog still at `z=2320` after Ashen moved north | `Npcs.luau` |
| WF-16 | Medium | Quest NPC visits and journal markers use catalog Y, often `4`, while live Haven ground is ~19 | `QuestService:_visitTick` / `_resolveMarkerPos` |

---

## 5. What still works and must not be thrown away

- One Terrain object and one spawn
- Compass order after later geography passes: Haven south/central, Greenveil west, Ironridge east, Wayfarer `z≈1220`, Ruins north, Ashenwilds farther north, dungeon gate `z≈4020`
- Live IDs for checkpoints, nodes, fishing spots, enemies, discoveries, shortcuts
- Server services that consume those IDs

Retain systems and IDs. Replace physical geography and occupancy.

---

## 6. Not claimed

- No new Play traversal timings were recorded this prompt.
- No mobile device capture was taken this prompt.
- Screenshots were inspected in Studio; they are not stored as project image files.
