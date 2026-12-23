# Frontier Haven Environment Design

**Status:** Live Frontier Haven is built in `Workspace.World.Art.Haven`. The owner is finished with the town for now and will return later. Coordinates in sections 2–6 are the original proposed plan. The live layout is recorded in section 9 and in `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`.  
**Terrain:** Locked. The town sits on the live shelf at about Y 23–26. The dock follows the live south cove.  
**Gameplay:** Live service markers and NPC catalog positions stay.

## 1. Town idea

Frontier Haven is a **magical frontier town built around the Waystone**. It is a working settlement: smiths, traders, adventurers, fishers and families. Streets are enclosed by frontages. The centre is open enough to gather. The edges fall away into gardens, yards and the wilderness.

Decision 116 requires a major magical landmark. The Waystone is that landmark. Its magic is a restrained teal seam, not a glowing tower.

## 2. Measured ground

| Zone | Approximate extent | Ground |
|---|---|---|
| Arrival approach | `x -30..30, z -140..-90` | Y 24–26 |
| Main town shelf | `x -100..110, z -90..110` | Y 23–26 |
| West shoulder | `x -140..-100` | Y 30–42 |
| North exit rise | `x -20..20, z 110..180` | Y 28 rising to 44 |
| South knoll | `z -140..-190` | Y 28–35 |
| Cove | `z ≈ -270` southward | Water Y 8.2 |
| Safe zone | `SafeZone_Hub (0, 68.6, -20)`, 480×90×580 | Covers the plan |

## 3. Dimensioned town plan

North is +Z. East is +X. Units are studs. A drawn plan is in `docs/phase2-rebuild-evidence/haven_proposed_plan.png`.

```text
                         N  wilderness road rising to Y 44
                                  |
                         +--------N GATE (0,112)--------+
                         |            |                  |
        TRAINING YARD    |       Store Lane      STORAGE HOUSE
        (-70, 66)        |            |            (62, 62)
             \           |            |              /
              \          |            |             /
     W ROAD --- BLACKSMITH ROW ---- SQUARE ---- MARKET LANE --- E ROAD
   (-120, 25)    (-72, 10)        (0, 4)        (76, 10)     (120, 12)
                      |           WAYSTONE            |
                      |            (0, 6)             |
        WEST HOMES    |      ADVENTURER'S HALL        EAST HOMES
        (-95, -22)    |        (0, -43) arcade        (97, -20)
                      |               |                   |
                 ARRIVAL GREEN (0, -80)                   |
                      |               |                   |
                 SOUTH GATEHOUSE (0, -112)          FISHER HOME
                                      |              (-28, -119)
                                   DOCK LANE
                                      |
                                 COVE DOCK (18, -360)
```

### Street hierarchy

| Street | Class | Width | Route |
|---|---|---:|---|
| Haven Way | Primary | 16 | `x = 0` from south gate `z -112` to north gate `z 112` |
| Central Square | Plaza | 64 × 56 | `x -32..32, z -22..34` |
| Forge Lane | Secondary | 12 | Square west mouth to forge yard `(-48, 8)` |
| Market Lane | Secondary | 12 | Square east mouth to `(100, 10)` |
| Store Lane | Tertiary | 10 | Square north-east to storage `(62, 50)` |
| Training Lane | Tertiary | 10 | Square north-west to training `(-60, 58)` |
| Dock Lane | Secondary | 12 | Arrival green south over the low gully to the cove |
| West Road | Exit | 14 | Leaves near `(-120, 25)` toward Greenveil |
| East Road | Exit | 14 | Leaves near `(120, 12)` toward Ironridge |
| Residential lanes | Tertiary | 8–10 | Front doors of the five homes |

Street surfaces are art paving laid just above terrain. Do not reshape terrain. Where terrain rises, use steps of 0.6–1 stud and retaining edges.

## 4. Skyline and focal points

**Skyline.** The Waystone is the highest civic point at 44. The forge chimney is second at about 34. Gatehouse towers sit at 28–32. The hall ridge is about 32. Houses stay 18–28. From the cove, the fish hut and south gatehouse lead up to the Waystone.

