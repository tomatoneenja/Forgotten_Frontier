# PROJECT FORENSIC AUDIT — Forgotten Frontier

**Prompt:** Master Production Prompt Set v5 — Prompt 0  
**Date:** 2026-12-22  
**Mode:** Read-only inspection and documentation, plus backups/archives. Active world geometry was not deleted, replaced, or moved.  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Studio ID:** `4a2f6588-e8da-45d0-a933-5ab584830a32`  
**Git:** `main` @ `2899dbd`, working tree dirty. No checkpoint commit was created.  
**Place versions:** forensic backup **140**; archive-inclusive save **141**.  
**Stop condition:** owner approval of the deletion allowlist, dependency map, and rebuild plan.

---

## 1. Verdict

The game systems are substantially present and should be preserved. The physical overworld is not an acceptable fantasy MMORPG environment and is the authorized rebuild target.

Live Edit inspection confirms:

- One development Studio instance, Edit mode after stopping a leftover Play session.
- `Workspace` descendants **3879**. `Workspace.World` descendants **3863**.
- Gameplay lives mainly in tagged/attributed anchors under `Workspace.World`, not in `Workspace.World.Art`.
- `Workspace.World.Art` holds **3605** descendants of temporary occupancy: 35 `House_Medieval` clones, 774 MeshParts, 1659 BaseParts.
- No `BaseScript` exists under Workspace. The only Workspace scripts are `HavenGardenOak` procedural ModuleScripts.
- NPCs spawn at runtime from `Npcs.luau` x/z plus Terrain raycast. Enemy population reads `World.EnemySpawns`.
- Current world screenshots show a readable but failed composition: cloned houses, empty grass, oval water, white ruin blocks, lollipop trees, placeholder cubes, and a north block-gate.

Owner instruction already authorizes replacing the physical world. This audit does **not** start that replacement.

---

## 2. Source documents actually found

| Document | Path | Version / status observed |
|---|---|---|
| Agent rules | `AGENTS.md` | Standing project rulebook |
| Start here | `AGENT_START_HERE.md` | Prompt 0 gate recorded; header still also cites Expansion Pack v3 |
| Handoff | `AGENT_HANDOFF.md` | Prompt 0 gate snapshot |
| Status | `PROJECT_STATUS.md` | Prompt 0 complete, waiting owner approval |
| Cursor rules | `.cursor/rules/game-project.mdc`, `.cursor/rules/development-roadmap.mdc` | Still cite Expansion Pack v3 as current sequence |
| Design bible | `docs/Game_Design_Bible.md` and root `Game_Design_Bible.md` | v2.0 reconstructed baseline; 415 decisions |
| Decision register | `decision_register.csv` | 415 locked/reconstructed rows; #257 and #272/#274 supersessions noted in docs |
| Reconstruction notes | `DECISION_RECONSTRUCTION_NOTES.md` and `docs/DECISION_RECONSTRUCTION_NOTES.md` | Decisions 1–31 / #35 reconstructed |
| Architecture | `TECHNICAL_ARCHITECTURE.md` and `docs/TECHNICAL_ARCHITECTURE.md` | Server authority; Studio owns world |
| Player data schema | `PLAYER_DATA_SCHEMA.md` and `docs/PLAYER_DATA_SCHEMA.md` | Version 1 proposal; live code uses `SCHEMA_VERSION = 1` |
| Content Bible | `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` | v0.1 proposed, not locked |
| Expansion pack v3 | git `HEAD` still tracks `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md` | **Deleted from the working tree** during this audit window; recovered header from git: Version 3.0 |
| Historical pack | `docs/production/AGENT_INDEPENDENT_PROMPT_PACK.md` | Original Phases 0–6 history |
| World rescue pack v4 | searched | **Not present on disk** at audit time |
| Master prompt set v5 | `docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md` | Current Prompt 0–10 sequence |
| Terrain-only prompt | searched | No standalone terrain-only prompt file found. Terrain work is recorded in `docs/TERRAIN_CURRENT_STATE_AUDIT.md` and `docs/WORLD_CHANGELOG.md` |
| Roadmap | `DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md` | Launch scope / original phases |
| QA checklist | `docs/QA_AND_RELEASE_CHECKLIST.md` and root copy | Present |
| World masterplan | `docs/WORLD_MASTERPLAN.md` | Gate 1 / route-revision geography; diagram still mentions older Wayfarer `z≈1900` in places |
| Prior world audits | `docs/WORLD_FORENSIC_AUDIT.md`, `docs/TERRAIN_CURRENT_STATE_AUDIT.md` | Earlier Prompt 2 / terrain-pass evidence; superseded by this live census |
| QA / tests | `TEST_EVIDENCE.md`, `KNOWN_ISSUES.md`, `MVP_TRACEABILITY.csv` | Last world Play evidence TE-2026-12-22-ROUTE |
| Polish | `POLISH_UPDATE.md`, `POLISH_BACKLOG.md` | Living placeholder trackers |
| Requested v5 names not found | `PROJECT_DECISIONS_AND_ASSUMPTIONS.md`, `WORLD_LOCATION_MANIFEST.csv`, `MVP_CONTENT_TRACEABILITY.csv`, `TEST_EVIDENCE_INDEX.md`, `CHANGELOG.md` | Closest equivalents: `DECISION_LOG.md`, `WORLD_PLACEMENT_MANIFEST.md`, `MVP_TRACEABILITY.csv`, `TEST_EVIDENCE.md`, `docs/WORLD_CHANGELOG.md` |

