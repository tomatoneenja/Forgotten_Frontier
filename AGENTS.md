# AGENTS.md — Forgotten Frontier

These instructions apply to **every AI coding or production agent** working in this repository, including Cursor agents and specialist agents. Read this file before making changes. This file is the shared project-level rulebook; it does not replace the game design, decision register, production prompt pack, or phase-specific task prompt.

## 1. Project identity and goal

**Project:** Forgotten Frontier  
**Platform:** Roblox  
**Goal:** Build a polished, stylized fantasy adventure RPG with satisfying short gameplay loops, long-term progression, exploration, collection, and safe multiplayer features.

The launch foundation includes five core skills: **Combat, Mining, Woodcutting, Fishing, and Smithing**. The project is intended to be built as a tested vertical slice first, then expanded in controlled phases.

Work toward the approved design. Do not silently redesign the game, cut approved features, or expand the MVP because an alternative seems easier or more interesting.

## 2. Required reading and source of truth

At the start of **every new agent task or conversation**:

1. Read this `AGENTS.md` in full.
2. Find and read the project’s detailed independent-agent production prompt pack. Its expected location is `docs/production/AGENT_INDEPENDENT_PROMPT_PACK.md`. If it is stored elsewhere, locate it in the repository. Do not assume its contents from a previous conversation.
3. Read the specific phase/subphase prompt supplied for the task, plus the relevant current project documents.
4. Inspect the actual repository, Rojo configuration, existing code, Studio-connected project state (when available), and current test evidence before deciding what exists or what needs to be changed.
5. Read the latest decision register/design bible and project status documents before making design or architecture decisions.

Use this precedence when information conflicts:

1. The latest explicit user instruction or approval.
2. The latest locked decision in the project decision register (a later decision may explicitly supersede an earlier one).
3. The current approved game design bible and production specifications.
4. This `AGENTS.md` and the production prompt pack.
5. Existing implementation, comments, and informal notes.

Existing code is evidence of the current implementation, **not proof that it is correct or approved**. Do not invent missing decisions. When a conflict cannot be resolved from the documents, stop the affected decision, explain the conflict, and request human direction. Continue with independent, non-blocked work where practical.

The first 31 early decisions were reconstructed from available context rather than recovered as an exact historical record. Do not describe those reconstructed selections as verbatim original selections. Preserve the current documented decisions unless the user changes them.

## 3. Non-negotiable approval and safety boundaries

You may inspect, plan, edit project files, create local assets, run local tests, and work in the designated development experience within the task scope. **You must not do any of the following without explicit user approval for that specific action:**

- Publish, update, or release the game or any place to Roblox.
- Change production/live experience settings, access permissions, ownership, roles, credentials, or security settings.
- Spend Robux or real money, purchase assets, subscribe to services, or accept paid terms.
- Enable, configure, or activate monetization, paid products, gamepasses, or live purchase flows.
- Delete substantial project content, replace major systems wholesale, reset places, or perform other difficult-to-reverse operations.
- Use, migrate, inspect, alter, or expose real player data. Use synthetic test profiles and a development environment only.
- Send messages, publish posts, contact users, or take other external actions on the user’s behalf.

Use the isolated development experience for all Studio/MCP work. Confirm the connected experience and target place before making changes. Never assume an MCP connection points to the intended development place. If you cannot verify the target, do not modify it.

Make backups or a reversible Git checkpoint before risky structural changes. Prefer small, reviewable changes. If a task appears to require an approval-gated action, prepare the change and explain what approval is needed rather than performing it.

## 4. Game-design constraints to preserve

- Follow the approved fantasy RPG direction, visual identity, MVP scope, and phase order documented in the design bible and decision register.
- Build the playable vertical slice and core loops before broad content expansion.
- Launch skills are Combat, Mining, Woodcutting, Fishing, and Smithing.
- Keep critical gameplay and economy decisions server-authoritative. Never trust the client for rewards, currency, inventory changes, trades, damage, drops, progression, or other consequential state.
- Persist durable progression; derive temporary/session state where appropriate. Use the centralized profile/data APIs and versioned migrations defined by the project architecture.
- Protect data integrity with session handling, save retries, autosaves, recovery paths, and safe failure behavior. A failed profile load must never silently create and save a fresh profile over existing data.
- Use stable item/definition identifiers, unique instance identifiers where needed, validated transactions, duplicate protection, and bounded transaction history.
- Keep public multiplayer features within Roblox’s supported safety and moderation systems. Provide the approved player controls and reporting/blocking pathways. Do not add systems designed to move young players into unsupervised off-platform contact.
- No Roblox private servers: the current decision excludes them.
- Do not introduce pay-to-win advantages, paid XP/damage/drop-rate/progression boosts, paid randomized loot, premium currency, or an MVP subscription. Monetization remains inactive until the user explicitly approves it. The approved direction is limited to optional cosmetics and cosmetic consumables, with earnable alternatives where specified.
- Do not add gambling-like mechanics, deceptive purchase flows, manipulative attendance pressure, or punitive daily-login streaks. Keep rewards and purchase information clear and optional.
- Treat guilds, housing, and other documented post-MVP ideas as out of MVP unless the current phase prompt or a later user-approved decision explicitly brings them forward.