**Primary focal point.** Waystone of Haven.

**Secondary focal points.** South gatehouse, hall arcade, forge chimney and fire, market storefront, north gatehouse, dock landing.

### Sightlines

| From | Must see |
|---|---|
| Arrival | Hall arcade opening onto the Waystone |
| Square | Hall arcade south, forge west, market east, north gate north |
| Forge | Square and Waystone through Forge Lane |
| Market | Square and Waystone |
| Hall | Quest boards at the front, Waystone through the arcade |
| North exit | Waystone behind, wilderness road ahead |
| Dock | Fisher home and south gatehouse above |

## 5. Public and private space

- **Public:** square, Haven Way, market lane, arrival green, dock landing.
- **Semi-public:** forge yard, training yard, storage loading yard, hall interior.
- **Private:** house gardens behind low walls and hedges.

Frontages face the street. Facade rhythm alternates wall, door, window and porch every 8–14 studs. No two neighbouring houses share the same roof and footprint.

### Density

| Level | Where | Why |
|---|---|---|
| High | Square edges, Market Lane, forge yard | Services and social life |
| Medium | Residences, dock, storage yard, training perimeter | Lived-in edges |
| Low | Square centre, arrival green centre, training floor, exit roads | Movement and gathering |

## 6. Buildings

All footprints are width × depth in studs. Heights are above local ground.

### 6.1 South Arrival Gatehouse

| Field | Design |
|---|---|
| Role | Arrival threshold |
| Archetype | Gatehouse |
| Location | `(0, -112)` |
| Footprint | 28 × 10 |
| Height | Towers 26–30; opening 14 × 14 |
| Roof | Twin hipped slate caps on stone towers |
| Materials | Pale stone towers, timber gate leaves, iron bands |
| Foundation | Stone plinth stepping with the approach |
| Exterior | Carved frontier crest, two lanterns, travel notice |
| Interior | Tower ground rooms are closed. Passage is open |
| Doors / windows | Open passage on Haven Way. Arrow slits high |
| Approach | South road into Arrival Green |
| NPC / service | `npc_guide_mara (6, 24, -78)` waits inside the green |
| Props | Milestone, luggage cart, hitching rail |
| Lighting | Warm lanterns both sides of the opening |

Arrival Green around `SpawnLocation (0, 24.8, -80)` is a 36 × 24 lawn with a stone path, a welcome board and benches. The spawn decal is hidden under a dressed arrival stone without moving `SpawnLocation`.

### 6.2 Adventurer's Hall

| Field | Design |
|---|---|
| Role | Civic and quest hall |
| Archetype | Civic hall with arcade |
| Location | `(0, -43)` |
| Footprint | 40 × 26, split into two wings |
| Height | 30–34 to ridge |
| Roof | Long gable on each wing, slate, small bell cupola on the west wing |
| Materials | Pale stone ground floor, timber-framed plaster upper, gold civic trim |
| Foundation | Stone plinth with front steps |
| Exterior | Quest-board porch, banners, carved guild door |
| Interior | East wing: guild hall, map table, benches. West wing: archive alcove for Orin |
| Doors / windows | Side doors into each wing. Arcade is a 16-wide open passage on Haven Way |
| Approach | Haven Way through the arcade |
| NPC / service | `QuestBoard_PH (-8, -56)`, `ContractBoard_PH (8, -56)`, `Checkpoint_Hub (0, -40)`, `npc_archivist_orin (-10, -40)` |
| Props | Board porch, weapon rack, notice lantern |
| Lighting | Porch lanterns and warm interior lights |

The arcade keeps `Checkpoint_Hub` on the open lane and restores the view to the Waystone. Moving the hall off-axis is an owner alternative and is not the default.

### 6.3 Waystone of Haven

