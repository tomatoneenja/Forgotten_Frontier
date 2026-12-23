# WORLD CHANGE MANIFEST — Gate 1 Macro Geography

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Rollback:** place version 88, save note `Gate 1 rollback before macro geography rebuild`  
**Stage 1 save:** place version 98. Terrain-pass save: place version 103. Not published.  
**Scope:** Stage 1 only. Hub architecture and region dressing stay blocked until Gate 1 owner review.  
**Do not publish.**

## Owner approval

- Prompt A pack accepted except footprints and travel times.
- Owner starting footprints, refined at WalkSpeed 16: Haven `450×550`, Greenveil `800×1000`, Ironridge `850×1000`, Ruins `800×850`, Ashenwilds `750×900`, Wayfarer `200×250`.
- Hollow Sanctum interior `500×700` remains a later instance task.
- Prompt A compact coordinates (`Haven 240×280`, Wayfarer `z≈620`) are superseded.

## Retained

- Live checkpoint, node, fishing, enemy, discovery, shortcut, NPC, and dungeon-gate IDs.
- Folder names `softwood`, `lanternmere`, `copperdeep`, `oldwatch`.
- One spawn identity, one world, one of each region.
- Gameplay services, remotes, profile schema, dungeon interior builder.
- Prompt 2 art kits as temporary occupancy after they move with their regions.

## Moved

- Checkpoints, safe zones, resource nodes, fishing spots, enemy spawns, discoveries, shortcut gates.
- `World.Art` region folders and temporary path parts.
- Hub north-exit markers from `z≈368` onto the new Haven north edge.
- Wilderness NPC definition spawns in `src/shared/definitions/Npcs.luau` so NPCs follow the rebuilt camps.
- `Bound_North` and north safety/fall plates to cover the longer Ashen/dungeon sequence.

## Resculpted

- `Workspace.Terrain` region masses, route shoulders, Ironridge elevation, shaped water bodies.
- Old rectangular water pits filled and replaced at the new lake/stream/basin sites.
- North terrain extended past the old `z=3400` bound.

## Removed / cleared

- Abandoned straight cobble spines that no longer match the route graph.
- Leftover `World.Region.Copperdeep` graybox at the old far-east mine coordinates, after its contents move into the new Ironridge footprint.
- Duplicate occupancy at abandoned Prompt 2 pads.

## Untouched

- Rojo gameplay engines other than NPC spawn layout hints.
- Dungeon interior dimensions.
- Monetization, publishing, production data, paid assets.
- Prompt 3 UI / KI-038.

## As-built notes

- Wilderness NPC layout hints in `src/shared/definitions/Npcs.luau` follow the rebuilt camps.
- Spawn stayed the same identity. Gate 1 raised it to `12.6`; the terrain pass reseated it to `(0, 17.5, -70)` on the new Haven ground.
- Terrain pass rebuilt connected relief, lake/stream banks, and natural cliff blockers without `Terrain:Clear()`. Lanternmere checkpoint moved to the Silvermere sand bank at `(-732, 9.0, -40)`.
- Extra invisible bound segments were added because Roblox part size is capped at 2048.
- Prompt 2 kits remain temporary occupancy. They are not final region art.

## Rollback

Restore development place version 88 from Studio version history. Do not publish.
