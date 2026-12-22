# Tests — Forgotten Frontier

## Unit tests (Studio Play)

Harness lives under `tests/UnitTest/` and syncs to `ServerStorage.UnitTest` via Rojo.

| Path | Role |
|------|------|
| `tests/UnitTest/RunUnitTest.luau` | Discovery + runner |
| `tests/UnitTest/Cases/*_Test.luau` | Case modules returning `function(t)` |
| `tests/UnitTestRunner.server.luau` | Manual Script (`Disabled=true`) |

### Run

1. `rojo serve` + Studio Connect (or rebuild place)
2. Start Play
3. Server `execute_luau`:

```lua
return require(game:GetService("ServerStorage").UnitTest.RunUnitTest)(nil, 5)
```

### Conventions

- Test ModuleScript contracts, not private internals
- Inject clocks/deps for determinism
- No DataStore / network / real player dependency in unit cases
- Never mark PASS without `[SUMMARY]` evidence in `TEST_EVIDENCE.md`

## Integration / playtest

Record Studio Play evidence (bootstrap, remotes, profile lifecycle) in `TEST_EVIDENCE.md`. Development fixtures live under `Workspace.Development.Blockout`.
