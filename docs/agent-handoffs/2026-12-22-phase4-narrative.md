# Handoff — 2026-12-22 Phase 4 narrative / quests

## Outcome

Completed against Phase 4 acceptance, with documented leftovers. The introductory mystery, NPC talk cast, quest engine, side/repeatable content, and journal/dialogue UI are playable. Names remain provisional. Presentation assets remain PLACEHOLDER. The player-facing dungeon interior quest stays locked until Phase 5.

## Implemented

- `docs/NARRATIVE_CONTENT_BIBLE.md`, `docs/NPC_CATALOGUE.md`, `docs/QUEST_CATALOGUE.md`
- Data-driven quests, NPCs, dialogue, contract daily/weekly rotation
- Server `QuestService` / `NpcService` with reward idempotency, abandon/resume, pin cap 3
- Dialogue flavour, milestone memory, journal notes, and small bounded turn-in bonuses
- Journal rewards, Failed/Abandoned resume, Repeatable grouping, compass/map quest markers
- Quest board Accept/Resume actions and discovery-offer toasts
- Runtime dungeon-gate interactable tag so sealed-gate talk registers
- Studio-only `complete_dungeon` report path for the locked interior quest
- Runtime PLACEHOLDER NPCs and code-built journal/dialogue UI
- Main arc `quest_main_arrival` through `quest_main_resolution`, including fish and combat on the skill tour

## Verification

- Unit harness 53/53 including `QuestLogic_Test`, `QuestDefinitions_Test`, `Dialogue_Test`, and extra `ProfileDefaults` quest fields
- Cleaned development profile: first ore stayed `0/1` until mining; main arc completed through resolution
- Duplicate turn-in rejected; abandon/resume kept slime progress; rejoin kept `questMainDone`
- Journal rewards/notes/Repeatable, compass quest distance, board Accept list, compact Galaxy A06 journal
- `complete_dungeon` rewarded only after Studio force-accept
- Not published

## Remaining

- Owner approval of `[PH]` names and lore
- Final NPC/UI/VFX/SFX assets
- Two-client party quest share
- True unused-profile on-foot walk
- Phase 5 dungeon interior unlock
- Physical phone/controller check
- Development profile was mutated by quest tests (`KI-020`)
