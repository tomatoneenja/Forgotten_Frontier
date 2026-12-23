# Test Evidence — Forgotten Frontier

Entries record actual tests only. Do not mark PASS without observed results.

---

## TE-2026-12-23-CROWNPIRE-TERRAIN

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Environment | Studio Edit |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Removed `Workspace.World.Art.Crownspire`. Rebuilt the corridor from the original Prompt 1 terrain generator, stored `ServerStorage.FF_Crownspire_PreSculpt`, and resculpted Crownspire. Sampled summit height, protected anchors, trail elevations and sightlines. Reviewed Edit-mode views from Haven, Wayfarer, Ironridge and above. |
| Result | **PASS** in Edit mode. Summit about Y 492 at `(0, 768)`. No Crownspire dressing remains. Outerwood, Deepwood, Ironridge Lower Pass, Wayfarer and Haven anchors stayed within about 2 studs of the original ground. Trail elevations rise from Y 41 to Y 471. Sightlines from Haven, Outerwood, Deepwood, Grove, Ironridge, Wayfarer, Ruins, Ashen, south and east reach the summit or its immediate shoulder. Not Play-tested. |

## TE-2026-12-23-CROWNPIRE-RANGE

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Environment | Studio Edit |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Offline concept of a ridge-and-valley range, owner approval, then live resculpt from `ServerStorage.FF_Crownspire_PreSculpt`. Removed the summit trail. Sampled summit height, materials, protected anchors and sightlines. Reviewed Edit views from Haven, the east, the west and above. |
| Result | **PASS** in Edit mode. Summit about Y 502 at `(28, 764)`. No Crownspire dressing. Sampled corridor cells were mostly snow, with rock on steep faces and only 2 ground cells. Protected anchors stayed within about 2 studs of the original ground. Outerwood, Deepwood, Grove, Ironridge, Ashen, south and east have clear summit sightlines. Haven, Wayfarer and Ruins are interrupted by nearer Crownspire peaks. Not Play-tested. |

## TE-2026-12-23-HAVEN-WRAPUP

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Environment | Studio Edit |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Inspected `Workspace.World.Art.Haven` after the owner asked to undo the perimeter foliage. |
| Result | **PASS.** `Haven.CityWall` remains. `Haven.WallFoliage` is absent. Haven has 5,905 BaseParts, matching the pre-foliage backup. |
| Evidence | Place version 226. Wrap-up `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`. |
| Limits | Edit-mode inspection only. |

---

## TE-2026-12-23-HAVEN-CITY-WALL

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Environment | Studio Edit |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Isolated wall-bay and road-gate prototype, then live city wall. Reviewed overhead and player-height views of the west, east, north and south gates and the corner towers. Checked gate passage volumes and curtain plinth seating. |
| Result | **PASS** in Edit mode. The enclosure is continuous. All four gate passages are open. Fisher home and Net Loft are inside the south jog. Dock Lane remains outside the south gate. Curtain plinths sit in the terrain. |
| Evidence | Saved as place version 223. Rollback copy `ServerStorage.FF_Haven_PreCityWall`. Mockup `docs/phase2-rebuild-evidence/haven_city_wall_plan.png`. |
| Limits | Edit-mode visual review only. No Play session after this build. Wall and new gates are Part-built draft art. |

---

## TE-2026-12-23-HAVEN-STRAIGHT-PATHS

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Environment | Studio Edit |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Replaced the wiggly Haven lanes and walks with straight runs and beveled corners. Reviewed overhead and player-height views of the square, lanes, market, storehouse, training, hall, residences and dock. |
| Result | **PASS** for the requested straight-path correction. Secondary lanes are cobble, door walks are limestone flags, the market court is a slate checker, and the main roads carry stone bands. |
| Evidence | Saved as place version 219. Rollback copy `ServerStorage.FF_Haven_PreStraightPaths`. |
| Limits | Edit-mode visual review only. No Play session after this revision. Some corners remain simple chamfers rather than fully dressed junctions. |

---

## TE-2026-12-23-HAVEN-LAYOUT-FIX

| Field | Value |
|-------|-------|
| Date | 2026-12-23 |
| Environment | Studio Edit |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Backed up Haven; spread outer buildings; rebuilt streets; closed house doors; removed stray clutter; reviewed overhead and player-height views |
| Result | **PASS** for marker preservation. Visual review of arrival, square, both regional roads, forge, market, residences, storage, training and dock. |
| Evidence | 234 gameplay snapshot records unchanged. Greenveil road runs west and Ironridge road runs east from the square. Saved as place version 210. |
| Limits | No new Play session after this layout revision. |

---

## TE-2026-12-22-PROMPT-B-HAVEN

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit and one Play session; MCP |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Compared 234 `GameplaySnapshot` records; captured arrival, four square views, skyline, forge exterior and interior, market, hall exterior and interior, storage, training, waterfront, residential lane and north exit; started Play |
| Result | **PASS** for preservation and startup. Visual review scored 4 in each category after rework. |
| Evidence | All 234 marker positions matched the backup. Play spawned the character at `(0, 29.1, -80)`. Server bootstrap ready, profile load ok, 25 NPCs spawned, InteractionService registry 139. Interaction tags remain on quest, contract, dock, merchant, copper, checkpoint, market kiosk, bank kiosk and forge anvil. `ForgeAnvil_PH.Anvil` and `CopperVein_PH.Body` remain. |
| Scores | Overall composition 4; architecture quality 4; asset cohesion 4; detail/decoration quality 4; purposeful density 4; town identity 4; route readability 4; player scale 4; visual polish 4; performance 4 |
| Rework | Inverted gables corrected; shed roofs replaced with gables; bare interior lamps housed; forge anvil bay opened; training yard and dock dressed; north exit foliage moved off the signs |
| Limits | Captures were session-only and were not saved as image files. Individual interaction remotes were not each fired during Play. Haven art is about 5,360 BaseParts and 47 enabled PointLights. |
| Rollback | `ServerStorage.FF_Phase2RebuildBackup_Haven`; backup place version 200; Git `2899dbd` |

---

## TE-2026-12-21-AUDIT

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Cursor workspace `D:\Forgotten_Frontier`; Studio Edit; MCP connected |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Inspect Git status/remote; list docs; inspect Studio DataModel; check Rojo under `project-template/`; confirm MCP tools |
| Result | **PASS** (audit complete) |
| Evidence | Clean `main` @ `358e974` at time of first audit; Studio Workspace = Baseplate + SpawnLocation |
| Notes | Superseded for current tree state by TE-2026-12-21-FOUNDATION |

---

## TE-2026-12-21-ROJO

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Repo root after scaffold promotion; Rojo 7.8.1 |
| Place | Forgotten Frontier — Development |
| Steps | Promote scaffold to root; `rojo --version` → 7.8.1; `rojo build` → `build/ForgottenFrontier_dev.rbxlx`; `rojo serve` on port 34872; SyncProbe ModuleScript present under `ReplicatedStorage.Shared` |
| Result | **PASS** (CLI build + serve + Shared SyncProbe present) |
| Evidence | Build exit 0; serve listening localhost:34872; Studio Shared contains SyncProbe/Config/Logger/Types/RemoteNames |
| Notes | Live plugin Connect UI not driven by agent (KI-004). Avoid concurrent MCP + Rojo edits (KI-007). |

---

## TE-2026-12-21-PLAYTEST

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play via MCP `start_stop_play` |
| Place | Forgotten Frontier — Development |
| Steps | Start play; read Output; capture Client viewport; stop play |
| Result | **PASS** |
| Evidence | Console: ServerBootstrap Starting/Ready, Remotes ready, PlayerAdded, ProfileService ephemeral WARN (Studio API off), ClientBootstrap Starting/Ready, Profile Ready. Screenshot noted as `Phase0_Playtest_LoadState`: UI bar `Ready — Lv 1 — 0 coin` |
| Notes | Durable DataStore path **NOT TESTED** until Studio API Services enabled. |

---

## TE-2026-12-21-PROFILE-EPHEMERAL

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Same playtest as TE-2026-12-21-PLAYTEST |
| Steps | Observe ProfileService when GetAsync rejected |
| Result | **PASS** (safe Studio fallback) |
| Evidence | `StudioAccessToApisNotAllowed` → WARN → ephemeral profile → client Ready; no blank overwrite of store |
| Notes | Fail-closed durable path still needs API-enabled retest |

