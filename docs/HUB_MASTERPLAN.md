# HUB MASTERPLAN — Frontier Haven

**Status:** Owner approved Prompt A district logic, but Haven footprint is now `450 × 550`. Gate 1 moved Haven occupancy onto the smaller shelf. Street-plan dressing stays blocked until Gate 1 review.  
**Date:** 2026-12-22  
**Current state:** Haven is a walkable `450 × 550` graybox shelf with leftover Prompt 2 services, cloned houses, a part beacon, and a reshaped south cove. Architecture rebuild has not started.

Frontier Haven must become one town. The first proof is one complete dressed block, not ten isolated stations.

---

## 1. Town idea

Warm frontier town on a gentle south-facing shelf. Arrival from the south road. Civic square in the centre. Services on a main street. Dock on the south water. Wilderness exits west, east, and north.

**Skyline, south to north:** dock masts/posts → varied roofs → hall gable + forge chimney → square landmark → north gatehouse.

**Central focal point:** old town tree **or** carved frontier monument in the square. Decision 116 identity stays; the current cylinder is not the final mesh.

**Secondary anchors:**

1. Adventurer's Hall gable and banner
2. Blacksmith chimney and forge glow
3. North gatehouse / wilderness sign
4. Optional fourth: dock lantern and fishing hut

---

## 2. Street plan

Proposed compact footprint ≈ 240 W × 280 D, including dock. Coordinates are design targets.

```text
                         N wilderness exit
                         [Gatehouse z≈110]
                               |
                     Town Exit / north street
                               |
     Training Yard ---- MAIN STREET ---- Storage House
     (west-north)         |  |           (east-north)
                          |  |
     Blacksmith Row -- TOWN SQUARE -- Market Lane
     (west)            landmark         (east)
                          |  |
                   Adventurer's Hall
                     (south of square)
                          |
     Residential     Arrival Green      Residential
     west edge         spawn z≈-90       east edge
                          |
                     Fishing Dock
                     z≈-180 to -220
                         S water
```

- **Primary arrival:** south gate / Arrival Green, spawn near `(0, -90)`.
- **Square:** `(0, 0)`, 56–72 studs across, landmark offset from the walking cross so the camera is not trapped.
- **Main street:** north-south, 16 studs wide, square to gate.
- **Secondary lanes:** 10–12 studs to yards, dock, training, residences.
- **West wilderness road:** leaves near `(-110, 40)` toward Greenveil.
- **East wilderness road:** leaves near `(110, 40)` toward Ironridge.

Current live services at `x=±222` are graybox leftovers and sit outside this compact plan. Live interact IDs stay; positions move only after approval.

---

## 3. Player flow

1. Spawn on Arrival Green, see square landmark and hall roof.
2. Tutorial guide / notice board at the green.
3. Square for orientation.
4. West to forge, east to market, north to storage/training/exit, south to hall then dock.
5. Wilderness departure is visible from the square as a gate, not a road vanishing into fog.

Walking spawn → square: ~8–12 s. Square → any service: ≤ 12 s. Square → dock: ~12–18 s. Square → north gate: ~10–15 s.

---

## 4. District sheets

### 4.1 South Gate / Arrival Green

| Item | Plan |
|---|---|
| Footprint | 70 × 50 around `(0, -90)` |
| Entry / exit | south road in; north to square |
| Sightline | landmark and hall roof |
| Flow | arrive, read welcome, walk north |
| Buildings | small gate piers / timber arch, 14–18 high; no full castle |
| Props | carts, crates, lanterns, welcome sign, two guard posts |
| NPCs | tutorial guide, two guards |
| Memorable detail | first banner pair and a cart facing the square |

### 4.2 Town Square

| Item | Plan |
|---|---|
| Footprint | 64 × 64 at origin |
| Entry / exit | four streets |
| Sightline | landmark from every district mouth |
| Flow | cross, pause, choose a street |
| Buildings | none in the middle; hall closes the south side |
| Props | benches, notice board, planters, banners, well or fountain |
| NPCs | ambient townsfolk, courier |
| Memorable detail | old tree roots in paving, or carved monument with teal inlay |

### 4.3 Blacksmith Row

| Item | Plan |
|---|---|
| Footprint | 56 × 48 centred near `(-70, 10)` |
| Entry / exit | east to square; west lane to residences |
| Sightline | chimney from square |
| Flow | Bram, forge, anvil, racks |
| Buildings | open forge 28 × 24, 22–28 high with chimney; lean-to store |
| Props | anvil, quench trough, fuel, ingots, tools, slag bucket |
| NPCs | Bram Ironhand; Nessa may use a supply shed nearby |
| Memorable detail | warm forge mouth visible from the street |

Current brown box at `(-222, -18)` is not this district.

### 4.4 Market Lane

