# FORGOTTEN FRONTIER — NEW PLAYER EXPERIENCE & RETENTION SPECIFICATION

**Version:** 1.0 — proposed implementation specification  
**Companion:** `Forgotten_Frontier_MVP_Content_Bible_Extension_v1.0.md`  
**Target:** A clear, beautiful, rewarding first session that introduces the real game quickly and supports an independent 2–4 hour MVP first-playthrough.  
**Principle:** Earn retention through an enjoyable, understandable game and meaningful progress. Do not use coercive streaks, punitive timers, manipulative FOMO, artificial waiting, or pressure to spend.

## 1. Product goals

### 1.1 Player outcomes

By the end of the first minute, the player should understand how to move and identify a nearby person/activity. By five minutes, they should have gathered, crafted or equipped something useful. By fifteen minutes, they should have experienced gathering, crafting, combat, quest completion and a choice of next activity. By thirty minutes, they should have encountered the five-skill ecosystem and started a personal gear/collection goal. By sixty minutes, they should understand the core loop and independently choose what to pursue next.

These are design targets, not enforced timers or guaranteed behaviour. A player may explore, idle, socialize, or leave at any time. The experience must respect that.

### 1.2 Business/quality outcomes

- Reduce avoidable early exits caused by confusion, poor spawn placement, slow loading, UI overload, broken interactions, or empty-feeling spaces.
- Improve first-session funnel completion and D1/D7/D30 return through a strong core loop and persistent goals.
- Support PC, mobile and controller from the first interaction.
- Measure where players get stuck rather than guessing.
- Do not optimize solely for session length; prioritize voluntary return and satisfaction.

## 2. Onboarding design rules

1. Spawn into the finished, welcoming Frontier Haven arrival space, not an empty test area.
2. Player control becomes available as soon as essential assets/data are ready; no lengthy cinematic or forced dialogue.
3. Show one primary recommended objective at a time. Other systems remain discoverable but are not all pushed at once.
4. Teach through contextual prompts during the activity, not a wall of tutorial text.
5. Each first interaction produces clear feedback: animation, sound, inventory/XP update and objective progress.
6. First craft should be useful or immediately contribute to an upgrade; avoid useless tutorial junk.
7. Early enemies are forgiving, readable and placed so the player can choose to engage or retreat where intended.
8. First story progression uses guaranteed rewards, never rare drops.
9. Player can ignore the recommended quest and explore. Do not hard-lock movement or activity choices.
10. Never show a forced purchase prompt during onboarding. Codes button may be visible but redemption is optional.
11. Do not punish logging off; save quest, inventory, project, discovery and skill progress reliably.
12. Avoid overwhelming popups, screen shake, flashing, excessive sound or notification spam. Support reduced effects and volume settings.

## 3. First spawn and second-by-second experience

### 0:00–0:05 — Arrival and readiness

- Load the player at the South Gate / Arrival Green in Frontier Haven.
- Ensure spawn is clear of NPC collision, props, other players' effects and camera obstruction.
- Fade in from a short neutral transition; avoid a long logo animation.
- Establish camera framing that shows the Town Square landmark and one readable route towards Elara.
- Keep the HUD minimal: health/status if needed, coins, interaction hint, primary objective area (initially a welcome prompt), menu access and device-appropriate controls.
- Do not start an audio sting at high volume. Blend town ambience in gently.
- If data or assets are not ready, show an honest loading state with progress feedback; do not show a frozen world.

### 0:05–0:15 — Immediate agency

- Unlock movement and camera control.
- Show only relevant device hints: PC keyboard/mouse, mobile touch controls, or controller prompts.
- Display a subtle visual cue on Elara Venn at the Adventurer's Hall approach. Avoid a giant arrow covering the scene.
- Nearby signpost and path composition should make the Hall legible without a minimap requirement.
- Player can move away; the quest remains available and no progress is lost.

