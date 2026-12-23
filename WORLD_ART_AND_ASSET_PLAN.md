# World Art and Asset Plan — Forgotten Frontier

**Date:** 2026-12-22  
**Prompt:** 0 plan for Prompt 2 execution  
**Place:** Forgotten Frontier — Development `105526720975275`  
**Art lock:** `FORGOTTEN_FRONTIER_ART_DIRECTION_BIBLE.md`

Prompt 0 did not import, buy, or place assets. This is the sourcing and dressing plan.

---

## 1. Current world evidence

Inspected 2026-12-22, Studio Edit + one Play Solo HUD capture.

| Observation | Evidence |
|-------------|----------|
| Graybox Part world | 3,548 BaseParts, 0 MeshParts, 3,887 World descendants |
| GrayboxDecor dominates cost | 3,336 descendants |
| SoftwoodVerge / Lanternmere folders | Empty; dressing lives in GrayboxDecor |
| Copperdeep | 250 descendants; mineshaft graybox readable as slate blocks |
| Hub | Part buildings, cyan beacon shaft, Part trees, lantern Parts |
| Outpost / dungeon approach | Straight gray road, Part gate, floating Part, brown shed |
| Lighting | Clock 14.5, Brightness 3, FogEnd 100000, Bloom Intensity 1 |
| Audio | 0 Workspace Sounds |
| StreamingEnabled | true |
| Kits | `ServerStorage.Templates.Kits.Hub` and `.Dungeon` are Parts |
| Creator Store universe inventory | 0 models |
| First Creator Store searches | Free “stylized medieval town kit” / “stylized fantasy trees forest” returned mismatched junk (islands, voxel glow trees, unnamed houses). **No candidate accepted.** |

Screenshots captured: hub spawn, high overview, Softwood, Lanternmere, Copperdeep, Oldwatch, outpost/dungeon approach, Play HUD.

The world is a playable graybox with readable skill spokes. It is not yet a coherent fantasy MMO place.

---

## 2. Layout decision (must not be silently chosen)

**Conflict WC-1:** Bible compass layout vs current skill-spoke layout.

Prompt 2 default if owner does not reorient the map:
- Keep routes, checkpoints, spawn, and region folders.
- Apply bible **identities** onto current spokes: Softwood→Greenveil, Copperdeep→Ironridge, Oldwatch→Ruins, Lanternmere→Silvermere fishing water.
- Build Ashenwilds as the missing dressed endgame on the north approach / unused frontier, without adding a fifth major subarea.
- Do not rotate the whole island.

If the owner wants bible geography (Haven south, Greenveil west, Ironridge east, Ruins north, Ash far north), that is a world-layout change and needs explicit approval before Prompt 2 moves regions.

---

## 3. Composition before detail

For hub, each region, outpost, dungeon, and event:
1. Keep current entry, main path, checkpoint, and return route.  
2. Establish first view, next landmark, destination, optional branch.  
3. Dress foreground / midground / background.  
4. Give each region a hero silhouette.  
5. Place nodes in clearings, not on the road centre.  
6. Hand-place heroes; procedural scatter only for distant background.

---

## 4. Region plans

### Frontier Haven
Dress existing 800 hub. Keep spawn south of beacon. Convert Part shells into timber/stone district buildings. Required neighbourhoods: arrival, square, smithing, market, hall, storage, training, dock, homes, exit. Beacon stays the magical landmark; replace neon shaft with crafted teal/gold fixture.

### Greenveil / Softwood
Replace identical Part trees with a small tree family (oak, birch, sapling, elder). Add Outerwood clearing, Deepwood trail, grove hero tree. Fishing water: either dress Lanternmere as Silvermere or add a Greenveil lake after WC-1.

### Ironridge / Copperdeep
Keep mineshaft volume. Add strata cliffs, timber supports, carts, lanterns, lift readability. Upper ridge overlook toward ruins if the current geography allows a sightline.

### Ruins / Oldwatch
Unify masonry. Add causeway, temple, library, depths as districts parented to Oldwatch. One civilisation language.

### Ashenwilds
New dressing: ash trail, ember caves, cindered grove, shattered basin. Event ground currently sits at `(420, 14, 2100)` near Oldwatch; move presentation only if routes stay valid.

### Wayfarer’s Rest
Small refuge on current outpost pad.

### Hollow Sanctum
Keep instance origin and lifecycle. Replace Part rooms with dungeon kit. Entrance gate should foreshadow the interior.

---

## 5. Asset strategy by family

| Family | Decision | Why |
|--------|----------|-----|
| Hub architecture | Prefer one coherent free kit **or** original Studio modular kit | First marketplace search failed quality |
| Foliage / rocks | One stylized family, original if store kits clash | Rejected voxel/glow tree pack in first search |
| Mine / ruins / ash / dungeon | Modular kits, recoloured to palette | Need shared dimensions |
| Props | Small shared prop library | Crates, barrels, lanterns, carts, benches |
| NPCs | Shared R15 + outfit variants | Current Part mannequins |
| Enemies / bosses | Shared creature language, distinct silhouettes | Current cubes |
| Tools / weapons / gear | Original held models | Need grip/scale |
| Icons | Original generated family | Current temp glyphs |
| Audio | Original or clearly licensed | Zero current sounds |
| Existing graybox | Reuse collision/footprints | Do not reset place |

**Rights rules:** free or already owned only. No Robux. Inspect scripts. Record every accepted/rejected candidate in `ASSET_SOURCING_REGISTER.csv` and `CONTENT_ASSET_REGISTER.md`.

**Search terms for Prompt 2 (not yet accepted):**
- `medieval village modular timber slate`
- `stylized oak tree pack low poly`
- `stylized rock cliff kit`
- `mine cart rail timber support`
- `ancient ruin modular wall arch`
- `fishing dock boat stylized`
- `R15 fantasy NPC`
- `stylized wolf boar slime`
- UI icons: create original; do not buy icon packs unless rights and style match.

Paid kits stay unpurchased. If browsing fails, record search terms and keep labelled placeholders.

---

## 6. Placement and dressing rules

- Large / medium / small prop layers with negative space.  
- Function clusters only.  
- Signs at forks.  
- Collision: decorative clutter non-colliding if it cannot trap.  
- Interactables remain visible.  
- No floating props, z-fighting, or repeated prefab lines.

---

## 7. Performance

Graybox is already Part-heavy. Prompt 2 must:
- Replace foliage stacks with MeshParts where possible  
- Reduce decorative PointLights  
- Keep StreamingEnabled  
- Measure with SceneAnalysis / MicroProfiler after the first dressed region  
- Provide Low effects fallback  

Budgets in the art bible are provisional until those measurements exist.

---

## 8. Prompt 2 acceptance

A region is not done because meshes exist. It is done when screenshots from player camera show identity, route clarity, scale, collision, and art-bible fit, and assets are registered.

Do not reset the place. Save the development place after meaningful Studio batches. Do not publish.
