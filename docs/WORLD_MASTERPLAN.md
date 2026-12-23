# WORLD MASTERPLAN — Forgotten Frontier

**Status:** Accepted Prompt 1 geography, now dressed by Prompt 2. Compact Frontier Haven sits on the south shelf. Region centres stay. Development place save **199**.  
**Date:** 2026-12-22  
**Authority:** v5 Prompt 1. Content Bible §2 names. Live IDs stay.  
**Coordinate system:** +X east, +Z north, +Y up. Haven origin.  
**WalkSpeed:** 16 studs/s. No sprint constant exists in `src`.  
**Diagram:** `docs/terrain-screenshots/geography_plan_prompt1.png` — planning drawing, not a Studio capture.  
**Rollback if later sculpt starts:** place versions **140** / **141**. Do not publish.

This plan replaces the failed Gate 1 / route-revision geography. Footprints are irregular playable masses, not rectangles to fill.

---

## 1. Envelope and deviations

| Item | Value |
|---|---|
| Planning range | 3500–4500 wide × 3000–4000 deep |
| Planned landmass | about **x -1580..1540** (~3120 playable width) inside a **~3900** coastal envelope; **z -620..3920** (~4540 depth) |
| Width | Within range once ocean/cliff shoulders are included |
| Depth deviation | Depth exceeds 4000 so Haven, a winding 2–3 min Wayfarer approach, an 800×850 Ruins mass, a 750×900 Ashen mass, and the dungeon approach can exist without a straight empty corridor |
| Hollow Sanctum | Separate instance, **500 × 700**, origin kept at `(0, 80, 8200)` |

Compass stays: Haven south/central; Greenveil west/northwest; Ironridge east; Ruins central-north; Ashenwilds far north; Wayfarer's Rest as the wilderness saddle; Hollow Sanctum separate.

---

## 2. Top-down diagram

North is +Z, up the page. Origin `+` is Haven plaza.

```text
                         N (+Z)
                         ^
                    [Dungeon Gate]
                     (20, 3720)
                         |
                 [Shattered Basin]
                     (0, 3460)
                         |
              ASHENWILDS  caves W / grove E
                     (0, 3240)
                         |
                 [Hollow Depths / Seal]
                     (0, 2620)
                         |
        Rootbound ---- RUINS 800x850 ---- repaired bridge
        hidden W     (0, 2360)         E from Upper Ridge
                         |
                 WAYFARER'S REST
                 saddle (60, 1680)
                    /          \
                   /            \
     GREENVEIL west              IRONRIDGE east
     Silvermere SW               ridge NE / mines
     Grove NW                    Deep Veins bowl
                   \            /
                    \          /
                     HAVEN
                   plaza (0, 0)
                   dock south (18, -360)
                   spawn (0, -80)
                         |
                      S (-Z)
```

---

## 3. Area table

| Area | Centre | Planning mass | Elevation band | Adjacent travel target |
|---|---|---|---|---|
| Frontier Haven | `(0, -30)` | ~450 × 550 irregular shelf | Y 16–22 land; cove Y 8 | cross Haven 30–60 s |
| Outerwood | `(-460, 140)` | within Greenveil 800 × 1000 | Y 16–22 | Haven 30–60 s |
| Deepwood | `(-780, 420)` | within Greenveil | Y 18–28 | 1–2 min trail |
| Silvermere Lake | `(-820, -20)` | irregular basin ~420 × 340 | water Y 8; banks 10–14 | Outerwood trail |
| Ancient Grove | `(-1040, 680)` | within Greenveil NW | Y 18–24 bowl | Deepwood trail |
| Lower Pass | `(460, 100)` | within Ironridge 850 × 1000 | Y 18–26 | Haven 30–60 s |
| Old Mines | `(700, 220)` | cut shelves | Y 12–20 | Lower Pass |
| Upper Ridge | `(980, 520)` | ridgeline / overlook | Y 48–62 walk; peaks 95–120 | switchbacks |
| Deep Veins | `(860, 40)` | enclosed bowl / caves | Y 8–14 | Mines |
| Wayfarer's Rest | `(60, 1680)` | ~200 × 250 saddle | Y 20–24 | Haven 2–3 min via either spine |
| Broken Causeway | `(20, 2140)` | ravine approach | Y 18–22 | Wayfarer |
| Sunken Temple | `(-240, 2340)` | irregular eroded basin | Y 10–16 | Causeway |
| Forgotten Library | `(260, 2380)` | elevated terrace | Y 20–24 | Causeway / Temple |
| Hollow Depths | `(0, 2620)` | connected cleft / chambers | Y 8–14 | Temple / Library |
| Ashen Trail | `(20, 2920)` | dry approach | Y 16–20 | Seal quest |
| Ember Caves | `(-220, 3180)` | volcanic chambers | Y 10–14 | Trail |
| Cindered Grove | `(240, 3220)` | scorched basin / landform | Y 14–18 | Trail |
| Shattered Basin | `(0, 3460)` | event arena bowl | Y 10–14 | Trail |
| Dungeon gate | `(20, 3720)` | north rise | Y 16–20 | Basin 45–75 s |
| Hollow Sanctum | instance `(0, 80, 8200)` | 500 × 700 | interior floors ~Y 80 | separate |

