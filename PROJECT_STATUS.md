# Forgotten Frontier — Project Status

**Last updated:** 2026-12-22  
**Current phase:** Phase 6 — Multiplayer, party, friends, profiles, social and safety (prompt-pack Prompt 7 / roadmap Sec 6)  
**Current subphase:** Solo Play foundations verified; two-client, reserved party hop, trading/marketplace, and live leaderboards remain open  
**Last known-good commit:** `358e974` (baseline; working tree still uncommitted — request checkpoint)  
**Branch:** `main` @ `origin/main`  
**Audit:** TE-2026-12-22-PHASE6 (development place; not published)

## Verified features

| Feature | Status | Notes |
|---------|--------|-------|
| Phase 0 runtime foundation | VERIFIED COMPLETE | Remotes, bootstrap, unit harness |
| Phase 1 mining vertical slice | VERIFIED COMPLETE | Durable path available |
| Phase 2 core RPG systems | VERIFIED COMPLETE | TE-2026-12-21-PHASE2-GATE |
| Magical Frontier Town + first region graybox | VERIFIED COMPLETE | Hub 800; gathering districts kept large |
| Checkpoints, discoveries, compass/map | VERIFIED COMPLETE | WorldService + WorldController |
| Five skills in-world | VERIFIED COMPLETE | Mine/chop/fish/smith/combat |
| Narrative bible / NPC / quest catalogues | IMPLEMENTED | Provisional `[PH]` names; owner approval required before lock |
| Quest engine + journal/dialogue | VERIFIED COMPLETE (dev Play) | TE-2026-12-22-PHASE4-CLOSEOUT |
| MVP main arc | VERIFIED COMPLETE (dev Play probes) | Cleaned returning profile |
| Side quests + weekly muster | VERIFIED COMPLETE (dev Play) | Muster now counts live `contribute_event` |
| Dungeon instance lifecycle | VERIFIED COMPLETE (dev Play + reserved hop) | In-place loop, reserved hop/return/rejoin, exit cleanup |
| Encounter framework + Bound Warden `[PH]` | VERIFIED COMPLETE (dev Play probes) | Telegraphs + phase 2; party-2 HP 651 |
| Regional events + Lock Surge `[PH]` | PARTIAL | Announce delay and probe start/resolve verified; natural 25 min timer not waited |
| Contribution / AFK reward floors | PARTIAL | Unit + zero-contribution event resolve; dungeon AFK chest not separately walked |
| Experience party core | VERIFIED COMPLETE (dev Play Solo) | Create/disband, InviteOnly default, member list, privacy |
| Party invite/kick/transfer/ready | PARTIAL | Server + UI present; two-client flows not run |
| Friends / inspect / privacy | PARTIAL | Solo inspect + friends list verified; cross-server join unproven |
| Signals / mute / block / report UI | PARTIAL | Discoverable; live mute/block needs a second player |
| Trading / marketplace | MISSING | Owner deferred Prompt 7 social-only scope |
| Live leaderboards | MISSING | Deferred; native tabs need a published experience |

## Blockers

- **KI-007:** Do not MCP-edit Rojo-managed scripts while `rojo serve` is connected.
- Working tree not committed; owner must request a checkpoint commit.
- **Owner approval:** lock NPC/dungeon/boss/event `[PH]` names and playtest numbers, including party cap 4.
- **KI-014 / KI-018 / KI-022 / KI-028:** Two-client party, share, and gate-group not verified.
- **KI-026 / KI-030:** Live teleport fail, unauthorized reserved join, and cross-server friend join not induced.
- **KI-011 / KI-013 / KI-017 / KI-024 / KI-027:** Visual/audio polish still PLACEHOLDER.
- Trading and marketplace remain unimplemented by owner scope choice, even though the Roadmap Phase 6 exit gate still lists them.

## Next tasks

1. Owner: approve or rename provisional labels and playtest numbers.  
2. Owner: git checkpoint commit of Phases 1–6 when ready.  
3. Two-client invite/accept/kick/transfer, party dungeon ready, and shared kill progress.  
4. Reserved hop party restore after saving the development place.  
5. Owner decision: keep trading/marketplace deferred, or schedule them against the Roadmap Phase 6 exit gate.  
6. Polish pass from `POLISH_UPDATE.md`.

## Environment

| Item | Value |
|------|-------|
| Repo root | `D:\Forgotten_Frontier` |
| Rojo project | `default.project.json` (root) |
| Dev place | Forgotten Frontier — Development |
| Place ID | `105526720975275` |
| Universe ID | `10792352391` |
| Place version after Phase 5 reserved-hop save | 63 |
| Profile store | `FF_Dev_PlayerProfiles_v1` (dev only) |
| Party MemoryStore | `FF_Dev_Parties_v1` (dev only) |

## Honest completion note

Phase 6 delivered an experience party service, friends/inspect/privacy, curated signals, and mute/block/report pathways on the development place. Studio Play Solo verified create/disband, inspect field limits, friends list, signal rejects, and UI discoverability. Two-client party play, reserved hop restore, live friend join, trading, and marketplace were not verified or were explicitly deferred. The game is not launch-ready.
