# Decision Log — Forgotten Frontier

Record **new** owner-approved decisions here. Do not rewrite locked register entries from `decision_register.csv`.

| ID | Date | Decision | Owner | Supersedes | Notes |
|----|------|----------|-------|------------|-------|
| DL-000 | 2026-12-21 | Tracking files created from Phase 0 baseline audit; no design change | Agent (procedural) | — | Not a product decision; operational tracking only |
| DL-001 | 2026-12-21 | Promote Rojo scaffold from `project-template/` to repo root as single code source of truth | Plan approved by owner | Nested template layout | Matches TECHNICAL_ARCHITECTURE §3 and CURSOR_SETUP_GUIDE Step 2 |
| DL-002 | 2026-12-21 | Dev profile DataStore name `FF_Dev_PlayerProfiles_v1` with keys `User_{userId}` | Plan / Phase 0 implementation | — | Isolates dev data; RTBF-friendly key shape |
| DL-003 | 2026-12-21 | When Studio API Services unavailable, use ephemeral in-memory profile (no DataStore write) | Plan / Phase 0 implementation | — | Prefer fail-safe local test over risking store corruption |
| DL-004 | 2026-12-21 | Prompt 0 foundation agent reconciles agent contracts + registers; no design change | Agent (procedural) | — | Confirms decisions 1–31/#35 remain reconstructed working defaults; unknowns stay labelled unknown |
| DL-005 | 2026-12-21 | Dev-only DebugEcho RemoteFunction + DebugPanel gated by FeatureFlags/Environment; no reward grants | Agent (Prompt 1) | — | Foundation validation only; disabled when `IS_PRODUCTION` |
| DL-006 | 2026-12-21 | Unit tests live under `tests/UnitTest` → `ServerStorage.UnitTest` via Rojo; runner Disabled by default | Agent (Prompt 1) | — | Matches Studio unit-test skill harness |
| DL-007 | 2026-12-21 | Weapon mastery categories locked: Melee, Heavy, Ranged, Mage | Owner | — | Four categories; do not invent further families without approval |
| DL-008 | 2026-12-21 | Dual specializations per skill (horizontal balance): Combat Skirmisher/Guardian; Mining Prospector/Excavator; Woodcutting Forester/Lumberjack; Fishing Angler/Netter; Smithing Creation/Refining | Owner | — | First switch free; later primary-currency cost (TEMPORARY amount in Config) |
| DL-009 | 2026-12-21 | Phase 2 Option A depth: player-facing specs/loadouts/transmog/set bonuses; enhancement/enchant hooks only; no advanced smithing quality minigame | Owner | — | Economy merchants/currency naming still deferred |
| DL-010 | 2026-12-21 | `POLISH_UPDATE.md` is mandatory living placeholder backlog; AGENTS.md requires same-task updates | Owner / Phase 2 plan | — | Covers Phase 1 + Phase 2 assets |

