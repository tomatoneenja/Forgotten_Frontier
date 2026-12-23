# AGENT_START_HERE — Forgotten Frontier

**Read this file first** on every new agent session. Then read `AGENTS.md` and the two current MVP content guides:

- `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`
- `docs\production\Forgotten_Frontier_Master_Production_Prompt_Set_v5.md"`

Do not rely on prior chat memory.

Follow `docs/ART_ENVIRONMENT_UI_WORKFLOW.md` for art, environment and UI/UX work, and `docs/GAME_DESIGN_WORKFLOW.md` for general game design. Constantly improve all documentation for future agents. When owner feedback, a mistake, a slowdown or a verified result shows a better method, update the matching workflow and the other relevant documentation in that same task. Record what to do, what not to do, and how to work for the best quality and the most efficient outcome. Do not leave a known lesson only in chat. Every later agent is expected to do the same.

**Concept gate:** Show concept images to the owner and wait for confirmation before changing live terrain or live art. Finishing a task does not waive this gate. Crownspire is terrain only, with no summit path, foliage or dressing.

**Last reconciled:** 2026-12-23 (Frontier Haven paused by the owner)  
**Current phase:** Phase 2 Environment Rebuild — Frontier Haven paused  
**Exact next task:** Leave Frontier Haven as it stands. The owner is finished with the town for now and will return later. Read `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`. Preserve live IDs. Do not publish.

---

## 1. Game premise and MVP scope

Forgotten Frontier is a Roblox fantasy adventure RPG with five launch skills (**Combat, Mining, Woodcutting, Fishing, Smithing**), one central magical town hub, one medium-dense four-subarea first region, introductory story/quests, one instanced dungeon + dungeon boss, one regional event boss, one or two repeatable events, inventory/equipment/crafting/progression, multiplayer parties, player safety, a fixed-price marketplace, secure trading, and optional **cosmetic-only** monetization. Solo play must remain viable. Targets Roblox PC, mobile, and controller.

Authored MVP content to add — locations, NPCs, items, recipes, quests, enemies, dungeon/event records, quantities and presentation targets — comes from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. Production order and quality bar come from `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`.

**Out of MVP:** guilds, housing, private servers, extra regions/skills/dungeons, buy orders, paid progression advantages, paid randomized rewards, extra premium currency, MVP subscription.

**Palette:** dark slate + gold + teal. Stylized, readable fantasy.

---

## 2. Project identity (verified this audit)

| Item | Value |
|------|-------|
| Repo root | `D:\Forgotten_Frontier` |
| Git branch | `main` (tracks `origin/main`) |
| Last known-good **committed** SHA | `2899dbd` — *Land Phases 0-6 gameplay and promote the Rojo project to the repo root.* |
| Working tree | Dirty: uncommitted Prompt 0–1 code, catalogues, Studio markers, and docs |
| Rojo project file | `D:\Forgotten_Frontier\default.project.json` |
| Rojo version | 7.8.1 (pinned in `rokit.toml`) |
| Rokit | 1.2.0 |
| Dev place name | Forgotten Frontier — Development |
| Place ID | `105526720975275` |
| Universe ID | `10792352391` |
| Cloud-persisted | Yes (Studio reported `persistedToCloud: true`) |
| Profile DataStore (dev) | `FF_Dev_PlayerProfiles_v1` keys `User_{userId}` |

**Do not recreate the project.** It is already initialized: Git, Rojo at repo root, Studio MCP connected to the development place, server/client/shared bootstraps, and a test ProfileService exist.

---

## 3. Rojo commands

```powershell
# From repo root
rokit install
rojo --version
rojo build -o build/ForgottenFrontier_dev.rbxlx
rojo serve default.project.json --port 34872
```

In Studio: Rojo plugin → Connect → `localhost:34872`.

**Ownership rule:** filesystem owns Rojo-managed scripts under `src/`. Never MCP-edit or Studio-edit those scripts while `rojo serve` is connected (duplicate Source concatenation was observed once — KI-007).

---

## 4. Folder map