Document conflicts recorded, not silently resolved:

1. `AGENT_START_HERE.md` / expansion-pack rules still point at Prompt 3 and v3. The owner’s current instruction is v5 Prompt 0.
2. Expansion Pack v3 is deleted in the working tree and still required by Cursor rules.
3. Content Bible names are proposals; live IDs remain the older Softwood / Lanternmere / Copperdeep / Oldwatch set.
4. `npc_kael_scout` catalog spawn is still `(24, 16, 2320)` while Ashenwilds checkpoint is now `(126, 14.3, 3385.7)`.

---

## 3. Repository and system audit

Rojo 7.8.1 maps:

- `src/shared` → `ReplicatedStorage.Shared`
- `src/server` → `ServerScriptService.Server`
- `src/client` → `StarterPlayer.StarterPlayerScripts.Client`
- tests under `ServerStorage.UnitTest` and disabled `UnitTestRunner`

33 server service modules are present. Persistence uses `FF_Dev_PlayerProfiles_v1`, schema version 1, session locks, and fail-closed loads. Remotes are named in `RemoteNames.luau` and admitted through `RemoteGate`.

Classification summary is in `EXISTING_SYSTEMS_STATUS.csv`.

| Domain | Classification | Evidence |
|---|---|---|
| Runtime, remotes, profiles, inventory, skills, gathering, combat, quests, world, dungeon | working_and_tested | TE-2026-12-21 through TE-2026-12-22-ROUTE; last unit record 82/82 |
| Fishing full recast of every new spot; storage/market/trade two-client; achievements | present_unverified | Prompt 1 probes incomplete |
| Events, contribution, party, social | partial | Solo verified; two-client / natural timer open |
| UI / animation / VFX | partial | Functional placeholders |
| World art and terrain | obsolete | Live screenshots this audit |
| Ambience audio | missing | 0 AudioPlayers in the place; 7 empty ambience Parts |
| Leaderboards / monetization | missing | Intentionally deferred / inactive |

This Prompt 0 pass did **not** re-run Play or the unit harness. System “working_and_tested” means previously recorded evidence plus live Edit confirmation that the services and anchors still exist. It is not a new Play certification.

---

## 4. Live Studio audit

Confirmed place identity before inspection. A leftover Play session was stopped; no world edits were made except:

1. Save place version **140** as forensic backup.
2. Clone `Workspace.World.Art` into `ServerStorage.FF_PreRebuildArchive_20261222` (**3607** descendants). Originals remained in Workspace.
3. Save place version **141** so the inactive archive persists.

Workspace children: `Development`, `World`, `Terrain`, `SpawnLocation`, `Baseplate`, `SafetyPlate_N/W/E`, `Camera`.

`Workspace.World` children: Boundaries 16, Checkpoints 8, SafeZones 8, Hub 12, Region 11, ResourceNodes 48, EnemySpawns 30, Discoverables 49, NPCs 1, Ambience 7, Art 7 folders.

Tags in Workspace: `FF_Interactable` 115, `FF_ShortcutGate` 4, plus non-gameplay tags on art/dev fixtures.

Lighting: ClockTime 15.2, Brightness 2.3, FogStart 400, FogEnd 5000, Atmosphere present. StreamingEnabled true.

Screenshots were captured and inspected in Studio. Named image files could not be persisted from the MCP capture pipeline. Capture IDs and observations are in `CURRENT_WORLD_FAILURE_REPORT.md` and `docs/prompt0-forensic-screenshots/SCREENSHOT_INDEX.md`.

---

## 5. What is safe to replace vs what must survive

**Safe to replace after owner approval of the allowlist:**