| Item | Plan |
|---|---|
| Footprint | 56 × 52 centred near `(70, 8)` |
| Entry / exit | west to square |
| Sightline | coloured awnings |
| Flow | Pella, stalls, marketplace terminal as a dressed counter |
| Buildings | 3 distinct stalls, not cloned houses |
| Props | produce, barrels, hanging signs, sacks |
| NPCs | Pella Moss |
| Memorable detail | one striped awning and a hanging basket sign |

Current east `House_Medieval` overlapping `MerchantHall_PH` must be separated.

### 4.5 Adventurer's Hall

| Item | Plan |
|---|---|
| Footprint | 44 × 36 centred near `(0, -42)` |
| Entry / exit | north to square; south lane toward dock |
| Sightline | largest civic roof after the landmark |
| Flow | Elara, quest board, map wall |
| Buildings | hall 36 × 28, 30–38 high |
| Props | benches, trophy board, travel packs, lanterns |
| NPCs | Elara Venn; Lyra Quill until Library unlock |
| Memorable detail | map wall visible through the open door |

### 4.6 Storage House

| Item | Plan |
|---|---|
| Footprint | 36 × 32 near `(62, 62)` |
| Entry / exit | south to main street |
| Sightline | stout storehouse roof |
| Flow | Hobb, shelves, labelled crates |
| Buildings | warehouse 28 × 24, 20–24 high |
| Props | crate rows, handcart, ledger desk, rope |
| NPCs | Hobb Wren |
| Memorable detail | numbered crate wall |

### 4.7 Training Yard

| Item | Plan |
|---|---|
| Footprint | 48 × 44 near `(-68, 64)` |
| Entry / exit | east to main street |
| Sightline | fence and instructor canopy |
| Flow | Rowan, dummies, targets |
| Buildings | open shed 16 × 12 |
| Props | dummies, targets, weapon rack, scuffed ground |
| NPCs | Rowan Hale |
| Memorable detail | packed-earth ring with a single banner |

Current dummies at `(-208, -40)` sit beside the smithy and are not a yard.

### 4.8 Fishing Dock

| Item | Plan |
|---|---|
| Footprint | shore + pier near `(8, -200)` |
| Entry / exit | north path from hall / square |
| Sightline | water, posts, hut |
| Flow | Mira, beginner spots, journal |
| Buildings | fishing hut 16 × 14 |
| Props | nets, baskets, barrels, boat, rope, lantern |
| NPCs | Mira Tide; dock worker |
| Memorable detail | boat at the pier end and reed edge |

Current dock at `z≈-300 to -330` is too far on an oversized hub and sits on a rectangular pit.

### 4.9 Residential Edge

Five distinct homes, not clones:

| Home | Footprint | Height | Character |
|---|---|---|---|
| R1 west cottage | 18 × 22 | 18 | low thatch/slate mix, garden |
| R2 west two-storey | 20 × 24 | 26 | jettied timber, laundry line |
| R3 east longhouse-lite | 24 × 18 | 20 | woodpile and fence |
| R4 east plaster house | 18 × 20 | 22 | flower boxes |
| R5 south-west fisher home | 16 × 20 | 18 | nets and small yard |

Yards 8–12 studs deep. Fences, gardens, woodpiles. No identical roof rhythm.

### 4.10 Town Exit

| Item | Plan |
|---|---|
| Footprint | 40 × 36 at `(0, 110)` |
| Entry / exit | south from street; north to Wayfarer road; west/east spurs already taken earlier |
| Sightline | gate frames the first wilderness landmark |
| Flow | leave town, read signs |
| Buildings | gatehouse 20 × 16, 22–26 high |
| Props | fingerpost, banners, guard kit, road surface change |
| NPCs | gate guard |
| Memorable detail | view through the gate to Wayfarer smoke or a distant ridge/canopy |

---

## 5. Dressing rules for the hub

- Square: social cluster, not a prop explosion.
- Forge: work cluster only at the smithy.
- Market: goods on stalls, not on the plaza.
- Dock: maritime cluster only at water.
- Residences: domestic clusters in yards.
- Keep 14–18 stud streets clear.
- No yellow-cube lanterns as final lighting.
- No random barrels in the walking cross.

---

## 6. Style-proof block

Before dressing the whole town, build **one complete block**:

- Square edge + Adventurer's Hall front + one market stall + one varied house + street paving + lanterns + sign.

Acceptance: 12 player-camera shots listed in `WORLD_REBUILD_SEQUENCE.md`. Owner must accept this proof before full hub or region dressing.

---

## 7. Live systems to preserve

Keep spawn identity, storage, marketplace, forge, quest board, fishing, training, NPCs, and safe-zone rules. Move their Studio instances with the approved plan. Do not create duplicate services.