---

## TE-2026-12-21-FOUNDATION

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Independent Prompt 0 agent; repo + Studio MCP |
| Place | Forgotten Frontier — Development (`105526720975275` / universe `10792352391`) |
| Steps | Re-audit Git (`main` @ `358e974`, dirty working tree); confirm root `default.project.json`; list MCP Studio connection; `execute_luau` hierarchy walk of Shared/Server/Client/Workspace; confirm remotes folder + Profile stack modules; create/reconcile agent docs and registers; note decision reconstruction constraints |
| Result | **PASS** (foundation audit + docs) |
| Evidence | Studio tree matches Rojo map; MCP `list_roblox_studios` shows correct place; documents written at repo root; `MVP_TRACEABILITY.csv` / `ASSET_SOURCING_REGISTER.csv` generated |
| Notes | Project already initialized — not recreated. Phase 0 exit gate still blocked by KI-006. |

---

## TE-2026-12-21-ROJO-REVERIFY

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Repo root; Rojo 7.8.1; Rokit 1.2.0 |
| Steps | `rojo build -o build/ForgottenFrontier_dev.rbxlx` |
| Result | **PASS** |
| Evidence | Exit 0; output `build/ForgottenFrontier_dev.rbxlx` (~23488 bytes) timestamped this session |
| Notes | Serve process separately configured for port 34872; plugin UI not re-verified |

---

## TE-2026-12-21-PLAYTEST-REVERIFY

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play via MCP `start_stop_play` (fresh cycle this foundation pass) |
| Place | Forgotten Frontier — Development |
| Steps | Start play; read Output; stop play |
| Result | **PASS** |
| Evidence | Console: ServerBootstrap Starting → Remotes ready → ServerBootstrap Ready → PlayerAdded → `StudioAccessToApisNotAllowed` on `FF_Dev_PlayerProfiles_v1` → ProfileService ephemeral WARN → ClientBootstrap Starting/Ready → Profile Ready |
| Notes | Durable path still blocked (KI-006). Screen capture skipped (tool requires `capture_id`). |

---

## TE-2026-12-21-FOUNDATION-RUNTIME

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Repo root; Rojo 7.8.1 serve `localhost:34872`; Studio MCP Play |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Verify toolchain; implement foundation modules; Rojo Connect (plugin Disconnect UI + ForgottenFrontier@34872); Play; inspect console; exercise RemoteGate reject/rate-limit; capture Client viewport |
| Result | **PASS** (runtime foundation; durable profile still BLOCKED) |
| Evidence | Console: BootGuard single start; init order `RemoteGate -> ProfileService -> DebugRemoteService`; PlayerAdded; ephemeral profile WARN on `FF_Dev_PlayerProfiles_v1` only; Client Ready + DebugPanel; screenshot `Phase0_Foundation_Playtest` (Ready bar + FF Debug + Blockout fixtures). RemoteGate: currency reject, oversize reject, rate limit at token 9. Place save version 8 (Blockout fixtures). |
| Notes | No production DataStore touched. KI-006 unchanged. |

---

## TE-2026-12-21-UNIT

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play Server DataModel; `ServerStorage.UnitTest.RunUnitTest` |
| Steps | `require(ServerStorage.UnitTest.RunUnitTest)(nil, 5)` |
| Result | **PASS** |
| Evidence | `[SUMMARY] 13 run, 13 passed, 0 failed, 0.002s` — Lifecycle (2), RateLimiter (3), Result (3), Validate (5) |
| Notes | UnitTestRunner Script remains Disabled. Superseded count by TE-2026-12-21-UNIT-PHASE1. |

---

## TE-2026-12-21-UNIT-PHASE1

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play Server; Phase 1 slice modules synced |
| Steps | `require(ServerStorage.UnitTest.RunUnitTest)(nil, 5)` |
| Result | **PASS** |
| Evidence | `[SUMMARY] 22 run, 22 passed, 0 failed` — prior 13 + Items_Test (7) + ProfileDefaults_Test (2) |
| Notes | Covers item/recipe/node IDs, XP curve ratio, defaults shape fill |

---

## TE-2026-12-21-PHASE1-SLICE

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play; ephemeral profiles (KI-006); owner choice 2 |
| Place | Forgotten Frontier — Development (`105526720975275`) place v11 |
| Steps | Boot services; grant starter pickaxe + intro quest; client mine Completes; OUT_OF_RANGE far mine; server probe mine→smelt→bracelet→equip; depleted NODE_DEPLETED; invalid item add; unit 22/22; Client HUD screenshot |
| Result | **PASS** (gameplay loop on ephemeral; durable rejoin **deferred**) |
| Evidence | Console: InteractionService registry=3; Quest completed; Craft ok smelt + bracelet; Mining XP awards; screenshot `Phase1_MiningSlice_HUD` (Adventurer/Mining bars + objective). Probe: far=`OUT_OF_RANGE`, depleted=`NODE_DEPLETED`, badAdd=`INVALID_ITEM`, equip stats `miningPower=2 defense=1`, `accessoryEquipped=true`, `questDone=true` |
| Notes | Leave/rejoin durable restore not tested (KI-006). Multi-client isolation not tested this session. Audio placeholders silent. |

---

## TE-2026-12-21-MINING-MULTISWING-UX

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play; Rojo-synced Phase 1; ephemeral profiles (KI-006) |
| Place | Forgotten Frontier — Development (`105526720975275`) |
| Steps | Restart Play after sync; equip copper pickaxe; teleport to `mine_copper_vein_01`; press E once; observe client hold UI; confirm deplete + toast |
| Result | **PASS** |
| Evidence | Client capture `mine_swing_1`: prompt **Mining… 1/3** with teal hold bar mid-fill after one E. Console: `GatheringService MineChannel … hits=3 … depleted=true` (twice across resets). Post-mine capture `mine_after_three_swings`: toast **Ore gathered!**, quest advances to forge step; probe snapshot `ore=2` `miningXP=30`. Edit+Play DataModels contain `_multiSwing` / `hitCount` / wind-up wait. |
| Notes | One E = three timed bar fills (client) matched to per-hit server `task.wait(MINING_HIT_COOLDOWN_SECONDS)`. Held pickaxe still required. Pickaxe grip orientation still visually awkward (optional polish). Durable rejoin still deferred (KI-006). |

---

## TE-2026-12-21-PHASE1-CLOSEOUT

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play; API Services enabled; Development `105526720975275` |
| Steps | Audit prompt-pack 2.1–2.8 + roadmap §1.1–1.7 vs tree/Studio; Profile Load from DataStore; probe snapshot; GetAsync `User_<id>` Phase 1 fields |
| Result | **PASS** for Phase 1 exit gate (durable now verified). Residual: mobile E2E, multi-client isolation, AV polish (`POLISH_UPDATE.md`) |
| Evidence | Console `Profile Load ok … latencyMs=687`. Live snapshot `ore=7 miningXP=45 questDone=true`. DataStore GetAsync: `schema=1 miningXP=45 ore=7 equipTool=<uuid> questDone=true invN=13 adventurerXP=55`. Studio: CopperVein/Forge/Pickaxe/meshes present; forge at (-24,2,16) away from talk marker; `FF_Interactable` count≥7 |
| Notes | Supersedes KI-006 deferral on P1-1.7. Traceability P1 persistence rows updated. Stale handoff text that still says “ephemeral only” is historical. |

---

## TE-2026-12-21-PHASE2-CORE

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play; Rojo-synced Phase 2; API Services enabled (dev universe) |
| Place | Forgotten Frontier � Development (`105526720975275`) |
| Steps | Boot all Phase 2 services; unit harness; probe specs/contracts/combat/chop/craft/station gate; DataStore GetAsync after saves |
| Result | **PASS** (systems); fishing reel **PARTIAL** (KI-012) |
| Evidence | Unit tests **31/31**. Console: EnemyService 5 spawns; Interaction registry=7; Profile Load ok from DataStore. Probe: `chooseSpec` Combat+Mining ok; `acceptContract` ok; woodcutting deplete `log_softwood` x3 + `woodXP=14`; craft without station `WRONG_STATION`; craft with `craft_forge_01` ok; combat hits damage=17 then kill; Melee mastery xp=12; durable GetAsync `woodXP=14` + specs + mastery present |
| Notes | Enemies/nodes PLACEHOLDER (`POLISH_UPDATE.md`). Multi-client isolation not retested. |

