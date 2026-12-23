# Cursor Task Templates

Use one template per task. Replace bracketed text and keep the task small enough to review.

**Current development:** Target content and acceptance criteria from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. Use the assigned prompt in `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`.

## Read-only inspection

```text
Inspect only. Do not edit files or Studio.
Goal: [what needs to be understood]
Read the relevant docs and code. Identify dependencies, data/remote implications, tests and risks. Report the current behaviour, exact files/instances involved and the smallest safe next change.
```

## Implementation ticket

```text
Implement one bounded feature: [feature].
Player-visible result: [what the player can do/see].
Relevant requirements: [Bible sections / decisions].
Acceptance criteria:
1. [testable requirement]
2. [testable requirement]
3. [testable requirement]
Constraints: server authority, profile API boundaries, remote validation, partially managed Rojo, dev-only data, and existing project rules.
Before editing: inspect current code and state, list affected files, explain data/schema and remote changes, then wait for approval if scope is larger than this ticket.
After editing: review diff, run focused tests, run Studio playtest when relevant, report changed files/instances, test results, evidence, known issues and rollback commit.
```

## Bug investigation

```text
Investigate [bug] without changing code first.
Reproduce it in the development experience, inspect logs and affected state, identify the root cause and explain the smallest safe fix. Check whether player data or transaction integrity could be affected. Do not touch production data.
```

## Visual asset / environment task

```text
Create a draft of [asset/area/UI] consistent with the Game Design Bible and the MVP Content Bible.
First propose a small visual plan and identify the Studio objects/assets to change. Keep the draft in the development experience. Check scale, readability, collisions, mobile performance and asset provenance. Capture screenshots. Do not overwrite or delete existing approved assets without approval. Register the asset only after review.
```

## Completion report format

- Goal and player-visible result
- Files changed
- Studio objects changed
- Tests and results
- Screenshots/log evidence
- Data/schema/remote impact
- Known limitations or follow-up work
- Git commit / rollback point
