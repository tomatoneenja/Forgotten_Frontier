# Performance Budget — Forgotten Frontier

**Last updated:** 2026-12-22  
**Status:** Working targets for MVP development (not device-validated yet). Prompt 2 dressing must keep StreamingEnabled on, cap local lights, and prefer cloned kit pieces.  
**Devices:** Roblox PC, mid-tier mobile, controller layouts

Exact numeric targets for FPS/memory were **not locked** in recovered early decisions. Values below are **provisional engineering budgets** for graybox → polish. Replace with measured baselines once MicroProfiler / device tests exist.

---

## Provisional frame and memory targets

| Context | Target | Notes |
|---------|--------|-------|
| Hub (populated) | ≥ 30 FPS mid mobile; ≥ 60 FPS desktop aspirational | Prefer consistency over peak fidelity |
| First-region outdoor | ≥ 30 FPS mid mobile | Streaming + modular kits |
| Combat with telegraphs | Readable first; effects quality tiers | Reduced-effects setting required (schema already has hooks) |
| Dungeon instance | Stable 30 FPS mid mobile | Instance cleanup mandatory |
| Server memory (empty graybox) | Observed ~415 MB Studio Edit this audit | Not a production budget |

---

## Asset budgets (provisional)

| Asset class | Budget guidance |
|-------------|-----------------|
| Modular kit piece | Prefer low part/triangle counts; reuse materials |
| Enemy / NPC | Readable silhouette at gameplay camera; shared rigs over unique skeletons |
| VFX | Lifetime caps, pooling/cleanup, low-cost fallbacks, reduced-effects path |
| Audio | Avoid overlapping loops; separate music/SFX/ambience buses |
| UI | Avoid per-frame layout thrash; scale for mobile safe areas |
| Textures | Prefer atlases / shared materials; watch mobile memory |

---

## Code / networking budgets

| Area | Guidance |
|------|----------|
| Remotes | Rate-limited; no high-frequency unvalidated spam channels |
| Replication | Prefer attributes/tags + selective replication over chatty remotes |
| Profiles | Autosave interval currently 60s; avoid large unbounded history blobs |
| Heartbeats | No unbounded connections; disconnect on leave |

---

## Measurement plan (not yet executed)

1. Graybox MicroProfiler pass after first interactable + mining node.  
2. Device Simulator skill for low-memory mobile once UI exists.  
3. SceneAnalysis when hub graybox densifies.  
4. Record results in `TEST_EVIDENCE.md`; adjust this document with measured numbers.

---

## Current world cost

Workspace is Baseplate + SpawnLocation + empty Terrain. **No performance risk from content yet.** Risk will appear when Part II world kits and enemy VFX land without budgets.