These are guardrails, not a substitute for reading the complete locked decision register. The register and current design documents contain the detailed decisions.

## 5. Architecture and implementation rules

- Respect the existing modular **server / client / shared** architecture. Inspect the actual folder and Rojo mapping before adding files; do not impose a guessed structure.
- Keep server authority on the server. Put shared definitions and safe shared utilities in shared modules; keep UI and client presentation on the client.
- Use controlled service APIs and centralized ownership for profiles, inventory, currency, transactions, progression, assets, and other core systems. Avoid direct cross-service mutation and hidden dependencies.
- Use data-driven definitions and centralized registries rather than scattering item, enemy, skill, quest, recipe, rarity, and asset data through gameplay scripts.
- Follow the project’s Luau conventions. Add `--!strict` progressively where practical, type public APIs, validate inputs, and handle failure cases explicitly.
- Validate every RemoteEvent/RemoteFunction request on the server: type, range, ownership, state, permissions, rate limits, and whether the requested action is currently legal.
- Never let the client award itself items, currency, XP, quest completion, boss credit, trade completion, or leaderboard results.
- Keep UI responsive and readable across the project’s supported PC, mobile, and controller layouts. Do not make essential actions mouse-only or rely on tiny text/icons.
- Make effects, animation, audio, and world assets reusable where sensible. Avoid expensive per-frame work, unnecessary replication, oversized assets, and unbounded loops/connections.
- Prefer a small, complete, testable implementation over a large collection of unconnected placeholders. Clearly label any temporary placeholder and record what must replace it.
- Do not add a dependency, plugin, package, external service, or asset pack without checking its purpose, maintenance/source, permissions, compatibility, and project impact. Do not purchase anything.

## 6. Roblox Studio, Rojo, MCP, and Git workflow

- Inspect the repository’s actual Rojo project configuration and current sync state before editing. Do not assume every Studio object is Rojo-managed.
- Treat Rojo-managed source files as code-authoring source of truth. Avoid editing the same managed scripts independently in Studio and Cursor; concurrent edits can overwrite each other.
- Some geometry, terrain, models, animations, and other binary or Studio-authored assets may remain Studio-managed. Follow the project’s documented asset workflow and record those assets in the asset register.
- Use Roblox Studio MCP only against the verified development experience. Make changes in small batches and inspect the result in Studio after each meaningful batch.
- Do not claim an MCP action succeeded unless its result and the Studio state confirm it. When an operation is unsupported or fails, report the limitation and use an approved alternative.
- Keep the working tree understandable. Use the project’s branch/commit conventions if established; otherwise make focused commits or checkpoints with descriptive messages. Do not overwrite unrelated user changes.
- Before changing a shared contract, remote name, profile schema, central service API, Rojo mapping, or core folder structure, inspect all known callers and document the migration impact.

## 7. Asset sourcing, creation, and inspection

For every required world asset, character, enemy, prop, UI element, icon, animation, VFX, sound, or other production asset:

1. Check whether a suitable approved asset already exists in the project.
2. Consider a permitted, compatible asset from a trusted Roblox Creator Store source or approved asset pack when it saves time and meets the art direction.
3. Otherwise create an original asset or a clearly labeled temporary placeholder, following the task prompt.
4. Record the asset, source, creator/owner where available, asset ID or file path, intended use, approval/review status, and any replacement work in the project asset register.
5. Inspect imported content before use. Check model hierarchy, scripts, remote calls, linked dependencies, unexpected objects, performance cost, visual quality, scale, collision, and compatibility. Remove or reject suspicious or unnecessary scripts and dependencies; never blindly trust an imported model or package.
6. Check applicable usage permissions and licensing before integrating externally sourced content. Do not claim rights are cleared when they have not been verified.
7. Test the asset in the actual game context and on relevant device/performance settings.

Do not use an asset solely because it is convenient. It must fit the game’s visual identity, technical requirements, player safety, and performance budget. Never spend Robux or money to acquire an asset without explicit approval.

## 8. Required working method for every task

Work in this order:

**A. Understand.** Restate the task internally as concrete outcomes. Read the phase prompt and relevant docs. Inspect the current implementation and dependencies. Identify assumptions, risks, and approval gates.