```text
D:\Forgotten_Frontier\
  AGENT_START_HERE.md          ← you are here
  AGENT_HANDOFF.md             ← cross-agent contract
  AGENTS.md                    ← standing agent rules
  PROJECT_STATUS.md
  MVP_TRACEABILITY.csv
  ASSET_SOURCING_REGISTER.csv
  CONTENT_ASSET_REGISTER.md
  TEST_EVIDENCE.md
  KNOWN_ISSUES.md
  SECURITY_REVIEW.md
  PERFORMANCE_BUDGET.md
  TERRAIN_HANDOFF_TO_ENVIRONMENT_ART.md  ← Prompt 2 map, anchors, lighting, ambiance
  WORLD_TERRAIN_DESIGN_PROFILE.md       ← how later terrain must match this world
  DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md
  Game_Design_Bible.md
  decision_register.csv
  DECISION_RECONSTRUCTION_NOTES.md
  TECHNICAL_ARCHITECTURE.md
  PLAYER_DATA_SCHEMA.md
  default.project.json         ← active Rojo map
  rokit.toml
  src/
    client/                    → StarterPlayer.StarterPlayerScripts.Client
    server/                    → ServerScriptService.Server
    shared/                    → ReplicatedStorage.Shared
  tests/
  assets/
    references/ source/ exports/ placeholders/ licenses/
  build/                       ← local Rojo build output (gitignored)
  docs/
    production/AGENT_INDEPENDENT_PROMPT_PACK.md          ← historical original Phases 0–6
    production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md
    production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md
    phase-plans/ phase-reports/ agent-handoffs/
    *.md                       ← often mirrors root docs (prefer docs/ when both exist; do not diverge)
  project-template/            ← legacy nest; content promoted to root (see KI-001)
  .cursor/rules/ mcp.json
```

**Document path note:** Many design docs exist both at repo root and under `docs/`. Prefer `docs/` for agent reading when content matches; do not create a third competing copy. Root tracking files listed in the prompt pack stay at root.

---

## 5. Source-of-truth documents (precedence)

1. Latest explicit owner instruction or approval  
2. Latest locked row in `decision_register.csv` (later decisions may supersede earlier ones)  
3. `Game_Design_Bible.md` / `docs/Game_Design_Bible.md`  
4. `TECHNICAL_ARCHITECTURE.md`, `PLAYER_DATA_SCHEMA.md`  
5. `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` (authored MVP content to add)  
6. `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md` (current Prompts 0–4 sequence)  
7. `DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md` (launch scope, original phase history, release gates)  
8. This file, `AGENTS.md`  
9. Existing code, Studio state, and older Phase 3–5 working catalogues as **evidence**, not proof of approval  

`docs/production/AGENT_INDEPENDENT_PROMPT_PACK.md` is the historical pack for original Phases 0–6. Current building and content work follow the two MVP content files.

Older catalogues (`docs/NARRATIVE_CONTENT_BIBLE.md`, `WORLD_AND_LEVEL_DESIGN.md`, NPC/quest/dungeon specs) remain useful implementation evidence. When they disagree with the Content Bible on content to add, follow the Content Bible, preserve stable IDs, and record the mapping.

Where the MVP content files name `POLISH_BACKLOG.md`, update the existing `POLISH_UPDATE.md`.

**Supersessions to remember:** #257 supersedes #217 (no planned private servers); #272/#274 supersede #266 (no paid gameplay boosts). The expansion pack v3 supersedes the original prompt pack as the current production sequence.

Decisions 1–31 and decision 35 are **reconstructed / letter-only**. Do not claim original option wording is known. See `DECISION_RECONSTRUCTION_NOTES.md`.

---

## 6. Studio MCP connection expectations

- MCP server: `.cursor/mcp.json` → `Roblox_Studio` via local `mcp.bat`  
- Confirm connected Studio with `list_roblox_studios` before mutating anything  
- Target must be **Forgotten Frontier — Development** (`105526720975275` / universe `10792352391`)  
- Discover tools at runtime (`list_roblox_skills`, tool schema inspection); never assume a tool exists  
- Prefer `execute_luau` / inspect / playtest tools for verification  
- **Never publish**, change production settings, spend Robux, or activate monetization without explicit owner approval  