---

## TE-2026-12-21-HOTBAR

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play; Rojo-synced; Development place `105526720975275` |
| Steps | Boot with 6-slot hotbar; seed starters; ActivateHotbar 2→1; Attack with sword drawn; Attack while pickaxe drawn |
| Result | **PASS** |
| Evidence | Client: slots `[Copper Sword, Copper Pickaxe, Copper Axe, Copper Fishing Rod, empty, empty]`; active slot 1; `Holding: [1] Copper Sword`. Swap to pickaxe updates held label + stroke. Sword Attack awarded Combat XP (`AwardSkillXP … skill=Combat amount=3`). No second Combat XP while pickaxe held. Migration hang from `table.insert(nil)` hotbar pad fixed (profile Load ok after fix). |
| Notes | Click-raycast combat + ATK nearest verified via CombatAction remote; full mouse-click on enemy mesh is same client path. |

---

## TE-2026-12-21-PHASE2-GATE

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play; Development `105526720975275`; Rojo-synced gate close |
| Steps | grantCoins; enhance sword ×2; merchantBuy ore×2; fishCast/reel pond; setSkill Fishing 3; fishCast/reel lake |
| Result | **PASS** |
| Evidence | Enhance +1 cost 25, +2 cost 50. Merchant buy `ore_copper` qty=2 cost=12. Pond reel `fish_minnow`×2 + Fishing XP 12. Lake reel `fish_trout`×1. Interaction registry count=9 (merchant + lake added). |
| Notes | Enchant picker still schema-only (PARTIAL). Loadout/transmog UI deferred. Group-scaling MISSING (non-blocking for graybox). KI-012 closed. |

---

## TE-2026-12-21-PHASE3-WORLD

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play + Edit; Rojo-synced; Development place `105526720975275` / universe `10792352391`; saved place version 32 |
| Steps | Boot WorldService; unit harness; walk routes; five skill loops in-world; outpost/hub merchants; discoveries/checkpoints; dungeon inspect; death respawn; fall recovery (prior session); scene analysis; device simulator |
| Result | **PASS** (graybox acceptance); party travel **NOT TESTED**; physical mobile **NOT TESTED** |
| Evidence | Unit **39/39**. Console: `WorldService Started checkpoints=7 safe=7 shortcuts=4`; `EnemyService Started with 10 spawn points`; Interaction registry=59. Spawn safe=true; hub enemy count=0; wilderness safe=false. Hub buy ok; far buy `OUT_OF_RANGE`; outpost buy ok. Dungeon Talk completed stub quest. Defeat at wilderness respawned at dungeon checkpoint `(0, 5.8, 478)` safe=true. Duplicate beacon discovery `alreadyClaimed=true`. Mine/chop/fish/smith/combat probes succeeded in relocated districts. Path times: spawn→forge 7.3s, vein→gate 13.5s, gate→softwood 11.7s, circuit legs ~20–36s. SceneAnalysis Client: 46 draw calls / 24432 tris (incl. shadows). Device Simulator 780×360: compass + Map[M] visible; HUD overlap remains (KI-015). |
| Notes | Subarea names provisional. Bank/marketplace kiosks talk-only. Dungeon interior not built. Buildings use non-colliding door openings so forge/merchant are reachable. No PartyService. Closeout follow-up: TE-2026-12-21-PHASE3-CLOSEOUT. |

---

## TE-2026-12-21-PHASE3-CLOSEOUT

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play + Edit; Rojo-synced client HUD; Development place `105526720975275` / universe `10792352391`; saved place version 35 |
| Steps | Move/de-collide path signs; shift notice board and Oldwatch tower off routes; add Oldwatch LoopEast/LoopWest/BranchWest; compact HUD via HudLayout; re-walk hub → Softwood → Oldwatch loops → dungeon; Galaxy A06 HUD capture; restore Device Simulator to default |
| Result | **PASS** for closeout blockers. Party travel **NOT TESTED**. Physical mobile **NOT TESTED**. Unit harness **NOT RE-RUN**. |
| Evidence | Signs CanCollide=false and offset from path centres. Watchtower_PH at `(62, 15, 400)`. Main walk reached Softwood, overlook, Oldwatch, dungeon gate. East loop walked joinS → LoopEast → joinN. West loop walked mid → `(-34.7, 4.8, 398.9)` → north loop → main. Pathfinding Success for hub→Softwood, Softwood→Oldwatch, Oldwatch→dungeon, both Oldwatch loops. Galaxy A06 viewport `705×338`: Objective, Compass, AlwaysHint, Hotbar had no pairwise overlap in AbsolutePosition checks; screenshot shows those four readable. Debug panel hidden on compact. Simulator restored to `default`. |
| Notes | AlwaysHint still uses plaza onboarding copy in the region. Oldwatch bandit can interrupt a loop walk and respawn at last checkpoint. Graybox art/audio remain placeholders. Place saved, not published. |

---

## TE-2026-12-21-MAP-RADIAL

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play + Edit; Development place `105526720975275` / universe `10792352391`; saved place version 39; not published |
| Steps | Rebuild hub at origin; four skill paths; interconnects; north dungeon converge; enlarge districts; add PLACEHOLDER dressing; Play walk spawn→gate→wood, mining, combat, fishing; mining→wood north link→outpost→dungeon; return toward hub |
| Result | **PASS** for reachability of the four skill districts and dungeon gate. Travel times **NOT REMEASURED**. Party travel **NOT TESTED**. Physical mobile **NOT TESTED**. Unit harness **NOT RE-RUN**. |
| Evidence | Console: Interaction registry=59; `WorldService Started checkpoints=7 safe=7 shortcuts=4`; `EnemyService Started with 10 spawn points`. Spawn landed `(0, 6.7, -22)`. Walks reached Softwood `(-100, 360)`, Copperdeep `(-234, 286)`, Oldwatch `(109, 353)`, Lanternmere `(240, 300)`, dungeon `(0, 721)`. Mining north path to `(-240, 390)` then wood north `(-100, 450)` then outpost then dungeon succeeded. Some `character_navigation` calls returned Path Blocked even after the character arrived; waypoint retries completed the route. |
| Notes | Graybox dressing remains PLACEHOLDER (~1370 decor descendants). Woodcutting side loops can still be dense. Pathfinding is less reliable off the main skill roads. Final art/audio not started. Phase 4 not started. |
| Notes (superseded layout) | District centres, hub size, and dungeon Z in this entry were replaced by TE-2026-12-21-MAP-TIERS. |

---

## TE-2026-12-21-MAP-TIERS

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play + Edit; Development place `105526720975275` / universe `10792352391`; saved place version 44; not published |
| Steps | Enlarge hub to 320 and skill plates; pull Softwood/Oldwatch to z≈290; add 4 graybox bands per skill; move mining into a Y=-11 mineshaft; pull outpost to z=455 and dungeon gate to z=567; rebuild cave connectors after blocked tunnels; Play walk spawn→mine yard→T1→T2→T3→T4→surface; Softwood T1→T4; Oldwatch toward T4; Lanternmere T1→T4; dungeon gate; return hub |
| Result | **PASS** for reachability of the enlarged hub, four skill bands, underground mine T1–T4, and closer dungeon gate. Travel times **NOT REMEASURED**. Party travel **NOT TESTED**. Physical mobile **NOT TESTED**. Unit harness **NOT RE-RUN**. |
| Evidence | Console: Interaction registry=59; `WorldService Started checkpoints=7 safe=7 shortcuts=4`; `EnemyService Started with 12 spawn points`; Profile load ok. Mine descent landed T1 `(-230, -6.2, 235)`. MoveTo reached T2 `(-299, -6.2, 262)`, T3 `(-365, -6.2, 300)`, T4 `(-414, -6.2, 340)`, then surface yard `(-212, 5.4, 181)`. Softwood T4 `(-110, 5.8, 369)`. Fishing T1/T4 and dungeon `(4.4, 5.8, 542)`. Hub return `(0.1, 7.8, 0.4)`. Some `character_navigation` calls returned Path Blocked even after arrival; MoveTo hops completed those cave/surface segments. |
| Notes | Skill bands reuse existing node/enemy definitions; four spatial tiers are layout/difficulty dressing, not new content IDs. Path/district dressing kits from the earlier decorated pass remain stripped. Cave ceilings read light in screenshots. `character_navigation` remains unreliable underground and in dense graybox. Phase 4 not started. Layout coordinates in this entry were replaced by TE-2026-12-21-MAP-5X. |

