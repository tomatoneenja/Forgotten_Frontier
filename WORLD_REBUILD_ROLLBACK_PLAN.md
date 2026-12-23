# WORLD REBUILD ROLLBACK PLAN — Forgotten Frontier

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Git:** `main` @ `2899dbd`, dirty working tree, **no new commit**  
**Do not publish.**

---

## 1. Restore points created by Prompt 0

| Restore point | What it contains | Use when |
|---|---|---|
| Place version **140** | Playable world as audited; no Prompt 0 archive folder | Preferred full rollback of Terrain + Workspace |
| Place version **141** | Same playable world **plus** `ServerStorage.FF_PreRebuildArchive_20261222` | Rollback if archive should remain available |
| `ServerStorage.FF_PreRebuildArchive_20261222` | Clone of `Workspace.World.Art` only, 3607 descendants | Restore occupancy meshes if Art is later deleted |
| `ServerStorage.FF_GrayboxBackup` | Older graybox decor | Historical only; not the current world |
| Git `2899dbd` | Last committed source | Source rollback only; does **not** restore Studio Terrain |

Terrain cannot be recovered from the Art archive. Terrain rollback is a place-version restore.

---

## 2. What Prompt 0 changed in Studio

1. Stopped a leftover Play session.
2. Saved version 140 with note `Prompt 0 forensic backup before world rebuild`.
3. Cloned `Workspace.World.Art` into ServerStorage. Originals were left in Workspace.
4. Saved version 141 so the archive persists.

No Workspace geometry was deleted, replaced, or moved.

---

## 3. Exact rollback procedure

### A. Full place rollback, preferred

1. Confirm the open place is Forgotten Frontier — Development `105526720975275`.
2. Stop Play if running.
3. In Studio version history, restore development place version **140**.
4. Confirm Workspace still contains `World`, `Terrain`, `SpawnLocation`, checkpoints, nodes, and Art.
5. Confirm `ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH` still exists.
6. Do not publish.

### B. Restore occupancy only, after a later Art deletion

1. Confirm `Workspace.World.Art` is the intended restore target.
2. If current Art is unwanted, move it to a quarantine folder; do not parent-delete unknown objects.
3. Clone `ServerStorage.FF_PreRebuildArchive_20261222.Art` back to `Workspace.World.Art`.
4. Confirm 7 region folders and that gameplay folders under `World` were not overwritten.
5. Save the development place. Do not publish.

### C. Source rollback

1. Do not `git reset --hard` unless the owner explicitly requests it.
2. Last committed source is `2899dbd`. Uncommitted work is not in that commit.
3. Studio world state is independent of Git.

---

## 4. Prompt 1 safety rules if the owner later approves replacement

1. Reconfirm versions 140/141 still exist.
2. Keep archives until the new world is accepted.
3. Delete only rows in the approved `WORLD_REBUILD_DELETION_ALLOWLIST.csv`.
4. Never run an unbounded Workspace clear.
5. Migrate gameplay anchors before removing their current parents.
6. If a Play boot loses checkpoints, nodes, NPCs, or dungeon entry, restore version 140.

---

## 5. Git note

A checkpoint commit was **not** created. The working tree mixes uncommitted gameplay/docs work and a deleted Expansion Pack v3 file. Creating a commit now would silently include unrelated changes. Owner must request a commit if a Git checkpoint is wanted.
