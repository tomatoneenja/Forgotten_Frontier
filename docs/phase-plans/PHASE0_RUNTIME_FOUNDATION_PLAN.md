# Phase 0 Runtime Foundation Plan (Prompt 1 / Subphases 1.1–1.5)

**Date:** 2026-12-21  
**Goal:** Boot reliably; reusable testable foundations; no full gameplay systems.

| ID | Subphase | Targets | Status |
|----|----------|---------|--------|
| F-1.1 | Toolchain | Git, Rojo, MCP, setup docs | VERIFIED COMPLETE |
| F-1.2 | Architecture | `src/{server,client,shared}`, definitions, tests, docs | VERIFIED COMPLETE |
| F-1.3 | Bootstrap | ServiceRegistry, Lifecycle, Logger, FeatureFlags, BootGuard | VERIFIED COMPLETE |
| F-1.4 | Remotes | Contracts, Validate, RateLimiter, RemoteGate, DebugEcho | VERIFIED COMPLETE |
| F-1.5 | Tests/debug | UnitTest harness, DebugPanel, Workspace fixtures | VERIFIED COMPLETE |

## Out of scope

Gameplay interactables, inventory, combat, durable-profile exit gate (still KI-006), monetization, production stores.
