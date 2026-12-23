# Game Design Workflow

**Status:** Required workflow for general game design, systems and content design.  
**Origin:** The same sequence used for Frontier Haven: research, a concrete proposal, a small prototype, then careful implementation.

Use this for gameplay systems, progression, economy, quests, combat, skills and other design work. Art, environment and UI/UX also follow `docs/ART_ENVIRONMENT_UI_WORKFLOW.md`.

**Keep improving the documentation.** Every agent must constantly improve this workflow and the other documentation files for future agents. When owner feedback, a mistake, a slowdown or a verified result shows a better design step or a lesson worth keeping, record it in that same task. Say what to do, what not to do, and how to work for the best quality and the most efficient outcome. Do not leave that lesson only in chat.

## 1. Understand the request

1. Restate the player outcome in plain terms.
2. Read the locked decisions, Game Design Bible, architecture, player-data schema and current MVP content guides.
3. Inspect the existing systems so the work extends what already works.

## 2. Research

1. Study how comparable games solve the same player problem.
2. Note what is worth borrowing as a principle and what would conflict with Forgotten Frontier.
3. Distinguish confirmed project decisions from recommendations.

## 3. Design the proposal

1. Describe the intended player loop, rules, rewards and failure cases.
2. Identify server-authoritative outcomes and the data that must persist.
3. Call out conflicts with locked decisions before implementing.
4. Keep the proposal inside the approved MVP scope unless the owner expands it.

## 4. Prototype before committing

1. Make a rough mockup, table, diagram or small playable slice.
2. Use that prototype to test the idea cheaply.
3. **Mandatory concept gate.** Show the concept images to the owner and wait for the owner's confirmation before changing live terrain or live art. Do not skip this because the owner asked to finish the task. If image generation fails, show a local mockup instead.
4. Ask for owner approval when the change is substantial or crosses an approval boundary.

## 5. Implement the smallest complete version

When the owner describes a desired variation, identify whether they mean a new shape or a new surface. For Haven paths, "varied" meant different stone designs, not curved routes. Record that kind of correction in the matching workflow.

1. Preserve working foundations.
2. Keep critical outcomes on the server.
3. Validate inputs and failure paths.
4. Do not add speculative systems.

## 6. Verify and hand off

1. Test the normal path and the failure paths.
2. Record evidence in `TEST_EVIDENCE.md`.
3. Update `PROJECT_STATUS.md` and `AGENT_HANDOFF.md`.
4. Stop at the stated gate and wait for owner review.