Live folder/ID names stay even where Content Bible display names differ: `checkpoint_softwood` remains Softwood Verge / Outerwood; `lanternmere` remains Silvermere; `copperdeep` remains Lower Pass; `oldwatch` remains Ruins / Oldwatch Gate.

---

## 4. Route graph

```text
Haven --open--> Outerwood --open--> Deepwood --milestone--> Wayfarer's Rest
Haven --open--> Lower Pass --open--> Wayfarer's Rest
Wayfarer's Rest --story--> Broken Causeway --> Temple / Library --> Hollow Depths
Deepwood / Grove --hidden--> Ruins          [Rootbound Passage]
Upper Ridge --repair--> Ruins               [Repaired Bridge]
Hollow Depths --seal quest--> Ashen Trail --> Basin --> Dungeon Gate
```

Primary roads 18–28 studs, regional trails 12–18, optional trails 8–12. Junctions and encounter shelves widen. Switchbacks on Ironridge. No huge vertical ramps.

Haven to Wayfarer's Rest uses either regional spine, planned ~2440–2470 studs / ~2.5 min at walk 16. Haven to Ashen Trail uses Wayfarer + Ruins, planned ~3.5–5 min after sculpt winding. Do not pad with empty distance.

---

## 5. Hollow Sanctum instance plan

Keep `interiorOrigin = (0, 80, 8200)` so the instance stays isolated from the overworld north bound at `z≈3920`.

Rebuild later in Prompt 1 Phase E, after terrain gates, toward **500 × 700**:

| Chamber | Role | Approx local size | Keep names |
|---|---|---|---|
| `room_entrance` | arrival / safe | 140 × 90, with a west alcove | `spawn_player`, `Safe_Entrance` |
| `hall_a` | first passage, not a thin box | 70 × 60, slight west offset | `door_hall_a` |
| `room_slimes` | first combat | 240 × 130, side pocket | `spawn_slime_1..6` |
| `hall_b` | journal passage | 70 × 60 | `door_hall_b`, `journal_sealed_watch` |
| `room_mixed` | miniboss-scale mixed fight | 280 × 150, east spur | `spawn_bandit_*`, `spawn_boar_*`, `door_boss_gate` |
| `room_boss` | final arena | 420 × 200, irregular rather than a rectangle if Parts allow | `spawn_boss`, `door_reward` |
| `room_reward` | chest / exit | 160 × 90 | `dungeon_reward_chest`, `dungeon_exit` |

Camera fit: passages ≥ 14 studs wide and ≥ 16 studs high. Combat currently starts at `Z > origin.Z + 16`; keep the player spawn south of that plane unless Phase E replaces the check with an entrance-volume test.

---

## 6. Live ID rule

- Keep every checkpoint, node, fishing, enemy, discovery, NPC, shortcut, forge, merchant, bank, market, and dungeon-gate ID.
- Planned XYZ values are in `WORLD_LOCATION_MANIFEST.csv`. Y values are targets and will be reseated after sculpt.
- Quest NPC visits read catalog Y, so `Npcs.luau` x/y/z must be updated with the new ground.
- `chop_heartwood_01` moves from the live Greenveil Grove coordinate to Cindered Grove, matching Content Bible Tier IV timber. The ID stays.
- `npc_kael_scout` moves to the Broken Causeway, matching the Ruins story location. The ID stays.
- Do not create a second spawn or duplicate regions.
- Unknown objects stay: `Development.Blockout`, `Hub.SpawnPlaza`, `Hub.HubGround`, `Hub.PartyGatherPad_PH`, `TrainingYard.TestDummy`.

---

## 7. What this package does not do

- No Studio deletion, Terrain rewrite, or interior rebuild.
- No dressing, buildings, foliage, props, NPCs, or nodes placed in the live place.
- Macro sculpt starts only after this geography package is approved.
