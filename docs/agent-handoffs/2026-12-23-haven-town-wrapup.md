# Frontier Haven town wrap-up — 2026-12-23

**Owner status:** The owner is finished with Frontier Haven for now and will come back to it. Leave the town as it stands. Do not rebuild, restyle, or add dressing to Haven unless the owner asks.

**Live place:** Forgotten Frontier — Development, place `105526720975275`, universe `10792352391`.  
**Live town:** `Workspace.World.Art.Haven`.  
**Latest save after this wrap-up:** place version 226. The city wall itself was saved as version 223. Version 226 records the removal of the later perimeter-foliage pass.  
**Not published. Not committed.**

This note is the town handoff. Follow `docs/ART_ENVIRONMENT_UI_WORKFLOW.md` for any later art work, and `docs/GAME_DESIGN_WORKFLOW.md` for gameplay design.

## 1. What Frontier Haven is now

Frontier Haven is the central hub. The approved look is a stylised fantasy town: pale stone, dark timber, plaster, slate roofs, warm lanterns, and the Waystone as the landmark.

The town is still Part-built draft art. The layout and the rules below are the accepted working result. Do not treat the Parts as final meshes.

| Area | Live object | What is there |
|---|---|---|
| Streets | `Haven.Streets` | Straight roads and walks with beveled corners. Variation is in the paving. |
| Arrival | `Haven.Arrival` | South gatehouse, arrival stone, benches, handcart, fingerpost. |
| Square | `Haven.Plaza` | Waystone, well, founding stone, meeting stone, benches, planters. |
| Hall | `Haven.Hall` | Adventurer's Hall wings and arcade. |
| Forge | `Haven.Forge` | Blacksmith, forge yard, charcoal store. |
| Market | `Haven.Market` | Market court with storefront, baker, and the produce, goods and curio stalls together. |
| Storage | `Haven.Storage` | Storage house and loading yard. |
| Training | `Haven.Training` | Training shed and fenced yard. |
| Residences | `Haven.Residences` | West cottage, west townhouse, east longhouse, east plaster house, fisher home. |
| Dock | `Haven.Dock` | Landing, pier, fish hut. Outside the city wall. |
| North gate | `Haven.Gate.NorthGatehouse` | Existing civic gate at `(0, 112)`. |
| City wall | `Haven.CityWall` | Stone enclosure, four corner towers, west Greenveil gate, east Ironridge gate. |
| Dressing | `Haven.Dressing` | Trees, frontages, lamps and service props. |

Haven currently has about 5,900 BaseParts. North is +Z. East is +X.

### Streets

Keep the route bones. Roads and walks are straight runs with beveled corners.

| Surface | Treatment |
|---|---|
| Main roads: Haven Way, Greenveil Road, Ironridge Road | Cobblestone with stone bands and limestone curbs |
| Side lanes | Darker cobble |
| Door walks | Pale limestone flags |
| Market court | Slate checker with a limestone border |
| Square | Cobble with a limestone inlay around the Waystone |

Greenveil Road leaves west and Ironridge Road leaves east along `z = 28`. Dock Lane leaves south through the south gatehouse.

### City wall

| Piece | Location |
|---|---|
| West wall | `x = -148` |
| East wall | `x = 158` |
| North wall | `z = 112`, through the existing north gatehouse |
| South wall | `z = -112` beside the south gatehouse, jogged south at about `x = -64` and `x = 56` to `z = -168` |
| West Greenveil gate | `(-148, 28)` |
| East Ironridge gate | `(158, 28)` |
| North gate | `(0, 112)`, existing civic gate kept |
| South gate | `(0, -112)`, existing arrival gatehouse kept |

Fisher home and Net Loft are inside the south jog. The dock, fish hut and pier stay outside. All four passages are open. There is no wall-walk.

Layout mockup: `docs/phase2-rebuild-evidence/haven_city_wall_plan.png`.

### Rollback copies

| Backup | Contents |
|---|---|
| `ServerStorage.FF_Haven_PreCityWall` | Haven before the city wall |
| `ServerStorage.FF_Haven_PreStraightPaths` | Haven before the straight-path revision |
| `ServerStorage.FF_Haven_PrePathFix` | Earlier path revision |
| `ServerStorage.FF_Haven_PreRev2` | Earlier layout revision |
| `ServerStorage.FF_Haven_PreLayoutFix` | Before the layout fix |
| `ServerStorage.FF_Phase2RebuildBackup_Haven` | Before the Prompt B rebuild |

