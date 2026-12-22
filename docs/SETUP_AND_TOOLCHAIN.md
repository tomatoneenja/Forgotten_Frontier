# Setup and Toolchain — Forgotten Frontier

Reproducible instructions for a second developer or independent agent.

## Prerequisites

- Windows path: `D:\Forgotten_Frontier` (or clone elsewhere and treat that as root)
- [Rokit](https://github.com/rojo-rbx/rokit) 1.2.x
- Rojo **7.8.1** (pinned in `rokit.toml`)
- Roblox Studio with Rojo plugin matching CLI major/minor
- Cursor with Studio MCP (`.cursor/mcp.json` → local `mcp.bat`)

## One-time install

```powershell
cd D:\Forgotten_Frontier
rokit install
rojo --version   # expect 7.8.1
```

## Build

```powershell
New-Item -ItemType Directory -Force -Path build | Out-Null
rojo build default.project.json -o build/ForgottenFrontier_dev.rbxlx
```

Exit code `0` and a non-empty `.rbxlx` means PASS.

## Live sync

```powershell
rojo serve default.project.json --port 34872
```

In Studio (development place only): Rojo plugin → **Connect** → `localhost:34872`.

**Ownership:** edit Rojo-managed scripts only on the filesystem while serve is connected. Do not MCP-edit the same scripts (KI-007).

## Development place

| Field | Value |
|-------|-------|
| Name | Forgotten Frontier — Development |
| Place ID | `105526720975275` |
| Universe ID | `10792352391` |
| Profile DataStore | `FF_Dev_PlayerProfiles_v1` |
| Keys | `User_{userId}` |

Never point `Config.PROFILE_DATASTORE_NAME` at a production store. Keep `Config.IS_PRODUCTION = false` until a real production place exists.

## Studio API Services

Durable profile save/rejoin requires **Studio Access to API Services** on the **development** universe only. Until enabled, ProfileService uses an ephemeral Studio fallback (KI-006).

## Unit tests (Studio Play)

1. Confirm `ServerStorage.UnitTest` and disabled `ServerScriptService.UnitTestRunner` synced via Rojo.
2. Start Play.
3. On the **Server** DataModel:

```lua
return require(game:GetService("ServerStorage").UnitTest.RunUnitTest)(nil, 5)
```

4. Read Output for `[PASS]` / `[FAIL]` / `[SUMMARY]`.

Optional filter: `RunUnitTest("Validate", 5)`.

## Static / build validation checklist

1. `rojo --version` == 7.8.1  
2. `rojo build` succeeds  
3. Studio MCP `list_roblox_studios` shows place `105526720975275`  
4. After Connect + Play: server/client bootstrap logs once; profile Ready UI  
5. Unit tests summary: 0 failed  
6. No production DataStore names in Config  

## MCP notes

Discover tools at runtime. Capabilities vary. Generation helpers, playtest, `execute_luau`, and hierarchy inspect are available on the connected Studio. Rojo plugin Connect UI is not driven by the agent (KI-004).
