# Art, Environment and UI/UX Workflow

**Status:** Required workflow for future art, environment and UI/UX work.  
**Origin:** The Frontier Haven rebuild that the owner approved in style and method.  
**Applies to:** Environments, buildings, landmarks, props, UI/UX, presentation and visual kits.

Use this workflow whenever a task creates or revises a place, a visual system or an interface. Do not skip ahead to a full build because a previous area already exists.

**Keep improving the documentation.** Every agent must constantly improve this workflow and the other documentation files for future agents. When owner feedback, a mistake, a slowdown or a verified result shows a better step, a new defect class or a lesson worth keeping, record it in that same task. Say what to do, what not to do, and how to work for the best quality and the most efficient outcome. Do not leave a known lesson only in chat.

## 1. Read the current authority

1. Read `AGENTS.md`, `AGENT_START_HERE.md`, `PROJECT_STATUS.md` and the assigned production prompt.
2. Read the Game Design Bible, the locked decisions and the current art direction.
3. Inspect the live Studio place and the existing repository before deciding what is present.
4. Separate locked gameplay from replaceable presentation. Markers, IDs, terrain and service references stay unless the owner says otherwise.

## 2. Audit what exists

1. Walk the current area from player height, from its main approach and from a distance.
2. Record defects with locations and evidence: blocky masses, repeated assets, blocked routes, floating parts, z-fighting and unreadable landmarks.
3. State what must be preserved and what may be replaced.
4. Do not treat existing implementation as proof that the result is approved.

## 3. Research and inspiration

1. Gather references for the feeling of the place: silhouette, scale, materials, street rhythm, landmark hierarchy and lived-in use.
2. Use inspiration such as classic RuneScape towns and Hypixel SkyBlock hubs for readability and warmth. Do not copy their layouts or assets.
3. Write down the transferable lessons: how a hub reads from the entrance, how districts are distinguished, and how paths lead the eye.
4. Prefer original work. Do not buy assets. Inspect any Creator Store candidate in isolation before use.

## 4. Design direction

1. Define palette, materials, scale and a short list of silhouettes.
2. Decide the spatial plan before detailing props: arrival, main route, landmark, districts, exits and clearances.
3. Name the player experience of each district and the job of each major object.
4. Record the direction in the relevant art or environment document.

## 5. Rough image, mockup and prototype

1. Produce a rough concept image before building the live area. For a landform, show a plan and at least one view from the main approach. For Haven this was a proposed town map plus an isolated kit proof.
2. **Mandatory concept gate.** Show the concept images to the owner and wait for the owner's confirmation before changing live terrain or live art. Do not sculpt, dress or otherwise build the live result while that confirmation is pending. An instruction to finish the task, to complete every todo, or to keep going does not waive this gate. Crownspire was sculpted live before the owner had seen the concept, and the first placement ran into Greenveil.
3. If image generation fails, make a local mockup and still show that image. Do not skip the gate because the preferred image tool failed.
4. On the concept plan, mark occupied regions, roads, anchors and the unused land. Measure those boundaries in Studio first. A new landform must fill all and only the empty space and stop at the neighbouring regions.
5. If the owner rejects the look, research the subject before trying again. Do not keep adjusting the same rejected shape.
6. Build a small prototype in isolation when a kit or landform needs a proof. Keep isolated terrain prototypes off the map, and remove them when the proof is finished.
7. Review that prototype at player height. If it still reads as boxes, clutter or low-quality generated meshes, rework the kit.
8. After live work, compare the result with the confirmed concept from the main approach and from above.

## 6. Build the live result

1. Back up the existing art and terrain and record the rollback version. Verify the backup is the original ground before relying on it. Cover the whole area that may be edited, including any later expansion.
2. Lay out routes and clearances first. Do not add a path, trail or dressing unless the owner asked for it.
3. Build complete structures: foundations, framed walls, openings, supported roofs and a readable entrance.
4. Dress with purposeful clusters only when dressing is wanted. Every prop should explain a use. If the owner asks for terrain only, leave the landform undressed.
5. Keep the approved style. For Haven, that is the stylised, matte timber, plaster, stone and slate town the owner liked.
6. Build in reviewable districts and inspect each one before moving on.