**MCP tools observed available this audit (non-exhaustive):**  
`list_roblox_studios`, `get_studio_state`, `search_game_tree`, `inspect_instance`, `execute_luau`, `script_search`, `script_read`, `get_console_output`, `start_stop_play`, `screen_capture`, `list_roblox_skills`, `get_roblox_skill`, `get_best_practices`, `get_permissions`, `open_cloud_invoke`, generation helpers (`generate_mesh`, `generate_material`, `generate_animation`, …), input helpers, and others. Always re-list before depending on a tool.

---

## 7. Code vs Studio ownership

| Owned by filesystem (Rojo) | Owned by Studio |
|----------------------------|-----------------|
| `src/shared/**` → `ReplicatedStorage.Shared` | Workspace world geometry, Terrain, graybox placements |
| `src/server/**` → `ServerScriptService.Server` | Lighting, atmosphere, authored models/animations not yet filed |
| `src/client/**` → `StarterPlayerScripts.Client` | Cloud place visual scenes |
| `ReplicatedStorage.Remotes` folder shell (instances may be created at runtime) | Any future non-Rojo assets recorded in `CONTENT_ASSET_REGISTER.md` |

`$ignoreUnknownInstances: true` is set on mapped services so Studio-only children are preserved.

---

## 8. Safety / approval gates

Ask the owner before:

- Publishing, public access changes, production settings/data changes  
- Spending Robux / paid Creator Store / paid plugins / live monetization  
- Broad capability grants (network, DataStore, loadstring, unfamiliar requires)  
- Deleting or bulk-replacing substantial Studio content  
- Changing locked design decisions or breaking data-schema changes  
- Using external assets with unclear rights  
- Announcing release dates or public marketing claims  

**Technical non-negotiables:** server-authoritative gameplay/economy; central ProfileService; versioned schema + migrations; session lock; autosave; fail-closed loads (never blank-overwrite inaccessible data); validate and rate-limit remotes; isolate `FF_Dev_*` stores from any future production stores.

---

## 9. What is actually done (honest)

**Verified / present:**

- Repo + remote + Cursor rules + Studio MCP on development place  
- Rojo at **repo root**; serve on `34872`  
- Phase 0–2 runtime, gathering, combat, fishing, smithing, merchant, contracts  
- Phase 3 graybox: `Workspace.World` hub + four provisional subareas + outpost + dungeon exterior  
- WorldService checkpoints/discoveries/safe zones; compass/map UI  
- Phase 4 quests/journal and Phase 5 dungeon/events (see `TEST_EVIDENCE.md`)  
- Phase 6 experience party, inspect/privacy, friends list, signals, and safety UI (TE-2026-12-22-PHASE6)  
- Prompt 1 catalogues and additive storage/marketplace/trade services (TE-2026-12-22-PROMPT1)  
- Unit tests 82/82  
- Compact HUD readable on Galaxy A06 simulator; party/social lower actions still scroll on compact  

**Not done / remaining:**

- Final art, ambience audio, polished HUD  
- Two-client party invite/dungeon/share  
- Two-client marketplace buy and direct trade  
- Cross-server friend join and reserved party hop restore  
- Live leaderboards  
- Physical phone HUD pass  
- Prompt 2 world dressing, Prompt 3 presentation, Prompt 4 integration  
- Git commit of the working tree (owner must request)

---

## 10. Exact next task

1. **Owner:** Optional git checkpoint. Flag only if renaming locked display names or reorienting the world. Do not publish.  
2. **Agent:** Do not continue Frontier Haven work unless the owner asks. The town handoff is `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`. Preserve live IDs. Do not restart original Phases 0–6.  
3. Remaining verification still open: two-client party/marketplace/trade, dungeon ready, shared kill progress, and reserved-hop restore. Keep party cap 4 and co-op bonus `[PH]` until owner lock.