---

## TE-2026-12-21-MAP-5X

| Field | Value |
|-------|-------|
| Date | 2026-12-21 |
| Environment | Studio Play + Edit; Development place `105526720975275` / universe `10792352391`; saved place version 50; not published |
| Steps | Relayout 5× hub (1600) with mining west, fishing east, woodcutting front-left, combat front-right; rebuild mine mouth/ramp; add Terrain mounds, yaw/Y jitter, PathDress/NatureDress; tag shortcut gates; Play walk spawn→mine camp→ramp→T1→surface; wood T1; combat T1→T4; fish T1→T4; gate→outpost→dungeon; return hub |
| Result | **PASS** for reachability of the 5× hub, four skill districts, underground mine T1, and dungeon gate. Travel times **NOT REMEASURED**. Party travel **NOT TESTED**. Physical mobile **NOT TESTED**. Unit harness **NOT RE-RUN**. Full T2–T4 cave walk **NOT RE-RUN** this pass after the mouth rebuild (T1 in/out walked). |
| Evidence | Console: Interaction registry=56; `WorldService Started checkpoints=7 safe=7 shortcuts=4`; `EnemyService Started with 12 spawn points`; Profile load ok. Spawn `(0, 8.5, -70)`. Mine camp `(-1119.7, 10.5, 20.0)`, T1 `(-1384.2, -5.9, 129.3)`, surface camp `(-1134.0, 10.5, 24.2)`. Wood T1 approach `(-436.4, 12.3, 1141.1)`. Combat T1 `(479.5, 14.6, 1179.9)` and T4 `(759.5, 20.7, 2254.6)`. Fish T1 `(1118.6, 11.9, 20.7)` and T4 `(2179.8, 11.7, 169.7)`. Outpost `(0.0, 12.6, 2559.7)`, dungeon `(-0.1, 12.2, 2899.8)`. Hub return `(0.1, 7.8, 0.4)`. Some `character_navigation` calls returned Path Blocked / no route; waypoint or later retries completed the walked routes. |
| Notes | Graybox remains PLACEHOLDER. Land plates are still readable as Parts; Terrain mounds and NatureDress add relief and clutter. Fishing shore is still flatter than the forest/ruins. Cave lighting is improved but still dark. `character_navigation` remains unreliable in dense graybox. Phase 4 not started. Hub size in this entry was later reduced; see TE-2026-12-22-HUB-HALF. |

---

## TE-2026-12-22-HUB-HALF

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play + Edit; Development place `105526720975275` / universe `10792352391`; saved place version 52; not published |
| Steps | Shrink hub island 1600→800; move gate to z=368; add HubApron_PH; reseat floating hub dress; dress VillageBusy_PH; add TierIdentity_PH for T1–T4; dress MineBusy_PH; add HubLink_PH and DungeonApproach_PH. Play: spawn, walk to gate, walk north through gate; hop wood T1/T4, combat T1/T4, fish T1/T4, mine camp/T1/T4, dungeon |
| Result | **PASS** for smaller hub spawn/gate walk, gathering-tier hops, mine chambers, and dungeon approach. Gathering districts were not shrunk. Travel times **NOT REMEASURED**. Party travel **NOT TESTED**. Physical mobile **NOT TESTED**. Unit harness **NOT RE-RUN**. Full on-foot T2–T3 cave circuit **NOT RE-RUN**; T1 and T4 cave hops were grounded. |
| Evidence | Console: Interaction registry=56; `WorldService Started checkpoints=7 safe=7 shortcuts=4`; `EnemyService Started with 12 spawn points`; Profile load ok. Spawn `(0, 8.5, -70)`; compass Gate 438m. Walked gate `(0.3, 7.8, 359.5)` and north apron `(0.2, 12.2, 449.2)`. Wood T1 `(-450, 13.3, 1160)`, T4 `(-759.9, 19.7, 2257.3)`. Combat T1 `(460, 19.3, 1200)`, T4 `(760, 25.4, 2260)`. Fish T1 `(1120, 11.9, 20)`, T4 `(2180, 11.6, 170)`. Mine camp `(-1088, 10.8, 6)`, T1 `(-1400, -2.2, 130)`, T4 `(-2450, -2.2, 210)`. Dungeon `(0, 14.9, 2880)`. Health remained 100. |
| Notes | Graybox remains PLACEHOLDER. Hub trees/cottages that had been sitting on the SafeZone volume were reseated. RegionGateMarker is invisible and still used by the compass. `character_navigation` succeeded for spawn→gate→north apron; later district checks used CFrame hops. Phase 4 not started. |

---

## TE-2026-12-22-PHASE4-NARRATIVE

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play; Development place `105526720975275` / universe `10792352391`; not published. Dev profile `TomatoNeenja` / user `3327581183` on `FF_Dev_PlayerProfiles_v1` |
| Steps | Unit harness; `questDebugFresh`; main-arc probes through resolution; duplicate TurnIn; side/repeatable accept+complete; abandon/resume slime progress; locked dungeon interior accept; journal/dialogue screenshots; contract refresh copy; stop/start rejoin |
| Result | **PASS** for main-arc completion, side/repeatable completion, abandon/resume, duplicate reward reject, journal grouping, dialogue panel, rejoin persistence, and unit 50/50. **PARTIAL** for party sharing (unit only), `complete_dungeon` (locked), device-sim journal, and true brand-new user profile. |
| Evidence | Unit `[SUMMARY] 50 run, 50 passed, 0 failed`. After fresh+arrival: `quest_main_arrival` and `quest_intro_first_ore` rewarded. After remaining main steps: `questMainDone true`, all 8 main IDs rewarded, resolution charm granted. Duplicate `questTurnIn` returned `INVALID_TARGET`. Sides/muster/dungeon stub completed in console (`QuestService Complete`). `quest_side_dungeon_interior` accept `INVALID_TARGET`. Slime abandon/resume kept `kill_slime=1`. Rejoin snapshot: `questMainDone true`, 21 rewarded IDs, 13 runtime NPCs, active empty. Journal listed Main/Side Completed and Beyond the Seal Unavailable; completed objectives showed `1/1` after payload fix. Dialogue opened for Mara with PLACEHOLDER portrait and two bounded choices. Skills panel showed contract refresh explanation. |
| Notes | This was a returning development profile. After `questDebugFresh`, existing copper ore / unlocked checkpoints / discoveries retrofilled some objectives. A true unused user profile was not created. Play used quest/craft/combat probes rather than a full on-foot new-player walk. NPC/UI/VFX remain PLACEHOLDER. Two-client party share not tested. Physical mobile/controller not tested. Place not saved/published this pass because NPC models are runtime. Superseded for remaining acceptance gaps by `TE-2026-12-22-PHASE4-CLOSEOUT`. |

---