### 0:15–0:30 — First social/story contact

Elara's opening line should be short and skippable. Proposed dialogue:

> “Welcome to Frontier Haven. We could use another pair of hands. Start with a little timber, and I'll show you how the town turns supplies into an adventurer's kit.”

- Dialogue UI shows speaker name, portrait/icon, concise text, continue/close input and no forced long typewriter delay.
- Accepting the opening quest `quest_main_001` A New Arrival should be a single clear interaction.
- The first quest should direct player to Bram, the Adventurer's Hall board, and the immediate gathering tutorial in a natural sequence. If the current quest definition uses a different order, preserve canonical prerequisites and map the tutorial to it.

### 0:30–1:30 — First gathering interaction

- Direct player towards a clearly visible Oak Tree / approved starter resource node in the safe Outerwood approach.
- Contextual prompt: “Gather timber. Resources are used to craft tools and equipment.”
- On interaction: show appropriate axe animation, resource response, readable progress feedback, success sound, item pickup/inventory count, Woodcutting XP and quest counter update.
- Do not open the full inventory automatically. Use a small item toast with icon/name/quantity and a subtle XP tick.
- If inventory is full, explain why and offer a clear path to storage; never silently delete the resource.
- First gather should be deterministic and provide the required quest quantity without a rare yield roll.

### 1:30–2:30 — First completion and return

- Quest tracker updates immediately and shows progress (e.g. 3/3 Oak Logs).
- Completion presentation is compact: objective check, reward icons, coin/XP summary.
- Avoid full-screen modal unless the quest is a major milestone.
- On return to Elara/Tovin, acknowledge the task with one short line and direct player towards Bram's Forge.

### 2:30–4:00 — First Smithing/crafting interaction

- Bram introduces refining/crafting in one concise line.
- Show one highlighted recipe relevant to the player's gathered material and starter supplies.
- Recipe panel includes ingredient icons/counts, output preview, station requirement, skill requirement, coin fee if any, and disabled-state reason.
- First recipe is deterministic; no craft failure, hidden fee, or random output.
- If the canonical first recipe needs Copper Bars, ensure the onboarding quest supplies enough copper/coal or gives a guaranteed starter component. Do not make a new player leave the hub to grind an unintroduced material.
- Craft output is immediately useful or advances a meaningful first equipment project.

### 4:00–5:00 — Equip and understand improvement

- Show a concise before/after comparison with actual item stats.
- Equip action is obvious and reversible.
- Play equip sound and a restrained visual accent.
- Explain that gathering, combat and crafting all improve the adventurer's options.
- Award first craft/equip achievement only if that achievement exists in canonical registry; avoid creating duplicate achievements.

## 4. Minutes 5–15: first combat and first discovery

### 5:00–7:00 — First combat encounter

- Rowan's training guidance or quest context leads to a low-threat Forest Slime or other canonical introductory enemy.
- Enemy is visible, isolated enough for learning, and not placed directly on the spawn path in a way that ambushes players.
- Show target/attack/interact controls relevant to the current input device.
- Enemy has obvious wind-up, attack resolution and recovery. Avoid unavoidable damage during the first learning encounter.
- Player can retreat or receive safe recovery if they struggle; no permanent gear loss.
- First defeat grants guaranteed XP, small coins and a predictable core material reward. No rare drop is needed for quest completion.

### 7:00–9:00 — Combat feedback and Bestiary

- Show Combat XP and Adventurer XP separately if both are granted.
- Display compact loot summary.
- Add first creature to Bestiary automatically with name, silhouette/image, region and short readable description.
- Explain that creatures can drop crafting materials; do not show every loot probability yet.

### 9:00–11:00 — First exploration discovery

- Place a visible but optional discovery close to the route: abandoned camp, field note, marker or cache.
- The player can notice it through environmental composition, not a compulsory glowing arrow.
- Interaction grants deterministic Codex/landmark record and small Adventurer XP.
- If a cache exists, first discovery reward is guaranteed and bounded.
- Journal text is brief and optional; do not force the player to read lore to continue.

