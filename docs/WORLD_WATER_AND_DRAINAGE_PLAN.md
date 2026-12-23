# WORLD WATER AND DRAINAGE PLAN

**Date:** 2026-12-22  
**Status:** Prompt 1 as-built after the geological rewrite and the Silvermere waterfall repair. Silvermere centre is about `(-868, -16)`. Water surface remains about Y 8.2. The Ironridge river stays in the channel beside the raised pass road. The Silvermere waterfall now runs from the north-west shelf through the left cave notch, down a wider cliff curtain, and into a splash crest on the lake.

Water is geography. Every body needs a basin, banks, depth profile, and a drainage reason.

---

## 1. Failed water to replace

Live Prompt 0 census found oval Haven/Silvermere/Ashen patches, trees in water, faceted banks, and no playable cave volumes. Those shapes are not reused.

---

## 2. Planned drainage

```text
Deepwood / Grove high ground
        |
        v
 Greenveil streams ---> Silvermere basin (planned water Y 8.2)
        |                      |
        |                      v
        |           south-west wet valley / outflow
        v
 optional short inlet fall from Deepwood if the drop is real

Ironridge ridge catchment
        |
        v
 pass river along Lower Pass / Old Mines (planned Y 8.4)
        |
        v
 south or east wet valley, never uphill

Haven shelf
        |
        v
 south cove (planned Y 8.2) for later dock / fish_haven_01

Library terrace catchment
        |
        v
 sheltered library pool, not a decorative puddle

Hollow Depths seep
        |
        v
 underground pool for spot_hollow_depths

Ashen fractured basin
        |
        v
 internally drained basin water for event / fishing
```

No stream runs uphill. Lakes occupy basins. Waterfalls need catchment, drop, and landing pool.

---

## 3. Planned bodies

| Feature | Planned centre | Target | Fishing IDs |
|---|---|---|---|
| Haven cove | `(18, -360)` | irregular south bite, later dock | `fish_haven_01` |
| Greenveil stream | `(-560, 80)` | shallow cut toward Silvermere | `fish_greenveil_01` |
| Silvermere | `(-820, -20)` | irregular ~420 × 340, coves, island shelf, wide cliff waterfall from the left cave notch into a splash plunge at about `(-986, 62)` | `spot_pond_*`, `fish_silvermere_01`, `fish_reed_01`, `fish_waterfall_01`, `fish_island_01`, `spot_lake_*` |
| Ironridge river | `(620, 140)` | readable pass stream, wider in the valley | `fish_ironridge_01` |
| Library pool | `(230, 2360)` | sheltered terrace pool | `fish_library_01` |
| Hollow Depths pool | `(0, 2620)` | underground pool | `fish_hollow_01` |
| Ruins hidden water | `(90, 2480)` | side seep | `fish_ruins_01` |
| Shattered Basin | `(0, 3460)` | fractured lowland, not a perfect oval | `fish_ashen_01`, `fish_basin_01`, `fish_starwater_01` |

---

## 4. Shoreline rules

- Irregular but controlled edges
- Shallow fishing shelves, deeper centres
- No bathtub walls or square cuts
- Banks gently sloped
- Underwater floor slopes smoothly
- Water meets terrain; no floating sheets
- Fishing Parts sit on reachable water after sculpt

---

## 5. Validation after sculpt

Measure water Y, bank slope, shoreline span, and confirm streams descend. Record results in `TERRAIN_QA_REPORT.md`. Recheck `FALL_Y = -18`.
