# AGENT_HANDOFF — Forgotten Frontier

**Purpose:** Standard cross-agent handoff contract. Every completing agent updates this file (and appends a dated entry under `docs/agent-handoffs/` when the change is substantial). Incoming agents read this **after** `AGENT_START_HERE.md`.

---

## Contract (must follow)

1. **No chat memory.** Treat repo + Studio as truth.  
2. **Inspect before edit.** Git status, `PROJECT_STATUS.md`, this file, Studio place ID, Rojo map, relevant code.  
3. **Status vocabulary:** `VERIFIED COMPLETE` | `IMPLEMENTED NOT VERIFIED` | `PARTIAL` | `MISSING` | `BLOCKED` | `POST-MVP`. Never mark complete without evidence in `TEST_EVIDENCE.md`.  
4. **Smallest coherent batch.** Update `MVP_TRACEABILITY.csv` rows you touch.  
5. **Assets:** Record candidates in `ASSET_SOURCING_REGISTER.csv`; place Studio instances in `CONTENT_ASSET_REGISTER.md`.  
6. **Stop at approval gates** listed in `AGENT_START_HERE.md` / `AGENTS.md`.  
7. **Do not publish, spend Robux, or touch production data.**  
8. **Do not MCP-edit Rojo-managed scripts while `rojo serve` is connected.**  
9. **Commit only when the owner asks.**  
10. End every session with the completion report block below.

---

## Current handoff snapshot

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Completing role | Phase 6 party / friends / profiles / social / safety |
| Branch | `main` |
| Last committed SHA | `358e974` |
| Working tree | Uncommitted Phase 0–6 code/docs |
| Dev place | Forgotten Frontier — Development `105526720975275` / universe `10792352391` |
| Rojo | `default.project.json`; serve port **34872** |
| Phase | 6 Solo Play foundations verified; two-client social still open |
| Blocker | Owner approval to lock `[PH]` names/numbers. Two-client party still open. Trading/marketplace deferred by owner. Do not publish. |
| Next task | Owner review; optional commit; two-client party verification; reserved hop party restore |

### What the next agent should do first

1. Read `AGENT_START_HERE.md`, `PROJECT_STATUS.md`, `TEST_EVIDENCE.md` (`TE-2026-12-22-PHASE6`).  
2. Read `docs/PARTY_STATE_AND_API.md` and `docs/SOCIAL_SAFETY_REPORT.md`.  
3. Confirm Studio MCP place `105526720975275`. Save the place before reserved-hop tests.  
4. Do not start trading/marketplace unless the owner expands Prompt 7 scope.

### Systems safe to extend

- `src/shared/{PartyLogic,definitions/SocialCatalog}`  
- `src/server/Services/{Party,Social,PartyStore}Service`  
- `src/client/UI/{Party,Social}Controller`  
- Studio `Workspace.World` geometry stays Studio-owned

### Systems not ready / do not fake as complete

- Two-client invite/accept/kick/transfer, party dungeon ready, shared kill progress  
- Reserved hop party restore and partial teleport recovery  
- Cross-server friend join  
- Trading and marketplace  
- Live leaderboards  
- Final party/social art, animation, audio  

---

## Latest completion report

### Handoff report
1. Outcome: partially completed
2. Implemented: Experience PartyService, friends/inspect/privacy, curated signals/emotes, mute/block/report UI, quest share via experience party, dungeon party roster hook, co-op bonus/achievement hooks
3. Changed: party/social services and UI, remotes, profile additive fields, dungeon/quest/event wiring, tracking docs
4. Verification: unit 67/67; Studio Play Solo probes, UI screenshots, Galaxy A06 and Xbox simulator
5. Evidence: `TE-2026-12-22-PHASE6`
6. Remaining: two-client party flows, reserved hop restore, live friend join, trading/marketplace, placeholder UI/audio, owner lock of `[PH]` labels
7. Approvals needed: lock provisional names/numbers; optional git commit; no publish
8. Next handoff: two-client verification, then owner decision on deferred trading/marketplace