### 11:00–13:00 — Return and quest closure

- Return to Haven via readable route; use signposts and environmental landmarks.
- NPC acknowledges both the quest and first combat/discovery where supported.
- Reward summary is clear and includes any unlocks.
- Show a compact “First Adventure” recap: quests completed, skills tried, creature discovered, location discovered. Do not fabricate stats or imply a player did activities they skipped.

### 13:00–15:00 — First meaningful choice

Offer three suggested paths, not three mandatory quest chains:
1. Explore Greenveil / Silvermere (woodland and fishing).
2. Visit Ironridge (mining and mountain exploration), if current story gate permits.
3. Improve equipment / learn more Smithing at Bram's Forge.

The player may ignore the suggestions, open the map, explore, socialize or continue main story. Preserve canonical region gates; do not expose a route before its story unlock unless the locked design permits it.

## 5. Minutes 15–30: skills, projects and player agency

### 5.1 Progressive skill introduction

Introduce the five skills in context:
- Woodcutting when chopping first tree.
- Combat when defeating first enemy.
- Smithing when refining/crafting at Bram's Forge.
- Mining when first reaching a Copper/Stone node in an appropriate quest/region.
- Fishing when visiting Mira at Haven Dock or Silvermere.

Each skill panel should explain only: what action trains it, what the next tier unlocks, and one relevant next goal. Full skill tables remain accessible but are not forced open.

### 5.2 First Fishing introduction

- Mira Tide offers a short optional tutorial at Haven Dock or Silvermere Dock.
- Provide/equip a Basic Fishing Rod and basic bait through guaranteed quest/merchant/tutorial supply.
- Teach cast, wait for bite cue, respond to forgiving interaction, receive fish and register journal.
- The first successful catch should be guaranteed from the spot's common pool; don't require Starwater-style rarity to demonstrate the loop.
- Show fish name, tier, journal registration, Fishing XP and optional delivery/sale use.
- Timing skill can add modest bonus XP/quality, but failed timing must not create a harsh loss loop.

### 5.3 First Gear Project preview

At Bram's Forge, show one achievable next-step project, not the entire Relic recipe tree. It should display:
- Item silhouette/render and short flavour description.
- Actual stats and slot.
- Required skill/recipe unlock.
- Materials already owned and remaining.
- Where each missing material is found.
- A “track project” action that pins one compact objective summary.

The project should be a Tier I/II upgrade at this stage. Tier IV Relic gear may appear in a locked collection preview later, but do not swamp the first session with dozens of endgame requirements.

### 5.4 First optional expedition / contract

At around 25–30 minutes, offer a short mixed activity such as gathering timber, finding a supply cache and defeating a nearby creature. Reward guaranteed coins, relevant XP, material bundle and progress towards a tracked project. It should take a few minutes, not demand a long travel loop.

## 6. Minutes 30–60: first personal playstyle and milestone

### 6.1 World opening

- Allow travel to the next region only when canonical story unlocks permit.
- Region entry should provide a short area title, ambience transition and landmark silhouette.
- Use environmental storytelling and optional discovery rather than constant quest markers.
- Maintain safe return paths, signposts and discovered-map support.

### 6.2 First substantial quest

- Deliver a quest with beginning, middle and conclusion: a character need, a small investigation/activity, and a tangible outcome.
- Mix two gameplay activities at most for early quest clarity.
- Use existing main story quest IDs and prerequisites. Do not create duplicate quest lines.
- Reward guaranteed progress materials and coins/XP; no rare random drop gates.

### 6.3 First-hour milestone

Around the first hour, the player should be able to see a concise personal summary:
- Quests completed.
- Skills trained and current levels.
- Equipment upgrades made.
- Regions/landmarks discovered.
- Bestiary entries discovered.
- Current tracked Gear Project.