Do not restore an older backup unless the owner asks to roll back. The live town is the current result.

`tools/environment/PromptBHavenKit.luau`, `PromptBHavenArch.luau` and `PromptBHavenBuilder.luau` are the original Prompt B builders. Later street and wall revisions were made in Studio. Do not rerun those builders over the live town.

## 2. How the accepted town was reached

1. The first Prompt B rebuild established the districts, the Waystone, the hall, the forge, the market, the homes and the dock.
2. The owner then asked for practical corrections: separated interaction ranges, one market area, a clear storefront, connected door walks, seated doors, connected roads, and no double road in front of the forge.
3. An intermediate path pass made the routes curvy and disconnected. The owner rejected it.
4. The accepted path pass kept the existing bones and rebuilt them as straight runs with beveled turns. Variety came from stone designs.
5. The city wall was planned as a mockup, proven as one wall bay and one road gate, then built live.
6. A later perimeter-foliage pass was undone at the owner's request. Do not bring that foliage pass back unless the owner asks for it again.

## 3. What went wrong, and what to do instead

### Paths

**What went wrong.** "Make the walking paths slightly varied" was read as a request for new path shapes. The result was disconnected, geometric and messy. The owner rejected that and said to keep the paths straight with beveled turns, and that variety meant different stone designs.

**Do this.**
- Keep the existing route bones.
- Use straight runs and beveled corners.
- Vary the stone: cobble, slate bands, limestone flags, checker courts.
- Join every door walk to the lane it serves.
- Seat doors on stoops or steps that meet the ground.
- Give path ends a landing.
- Do not stack a second road in front of a building.

### Services and interaction

**What went wrong.** Forge tools, the anvil and nearby NPCs overlapped. Stalls were scattered. The baker front blocked the market storefront.

**Do this.**
- Group related services in one court.
- Keep interaction ranges apart.
- Leave each shop front visible from its lane.
- Keep the forge yard orderly.

### City wall

**What went wrong.**
- The first south jog ran a corridor beside Dock Lane and cut across the Fisher and Net Loft paths.
- Open gate leaves floated and sat in the carriageway.
- The new gate signs were unreadable, and later both signs ended up on the same face.
- The prototype gate roofs used inverted wedges.
- Old low wall stubs remained beside the north and south gatehouses.

**Do this.**
- Measure building bounds before drawing an enclosure.
- Route a jog outside the buildings it is meant to enclose.
- Keep gate leaves beside the road and on the ground.
- Put one readable sign on each face of a gate.
- Copy the existing Haven wedge-roof orientation.
- Remove superseded stubs instead of burying them inside new walls.
- Check passage clearance with an overlap query and with a player-height view.

### Perimeter foliage

**What went wrong.** A foliage pass added bushes, rocks and trees along the wall and outside the gates, and repainted terrain. The owner then said to undo the whole foliage cluster thing. The pass was removed.

**Do this.**
- Do not add perimeter foliage again unless the owner asks.
- Show a concept image and wait for confirmation before changing live art or terrain.
- If terrain is edited, back up the terrain itself. A Haven model backup does not restore terrain.
- Keep dressing sparse and purposeful. Hundreds of repeated blobs are clutter.

### Documentation

**What went wrong.** The design doc still carried older proposed coordinates after the live town moved.

**Do this.**
- Record the live positions in the design doc when a layout changes.
- Say which builder files are stale.

## 4. Workflow for the next Haven session

1. Confirm the development place.
2. Inspect `Workspace.World.Art.Haven` before editing.
3. Read this handoff, `docs/phase2-rebuild/FRONTIER_HAVEN_ENVIRONMENT_DESIGN.md` and `docs/ART_ENVIRONMENT_UI_WORKFLOW.md`.
4. Show a concept image and wait for the owner before live art or terrain changes.
5. Prototype one bay, one gate or one street junction in isolation.
6. Review the prototype at player height.
7. Back up the live art, and back up terrain separately if terrain will change.
8. Build the live result in small districts.
9. Review overhead and at player height.
10. Save the development place and update the handoff docs.

## 5. Open items

- Part-built architecture, wall, gates and blob-canopy trees remain draft art.
- No Play session was run after the straight-path revision or the city wall.
- The owner will return to the town later.
- Do not start Prompt C or another region from this handoff unless the owner asks.