## TE-2026-12-22-PHASE4-CLOSEOUT

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play; Development place `105526720975275` / universe `10792352391`; not published. Dev profile `TomatoNeenja` / user `3327581183` on `FF_Dev_PlayerProfiles_v1` |
| Steps | Unit harness after closeout edits; `questDebugFresh` now clears quests, discoveries, extra checkpoints, and retrofill items; cleaned main arc with mine/smelt/visit/fish/kill/elite/deliver/gate reports; duplicate TurnIn; locked dungeon accept; force-accept + `complete_dungeon`; abandon/resume; quest board Accept list; journal rewards/notes/Repeatable; compass/map pin marker; Mara resolution dialogue; Galaxy A06 landscape journal; stop/start rejoin; dungeon-gate tag/talk |
| Result | **PASS** for unit 53/53, cleaned first-ore stay-incomplete-until-mine, cleaned main arc through resolution, duplicate reward reject, `complete_dungeon` progress+turn-in on the Studio-only force path, journal rewards/notes/Repeatable, compass quest distance, board Accept actions, compact journal layout, and rejoin. **PARTIAL** for party sharing (Play Solo, one player, empty `PartyId`) and controller Select (code path exists; simulated ButtonSelect did not toggle). |
| Evidence | Unit `[SUMMARY] 53 run, 53 passed, 0 failed`. After clean fresh: `ore=0`, `discoveryCount=0`, checkpoints hub-only, `quest_main_arrival` active, first ore not yet offered. After arrival: `mine_copper=0`. After mine: first ore completed and craft offered. Skill tour required fish+slime; pond reel granted `fish_minnow`; slime attack `killed=true`. Elite kill granted seal; Sela deliver completed recover. Resolution talk completed `questMainDone true` with flags `metMara`, `helpedForge`, `toldPatrolTruth`, `sealsReturned`, `arcResolved`, `dialogue_mara_eager`. Duplicate `questTurnIn` `INVALID_TARGET`. Player accept of `quest_side_dungeon_interior` `INVALID_TARGET`; `questForceAccept` + `questDungeonComplete` rewarded the locked quest. Board talk listed Accept rows for muster and sides. Journal client text included `Rewards:` and `Repeatable` and Notes. Compass `Quest 1835m` / screenshot `Quest 1204m`. Rejoin kept `questMainDone true`. Dungeon gate tagged at runtime and `worldTalk dungeon_gate` succeeded. Compact Galaxy A06 landscape journal showed rewards and `Markers: On`. |
| Notes | Still a reused development profile, cleaned in-session rather than a brand-new Roblox user. Main arc used teleport/mine/craft/fish/combat probes, not a full on-foot walk. `complete_dungeon` remains player-locked until Phase 5. Two-client Party Simulator was not available in this Play Solo session. Physical phone/controller not tested. NPC/UI/VFX remain PLACEHOLDER. Place not published. |

---

## TE-2026-12-22-PHASE5

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play Solo; Development place `105526720975275` / universe `10792352391`; place version 59; not published. Dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Unit harness; `dungeonEnter` probe; leave entrance; inspect 7-room interior and slime spawn; kill owned slimes/mixed/boss; observe telegraph and phase-2 HP; `dungeonReward` twice; abandon/wipe return; `eventStart`/`eventResolve` for muster and lock surge; compass/banner read |
| Result | **PASS** for unit 60/60, Studio in-place dungeon enter, encounter order, boss telegraph + phase 2, completion reward + duplicate reject, abandon/wipe cleanup and return to `checkpoint_dungeon` `(0, ~15, 2788)`, muster spawn/resolve, lock-surge boss spawn, event compass/banner. **PARTIAL** for reserved-server teleport, gate-group two-client, live rejoin, natural event timer, rare/pity observation, and full on-foot combat clear. |
| Evidence | Unit `[SUMMARY] 60 run, 60 passed, 0 failed`. Enter probe `ok`. Interior `roomCount=7`, `slimeCount=3`, hall A open, reward door closed. After slime clear mixed spawned 3; boss `health=420`. Banner `Defeat the Bound Warden [PH]. Remaining: 1`; red telegraph screenshot. Damage to `200/420` set boss `Alert`. Reward HUD `1904 coin` → `1949 coin`. Duplicate reward probe `rewarded=true` without a second grant. Abandon/wipe returned `z=2788`, interior gone. Muster spawned 4 raiders; zero-contribution resolve left coins unchanged; contributor resolve HUD later `1961 coin`. Lock Surge banner + compass `Event 9m`; gold event boss on EventGround. Console showed encounter spawn logs and no Phase 5 script errors. |
| Notes | Studio used the in-place dungeon lifecycle because reserved hops are unreliable in MCP Play. Encounter clears used Studio kill probes, not a full sword clear. Gate-group confirm UI exists but was not two-client tested. `[PH]` names/numbers remain unlocked. Place not published. |

---

## TE-2026-12-22-PHASE5-BLOCKERS

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play Solo + MCP `TeleportAsync` reserved hops; Development place `105526720975275` / universe `10792352391`; place version 63 after save; not published. Dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Unit harness; in-place `dungeonEnter` / journal / `worldTalk dungeon_exit`; disconnect/rejoin/expire probes; failed-teleport recover; arrival validation; party-size 2 enter and boss HP; completion iron auto-grant; pity force; event announce delay; lock-surge HP; reserved hop, keep-rejoin leave, 37s rejoin, reserved exit |
| Result | **PASS** for unit 60/60, success-exit cleanup, durable journal, disconnect interior hold + gate rejoin, expire cleanup, failed-teleport recover at `z=2788`, unauthorized/bad roster reject, party-2 slimes=4 and boss HP 651, guaranteed iron auto-grant, pity force + rare pending, 20s event announce then spawn, reserved hop/arrival/return/rejoin. **PARTIAL** for two-client gate-group, two-client reward comparison, live `TeleportInitFailed`, unauthorized second-player join, and natural 25 min event window. |
| Evidence | Unit `[SUMMARY] 60 run, 60 passed, 0 failed`. Exit talk returned `z=2788` and `FF_DungeonInterior` gone. Journal second claim `already recorded`; re-enter still denied. Disconnect kept interior; rejoin `z=8196`. Expire `runActive=false`, interior gone. Failed teleport `prepared/recovered/ready=true`, `z=2788`. Arrival validate unauthorized/bad_roster/allowed. Party-size 2: 4 slimes, boss `maxHealth=651`. Completion iron `6→11`; HUD `2150 coin`. Pity set 7 then roll granted charm and reset pity 0; charm count stayed 3 pending pickup. Announce banner `Frontier Muster [PH] begins in 20s near Oldwatch.`; raiders spawned after 20.5s; lock surge `maxHealth=520`. Reserved hop instance `cf30ae2f-bd62-421b-a82c-0dd7c4375c9a` spawned interior at `z=8196`; return `ffReturn=checkpoint_dungeon` `z=2788`; rejoin age 37s restored the same instance. |
| Notes | Destination reserved servers loaded saved place scripts; unsaved Rojo edits were absent until place version 63 was saved. Studio Test `PrivateServerId` stayed empty on the reserved destination. One client cannot verify two-client gate-group. `[PH]` names/numbers remain unlocked. Place not published. |

---

## TE-2026-12-22-PHASE6

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play Solo + Device Simulator; Development place `105526720975275` / universe `10792352391`; not published. Dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Unit harness; party create/privacy/self-invite/leave/disband probes; inspect leak check; friends list; signal preset and unknown id; privacy Friends then Public; client Create/Kick/Transfer/bad payload; Party/Social/Wheel screenshots; Galaxy A06 and Xbox simulator; Play restart create after MemoryStore leftover check |
| Result | **PASS** for unit 67/67, Solo create/disband, InviteOnly default, invalid privacy reject, self-invite reject, inspect without wallet/inventory, friends list Ready, signal send + unknown reject, privacy set, unauthorized Kick/Transfer/non-table reject, Party/Social/Wheel discoverable, chat CoreGui enabled, leftover hub party not restored after Play restart. **PARTIAL** for compact A06 (primary actions visible; Kick/Commend need scroll), Xbox layout, and mute/block live effect. **NOT RUN:** two-client invite/accept/kick/transfer, party dungeon ready, shared kill, reserved hop party restore, cross-server friend join. |
| Evidence | Unit `[SUMMARY] 67 run, 67 passed, 0 failed`. `partyCreate` cap 4 privacy InviteOnly. `partyInvite` self `INVALID_TARGET`. `partyPrivacy` `Nope` `INVALID_PAYLOAD`; `Open` ok. Inspect self `adventurerLevel=4`; `leaked=false`. Friends `Ready` count 40 sample state `NotInExperience` (names not recorded). `socialSignal ready` ok; `hello` `INVALID_PAYLOAD`. Client Kick/Transfer `INVALID_TARGET`; non-table PartyAction `payload_not_table`. After Play restart `inPartyBeforeCreate=false`, create+disband ok. Screenshots: desktop Party/Social/Wheel, A06 party/social, Xbox party+wheel. |
| Notes | One-client Studio cannot prove invite accept or shared progression. `GetPlayerPlaceInstanceAsync` is a live-only follow API. Native leaderboards need publish. Trading/marketplace deferred by owner. Profile privacy restored to Public. Place not published. Device Simulator restored to default. |