Then present three or four suggested next goals, selected from unlocked canonical content: continue story, explore region, improve gear, try Fishing/Mining, or join an optional group activity. The player chooses.

### 6.4 Aspirational endgame preview

Introduce the Blightwood Colossus and Hollow Sanctum as future adventures through an NPC line, noticeboard, map silhouette, or environmental clue. Do not require first-hour participation. The preview should communicate that the world has deeper challenges without making the player feel underpowered or behind.

## 7. HUD, menus and tutorial states

### 7.1 HUD priorities

At first spawn, show only:
- Health/status where needed.
- Adventurer level/XP in a compact form.
- Frontier Coins.
- Current primary objective.
- Interaction prompt.
- Device control hints.
- Main menu access.

Reveal or explain Inventory, Equipment, Skills, Quests, Map, Codex, Fishing Journal, Bestiary, Party, Codes and settings as the player first needs them. They remain available through a consistent menu after introduction.

### 7.2 Objective tracker

- One primary objective by default; optional side objectives can be pinned manually.
- Show concise action + progress + distance/region hint where appropriate.
- Do not auto-track a new objective in a way that steals focus without user clarity.
- If a quest is blocked, state the actual prerequisite and where to find it.
- Support collapse/hide and map/journal access.

### 7.3 Tutorial prompt states

Each tutorial prompt has: trigger, eligible player state, display condition, copy, input hints per device, completion condition, dismissal rule, replay/help route, analytics event, and accessibility notes. Do not trigger multiple tutorials simultaneously. Prioritize active interaction context. If the player already knows the action or has completed it, skip the tutorial.

### 7.4 Codes button

Codes button is visible from Day 1 in the menu/HUD utility area but visually secondary to the adventure objective. Redemption panel has empty/input/validating/success/already redeemed/invalid/expired/rate-limited/network-error states. Do not open it automatically or force a code prompt.

### 7.5 Return welcome

On rejoin, show a small optional “Welcome back” card with the player's actual tracked project/current quest and a Continue button. Do not invent offline rewards, claim NPCs completed actions while absent, or pressure immediate play. Continue button closes the card; the player can dismiss it. Preserve quest, inventory, skills, crafting projects, discoveries and equipment through existing persistence.

## 8. Reward rhythm and feedback hierarchy

| Action | Feedback intensity | Required feedback |
|---|---|---|
| Ordinary gather | Low | Animation, sound, item count, XP tick, node response |
| Ordinary XP | Low | Compact XP indicator and skill bar movement |
| Quest objective | Medium | Tracker check/progress and concise confirmation |
| Quest completion | Medium/high | Completion title, reward summary, unlock notice |
| First craft/equip | High | Item preview, stat comparison, equip confirmation |
| Skill tier milestone | High | Skill celebration, unlock details, next milestone |
| Landmark/Codex discovery | Medium | Location title, journal entry, small reward |
| Rare drop | High but brief | Distinct sound/VFX, item toast, server announcement if eligible |
| Dungeon/event completion | High | Results, contribution, rewards, achievement and next options |

The hierarchy matters: do not celebrate every log as a legendary achievement. Keep rare moments special. Avoid flashing, excessive camera shake, audio spikes and visual effects that obscure gameplay.

## 9. First-week and long-term return design

The first week is not a mandatory calendar schedule. The following describes likely player progression, not required login days.

- Early return: resume previous quest/project, continue a skill or explore a nearby region.
- Early progression: discover other skill loops, complete side quests, make Tier II/III equipment and use regional contracts.
- Mid progression: reach Ruins/Ashenwilds milestones, unlock elite encounters and gather Tier IV materials.
- Late progression: complete Relic Gear Projects, first Hollow Sanctum clear, Colossus event participation.
- Endgame: Masterwork +1 to +5, skill mastery, Codex/bestiary completion, weekly dungeon records, cosmetic collection and repeatable event/dungeon objectives.

