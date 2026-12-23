# MVP Development Roadmap

**Current development:** This file is historical first-slice sequencing (see KI-003). Current content to add and production order follow `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` and `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`. Launch scope and release gates remain in `DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md`.

## North star

Ship a genuinely fun, stable, mobile-usable first-session experience in one dense region. Prove one complete reward loop before scaling content. All five basic skills are required at MVP, but build one reusable reference skill before adapting the framework to the rest.

## Development rules

- Do not build the whole MMORPG in one prompt.
- Data safety and server authority come before content volume.
- Build a playable graybox before polishing every asset.
- Every feature must have acceptance criteria and a test plan.
- Make one meaningful Git checkpoint after every stable milestone.
- Keep the development experience and its data isolated from production.

## Phase 0 — Environment and foundation

**Deliver:** local repo, Git, Cursor rules, partially managed Rojo, Roblox Studio MCP, separate development experience, minimal folder structure, logging and configuration.

**Gate:** correct Studio instance is connected, Rojo sync works, Git rollback works, no production data or publishing is connected.

## Phase 1 — Player foundation

**Deliver:** spawn/movement, input abstraction, one tagged interactable, server/client bootstrap, shared types, profile load state, safe load failure and minimal UI shell.

**Gate:** player joins the test place, profile load succeeds or fails safely, character interacts with one object and no unrelated empty systems are added.

## Phase 2 — First complete vertical slice

**Deliver:** one guide NPC/objective, one basic enemy/encounter or resource interaction, validated server action, clear feedback, XP/currency reward, one item, inventory/equip and profile save/rejoin.

**Gate:** the first-session loop works end-to-end; repeated requests cannot duplicate rewards; save/rejoin preserves durable state; the experience is understandable without developer narration.

## Phase 3 — Shared content frameworks

**Deliver:** data-driven item registry, transaction service, resource node framework, XP/level service, quest definitions/objectives, UI tokens and asset registry.

**Gate:** adding a second item, enemy, resource or quest mostly requires new data—not copy-pasted custom systems.

## Phase 4 — Five basic skills

**Deliver:** complete one reference gathering skill, validate it, then adapt Mining, Woodcutting and Fishing using shared foundations and distinct interactions; add basic Smithing recipes/refining and Combat progression/mastery.

**Gate:** each of the five skills has at least one complete activity loop, eligibility rules, reward, XP and saved progression. Advanced specialization depth is not a blocker.

## Phase 5 — First playable world

**Deliver:** grayboxed Magical Frontier Town, Forgotten Frontier main route, four provisional subareas, outpost, resource districts, enemy areas, landmarks, shortcuts, secrets and one repeatable event.

**Gate:** new players can navigate, discover each skill and identify next activities. Mobile performance is measured before extensive polish.

## Phase 6 — Dungeon and multiplayer essentials

**Deliver:** flexible parties and privacy settings, reserved dungeon instance, one dungeon layout, encounter flow, dungeon boss, solo/party scaling, personal loot, participation checks and supported rejoin rules.

**Gate:** solo and party runs both complete; party transitions and disconnect cases do not corrupt progress or duplicate rewards.

## Phase 7 — Economy and social essentials

**Deliver:** primary wallet, NPC merchants, basic crafting/refining, secure direct trade, collection/profiles/titles, social signals and safety controls. Add the global fixed-price marketplace only after transaction flows are proven reliable.

**Gate:** all transactions are server-validated, idempotent and recoverable under failure/retry conditions.

## Phase 8 — UI, polish and mobile

**Deliver:** responsive HUD, quest journal, map/compass, inventory/bank, rarity feedback, accessibility settings, sound/music, scalable visual effects and mobile/controller adaptations.

**Gate:** real-device testing passes on a representative lower-end mobile baseline; no critical readability or control issue remains.

## Phase 9 — Cosmetic shop and release

**Deliver:** small curated cosmetic shop after core-game testing, receipt handling, internal test, invited external playtest, limited wider test, telemetry review, bug triage, rollback plan and release notes.

**Gate:** explicit creator approval; no critical data-loss, security, progression, purchase-delivery or mobile-usability defects. Do not publish automatically from Cursor.

## First 10 concrete tickets

1. Inspect and verify the new repo, Rojo project mapping, MCP connection and dev experience.
2. Create only the minimal server/client bootstraps and typed shared types.
3. Add basic character spawn and a single reusable interaction prompt.
4. Add a test-only profile lifecycle with safe load failure and isolated data.
5. Add one simple server-validated activity action and feedback.
6. Add one reward transaction with idempotency and bounded audit metadata.
7. Add minimal XP/progression and a visible UI response.
8. Add one item definition, inventory instance and equip/use flow.
9. Test save, leave, rejoin, duplicate requests and simulated load failure.
10. Run a small first-session playtest; improve the loop before adding content.

## MVP scope cut line

**Required:** one hub, one region, five basic skills, core progression, combat, starter quest, inventory, equipment, persistence, basic crafting, one dungeon, one regional event/boss, essential party/social systems, responsive UI and a small cosmetic shop after testing.

**Post-MVP:** more regions, many dungeons, advanced specialization trees, guilds, housing, commissions, buy orders, extensive seasonal tracks and a large cosmetics catalogue.

## Work ticket template

- Goal (one sentence)
- Player-visible result
- Related systems/files
- Server/client boundary
- Data schema impact and migration plan
- Remote/API changes
- Dependencies
- Acceptance criteria (testable)
- Tests and results
- Screenshots/video for visual work
- Known issues
- Git commit / rollback point

Do not start the next milestone while a critical data-integrity or security blocker remains.