---

## TE-2026-12-22-PROMPT0

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Repo `D:\Forgotten_Frontier`; Studio Edit + Play Solo; Development place `105526720975275` / universe `10792352391`; not published. Returning dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Read AGENTS/start/status, Content Bible, Expansion Pack Prompt 0, registries, schema, known issues; Git status/log; inspect Studio Workspace/Lighting/ServerStorage; lighting/count dump; Edit screenshots of hub, overview, Softwood, Lanternmere, Copperdeep, Oldwatch, outpost/dungeon; Play Solo HUD capture; Creator Store free searches; universe inventory list; no world/gameplay edits |
| Result | **PASS** as an inspect-and-plan audit. Place confirmed Development. Graybox world and code-built HUD verified. Content delta recorded in `CONTENT_GAP_MATRIX.csv` (535 rows). **NOT RUN this pass:** full on-foot gather/craft/quest/dungeon walk, two-client, MicroProfiler, physical phone, unit harness re-run. Prior TE-2026-12-22-PHASE2/4/5/6 remain the latest gameplay-path evidence. |
| Evidence | Git `main` @ `2899dbd`. Studio MCP target placeId `105526720975275`. Edit dump: StreamingEnabled true; ClockTime 14.5; Brightness 3; FogEnd 100000; Bloom Intensity 1; Workspace 3548 BaseParts, 0 MeshParts, 0 Sounds, 261 lights; World descendants 3887; GrayboxDecor 3336. Play console: services Ready; checkpoints=7; EnemyService 12 spawns; NpcService 13 placeholder NPCs; Profile load ok. HUD screenshot: Adventurer Lv 4, Mining Lv 2, 2150 coin, quest tracker, Party/Social/Journal, temp hotbar glyphs, debug panel. Creator Store first searches returned no accepted kits. Universe inventory models: 0. |
| Notes | SoftwoodVerge and Lanternmere folders were empty; dressing lives under GrayboxDecor. No assets inserted or purchased. Place not saved/published this pass. |

---

## TE-2026-12-22-PROMPT1

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Play Solo; Development place `105526720975275` / universe `10792352391`; Rojo serve 34872; not published. Returning dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Populate catalogues and services; place labelled gathering/spawn/discovery markers; retag bank/market kiosks; raise wilderness pop cap to proposed 30; gate elite/boss first-clear uniques; run unit harness including synthetic quest-chain walk; Solo probes for gather, craft, NPC talk, storage, merchant, marketplace list/cancel, discovery, Thornling spawn, dungeon enter/reward, Lock Surge spawn, Muster contribution resolve, grove first-clear loot rolls |
| Result | **PASS** for unit **82/82**, catalogue coverage gates, quest-chain reachability, T1 stone gather, heal-salve craft, Rowan/Hobb talk, merchant bait buy, storage deposit/withdraw, marketplace list/cancel, Thornling spawn, dungeon completion grants (`ingot_iron`, `mat_sanctum_shard`) with one Combat XP 36 award, Muster raider kill + resolve Combat XP 10, and grove first-clear bark on the first loot roll only. Earlier pass also recorded Thornling kill fiber grant, haven discovery, and Lock Surge boss spawn 520 HP. **PARTIAL / NOT RUN:** two-client marketplace buy, two-client trade, live mute/block, reserved-hop leftovers, natural event timer, every new fishing spot cast, every later recipe/node, elite first-clear from an actual elite kill. |
| Evidence | Unit `[SUMMARY] 82 run, 82 passed, 0 failed, 0.020s`. Play boot: Storage/Marketplace/Trade/Achievement registered; Marketplace `FF_Dev_Marketplace_v1`; checkpoints=8 safe=8; EnemyService 30 spawn points; 30 live wilderness enemies including Thornling, Grove Guardian, Mine Warden, Sanctum Warden; NpcService 25 NPCs; interaction registry 140. Counts: items 149, recipes 72, nodes 25, spots 15, enemies 28, quests 54, NPCs 25, achievements 31, contracts 20. Stone gather `mine_stone_01` granted `mat_stone` x2 and Mining XP 12. Storage deposit then withdraw left bank used 0 / capacity 80. Marketplace listing `2940b9c6-c502-4310-8801-ca449defb467` listed then cancelled. Grove loot first roll granted `mat_guardian_bark`; second roll did not. Returning Bound Warden loot rolls granted iron/shards without a second guardian core. Dungeon reward iron 23→28, shards 13→20, Combat XP 474→510; second reward left XP at 510. Muster kill Combat XP 510→542; resolve 542→552. Place saved version **71**. Coverage IDs: `PROMPT1_CONTENT_COVERAGE.md`. |
| Notes | Display names remain `[PH]`. Inventory stayed 20. Proposed tuning logged in DL-012. Prompt 1 playtests mutated the development profile (KI-033). Place not published. |

---

## TE-2026-12-22-PROMPT2

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit + Play Solo + Galaxy A06 Device Simulator; Development place `105526720975275` / universe `10792352391`; Rojo serve 34872; not published. Returning dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Confirm development place; rollback save v72; reject mismatched free Creator Store kits; accept sanitized Inno pack; author original kits; reorient markers/NPC coords/routes to bible compass; dress Haven and wilderness; recover Ironridge terrain; repair ruins-ashen gap; restyle nodes/discoveries/checkpoints; clone R15 templates; upload 149 icons; apply lighting and 7 ambience beds; walk main routes; dungeon enter/exit; compact viewport capture; run unit harness; save place version 88 |
| Result | **PASS** for unit **82/82**, Play boot, 25 R15 NPCs, 29 templated enemies, preserved interact IDs (`craft_forge_01`, `merchant_frontier_blockout`, `storage_bank_kiosk`, `marketplace_kiosk`, `node_softwood_blockout`, `mine_copper_vein_01`, `fish_haven_01`), and Solo walks/teleports to Greenveil, Silvermere, Ironridge, Wayfarer's Rest, Ruins, Ashen basin, and dungeon checkpoint. Dungeon enter created a 7-room interior and exit returned `(0, 22.8, 2860)`. Hub service proximity probes succeeded. **PARTIAL** for final art: FF_Art remains Part kits, Haven houses repeat, nodes/discovery stones/dungeon interior stay placeholders. Compact A06 landscape capture completed; HUD restyle remains Prompt 3. **NOT RUN:** two-client, physical phone, every gather/fish cast, dungeon interior art walk. |
| Evidence | Unit `[SUMMARY] 82 run, 82 passed, 0 failed, 0.019s`. Play console: services Ready; WorldService checkpoints=8 safe=8 shortcuts=4; EnemyService 29 spawn points; NpcService `Spawned NPCs: 25`; interaction registry 140. Lighting ClockTime 15.2, Brightness 2.3, FogStart 220, FogEnd 1100, Bloom 0.28. Edit census after handoff: Workspace BaseParts 2307, MeshParts 802, Models 677, Sounds 0, AudioPlayers 7, lights 230 / 55 enabled, StreamingEnabled true. Latest Play spawn `(0, 10.1, -70)` with Marketplace/Storage/Trade hidden. Place saved version 88. Screenshots: Haven spawn/Play, plaza beacon, Blacksmith, Greenveil, Silvermere, Ironridge camp, Wayfarer, Ruins causeway/temple, Ashen basin, dungeon approach, ruins-ashen gap, A06 compact. |
| Notes | Rejected Fantasy House Pack, Low Poly Medieval Kit, lollipop tree, and unclear-rights audio. Accepted free Inno pack `18817890736` after destroying its README script. GrayboxDecor backed up to `ServerStorage.FF_GrayboxBackup`. Display names remain `[PH]`. Place not published. Device Simulator restored to default. One earlier Play opened Marketplace at spawn (KI-038). |

---