Player activity can inform suggestions without locking a class or hiding other activities. Example: frequent Fishing can surface a fishing collection goal; frequent combat can surface an elite encounter; frequent crafting can surface a recipe project. Suggestions are optional and transparent.

## 10. Analytics and event instrumentation

Implement server-validated analytics events using Roblox-supported analytics APIs and current policy. Do not include personally identifying information or sensitive data in event payloads. Use stable event names and versioned parameters.

### 10.1 Funnel events

- `npe_spawn_ready`
- `npe_first_movement`
- `npe_elara_interaction`
- `npe_quest_main_001_accepted`
- `npe_first_gather_start`
- `npe_first_gather_complete`
- `npe_first_craft_open`
- `npe_first_craft_complete`
- `npe_first_equip_complete`
- `npe_first_combat_start`
- `npe_first_enemy_defeat`
- `npe_first_discovery`
- `npe_first_quest_complete`
- `npe_first_choice_presented`
- `npe_first_optional_activity`
- `npe_first_fishing_catch`
- `npe_first_mining_node`
- `npe_first_gear_project_tracked`
- `npe_first_hour_milestone`
- `npe_return_session`

### 10.2 Event properties

Use only non-identifying, necessary properties: tutorial step ID, elapsed seconds bucket, device class, region ID, quest ID, activity type, success/failure reason enum, build version, and controlled experiment cohort if used. Do not send chat text, player real name, email, precise location, or arbitrary inventory dumps.

### 10.3 Funnel analysis

Measure:
- Spawn-ready to first movement.
- First movement to first NPC interaction.
- Quest accepted to first gather.
- First gather to first craft.
- First craft to first equip.
- First combat start to first defeat.
- Quest completion to first player choice.
- First session return/rejoin.
- D1, D7 and D30 retention cohorts.
- Median time and 90th percentile time for each milestone.
- Drop-off by device class and build version.

Do not infer causation from correlation. Investigate whether a drop-off is caused by unclear instructions, a broken trigger, long travel, missing item, UI problem, difficulty spike, performance, or player preference.

## 11. Playtest protocol

Recruit players unfamiliar with the game. Do not explain the route or controls. Observe without rescuing them immediately. Record:
- Whether they can move and orient themselves.
- Whether Elara is noticed.
- Whether first resource is found.
- Whether they understand inventory feedback.
- Whether Bram's recipe makes sense.
- Whether they can equip an upgrade.
- Whether combat telegraphs are understood.
- Whether they discover the optional landmark.
- Whether they know what to do after quest completion.
- Whether they voluntarily try a second activity.
- Whether mobile/controller controls are comfortable.

After observation, ask what they thought the game was about, what they enjoyed, what confused them, and what they wanted to do next. Do not lead them towards the intended answer.

## 12. Device, accessibility and performance requirements

- PC: keyboard/mouse focus, readable text, sensible hotkeys, no hover-only essential action.
- Mobile: reachable touch targets, safe-area support, no UI under thumb controls, readable text, no precision-only fishing/combat interaction.
- Controller: clear focus order, button hints, no mouse-only menus, predictable back/cancel.
- All: scalable UI, text contrast, colour-independent status cues, reduced motion option, independent audio sliders, captions/subtitles for important audio cues where practical.
- Loading: asynchronous asset readiness, timeout/retry handling, no infinite spinner.
- Performance: avoid large unbounded UI lists, repeated datastore calls, excessive particles, too many simultaneous NPC/enemy updates, or per-frame leaderboard queries.

## 13. Safety, moderation and monetization in onboarding

- Use Roblox-supported chat and text filtering. Do not add unfiltered custom player text.
- Codes and store are optional; no purchase prompt before the player has experienced the core loop.
- No paid boosts, paid random items, or pay-to-win gear.
- No manipulative countdowns, streak loss, daily attendance penalties, or artificial energy systems.
- Leaderboards must not expose private account information. Provide appropriate display controls and use platform identity display rules.
- Make mute/block/report pathways discoverable through existing social UI.