## 7. Review and correct

Review from player height, from the main landmark, from arrival and from above.

Reject and fix:

- z-fighting and coplanar surfaces
- roofs that do not cover or overhang the walls
- buildings, props and paths that overlap
- paths that are broken, blocked or hidden
- random clutter with no purpose
- open interiors where a closed door is the intended read
- floating or buried objects
- doors that sit in the air above the ground outside them
- paths that stop short of a door, a landing or another road
- duplicate or overlapping roads in front of a building
- interaction ranges that overlap neighbouring NPCs or stations
- a frontage that blocks another building's entrance
- path ends that stop abruptly without a landing or a clear destination

Then run a short Play check of the affected interactions.

## 8. Hand off

Update `PROJECT_STATUS.md`, `AGENT_HANDOFF.md`, `TEST_EVIDENCE.md`, `POLISH_UPDATE.md` and `CONTENT_ASSET_REGISTER.md`. Report what was verified, what remains draft, and the rollback point.

## 9. How to get a Haven-quality result

Use this sequence when revising a town or another built settlement.

1. **Measure the live town first.** Record district bounds, door positions, road centre lines and terrain heights before proposing a change.
2. **Keep the bones.** If the owner likes the layout, preserve the existing routes. Change the surface, the connections and the clearances rather than inventing a new street plan.
3. **Show the concept and wait.** A mockup of the whole circuit or street plan is required before live edits. The owner must confirm it.
4. **Prove one module.** Build one wall bay, one gate or one street junction. Check roofs, foundations, openings and signs at player height before repeating the module.
5. **Build from a kit.** Repeat a small set of modules. Do not hand-sculpt every bay differently.
6. **Check function before decoration.** A path must reach its door. A gate must stay open. A stall must not hide the shop behind it. Interaction ranges must not overlap.
7. **Review from above and from player height.** Overhead shows connections. Player height shows floating doors, blocked fronts and unreadable signs.
8. **Stop when the owner is done.** If the owner says the town is finished for now, document it and leave it.
9. **Match existing construction.** Copy the orientation of an existing Haven roof wedge, the style of an existing sign, and the materials already used in town. A new gate should belong to the same family as the north and south gatehouses.
10. **Seat structures on terrain.** Sample the ground under each bay. Sink plinths into the terrain. Do not float a wall or a door.
11. **Verify clearance with both a query and a picture.** An overlap check can miss a leaf sitting in a road, and a picture can miss a buried foundation. Use both.

### Mistakes that produced the earlier poor results

| Mistake | What it looked like | Better method |
|---|---|---|
| Treating "varied paths" as new geometry | Curvy, disconnected, messy paths | Keep straight runs and beveled turns. Vary stone and texture. |
| Scattering related services | Stalls apart from each other; baker blocking the storefront | Put related services in one court and keep fronts clear. |
| Ignoring interaction reach | Anvil and NPCs shared click ranges | Separate NPCs, stations and boards so their ranges do not overlap. |
| Leaving doors and paths unfinished | Doors floating above the ground; roads that stopped short | Seat doors on stoops and connect every walk to its lane. |
| Drawing an enclosure through buildings | South wall jog cut across Fisher and Net Loft | Measure outlying buildings and route the wall outside them. |
| Dressing before confirmation | Perimeter foliage was built live and then undone | Show the concept and wait. Do not add dressing the owner has not confirmed. |
| Over-dressing | Hundreds of repeated bushes and rocks | Use a few purposeful clusters, and only when dressing is wanted. |
| Backing up only the model | Terrain paint had no matching terrain backup | Back up terrain separately with `Terrain:CopyRegion`. |
| Leaving the design doc stale | Older proposed coordinates stayed in the design doc | Update the live layout in the design doc in the same task. |

## Haven lessons to keep

