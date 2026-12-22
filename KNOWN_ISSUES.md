# Known Issues — Forgotten Frontier

| ID | Severity | Title | Status | Repro | Workaround | Opened |
|----|----------|-------|--------|-------|------------|--------|
| KI-001 | Medium | Rojo project lived under `project-template/` instead of repo root | Resolved | Root had no `default.project.json` / `src/` | Promoted to root 2026-12-21; template folder emptied/legacy | 2026-12-21 |
| KI-002 | Low | Duplicate docs at repo root and `docs/` | Open | N/A | Prefer `docs/` paths for agents when both exist; do not diverge content | 2026-12-21 |
| KI-003 | Low | `MVP_ROADMAP.md` phase numbers differ from `DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md` | Open | Compare Phase 1 definitions | Sequencing authority = Development Roadmap | 2026-12-21 |
| KI-004 | Medium | Rojo plugin Connect UI not agent-verified | Resolved | N/A | Verified 2026-12-21: plugin Connected to ForgottenFrontier @ localhost:34872 (Disconnect UI + module sync) | 2026-12-21 |
| KI-005 | Info | Studio place/asset backup SOP is thin | Open | N/A | Cloud place persisted; save to Roblox after world edits; register assets | 2026-12-21 |
| KI-006 | High | Studio API Services disabled → no durable DataStore in Studio | Resolved | Previously StudioAccessToApisNotAllowed | Owner enabled API Services on development universe; Phase 2 playtest GetAsync/save verified 2026-12-21 | 2026-12-21 |
| KI-011 | Medium | Phase 2 combat/gather AV are PLACEHOLDER (meshes/anims/SFX) | Open | Visual inspection | Tracked in `POLISH_UPDATE.md`; systems functional with procedural enemies/nodes | 2026-12-21 |
| KI-012 | Low | Fishing full cast→reel loop not MCP-probed end-to-end (no Fish probe op) | Resolved | Previously lacked probe | TE-2026-12-21-PHASE2-GATE: pond+lake cast→reel via `fishCast`/`fishReel` probes | 2026-12-21 |

| KI-007 | Medium | Concurrent MCP + Rojo edits duplicated ModuleScript Source | Mitigated | Edit same script via MCP while `rojo serve` connected | Never MCP-edit Rojo-managed scripts while serving; filesystem is source of truth | 2026-12-21 |
| KI-008 | Info | Early decisions 1–31 / #35 lack original option wording | Open (documentation) | N/A | Use reconstructed working defaults; do not invent historical wording | 2026-12-21 |
| KI-009 | Low | Phase 0 working tree uncommitted relative to `358e974` | Open | `git status` shows scaffold + docs | Owner-requested commit when ready | 2026-12-21 |
| KI-010 | Low | Prompt-pack catalogue docs not all present as standalone files | Partial | `UI_UX_SPECIFICATION.md` still absent | Phase 3 added working `WORLD_AND_LEVEL_DESIGN.md` and `ART_AND_ASSET_BIBLE.md`; remaining specialised bibles later | 2026-12-21 |
| KI-013 | Medium | Phase 3 world is labelled graybox / silent audio | Open | Visual + scene inspection | Tracked in `POLISH_UPDATE.md`; gameplay readable | 2026-12-21 |
| KI-014 | Low | Party travel not verified | Open | PartyService exists; two-client and reserved party hop not run | Solo create/leave verified; record multi-client when a second client is available | 2026-12-21 |
| KI-015 | Low | Mobile HUD overlap on short phone viewports | Mitigated | Device Simulator Galaxy A06 landscape (~705×338) | Compact `HudLayout` keeps objective, compass, hint, and hotbar readable; debug panel hidden on compact; physical phone still untested | 2026-12-21 |
| KI-016 | Low | HUD Mining level can lag snapshot XP | Open | Play HUD showed Mining Lv 1 while miningXP was 60 | Pre-existing display mismatch; gather XP still awards | 2026-12-21 |
| KI-017 | Medium | Phase 4 NPCs, dialogue, journal, quest VFX/SFX remain PLACEHOLDER | Open | Visual inspection of RuntimeNPCs_PH, FF_Dialogue, FF_QuestJournal | Tracked in `POLISH_UPDATE.md`; systems functional | 2026-12-22 |
| KI-018 | Low | Party quest sharing not two-client verified | Open | Share now uses experience `PartyService`; no second Studio client | Solo assist/kill progress verified; record two-client when available | 2026-12-22 |
| KI-019 | Low | Player-facing `complete_dungeon` quest stays locked until dungeon interior exists | Resolved | Accept previously returned INVALID_TARGET while `lockedUntil` blocked the quest | Phase 5 removed the interior lock; force-accept succeeded in TE-2026-12-22-PHASE5 | 2026-12-22 |
| KI-020 | Info | Phase 4 playtests mutated the development profile `TomatoNeenja` | Open | `questDebugFresh` plus quest rewards on user 3327581183 | Dev store only; do not copy to production | 2026-12-22 |
| KI-021 | Medium | Studio Play cannot honestly verify reserved-server dungeon teleports | Resolved | MCP Play `TeleportAsync` reserved hop, return, and 37s rejoin verified in TE-2026-12-22-PHASE5-BLOCKERS | Destination servers load the last saved place; save before reserved hop tests | 2026-12-22 |
| KI-022 | Low | Gate-group party entry not two-client verified | Open | Play Solo; one player | Solo enter verified; confirm nearby eligible allies when a second client is available | 2026-12-22 |
| KI-023 | Info | Phase 5 playtests further mutated development profile `TomatoNeenja` | Open | Dungeon/event probes granted currency, XP, and items | Dev store only | 2026-12-22 |
| KI-024 | Medium | Phase 5 dungeon, boss, event, telegraph, UI, and audio remain PLACEHOLDER | Open | Visual inspection of graybox interior, gold boss cubes, EventGround | Tracked in `POLISH_UPDATE.md` | 2026-12-22 |
| KI-025 | Low | Natural event schedule not waited | Open | Events started via Studio probe; announce delay verified | Probe path verified start/announce/resolve; wait a live 25 min window later | 2026-12-22 |
| KI-026 | Low | Live `TeleportInitFailed` and unauthorized second-player reserved join not induced | Open | Prepare/recover probe restored a ready profile; arrival validation rejected bad roster | Induce a live init failure and a second-client unauthorized join when available | 2026-12-22 |
| KI-027 | Medium | Phase 6 party/social UI, signals, emotes, and audio remain PLACEHOLDER | Open | Visual inspection of FF_Party and FF_Social | Tracked in `POLISH_UPDATE.md`; systems functional with code-built UI | 2026-12-22 |
| KI-028 | Low | Two-client party invite/kick/transfer/dungeon/share not verified | Open | Play Solo; one player | Solo rejects and UI verified; run Server & Clients 2+ when available | 2026-12-22 |
| KI-029 | Low | Compact phone party/social lower actions need scrolling | Open | Galaxy A06 landscape simulator | Primary Leave/Ready and Friends/Mute visible; Kick/Commend sit below the fold | 2026-12-22 |
| KI-030 | Info | Cross-server friend join and Studio `GetPlayerPlaceInstanceAsync` unproven | Open | Studio Play Solo | Same-server join path exists; live follow teleport not tested | 2026-12-22 |
| KI-031 | Info | Phase 6 playtests mutated development profile privacy then restored Public | Open | `socialPrivacy` Friends then Public on user 3327581183 | Dev store only | 2026-12-22 |