## TE-2026-12-22-GATE1

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit + Play Solo; Development place `105526720975275` / universe `10792352391`; not published. Returning dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Confirm development place; rollback save v88; sculpt Gate 1 macro terrain without `Terrain:Clear()`; move live markers and temporary occupancy; reseat buried spawn/markers; walk Haven, Greenveil, Ironridge, Wayfarer, Ruins, Ashenwilds, and dungeon gate at WalkSpeed 16; capture plaza/entrances/ridge/lake/basin/gate; run unit harness |
| Result | **PASS** for unit **82/82**, Play boot, checkpoints=8 safe=8 shortcuts=4, 25 NPCs, 30 enemy spawn points, and Solo walks of the Gate 1 route graph. Travel: Haven crossing 56.4 s; plaza to Softwood 35.1 s; spawn to Copperdeep 33.5 s; Haven north exit to Wayfarer 106.3 s; Wayfarer through Ruins to Ashen entrance 78.1 s; Ashen entrance to dungeon gate 60.6 s; Copperdeep to overlook 42.2 s and return 37.5 s. **PARTIAL** for visual geography: terrain/water remain graybox, high top-down still shows some rectangular masses, Ruins kit is still narrow, Ashen occupancy is still a lollipop cluster. **NOT RUN:** full-region 5–8 min free exploration timing, regional 10–15 min loop, two-client, physical phone. |
| Evidence | Unit `[SUMMARY] 82 run, 82 passed, 0 failed, 0.002s`. Play console: ServerBootstrap Ready; WorldService checkpoints=8 safe=8 shortcuts=4; EnemyService 30 spawn points; NpcService `Spawned NPCs: 25`; Profile load/save ok. Spawn after reseat `(0, 16.9, -70)`. Dungeon walk ended at Checkpoint_Dungeon `(0, 18.9, 4020)`. Screenshots observed in Studio: Haven plaza, Haven south cove, Greenveil entrance, Silvermere, Ironridge entrance/overlook, Wayfarer, Ruins causeway, Ashen entrance/basin, dungeon gate, top-down world. MCP captures were not persisted as project image files. |
| Notes | KI-038 Marketplace panel still opened during one Play capture. Fog raised to FogStart 400 / FogEnd 5000 for Gate 1 review. Hub architecture and region dressing were not started. Place saved version **98**. Rollback remains version 88. Place not published. |

---

## TE-2026-12-22-TERRAIN

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit + Play Solo; Development place `105526720975275` / universe `10792352391`; not published. Returning dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Confirm development place and saved rollback v98; rewrite connected heightfield terrain without `Terrain:Clear()`; keep footprints, route graph, live IDs, and one spawn; reseat spawn/markers/occupancy; move Lanternmere and fisher NPCs onto Silvermere sand; walk Haven, Softwood, Silvermere, Copperdeep, Ironridge river/overlook, Wayfarer, Ruins, Ashenwilds, and dungeon gate; run unit harness; save place |
| Result | **PASS** for unit **82/82**, Play boot, spawn `(0, 21.8, -70)`, and Solo walks of the listed route points. Ironridge climb reached overlook `(919.1, 71.5, 519.7)`. Dungeon walk ended at `(0.0, 25.1, 4019.3)`. **PARTIAL** for visual finish: terrain/water remain voxel graybox, banks/cliffs are faceted, fishing discs remain, Ruins/Ashen occupancy is still temporary kit. Travel times were not re-stopwatched after the relief change. **NOT RUN:** full-region free exploration timing, two-client, physical phone. |
| Evidence | Unit return `{run=82, failed=0, passed=82}`. Play console: ServerBootstrap Ready; WorldService checkpoints=8 safe=8 shortcuts=4; EnemyService 30 spawn points; NpcService `Spawned NPCs: 25`; Profile load/save ok. Edit samples: plaza Y 17.1; Silvermere Y 6.2 Water; Ironridge river Y 6.9 Water; overlook Y 67.6; east wall Y 89.8; basin Y 6.4 Water. Land span: Haven 8.6, Greenveil 28.9, Ironridge 83.7, Wayfarer 12.3, Ruins 23.9, Ashen 21.7. Screenshots observed in Studio: Haven meadow/cove, Silvermere, Greenveil stream, Ironridge river/overlook/east wall, Wayfarer, Ruins, Ashen basin, Play spawn/Softwood/Silvermere/Copperdeep/river/overlook/Wayfarer/Ruins/Ashen/dungeon. MCP captures were not persisted as project image files. |
| Notes | Temporary `ServerStorage.FF_TerrainSculpt` deleted after the pass. Hub architecture and region dressing were not started. Place saved version **103**. Terrain-pass rollback is version 98. Place not published. One Ashen basin shore hop returned Path Blocked / no route; the authored road `x≈0–40` remained walkable. |

---

## TE-2026-12-22-V5-PROMPT0

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit after stopping leftover Play; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Confirmed place; inspected Workspace/World/ServerStorage; censused scripts/tags/anchors; raycast grid and art bounds; captured top-down, oblique, and ground-level views; saved place 140; cloned World.Art to ServerStorage archive; saved place 141; wrote audit deliverables |
| Result | **PASS** for read-only audit completeness. Active Workspace world remained present after archive. **NOT RUN:** Play regression, unit harness, two-client, persisted screenshot files |
| Evidence | Workspace descendants 3879; World.Art 3605; checkpoints 8; nodes 48; enemy spawns 30; discoverables 49; FF_Interactable 115; spawn `(0, 19.2, -70)`; dungeon template `53 x 16.5 x 219`; 0 AudioPlayers; archive descendants 3607; originals untouched |
| Notes | Git commit not created. Expansion Pack v3 missing from working tree. See `PROJECT_FORENSIC_AUDIT.md`. |

---

## TE-2026-12-22-ROUTE

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit + Play Solo; Development place `105526720975275` / universe `10792352391`; not published. Returning dev profile `TomatoNeenja` / user `3327581183` |
| Steps | Confirm development place and rollback v103; move Wayfarer cluster south by 680 studs; rewrite heightfield terrain without `Terrain:Clear()`; shorten Greenveil/Ironridge spines to the closer outpost with side branches; reseat occupancy and markers; update outpost NPC spawns; walk Greenveil spine and Silvermere branch to Wayfarer, then Ironridge spine to Copperdeep and the river branch; run unit harness |
| Result | **PASS** for unit **82/82**, Play boot, spawn, Greenveil walk to outpost `(19.2, 22.2, 1219.6)`, Silvermere branch to `(-732.3, 12.5, -40.9)`, Ironridge walk to Copperdeep `(464.2, 22.8, 80.6)` and river branch `(639.8, 10.7, 39.7)`, and outpost NPCs at the new `z≈1220` cluster. **PARTIAL** for visual finish: terrain remains voxel graybox with faceted banks/cliffs. Travel times were not stopwatched. **NOT RUN:** Wayfarer-to-Ruins rewalk, overlook climb, two-client, physical phone. |
| Evidence | Unit return `{run=82, failed=0, passed=82}`. Play console: ServerBootstrap Ready; WorldService checkpoints=8 safe=8 shortcuts=4; EnemyService 30 spawn points; NpcService `Spawned NPCs: 25`; Profile load/save ok. Edit samples: plaza Y 18.0 LeafyGrass; Silvermere Y 6.2 Water; Ironridge river Y 6.9 Water; overlook Y 66.7 Rock; outpost Y 18.3 Grass; basin Y 6.4 Water. Outpost NPCs: scout `(32, 21.4, 1220)`, captain `(12, 21.4, 1232)`, ambient `(24, 21.2, 1208)`. |
| Notes | One Softwood-to-Silvermere hop returned Path Blocked; the intermediate `(-620, 80)` hop then reached the sand bank. Temporary sculptor modules are deleted after save cleanup. Hub architecture and region dressing were not started. Place not published. |

---

## TE-2026-12-22-PROMPT1-GEOLOGY

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Confirmed development place in Edit; reviewed live terrain; rewrote heightfield without `Terrain:Clear()`; recarved caves; filled causeway drainage pits; reseated anchors; updated NPC catalog Y; raycast-sampled routes and water |
| Result | **PARTIAL.** Region landforms are taller and more distinct. Main sampled roads stayed within the 6-stud step preference. Ironridge–Wayfarer peaked at 25.5°. Rootbound peaked at 35.2°. Water bodies sampled continuous. Caves sampled open. **NOT RUN:** avatar walks, Hollow Sanctum Play walk, persisted screenshot files, unit harness |
| Evidence | Live samples: Haven 23.6; Deepwood ridge 194.0; Ironridge peak 467.6; Ruins 52.0; Silvermere Water 8.2; Ironridge river Water; library pool Water; causeway floor 12.4. Place saved version **166**. |
| Notes | Literal 1000× amplitude was not used. Voxel facets remain. Terrain acceptance is still open. |

