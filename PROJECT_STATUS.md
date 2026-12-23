# Forgotten Frontier — Project Status

**Last updated:** 2026-12-23  
**Current phase:** Phase 2 Environment Rebuild — Prompt B Frontier Haven revision  
**Current subphase:** The owner is finished with Frontier Haven for now and will return later. Leave Haven as it stands. The town wrap-up is `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`.  
**Last known-good commit:** `2899dbd` (working tree dirty; checkpoint not created)  
**Branch:** `main` @ `origin/main`  
**Audit:** v5 Prompt 0 complete. Geography and macro approved. Region sculpt, water, caves, ID reseat, and Sanctum resize are in the development place. Not published.  
**Current sequence:** `docs/production/Forgotten_Frontier_Master_Production_Prompt_Set_v5.md`  
**Content bible:** `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`

## Verified features

| Feature | Status | Notes |
|---------|--------|-------|
| Crownspire range | IMPLEMENTED, OWNER REVIEW | Snowcapped chain of peaks in the empty corridor between Greenveil and Ironridge. Summit about Y 502. No summit path, foliage or dressing. Backup `ServerStorage.FF_Crownspire_PreSculpt`. |
| Prompt B Frontier Haven | PAUSED BY OWNER | Live town is `Workspace.World.Art.Haven`. Straight paths and the city wall are in place. The perimeter foliage pass was undone. Latest save is version 226. Wrap-up: `docs/agent-handoffs/2026-12-23-haven-town-wrapup.md`. |
| Phase 0–2 runtime / skills / combat | VERIFIED COMPLETE | Prior TE records; not re-Playtested this phase |
| Quests / journal / dialogue | VERIFIED COMPLETE (prior Play) | Live IDs kept |
| Dungeon / encounters / events | VERIFIED / PARTIAL | Events natural timer still open |
| Party / social | PARTIAL | Two-client still open |
| Prompt 1 catalogues | IMPLEMENTED NOT VERIFIED | 149 items and related records remain |
| Current physical overworld | DETAILED TERRAIN, GATE OPEN | Ruins ring is stone with plateaus, ravines, and sunken courts. Ashenwilds has fractured shelves, basins, and larger volcanic cave mouths. Facets remain |
| v5 Prompt 0 audit | COMPLETE | Allowlist, dependency map, rollback plan written |
| v5 Prompt 1 Phase A | COMPLETE, APPROVED | Geography package approved |
| v5 Prompt 1 Phase B | COMPLETE | Gameplay hold created; allowlisted Art occupancy removed |
| v5 Prompt 1 Phase C | COMPLETE, GATE OPEN | Macro landmass sculpted; waiting owner review |

## Blockers

- **Haven paused:** The owner is finished with Frontier Haven for now and will return later. Do not rebuild Haven unless asked.

- **Owner gate:** approve the finished empty terrain in `TERRAIN_QA_REPORT.md` before Prompt 2 dressing.
- Working tree uncommitted; owner must request a checkpoint.
- Expansion Pack v3 is deleted from the working tree; Cursor rules still cite it.
- KI-007: do not MCP-edit Rojo scripts while `rojo serve` is connected.
- Two-client party/marketplace/trade remain unverified.
- Ambience AudioPlayers previously claimed by Prompt 2 are not present in the live place.

## Next tasks

1. Leave Frontier Haven as it stands. The owner will return to the town later.
2. After Haven approval: Prompt C for the next region only.
3. Owner: optional git checkpoint.
4. Keep two-client verification open.

## Environment

| Item | Value |
|------|-------|
| Repo root | `D:\Forgotten_Frontier` |
| Rojo project | `default.project.json` |
| Dev place | Forgotten Frontier — Development |
| Place ID | `105526720975275` |
| Universe ID | `10792352391` |
| Prompt 0 backup | place version **140** |
| Prompt 0 archive save | place version **141**; `ServerStorage.FF_PreRebuildArchive_20261222` |
| Prompt 1 Phase C save | place version **144** |
| Prompt 1 geological terrain save | place version **166** |
| Prompt 1 Silvermere waterfall save | place version **168** |
| Prompt 1 waterfall splash save | place version **169** |
| Prompt 1 wall smoothing save | place version **181** |
| Prompt 1 Ruins/Ashen expansion save | place version **184** |
| Prompt 1 Ruins ring and Ashen caves save | place version **190** |
| Prompt 1 Ashen cave enlargement save | place version **193** |
| Profile store | `FF_Dev_PlayerProfiles_v1` |

## Honest completion note

Gameplay foundations remain. The physical overworld is a geological terrain pass with reseated IDs. Region silhouettes are stronger than the previous amplitude pass. Voxel facets, a steep Rootbound sample, and undressed placeholders remain. Dressing has not started. The game is not launch-ready.