| Field | Design |
|---|---|
| Role | Signature magical landmark |
| Location | `(0, 6)` |
| Footprint | Plinth 14 × 14 |
| Height | 42–46 |
| Form | Stepped plinth, tapering carved monolith, iron lantern crown |
| Materials | Pale carved stone, dark iron, old roots |
| Magic | One vertical teal seam and three thin carved bands |
| Gameplay | `TownBeacon_PH` and `Discover_HubBeacon` remain inside the plinth |
| Neighbours | Old plaza tree at `(18, 14)`; founding stone at `(-16, 8)`; tutorial copper outcrop at `(-28, 24)` |
| Props | Four stone benches on the square rim, flower troughs, a well at `(14, -10)` |
| Lighting | Lantern crown and rim lanterns |

The square floor is one stone family with a darker border course. The centre 24-stud circle stays clear for gathering. `PartyGatherPad_PH (-18, -8)` is dressed as a meeting stone.

### 6.4 Blacksmith

| Field | Design |
|---|---|
| Role | Crafting district anchor |
| Archetype | Open-bay forge |
| Location | `(-70, 14)` |
| Footprint | 28 × 22 plus yard 16 × 18 to the east |
| Height | 22 to ridge; chimney 32–34 |
| Roof | Stone-and-timber gable with a lean-to over the yard |
| Materials | Dark stone base, soot-stained timber, slate roof |
| Foundation | Heavy stone plinth |
| Exterior | Open forge bays, tool wall, hoist |
| Interior | Hearth, anvil station, quench, ore bins, repair bench |
| Doors / windows | Two 10-wide bays face east. Loft window west |
| Approach | Forge Lane from the square |
| NPC / service | `ForgeAnvil_PH (-64, 14)` keeps child `Anvil`; `npc_smith_brann (-62, 8)`; apprentice `(-74, 4)` |
| Props | Coal pile, barrel quench, weapon rack, grindstone, scrap bin |
| Lighting | Hearth glow contained in the furnace; lanterns on posts |

A small charcoal store lean-to sits on the north side of the forge.

### 6.5 Market Lane

| Field | Market storefront | Produce stall | Goods stall | Curio stall |
|---|---|---|---|---|
| Role | Main shop | Food | Tools and cloth | Marketplace kiosk |
| Location | `(94, 16)` | `(64, 4)` | `(70, 20)` | `(80, 14)` |
| Footprint | 18 × 14 | 10 × 8 | 10 × 8 | 8 × 8 |
| Height | 22–26 | 9 | 10 | 11 |
| Roof | Gable with dormer | Red cloth awning | Blue striped awning | Small timber canopy |
| Materials | Plaster, timber, counter | Wood and cloth | Wood and cloth | Carved counter |
| Service | Market hall shop | `npc_merchant_lira (64, 6)` and `MerchantStall_PH (70, 6)` at its east end | — | `MarketKioskTalk_PH (78, 14)` |

Props: baskets, sacks, hanging goods, a handcart, price boards. The lane stays 12 wide.

### 6.6 Storage House

| Field | Design |
|---|---|
| Role | Bank and warehouse |
| Archetype | Warehouse |
| Location | `(62, 62)` |
| Footprint | 28 × 22 |
| Height | 24–28 |
| Roof | Steep gable, hoist beam on the south gable |
| Materials | Stone lower walls, heavy timber upper, iron-banded doors |
| Foundation | Raised stone loading plinth |
| Exterior | Loading doors, strongroom grille, ledger sign |
| Interior | Counter at the south door, shelves, locked chests |
| Doors / windows | Main door south toward Store Lane. High windows |
| Approach | Store Lane |
| NPC / service | `BankKioskTalk_PH (62, 50)` becomes the counter front; `npc_hobb_quartermaster (58, 58)` |
| Props | Crates, sacks, handcart, scale |
| Lighting | Door lantern and interior counter light |

### 6.7 Training Yard