---

## TE-2026-12-22-PROMPT1-WATERFALL

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Confirmed the dry Silvermere cliff inlet; rerouted the waterfall over the north-west shelf and cliff chute; rewrote only the affected terrain tiles without `Terrain:Clear()`; raycast-sampled the shelf, lip, chute, and plunge; reseated `WaterfallInlet_PH`; reviewed in-session viewport captures |
| Result | **PARTIAL.** Water is present on the shelf, lip, cliff chute, and lake plunge. Nearby Silvermere fishing markers stayed on water. **NOT RUN:** avatar walk down the chute, persisted screenshot files, dressed waterfall art |
| Evidence | Lip `(-1092, 36)` Water 124.0 over bed 120.3. Mid chute `(-1068, 32)` Water 79.3 over bed 73.3. Lower chute `(-1044, 24)` Water 16.1. Plunge `(-1024, 20)` Water 8.5. Marker at `(-1024, 8.9, 20)` on Water. |
| Notes | The fall is still a faceted voxel chute. Terrain acceptance remains open. |

---

## TE-2026-12-22-PROMPT1-WATERFALL-MOVE

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Matched the owner aerial view; moved the waterfall path to the left cave notch; rewrote the affected terrain tiles without `Terrain:Clear()`; raycast-sampled the cave, chute, plunge, and the old chute; reseated `WaterfallInlet_PH`; reviewed in-session captures from the owner angle and the lake |
| Result | **PARTIAL.** Water now leaves the left cave, falls down the cliff, and enters Silvermere. The previous chute is dry rock. **NOT RUN:** avatar walk, persisted screenshot files, dressed waterfall art |
| Evidence | Cave `(-1052, 154)` Water 150.4. Drop `(-1016, 100)` Water 55.2. Plunge `(-992, 70)` Water 8.2. Old lip `(-1092, 36)` Rock 126.3. Marker at `(-992, 8.6, 70)` on Water. |
| Notes | Terrain acceptance remains open. Place saved version **168**. |

---

## TE-2026-12-22-PROMPT1-WATERFALL-SPLASH

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Widened the cave pour and cliff curtain; raised a splash crest at the plunge; rewrote the affected terrain tiles without `Terrain:Clear()`; added placeholder spray and mist; reseated the fishing marker; reviewed lake, close, and aerial captures |
| Result | **PARTIAL.** The fall is wider, the landing has a raised water crest, and spray is visible at the plunge. **NOT RUN:** avatar walk, persisted screenshot files, approved splash art, mobile particle tier |
| Evidence | Cave `(-1052, 154)` Water 152.7. Curtain `(-1016, 100)` Water 56.6. Splash crest Water 15.5. Marker `(-986, 11.0, 62)` on Water 10.6. |
| Notes | Splash VFX is a placeholder. Terrain acceptance remains open. Place saved version **169**. |

---

## TE-2026-12-22-PROMPT1-WALL-SMOOTH

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Surveyed owner wall screenshots and island height jumps; blended region gates, road shoulders, lake rims, ravines, and coast slopes; rewrote terrain tiles without `Terrain:Clear()`; recarved caves; reseated surface anchors; updated NPC Y; reviewed Silvermere, Ironridge, coast, Ruins, and Ashen captures |
| Result | **PARTIAL.** Hard walls and slot cuts are now slopes. Waterfall, lakes, and caves remain. **NOT RUN:** avatar walk, persisted screenshot files |
| Evidence | Ironridge south `(700, -240)` Y 21.7 to `(700, -160)` Y 53.4. Road trench `(800, 472)` Y 76. East shore `(1410, 200)` Y 83. Waterfall `(-1016, 100)` Water. Silvermere Water 8.2. Cave chambers open. Coastal summit `(1340, 390)` Y 104 after the shore slope cap. |
| Notes | Studio closed once during a rewrite and the development place was reopened. Terrain acceptance remains open. Place saved version **181**. |

---

## TE-2026-12-22-PROMPT1-REGION-EXPAND

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Widened the Ruins and Ashenwilds coasts and extended the Ashen tip; rewrote northern terrain tiles without `Terrain:Clear()`; recarved caves; refilled the Depths pool; repaired a Rootbound roof punch; moved north bounds to `z 4540`; reseated buried surface markers; reviewed aerial and coast captures |
| Result | **PARTIAL.** Both regions are larger and the Ashen headland is longer. Caves, basin water, and landmark coordinates remain. **NOT RUN:** avatar walk, persisted screenshot files |
| Evidence | Dry widths: `z 1800` 1704, `z 2300` 1572, `z 2800` 1384, `z 3200` 1284, `z 3600` 988. Tip `z 4280`. Basin Water 8.2. Causeway Y 12.4. Depths chamber open. Rootbound roof at `(-540, 1760)` Y 26. |
| Notes | Some stations are about 30–36% wider than the previous coast. Terrain acceptance remains open. Place saved version **184**. |

---

## TE-2026-12-22-PROMPT1-RUINS-ASHEN-DETAIL

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Extended Ruins stone onto the former grass ring; strengthened Ruins plateaus, ravines, and sunken courts; fractured Ashen shoulders and dry basins; rewrote northern tiles without `Terrain:Clear()`; recarved eight Ashen volcanic cave networks; repaired the Ember ramp and northwest mouth; refilled the Depths pool; restored cave markers underground; reviewed Studio captures |
| Result | **PARTIAL.** The grass ring is mostly stone, Ruins cuts and Ashen fractures are readable, and eight volcanic cave mouths are visible. **NOT RUN:** avatar walk, persisted screenshot files |
| Evidence | Ruins material samples: grass 30, stone 1058, other 131. South road `(20, 1900)` Y 30.9. Basin Water 8.2. Depths Water 8.0. Library pool Water 16.4. Ember mouth opened onto a roofed chamber. Causeway `(0, 2060)` Y 11.5. |
| Notes | Northwest mouth is walkable but shallower than the other volcanic mouths. Terrain acceptance remains open. Place saved version **190**. |

---

## TE-2026-12-22-PROMPT1-ASHEN-CAVE-ENLARGE

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Enlarged eight Ashen volcanic chambers and mouths; recarved cave tiles without `Terrain:Clear()` or a heightfield rewrite; opened the east mouth farther onto its shelf; closed southeast roof holes after a mouth recut; reviewed Studio captures |
| Result | **PARTIAL.** Chambers remain roofed and the mouths are larger walk-in openings. **NOT RUN:** avatar walk, persisted screenshot files |
| Evidence | Chamber floors/roofs: Ember 10.0/32.1, west 21.9/44.4, east 26.0/44.8, north 21.7/50.5, cinder 26.0/46.0, basin 22.0/42.2, northwest 14.0/34.3, southeast 13.9/35.8. Basin Water 8.2. Trail `(20, 2920)` Y 55.6. Gate `(20, 3720)` Y 25.9. Markers: StarsteelVein floor 10.0 roof 34.0, HollowDepths floor 8.0 roof 20.6. |
| Notes | Southeast side-chamber roof is lower than the main chamber. Cave markers remain underground. Terrain acceptance remains open. Place saved version **193**. |


---

## TE-2026-12-22-PROMPT2-ENVIRONMENT

| Field | Value |
|-------|-------|
| Date | 2026-12-22 |
| Environment | Studio Edit and Play Solo; Development place `105526720975275` / universe `10792352391`; not published |
| Steps | Census of `Workspace.World.Art`; Play walk of Haven districts and regional centres; Edit camera review of subareas, dock landing, and night Haven |
| Result | **PARTIAL.** Dressing is in place and the walked stops were reached. Owner visual approval, dungeon interior walk, fishing loop, and mobile FPS remain open. |
| Evidence | `ENVIRONMENT_QA_REPORT.md`, `ENVIRONMENT_SCREENSHOT_INDEX.md`, `HUB_VERTICAL_SLICE_REPORT.md`. Art census 826 BaseParts, 307 MeshParts, 15 lights, 0 unanchored. Place saved version **199**. |
| Notes | Marketplace/Storage panels stayed open until hidden in the client session. Rollback place version **193**. |