## 14. Technical integration requirements

Before implementation, inspect current quest, dialogue, UI, input, inventory, item, skill, gathering, combat, analytics, persistence and party systems. Extend existing services rather than creating parallel systems. Preserve stable IDs and profile schema. Use server-authoritative rewards, quest state, resource yields, fishing catch, crafting, equipment, and persistence. Any profile migration must be additive, backward-compatible, tested, and documented. Never reset live data.

## 15. Acceptance criteria

On a clean local test profile:
1. Player spawns in the intended Haven arrival space and gains control promptly.
2. Controls are appropriate for PC/mobile/controller.
3. Elara and first quest are discoverable without forced dialogue.
4. First gathering produces visible feedback, correct inventory change, XP and quest progress.
5. First craft is deterministic, valid and useful; no missing ingredient dead end.
6. Equipment comparison and equip work and persist.
7. First combat enemy has readable telegraphs and guaranteed core reward.
8. First discovery is optional, deterministic and journaled.
9. Quest completion offers a clear next choice; player can ignore it.
10. Fishing and Mining are introduced contextually, not dumped in a wall of text.
11. Gear Project can be tracked and resumed.
12. Returning player sees accurate progress and can dismiss welcome card.
13. No onboarding step requires a rare drop, paid purchase, maximum skill, or forced group.
14. Analytics events fire once per qualifying state transition and contain no sensitive data.
15. No major UI clipping, input dead ends, unhandled full inventory, broken quest state, duplicate reward, or save/rejoin regression.
16. A fresh-player human playtest demonstrates that unfamiliar players can independently reach the first meaningful upgrade and identify at least one next goal.

## 16. Required handoff documents

Update existing docs rather than creating competing copies:
- `NEW_PLAYER_EXPERIENCE_FLOW.md` — exact state machine and quest/dialogue order.
- `NPE_UI_STATE_CATALOG.md` — each HUD/tutorial/menu state and responsive behaviour.
- `NPE_DIALOGUE_SCRIPT.md` — final approved concise dialogue and skip rules.
- `NPE_REWARD_SCHEDULE.csv` — exact first-session rewards and item IDs.
- `NPE_ANALYTICS_EVENTS.csv` — event name, trigger, properties and privacy notes.
- `NPE_TEST_PLAN.md` — clean-profile route, manual/device cases, expected outcomes.
- Update `MVP_TRACEABILITY.csv`, `TEST_EVIDENCE.md`, `PROJECT_STATUS.md`, `KNOWN_ISSUES.md`, and `DECISION_LOG.md`.

## 17. Implementation sequence

1. Audit existing onboarding/quest/dialogue/UI/input/persistence/analytics state; read original bible and locked register.
2. Map existing quest IDs and systems to the desired first-session beats; identify gaps without duplicating content.
3. Author state flow, dialogue, reward schedule and UI states before coding.
4. Implement first 5-minute path and test on clean profiles.
5. Implement 5–15 minute combat/discovery/quest closure.
6. Implement contextual skill introduction, Fishing, Mining and Gear Project preview.
7. Implement 30–60 minute milestones and optional next-goal suggestions.
8. Implement return welcome and accurate resume behaviour.
9. Instrument funnel analytics and validate event payloads.
10. Conduct unfamiliar-player playtests on PC/mobile/controller; fix observed blockers.
11. Regression-test persistence, party/social, inventory, quest and rewards.

**Definition of done:** A new player can spawn, understand the immediate objective, experience several core loops, earn a useful first upgrade, complete the opening quest, and independently choose a next activity without external explanation. All progress is correctly saved, the experience is accessible across supported devices, and funnel data can identify where players struggle.
