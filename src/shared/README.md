# Shared modules

Replicated to clients. Never put secrets, admin powers or authoritative mutation APIs here.

| Module | Purpose |
|--------|---------|
| `Config` | Non-secret constants (schema version, dev store name) |
| `Logger` | Prefixed logging helpers |
| `Types` | Shared type aliases |
| `RemoteNames` | Stable remote instance names |
| `SyncProbe` | Rojo live-sync verification marker |
