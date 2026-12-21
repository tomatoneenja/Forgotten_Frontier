# Cursor + Roblox Studio Setup Guide (Windows-first)

## The target setup

- **Cursor:** primary AI coding and task coordination workspace.
- **Roblox Studio:** visual environment authoring, playtesting and game runtime target.
- **Roblox Studio MCP:** gives a connected AI client direct tools for inspecting and editing the open Studio session, running Luau and testing.
- **Rojo:** syncs filesystem-managed Luau into Studio.
- **Git:** version control and rollback.
- **Rokit:** pins the toolchain so the Rojo CLI and plugin versions stay consistent.

This is a **partially managed Rojo workflow**. Cursor edits code files; Rojo syncs those files to Studio. Studio owns authored level geometry, Terrain and scene placements. Never edit the same Rojo-managed script in Cursor and MCP at the same time.

## Step 1 — Install the basics

1. Install/update Roblox Studio from Creator Hub.
2. Install Cursor and sign in.
3. Install Git and verify it in a terminal:

```powershell
git --version
```

4. Create a new unpublished development/test experience in Studio. Do not connect it to production player data.
5. Create a local project folder named `ForgottenFrontier` and open that folder in Cursor.

## Step 2 — Copy the starter scaffold

Copy the contents of `project-template/` into the project root. Copy `.cursor/rules/game-project.mdc` into the same path in the project. Copy the documents into `docs/` so Cursor can reference the design, architecture, data, roadmap and quality rules.

## Step 3 — Initialize Git before AI edits

From the project root:

```powershell
git init
git add .
git commit -m "chore: initialize Forgotten Frontier scaffold"
```

Commit before each meaningful feature. Review `git diff` after Cursor edits. Never store passwords, API keys, session tokens or other secrets in the repo.

## Step 4 — Install and pin Rojo

Follow the current official Roblox Rojo workflow. Roblox currently documents a Rokit-managed toolchain and shows Rojo `7.7.1` as an example pinned version. Confirm the current supported release before installing, then commit `rokit.toml`.

Example toolchain file:

```toml
[tools]
rojo = "rojo-rbx/rojo@7.7.1"
```

Then:

```powershell
rokit install
rojo plugin install
```

Open your development place in Studio. From the project root, run:

```powershell
rojo serve
```

Open the Rojo plugin in Studio and connect to the running server. Verify that a harmless test ModuleScript edited in Cursor syncs to the intended location. Remove the test and commit the verified scaffold.

**Important:** Rojo is a community tool, not maintained by Roblox. Keep its CLI and Studio plugin versions aligned. Do not assume Rojo manages Terrain or every Studio-authored visual asset.

## Step 5 — Connect Roblox Studio MCP to Cursor

Current Roblox Creator Hub instructions:

1. Open Roblox Studio.
2. Open the **Assistant** panel.
3. Select **… → Manage MCP Servers**.
4. Enable **Studio as MCP server**.
5. Expand **Quick connect** and choose **Cursor**.
6. Confirm Studio reports a connected client.
7. In Cursor, inspect available MCP tools and confirm it can identify the correct Studio instance and inspect the game tree.

If Quick connect is unavailable, use the current Windows configuration from Roblox documentation. The documented local command is:

```json
{
  "mcpServers": {
    "Roblox_Studio": {
      "command": "cmd.exe",
      "args": ["/c", "%LOCALAPPDATA%\\Roblox\\mcp.bat"]
    }
  }
}
```

Merge the `Roblox_Studio` entry into the existing `mcpServers` object if other servers are already configured. Do not replace the whole file with a second top-level object. Restart the affected applications if required.

**Security:** Studio MCP can act on places that you can open in Studio, not just the currently open one. Connect only a trusted AI client. Keep the project in an unpublished dev experience and require approval for publishing, destructive edits, live data, permission changes and monetization.

## Step 6 — Verify MCP capabilities and boundaries

The current Roblox Studio MCP documentation lists tools for script read/edit/search, asset search/insertion, AI-generated models/materials/animations, DataModel inspection, Luau execution, playtesting, console output, screenshots/video, simulated player input and place management. The exact tools available depend on the installed Studio version; ask Cursor to inspect the real connected tool list rather than assuming every documented tool is enabled.

MCP is a tool connection, not unlimited autonomy. It does not remove the need to review generated assets, check code, run device tests, protect data or approve sensitive changes. Use specialist external tools only when Studio and Cursor have a real capability gap.

## Step 7 — Add project rules

Keep `.cursor/rules/game-project.mdc` in the repo. It tells the agent the product boundaries, architecture, security model, asset approval process and task protocol. Rules are guidance, not a security sandbox; review actions and diffs.

## Step 8 — Separate development and production

- **Development/test experience:** test DataStores, throwaway test accounts, Studio API testing and experimental assets.
- **Production experience:** live players and live data; never use it as the default Studio testing target.

Use explicit environment configuration. Do not silently fall back from a failed test configuration to production. Keep publishing and Open Cloud permissions disabled until needed.

## Step 9 — First read-only verification prompt

Paste this into Cursor after Studio, Rojo and MCP are connected:

```text
Inspect only. Do not modify files or the Studio place.

1. Read README.md and the key documents in docs/.
2. Check Git status and whether the baseline commit exists.
3. Inspect default.project.json and confirm the Rojo project mapping.
4. Use Roblox Studio MCP to identify the connected Studio instance and inspect its DataModel.
5. Confirm the open place is the unpublished development/test experience.
6. Check Rojo sync state and identify any service/folder conflicts.
7. Report missing prerequisites, risks and the smallest safe next task.

Do not write code, create instances, publish, change permissions or access live data in this task.
```

## Step 10 — Daily development strategy

1. Open the development place in Studio.
2. Start `rojo serve` from the project root.
3. Open the project in Cursor and confirm MCP points to the intended Studio instance.
4. Give Cursor one bounded task with player-visible acceptance criteria.
5. Ask it to inspect before changing anything.
6. Review the plan and approve the scope.
7. Let it implement the smallest complete change.
8. Review changed files, diffs, DataModel changes and logs.
9. Run focused tests and Studio playtests; inspect screenshots.
10. Commit the working checkpoint and record known issues.

## Permissions and approvals

Routine development code edits, development-scene construction, asset drafts, local testing and screenshots can be delegated. Require your explicit approval for deleting major content, overwriting important assets, changing security settings, connecting live data, modifying production, changing permissions, creating or altering monetization products, spending Robux or publishing.

## Official references (checked 2026-12-21)

- Roblox Studio MCP: https://create.roblox.com/docs/studio/mcp
- Roblox Rojo workflow: https://create.roblox.com/docs/projects/rojo
- Roblox file-based workflow comparison: https://create.roblox.com/docs/projects/file-based-workflows
- Cursor MCP guide: https://cursor.com/guides/coding-agent-mcp
- Roblox security tactics: https://create.roblox.com/docs/scripting/security/security-tactics
- Roblox data stores: https://create.roblox.com/docs/cloud-services/data-stores
- Roblox testing modes: https://create.roblox.com/docs/studio/testing-modes
- Roblox MicroProfiler: https://create.roblox.com/docs/performance-optimization/microprofiler

Recheck the official pages during setup. Product menus, setup flow and tool lists can change.
