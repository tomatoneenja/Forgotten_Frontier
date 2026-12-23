# WORLD GEOGRAPHY MASTERPLAN — Terrain production

**Status:** Stage 2 plan for the terrain-only rebuild. Owner locks: Wayfarer's Rest stays at `z≈1220`; landmass becomes irregular inside the planning envelope.  
**Date:** 2026-12-22  
**Coordinate system:** +X east, +Z north, +Y up. Haven origin.  
**WalkSpeed:** 16 studs/s.  
**Diagram:** `docs/terrain-screenshots/geography_plan_stage2.png` — planning drawing, not a Studio capture.

This plan supersedes the stale `z≈1900` diagram in `docs/WORLD_MASTERPLAN.md` for terrain work. Live IDs stay.

---

## 1. Envelope

| Item | Value |
|---|---|
| Target planning range | 3500–4500 wide, 3000–4000 deep, irregular |
| Proposed playable landmass | about **x -1900..1900** (3800) by **z -700..4160** (4860) |
| Why depth exceeds 4000 | Live north-south route Z is already dungeon gate `z=4020`. Compressing Z would move every north marker and break travel-time locks. Unused south/east/west hinterland is removed instead. |
| Current as-built bounds | x ±2700, z -1200..4200 |
| Proposed bounds | follow the irregular land edge, with cliff/coast collision rather than a 5400-stud rectangle |

Deviation: playable depth stays about 4860 studs so Haven, Wayfarer, Ruins, Ashenwilds, and the dungeon gate keep their current Z. Width tightens from 5400 to about 3800.

---

## 2. Top-down intent

North is +Z.

```text
                         N (+Z)
                         ^
                    Dungeon Gate z≈4020
                         |
                 Shattered Basin z≈3600
                         |
              ASHENWILDS  caves W / grove E
                         |
                 Seal approach z≈2960
                         |
        Rootbound ---- RUINS ---- repaired crossing
        hidden W     z≈2500      E to Ironridge
                         |
                 WAYFARER z≈1220
                    /          \
     GREENVEIL west              IRONRIDGE east
     Silvermere SW  Grove NW     mines / ridge
                   \            /
                     HAVEN
                   plaza (0,0)
                   cove south z≈-470
```

---

## 3. Region and subarea footprints

Footprints are irregular playable masses, not build rectangles.

| Area | Centre | Approx footprint | Elevation band |
|---|---|---|---|
| Frontier Haven | `(0, -20)` | 450 × 550 shelf, irregular shoulders | Y 14–28 |
| Greenveil Outerwood | `(-520, 180)` | within west mass | Y 12–28 |
| Deepwood | `(-740, 380)` | within west mass | Y 16–40 |
| Silvermere Lake | `(-760, -80)` | irregular basin ~380 × 320 | water Y 6.2; banks Y 8–18 |
| Ancient Grove | `(-900, 520)` | sheltered NW bowl | Y 18–36 |
| Ironridge Lower Pass | `(520, 80)` | within east mass | Y 16–32 |
| Old Mines | `(720, 180)` | cut basin + cave mouths | Y 16–36 |
| Upper Ridge | `(920, 520)` | ridge / overlook | Y 48–90 |
| Deep Veins | `(780, 40)` | lower cave bowl | Y 8–24 |
| Wayfarer's Rest | `(20, 1220)` | 200 × 250 saddle | Y 16–24 |
| Broken Causeway | `(0, 2140)` | eroded approach | Y 14–28 |
| Sunken Temple | `(-180, 2500)` | irregular sunken basin | Y 8–22 |
| Forgotten Library | `(180, 2520)` | terrace | Y 18–30 |
| Hollow Depths | `(0, 2780)` | cave descent | Y 4–18 |
| Ashen Trail | `(20, 3120)` | dry approach | Y 14–28 |
| Ember Caves | `(-180, 3380)` | cave system | Y 8–22 |
| Cindered Grove | `(180, 3420)` | fractured bowl | Y 14–26 |
| Shattered Basin | `(0, 3600)` | event basin | floor Y 8–16; rim Y 20–36 |
| Dungeon gate | `(0, 4020)` | north terminus | Y 16–24 |
| Hollow Sanctum | instance `(0, 80, 8200)` | toward 500 × 700 | interior floors |

---

## 4. Geographic rationale

- Haven sits in a sheltered south-central shelf with a south cove.
- Greenveil is a west/northwest woodland mass with a real lake basin, not a green plate.
- Ironridge is the east mountain mass and the world's high silhouette.
- Wayfarer is a saddle at the meeting of the two side spines.
- Ruins occupy eroded central-north upland, wider than the current white kit corridor.
- Ashenwilds is a far-north fractured frontier, not a grey recolour of the same plate.
- Region edges follow ridges, valleys, water, and slope changes.

---

## 5. Routes

Keep Content Bible route IDs and unlocks. Primary spines wind; they do not stamp straight corridors.

| Route | Path intent | Unlock |
|---|---|---|
| Haven–Greenveil | west shelf into Outerwood | Open |
| Haven–Ironridge | east shelf into Lower Pass | Open |
| Greenveil–Wayfarer | north-east woodland spine | Early milestone |
| Ironridge–Wayfarer | north-west mountain spine | Open |
| Wayfarer–Ruins | north valley, no longer a straight runway | Story |
| Greenveil–Ruins | Rootbound hidden passage | Discover from Ruins |
| Ironridge–Ruins | repaired crossing landform | Repair quest |
| Ruins–Ashenwilds | sealed northern passage | Seal quest |
| Ashenwilds–dungeon | basin to north gate | Dungeon intro |

---

## 6. Sightlines

- Haven arrival should reveal the plaza shelf and the west/east exits.
- Greenveil trail should reveal Silvermere water and later the Grove bowl.
- Ironridge Lower Pass should reveal the ridge silhouette.
- Wayfarer should show three readable mouths: west, east, north.
- Ruins approach should reveal eroded upland, then the sunken basin.
- Ashen Trail should open and close sightlines toward the basin and north gate.

---

## 7. What changes from current as-built

- Remove rectangular island and unused hinterland.
- Keep live marker Z/X near current route-revision positions unless a marker is buried or floating after sculpt.
- Expand Silvermere and replace oval ponds.
- Add cave volumes.
- Widen Ruins playable mass.
- Tighten bounds to the new land edge.