- Terrain voxels
- `Workspace.World.Art` occupancy
- Empty ambience placeholder Parts
- Hidden `Baseplate` / safety plates, after replacement safety volumes exist

**Must survive or be migrated, never deleted as “world art”:**

- All 8 checkpoints, 8 safe zones, 48 resource nodes, 30 enemy spawns, 49 discoverables
- Hub forge / merchant / bank / market / quest board / contract board
- Outpost merchant, Oldwatch forge, dungeon gate talk part
- 4 shortcut gates
- NPC folder + InteractionMarker
- SpawnLocation
- Invisible bounds and FallRecovery volumes
- ServerStorage templates and dungeon interior
- All source services, remotes, IDs, schemas

**Unknown / owner review, preserve:**

- `Workspace.Development.Blockout` fixtures
- `Hub.SpawnPlaza`, `Hub.HubGround`, `Hub.PartyGatherPad_PH`
- `TrainingYard.TestDummy` (`FF_TrainingDummy`; no current source reference found)

Full object rows: `WORLD_OBJECT_PRESERVATION_INVENTORY.csv`.

---

## 6. Dependency and failure findings

See `WORLD_DEPENDENCY_MAP.md` and `CURRENT_WORLD_FAILURE_REPORT.md`.

Highest-risk brittle bindings:

- Folder names under `Workspace.World`
- Attribute IDs on Studio parts
- `Npcs.luau` hardcoded spawn x/z
- `EventService` hardcoded `(420, 14, 2100)`
- `QuestService` fallback `World.Hub.TownBeacon_PH`
- `WorldController` fallback `World.Hub.RegionGateMarker`
- `DungeonInterior` room/door/spawn names
- Dungeon overworld gate name `DungeonGateTalk_PH`
- `QuestService` NPC visit ticks use catalog `spawn.y`, not Terrain height
- Enemy spawn markers are not Terrain-snapped
- Dungeon interior origin `(0, 80, 8200)` must stay isolated from any northward overworld growth
- Do not re-run `tools/terrain/restore_live_occupancy.luau` after replacement

---

## 7. Backup and rollback

- Git checkpoint: **not created**. Working tree contains mixed uncommitted Prompt 0–2 / Gate 1 / docs work plus a deleted v3 pack. Owner must request a commit.
- Studio backup: place version **140**.
- Inactive art archive: `ServerStorage.FF_PreRebuildArchive_20261222`, saved in version **141**.
- Terrain cannot be cloned as a second Terrain object. Terrain rollback is place version 140.
- Exact restore steps: `WORLD_REBUILD_ROLLBACK_PLAN.md`.

Active playable world remains in Workspace. Nothing on the allowlist has been deleted.

---

## 8. Rebuild plan summary

Do not start Prompt 1 until the owner approves:

1. `WORLD_REBUILD_DELETION_ALLOWLIST.csv`
2. `WORLD_DEPENDENCY_MAP.md`
3. This rebuild order

Proposed Prompt 1 order after approval:

1. Reconfirm place `105526720975275` and versions 140/141.
2. Snapshot gameplay anchor IDs and current positions.
3. Create new hierarchy folders for future anchors; do not delete current anchors yet.
4. Rebuild Terrain only.
5. Reseat / migrate gameplay anchors onto new ground; keep IDs.
6. Update catalog spawn x/y/z (`Npcs.luau`) and EventService marker policy. Quest visit ticks and journal markers read catalog Y, not Terrain height.
7. Replace allowlisted art/occupancy only after anchors work.
8. Rebind bounds, safe zones, spawn, fishing water adjacency.
9. Play-test gather/combat/NPC/quest/dungeon entry.
10. Keep archives until the new world is accepted.

Hollow Sanctum interior resize is a later dungeon-art task, not part of overworld deletion.

---

## 9. Genuine unresolved items for owner review

These are the only questions. World replacement itself is already authorized.

1. Approve or amend `WORLD_REBUILD_DELETION_ALLOWLIST.csv`.
2. Confirm `Workspace.Development.Blockout` stays untouched.
3. Confirm `TrainingYard.TestDummy`, `SpawnPlaza`, `HubGround`, and `PartyGatherPad_PH` stay until their unused/used status is proven.
4. Confirm live IDs stay even where Content Bible display names differ.
5. Expansion Pack v3 is missing from the working tree. Restore it from git, or treat v5 as the current sequence authority?

---

## 10. Approvals needed

- Owner review of allowlist and dependency map.
- Owner approval to begin physical-world replacement.
- Optional git checkpoint commit.
- Do not publish.
