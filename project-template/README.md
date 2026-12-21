# Forgotten Frontier project scaffold

This is a minimal partially managed Rojo scaffold. It is intentionally small. Add modules when a milestone needs them; do not create the whole architecture as empty files.

- `src/server`: Rojo-managed server bootstrap/services.
- `src/shared`: safe shared types/config/definitions (this replicates to clients).
- `src/client`: Rojo-managed client bootstrap/controllers/UI.
- Studio remains authoritative for world geometry, Terrain, scene layout and approved visual assets.

Pin tool versions in `rokit.toml` after confirming the current Rojo release. Keep Rojo CLI and Studio plugin versions aligned.
