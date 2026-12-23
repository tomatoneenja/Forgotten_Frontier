# Forgotten Frontier — Development Starter Pack v2

**Purpose:** Turn the 415-decision design baseline into a manageable Cursor + Roblox Studio project.

## Start here

The project is already initialized. For current development:

1. Read `AGENTS.md` and `AGENT_START_HERE.md`.
2. Read the current MVP content guides:
   - `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` — authored content to add
   - `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md` — Prompts 0–4 production sequence
3. Read `Game_Design_Bible.md`, `DECISION_RECONSTRUCTION_NOTES.md` and `decision_register.csv` for locked behaviour and decisions.
4. Follow `CURSOR_SETUP_GUIDE.md` only if the local toolchain still needs setup.
5. Do not rebuild the first vertical slice. Preserve existing Phase 0–6 foundations and continue from Expansion Pack Prompt 0 unless the owner assigns another prompt.

Historical starter steps below remain as setup history.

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
- `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` — current authored MVP content guide.
- `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md` — current production prompt sequence.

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

The original first-slice target was a small grayboxed hub/region proving spawn, intro objective, one activity, reward, upgrade, save and rejoin. That foundation already exists. Current development builds the authored MVP content in `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` using the Expansion Pack v3 sequence.