| Field | Design |
|---|---|
| Role | Combat practice |
| Archetype | Training shed and yard |
| Location | Shed `(-80, 72)`; yard `(-68, 64)` |
| Footprint | Shed 18 × 14; yard 36 × 28 |
| Height | Shed 14–16 |
| Roof | Open-front lean-to |
| Materials | Timber shed, packed-earth yard, post-and-rail fence |
| Foundation | Stone footings |
| Exterior | Rack wall, target boards |
| Interior | Open shed with benches and equipment |
| Doors / windows | Open south face |
| Approach | Training Lane |
| NPC / service | `TestDummy (-68, 64)` repaired as a straw-and-timber dummy; `npc_rowan_instructor (-64, 60)` |
| Props | Two practice dummies, weapon rack, water trough, sand bags |
| Lighting | Yard lanterns at corners |

The yard floor stays clear.

### 6.8 North Gatehouse

| Field | Design |
|---|---|
| Role | Wilderness exit |
| Archetype | Gatehouse |
| Location | `(0, 112)` |
| Footprint | 26 × 10 |
| Height | 26–30 |
| Roof | Gable over the passage and one watch tower |
| Materials | Stone and timber |
| Foundation | Stepped plinth on the rising road |
| Exterior | Fingerpost to Greenveil, Ironridge and Wayfarer |
| Interior | Watch room closed or small open alcove |
| Doors / windows | 14-wide passage |
| Approach | Haven Way |
| NPC / service | `RegionGateMarker (0, 110)`; `npc_warden_rook (0, 96)`; guard `(10, 100)` |
| Props | Route signs, supply cart, lantern post |
| Lighting | Gate lanterns |

West and east exits are road gates in the city wall. This supersedes the earlier waypost-only exits. See section 6.8a.

### 6.8a City Wall and Road Gates

**Status:** Approved layout for the Frontier Haven enclosure.

The city wall is a straight stone circuit with beveled corners. It follows the same orthogonal bones as the streets.

| Piece | Location | Role |
|---|---|---|
| West wall | `x = -148` | Enclosure outside the west homes |
| East wall | `x = 158` | Enclosure outside the east homes |
| North wall | `z = 112` | Joins the existing north gatehouse |
| South wall | `z = -112` beside the south gatehouse, then south at about `x = -64` and `x = 56` to `z = -168` | Keeps Fisher and Net Loft inside and joins the existing south gatehouse |
| West gate, Greenveil | `(-148, 28)` | Road gate on Greenveil Road |
| East gate, Ironridge | `(158, 28)` | Road gate on Ironridge Road |
| North gate | `(0, 112)` | Existing civic gate, kept |
| South gate | `(0, -112)` | Existing arrival gatehouse, kept |

The dock, fish hut and pier stay outside the wall. Fisher home and Net Loft stay inside through a southern jog. Mockup: `docs/phase2-rebuild-evidence/haven_city_wall_plan.png`.

**Kit.** Modular stone bay about 12–14 studs high: plinth, coursed body, crenellated parapet and occasional buttress. Corner towers at the main turns. Gatehouses are twin stone towers with slate caps and an open passage. Materials match Haven: pale stone, dark timber, slate and warm lanterns.

**Hierarchy.** North and south gates are the civic gates. West and east gates are road gates of the same family. Passages stay open. No wall-walk.

### 6.9 Fishing waterfront

| Field | Design |
|---|---|
| Role | Fishing and shore life |
| Location | Shore landing near `(10, -255)`; pier to `HavenDock_PH (18, -360)` |
| Footprint | Landing 24 × 16; pier 8 wide |
| Height | Deck about 3 above water |
| Roof | Fish hut lean-to |
| Materials | Weathered timber, rope, stone shore edge |
| Foundation | Piles driven into the bed; stone landing on shore |
| Exterior | Net racks, drying fish, rowboat, crates |
| Interior | Fish hut workbench and storage |
| Doors / windows | Hut door faces the landing |
| Approach | Dock Lane from Arrival Green |
| NPC / service | `HavenDock_PH` |
| Props | Barrels, coils, baskets, lantern on the pier end |
| Lighting | Pier-end lantern and hut lantern |

