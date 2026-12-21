# Forgotten Frontier — Development Starter Pack v2

**Purpose:** Turn the 415-decision design baseline into a manageable Cursor + Roblox Studio project.

## Start here

1. Read `Game_Design_Bible.docx` or `Game_Design_Bible.md`.
2. Read `DECISION_RECONSTRUCTION_NOTES.md` and `decision_register.csv` so inferred early rows are clearly understood.
3. Follow `CURSOR_SETUP_GUIDE.md` to configure Cursor, Roblox Studio MCP, Rojo and Git.
4. Open `project-template/` as the starter project (or copy its contents into your actual project root).
5. Use `FIRST_CURSOR_PROMPT.md` for a read-only environment audit.
6. Build the first end-to-end vertical slice using `MVP_ROADMAP.md`.

## Included files

- `Game_Design_Bible.docx` and `.md` — product vision and system baseline.
- `decision_register.csv` — 415 decisions, including reconstructed early recommendations with confidence/evidence labels.
- `DECISION_RECONSTRUCTION_NOTES.md` — what was recovered, inferred and superseded.
- `TECHNICAL_ARCHITECTURE.md` — service boundaries, remotes, data and security.
- `CURSOR_SETUP_GUIDE.md` — Windows-first Cursor/Studio MCP/Rojo/Git setup.
- `MVP_ROADMAP.md` — phased build sequence and acceptance gates.
- `PLAYER_DATA_SCHEMA.md` — profile shape and data boundaries.
- `QA_AND_RELEASE_CHECKLIST.md` — regression and release gates.
- `FIRST_CURSOR_PROMPT.md` — initial read-only prompt.
- `CURSOR_TASK_TEMPLATES.md` — recurring implementation, bug and visual-task templates.
- `CONTENT_PRODUCTION_PIPELINE.md` — asset generation, approval and integration.
- `.cursor/rules/game-project.mdc` — persistent project rules.
- `project-template/` — minimal Rojo starter scaffold.

## Decision record integrity

The early opening summary preserved selections B+D, combine all four, hybrid, one deferred recommendation, the desired player feeling and onboarding letters 3=B, 4=B, 5=A. Exact prompt/option wording for decisions 1–31 is missing. At the user's request, the missing rows now contain recommended operational defaults and are tagged as reconstructed. They are approved working defaults, not verbatim historical records.

Two later decisions resolve conflicts: #257 supersedes earlier private-server direction #217; #272/#274 supersede the conflicting paid-boost wording at #266. The later decisions are authoritative.

## Source-of-truth rules

- Game Design Bible: intended product behaviour.
- Decision register: history and status of design decisions.
- Git/filesystem: Rojo-managed code and configuration.
- Roblox Studio: authored environment scenes, Terrain and visual placements in the partially managed workflow.
- ProfileService: durable player progression and ownership.
- Server: authority for gameplay outcomes and all important transactions.

## First build target

A small grayboxed hub/region where a new player can spawn, receive an intro objective, perform one basic activity, earn XP/resources, receive and equip/use an upgrade, save, leave and rejoin without losing progress. Prove this loop before creating a large world or a big asset catalogue.
