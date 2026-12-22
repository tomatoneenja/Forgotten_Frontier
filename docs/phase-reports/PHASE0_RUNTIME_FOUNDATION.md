# Phase 0 Runtime Foundation Report (Prompt 1 / Subphases 1.1–1.5)

**Date:** 2026-12-21  
**Outcome:** Runtime foundation completed and verified; durable profile exit gate still blocked (KI-006).

## Summary

| Subphase | Result |
|----------|--------|
| 1.1 Toolchain | VERIFIED — Git root, Rojo 7.8.1 build/serve, plugin Connect, Studio MCP on dev place, setup docs |
| 1.2 Architecture | VERIFIED — `src/{server,client,shared}` + definitions/remotes/utilities; `tests/UnitTest`; docs |
| 1.3 Bootstrap | VERIFIED — BootGuard, ServiceRegistry order, Logger, FeatureFlags, Lifecycle, Environment |
| 1.4 Remotes | VERIFIED — Contracts, Validate, RateLimiter, RemoteGate, DebugEcho (dev-only) |
| 1.5 Tests/debug | VERIFIED — Unit 13/13; DebugPanel; Blockout fixtures registered |

## Key paths

- Setup: `docs/SETUP_AND_TOOLCHAIN.md`
- Shared: `src/shared/**`
- Server: `src/server/**`
- Client: `src/client/**`
- Tests: `tests/UnitTest/**` → `ServerStorage.UnitTest`

## Studio hierarchy additions

- `Workspace.Development.Blockout.{TestFloor,TestDummy,InteractionMarker}`
- `ServerStorage.UnitTest` (+ Cases)
- `ServerScriptService.UnitTestRunner` (Disabled)
- Runtime remotes: `Remotes.ProfileStatus`, `Remotes.DebugEcho`

## Risks

- KI-006 blocks durable save/rejoin proof.
- Working tree uncommitted (`358e974` baseline).
- Debug remotes/panel must remain gated by `FeatureFlags` + `Environment` / `IS_PRODUCTION`.