Fish hut at `(34, -249)` is a raised waterfront hut, 16 × 14, height 14–16.

### 6.10 Residences

| Home | Archetype | Location | Footprint | Height | Roof | Yard |
|---|---|---|---|---|---|---|
| West Cottage | Cottage | `(-93, -36)` | 18 × 14 | 16–18 | Thatch gable | Herb garden, woodpile |
| West Townhouse | Townhouse | `(-100, -10)` | 14 × 16 | 24–28 | Steep slate, jetty | Small court, well bucket |
| East Longhouse | Longhouse | `(95, -34)` | 26 × 12 | 16–18 | Long gable, side shed | Vegetable rows, coop |
| East Plaster House | Merchant-house | `(99, -6)` | 18 × 16 | 22–24 | Hip roof, dormer | Bench, laundry line |
| Fisher Home | Waterfront cottage | `(-28, -119)` | 16 × 14 | 16–18 | Low gable, net loft | Nets, oars, rain barrel |

Each home has a stone plinth, one front door to its lane, recessed windows and a chimney. Interiors may be simple dressed rooms or closed if budget requires, but the door must read as a real entrance. No new NPC services are required.

### 6.11 Town services and social points

| Point | Location | Composition |
|---|---|---|
| Square well | `(14, -10)` | Stone well, bucket, bench |
| Meeting stone | `(-18, -8)` | Low carved seat over `PartyGatherPad_PH` |
| Bakehouse front | `(40, -28)` | Small oven frontage and bread board. Decorative social service only |
| Rest corner | `(-20, 30)` | Two benches under the square's north-west tree |
| Dock rest | `(6, -250)` | Bench and fish table |

## 7. Purposeful prop clusters

| District | Cluster |
|---|---|
| Arrival | Milestone, luggage cart, hitch rail, welcome board |
| Hall | Quest porch, banner pair, map-table interior |
| Square | Well, benches, flower troughs, old tree roots |
| Forge | Anvil bay, coal, quench, rack, grindstone |
| Market | Produce, goods, curio counter, handcart |
| Storage | Loading crates, scale, hoist |
| Training | Dummies, racks, trough |
| Homes | Garden, woodpile, laundry, coop |
| Dock | Nets, boat, barrels, drying rack |
| Gates | Signs, lanterns, supply cart |

## 8. What stays untouched

Terrain, `SpawnLocation`, all `World.Hub` markers, checkpoints, safe zones, resource nodes, discoveries and NPC catalog positions. The new art is built around them.

## 9. Live town as of 2026-12-23

The owner is finished with the town for now and will be back. Do not rebuild Haven unless asked.

| Live piece | Approximate centre |
|---|---|
| Central square | `(0, 6)` |
| Waystone | `(0, 6)` |
| Adventurer's Hall | `(0, -43)` |
| Blacksmith | `(-84, 4)` |
| Market storefront | `(116, 2)` |
| Baker front | `(78, -16)` |
| Produce, goods and curio stalls | `(60, 14)`, `(78, 14)`, `(96, 14)` |
| Storage house | `(62, 64)` |
| Training shed | `(-94, 84)` |
| West cottage | `(-119, -58)` |
| West townhouse | `(-127, -18)` |
| East longhouse | `(134, -54)` |
| East plaster house | `(137, -24)` |
| Fisher home | `(-42, -140)` |
| Net Loft | `(32, -142)` |
| South gatehouse | `(0, -112)` |
| North gatehouse | `(0, 112)` |
| West Greenveil gate | `(-148, 28)` |
| East Ironridge gate | `(158, 28)` |

Greenveil Road and Ironridge Road run along `z = 28`. Main roads are cobble with bands. Door walks are limestone flags. The market court is a slate checker. The square has a limestone inlay.

The perimeter foliage pass was undone. Do not restore it unless the owner asks.

## 10. Owner choices

1. Approve the arcade hall, or ask for an offset hall that would move the quest boards.
2. Approve whether house interiors are walkable.
3. Approve custom-kit production before Prompt B.