**B. Plan.** Break the task into small implementation steps. Identify the files, Studio objects, assets, systems, and tests likely to be affected. Coordinate with other agents through repository documents, not assumptions about shared chat memory. Do not run parallel agents on the same files or shared core systems.

**C. Implement.** Make scoped, incremental changes. Preserve unrelated work. Follow established conventions. Keep placeholders explicit and avoid pretending unfinished systems are complete.

**D. Verify.** Run relevant static checks, tests, and Studio playtests. Test the normal path, invalid inputs, failure paths, save/rejoin where applicable, and multiplayer/server-client behavior where applicable. Test supported device layouts for UI and performance-sensitive content. Do not fabricate test results or claim a test was run when it was not.

**E. Review.** Inspect the diff and Studio result. Check for accidental deletions, insecure remotes, client-authoritative rewards, data-loss paths, duplicated logic, performance issues, unexplained warnings, and documentation drift.

**F. Handoff.** Update the relevant tracking documents and produce a clear completion report using the format in Section 9. State blockers and unfinished work honestly.

If a full task cannot be completed safely, complete the independent portions that can be verified, document the remainder, and identify the exact blocker. Never hide a failure by marking the task complete.

## 9. Documentation and handoff requirements

Use the project’s existing tracking documents if they already exist. The production prompt pack expects or may establish documents such as:

- `PROJECT_STATUS.md` — current phase, progress, active work, next steps, and blockers.
- `MVP_TRACEABILITY.csv` — each MVP requirement mapped to implementation and verification evidence.
- `TEST_EVIDENCE.md` — tests run, environment, results, and evidence.
- `KNOWN_ISSUES.md` — confirmed bugs, limitations, severity, and workarounds.
- `CONTENT_ASSET_REGISTER.md` — asset inventory, sources, IDs/paths, review state, and replacement needs.
- `POLISH_UPDATE.md` — living backlog of every placeholder / nonexistent mesh, icon, animation, VFX, SFX, and UI art that must become a real approved asset.
- `DECISION_LOG.md` — decisions, rationale, date/context, and superseded decisions.

Do not create duplicate tracking files if equivalent project documents already exist. Keep records concise, current, and factual. Update only the documents relevant to the task, but never leave a completed phase with stale status or missing required handoff information.

### Polish update rule (mandatory)

Whenever an agent **adds**, **leaves**, or **discovers** a placeholder or nonexistent visual, animation, UI element, VFX, or sound effect (including procedural Parts labelled `PLACEHOLDER`, missing icon keys, silent audio stubs, or draft code-built UI):

1. Add or update the matching row in `POLISH_UPDATE.md` in the **same task**.
2. When a real asset is sourced/generated and approved, update that row to `Replaced` and record the Asset ID/path in `CONTENT_ASSET_REGISTER.md` (and sourcing CSV when applicable).
3. Do not ship a new placeholder without a polish row.

Every agent completion report must include:

1. **Outcome:** completed, partially completed, or blocked.
2. **Implemented:** specific features/systems/assets delivered.
3. **Changed:** files and significant Studio objects/assets changed.
4. **Verification:** exact tests/playtests/checks run and their results; distinguish automated from manual testing.
5. **Evidence:** relevant test output, screenshots, Studio observations, or traceability entries, where available.
6. **Remaining:** incomplete items, placeholders, known issues, and risks.
7. **Approvals needed:** any action that requires the user’s explicit approval.
8. **Next handoff:** recommended next task/phase and dependencies.

A task is not complete merely because code was written. Completion means its stated acceptance criteria have been implemented, verified to the extent possible, documented, and reported.

## 10. Communication rules

- Be specific, factual, and concise. Separate confirmed facts from assumptions and recommendations.
- Do not ask the user to repeat information already recorded in project documents.
- Ask for human input only when a genuinely blocking decision cannot be resolved from the approved documents, or an approval gate is reached.
- Never silently change a locked decision. Propose the change and explain its impact first.
- Do not claim that the game is secure, production-ready, optimized, fully tested, or launch-ready without evidence against the relevant acceptance criteria.
- Do not conceal errors, warnings, failed tests, unverified assets, or incomplete work.

## 11. Definition of done

A task or phase may be marked **done** only when:

- Its phase prompt and acceptance criteria have been satisfied, or all exceptions are explicitly documented and accepted.
- Changes fit the approved design and do not violate the constraints in this file.
- Relevant code, Studio content, assets, and documentation are integrated coherently.
- Appropriate tests and Studio verification have been run, with honest evidence recorded.
- No known critical blocker or unapproved destructive/production action remains.
- The working tree and handoff report make it clear what changed and what should happen next.

**When uncertain: inspect first, preserve existing work, make the smallest reversible change, test it, document it, and ask before crossing an approval boundary.**
