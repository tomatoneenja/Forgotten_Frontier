# AGENT_HANDOFF — Forgotten Frontier

**Purpose:** Standard cross-agent handoff contract. Incoming agents read this after `AGENT_START_HERE.md`.

---

## Contract (must follow)

1. **No chat memory.** Treat repo + Studio as truth.  
2. **Inspect before edit.** Git status, `PROJECT_STATUS.md`, this file, Studio place ID, Rojo map, relevant code.  
3. **Status vocabulary:** `VERIFIED COMPLETE` | `IMPLEMENTED NOT VERIFIED` | `PARTIAL` | `MISSING` | `BLOCKED` | `POST-MVP`.  
4. **Smallest coherent batch.**  
5. **Do not publish, spend Robux, or touch production data.**  
6. **Do not MCP-edit Rojo-managed scripts while `rojo serve` is connected.**  
7. **Commit only when the owner asks.**  
8. End every session with the completion report block below.  
9. **Keep improving the documentation.** When owner feedback, a mistake, a slowdown or a verified result shows a better method, update `docs/ART_ENVIRONMENT_UI_WORKFLOW.md`, `docs/GAME_DESIGN_WORKFLOW.md` and the other relevant documentation in that same task. Record what to do, what not to do, and how to work for the best quality and the most efficient outcome. Do not leave a known lesson only in chat. Every later agent must do the same.

---

## Current handoff snapshot

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Completing role | Phase 2 Environment Rebuild Prompt B — Frontier Haven |
| Branch | `main` |
| Last committed SHA | `2899dbd` |
| Working tree | Dirty; no Prompt B commit |
| Dev place | Forgotten Frontier — Development `105526720975275` / universe `10792352391` |
| Place versions | 174 pre-rebuild source; 200 Haven backup save; 206 rebuilt Haven save; 210 layout revision; 219 straight-path revision; 223 city wall; 226 foliage pass undone. Backups `ServerStorage.FF_Haven_PreStraightPaths` and `ServerStorage.FF_Haven_PreCityWall`. |
| Phase | Owner finished with Frontier Haven for now and will return later |
| Next task | Leave Haven as it stands. Town wrap-up: `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`. |
| Stop | Do not rebuild Greenveil, Ironridge, Ruins, Ashenwilds, Wayfarer, or Terrain |

### Crownspire terrain, 2026-12-23

Crownspire is live terrain only in the empty corridor between Greenveil and Ironridge. It is a chain of distinct peaks along a curved spine, with open valleys and no summit path. Summit is about Y 502 near `(28, 764)`. The owner does not want a path to the top, foliage or dressing. Do not restore `Workspace.World.Art.Crownspire`. Rollback is `ServerStorage.FF_Crownspire_PreSculpt`. Show concept images and wait for the owner's confirmation before any live terrain or live-art change. Do not treat an instruction to finish the task as permission to skip that review.

### What the next agent should do first

1. Confirm Studio place `105526720975275`.
2. Read `docs/ART_ENVIRONMENT_UI_WORKFLOW.md`, `docs/GAME_DESIGN_WORKFLOW.md` and `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`.
3. Leave Frontier Haven as it stands. The owner is finished with the town for now and will return later.
4. Do not restore the undone perimeter foliage. Do not rerun the old Prompt B Haven builder over the live town.

### Systems safe to extend

- Existing server services, remotes, schemas, catalogues, and live gameplay IDs

### Systems not ready / do not fake as complete

- New authored world
- Two-client party/marketplace/trade
- Ambience audio
- Final UI/art/VFX

---

## Latest completion report

### Handoff report — Haven town wrap-up
1. Outcome: Frontier Haven is paused. The owner is finished with the town for now and will be back.
2. Implemented: No new town geometry. The wrap-up is `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`.
3. Changed: Handoff and workflow documentation only.
4. Verification: Live Haven was inspected. `Haven.CityWall` remains. `Haven.WallFoliage` is absent.
5. Evidence: Place version 226.
6. Remaining: Part-built town art is draft. No Play session after the city wall.
7. Approvals needed: None for this documentation wrap-up.
8. Next handoff: Do not rebuild Haven. Wait until the owner returns to the town.

### Handoff report — Haven city wall
1. Outcome: Frontier Haven city wall and the west and east road gates built; awaiting owner review.
2. Implemented: straight beveled city wall, four corner towers, west Greenveil gate, east Ironridge gate, and ties into the existing north and south gatehouses.
3. Changed: `Workspace.World.Art.Haven.CityWall`; old low `Haven.Dressing.StoneWall` stubs removed; backup `ServerStorage.FF_Haven_PreCityWall`.
4. Verification: Edit-mode overhead and player-height review. Gate passage checks were clear. Curtain plinths were seated in terrain.
5. Evidence: TE-2026-12-23-HAVEN-CITY-WALL. Place version 223.
6. Remaining: Part-built wall and gates are draft art. No Play session after this build.
7. Approvals needed: owner review of the city wall.
8. Next handoff: owner review of Haven before Prompt C.

### Earlier handoff report
1. Outcome: Prompt B Frontier Haven rebuilt; stopped for owner review
2. Implemented: streets, arrival gate, square and Waystone, Adventurer's Hall, forge, market, storage, training, residences, waterfront, north exit, dressing and Haven marker skins
3. Changed: `Workspace.World.Art.Haven`; backup `ServerStorage.FF_Phase2RebuildBackup_Haven`; kit `ServerStorage.Templates.Kits.FF_HavenKit`; `tools/environment/PromptBHavenKit.luau`, `PromptBHavenArch.luau`, `PromptBHavenBuilder.luau`
4. Verification: 234 gameplay snapshot records unchanged; Edit captures of required Haven views; short Play spawn and service startup
5. Evidence: TE-2026-12-22-PROMPT-B-HAVEN
6. Remaining: Part-built architecture and blob-canopy trees are draft art; Haven uses about 5,360 BaseParts
7. Approvals needed: owner review of Haven before Prompt C; optional git commit
8. Next handoff: Prompt C after Haven approval