- Keep the Frontier Haven art style: stylised fantasy, matte timber and stone, slate roofs, warm lanterns, and a clear landmark.
- Paths are part of the composition. They must be continuous, unobstructed and readable from the center.
- The Greenveil and Ironridge roads leave Frontier Haven to the west and east and must stay visible from the central square.
- Future regional paths should become physical, decorated paths rather than bare Roblox dirt. That replacement is future work.
- Residential doors stay closed unless a building is meant to be entered.
- Spread districts so buildings and props have room. Overlap is a defect.
- Keep interaction ranges separate. Place NPCs, anvils, boards and stalls far enough apart that their click radii do not overlap.
- Group related services in one readable area. Haven stalls belong together in the market court, and no frontage should hide another shop front.
- Connect every walking path to the door or landing it serves, and seat each door on a stoop or steps that meet the ground.
- Keep Haven roads and walks straight, with beveled turns. Keep the existing route bones. Variation belongs in the stone design and texture, such as cobble, slate checkers, flagstone bands and district paving, not in wiggly or spline-curved paths.
- Keep the forge yard orderly: the anvil stays clear of props, and the smith and apprentice stand apart from the anvil.
- When a city wall jogs around outlying buildings, route the jog outside those buildings and their door paths. A corridor drawn beside the exit road can cut through the buildings the jog was meant to enclose.
- Open road-gate leaves belong beside the carriageway, seated on the ground. Sign boards on a gate need one readable face toward town and one toward the road outside.
- The owner paused Frontier Haven on 2026-12-23 and will return later. Leave the town as it stands unless the owner asks for more work. The perimeter foliage pass was undone and must not be restored.
- Do not rerun `tools/environment/PromptBHavenBuilder.luau` over the live town. Later street and wall revisions exist only in Studio.
- The town wrap-up is `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`.
- Environment jobs prepare space for later content. Reserve gathering clearings, encounter floors, NPC standing space and discovery nooks. Do not place the gameplay content itself when that placement belongs to Prompt 3 of the master production set. The region and worldwide prompts are in `docs/production/PROMPT_C_REGION_AND_WORLD_PROMPTS.md`.

## Crownspire lessons to keep

- Show the concept images and wait for the owner's confirmation before any live terrain sculpt.
- Crownspire belongs in the empty central corridor between Greenveil and Ironridge. Do not push it into Greenveil. Fill all and only the empty space.
- The owner asked for terrain only. Do not add foliage, pines, rocks, cairns, a summit spire or other dressing to Crownspire.
- Do not cut a path or trail to the Crownspire summit. Players find their own way up through natural valleys, cols and shoulders.
- A mountain range is a chain of distinct peaks joined by ridges, with valleys between them. One broad snow slab with a cone in the middle is not a range. Snow sits on crests and in couloirs; steep faces stay rock. Do not scatter random rock lines around the base.
- Restore terrain from a verified original backup before a resculpt. A backup that already contains sculpted terrain will carry those defects forward.
- The later owner instruction wins over an earlier approved choice. The climbable-crown choice was later replaced by no summit path, and dressing was later rejected.

## Terrain sculpt lessons

1. Survey the empty land before choosing a centre. Record the neighbouring regions, roads, anchors and the highest existing landmark.
2. Back up the original terrain with `Terrain:CopyRegion` before sculpting. Confirm the backup covers every tile that will be edited.
3. Resculpt from that original backup. Do not sample the already sculpted live terrain as the base, or the height will accumulate.
4. If a backup was taken after a sculpt, restore the original from a known generator or an earlier clean backup. Do not keep patching a contaminated backup.
5. Keep neighbouring regions, roads and anchors out of the sculpt with a protected margin.
6. Shape a range from a spine of distinct peaks, cols and valleys. Overlapping broad mounds become one slab. Narrow, steep peaks become spikes.
7. Put snow on crests and in couloirs. Leave steep faces as rock.
8. Check height, sightlines and protected anchors after the sculpt. Review from the main approach, from above and from the sides.
9. Remove isolated prototype terrain when the proof is done.
