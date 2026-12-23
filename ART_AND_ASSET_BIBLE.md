# ART AND ASSET BIBLE — Working Brief

**Status:** Working brief reconstructed 2026-12-21 for Phase 3 world production.  
**Not a finished art lock.** Current visual production follows Expansion Pack v3 Prompts 0, 2 and 3.

Sources: Game Design Bible §12, `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`, `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`, `POLISH_UPDATE.md`, `ASSET_SOURCING_REGISTER.csv`.

**Current content/art guide:** Use the MVP Content Bible for region identity and authored content to present. Use the expansion pack for art direction, asset acceptance and presentation quality. Where those files name `POLISH_BACKLOG.md`, update `POLISH_UPDATE.md`.

---

## 1. Visual identity

- Stylized, readable fantasy. Palette: **dark slate + gold + teal**, warm ivory accents.
- Recognizable silhouettes over fine detail.
- UI and world markers stay readable on PC, mobile, and controller.
- Effects must not hide combat telegraphs.

---

## 2. Phase 3 production rule

Graybox first. Every major world asset is either:

1. sourced and rights-clear,
2. generated and inspected, or
3. a labelled `PLACEHOLDER` with final footprint, pivot, collision, and a replacement brief.

No Robux spend. No script-bearing environment imports. Creator Store candidates must be free, inspected, and recorded before use.

---

## 3. Modular kits

Hub buildings assemble from reusable pieces stored as Studio templates:

- wall, corner, roof, door, window, trim, pillar, arch, stairs, floor

Subarea kits share the same piece language with distinct palettes:

| Area | Ground | Accent | Foliage / rock cue |
|------|--------|--------|--------------------|
| Hub | Slate plaza | Gold + teal lanterns | Planters, banners |
| Softwood Verge | Moss / grass tones | Warm timber | Tree masses |
| Lanternmere | Wet slate / teal water | Lantern gold | Reeds, pier |
| Copperdeep | Dark rock | Copper / teal crystal | Ore, cave walls |
| Oldwatch Ruins | Weathered stone | Faded gold | Broken columns |
| Outpost | Timber + slate | Teal safe-zone trim | Camp props |

Do not create one giant monolithic building mesh when kit reuse is feasible.

---

## 4. Placeholder standard

A placeholder must:

- Use name suffix `_PH` or attribute `PLACEHOLDER=true`.
- Keep the intended collision and interaction anchors.
- Use the area palette so navigation still reads.
- Be recorded in `CONTENT_ASSET_REGISTER.md`, `ASSET_SOURCING_REGISTER.csv`, and `POLISH_UPDATE.md`.

---

## 5. Performance guidance (provisional)

- Prefer shared materials and cloned kit pieces.
- Group static kits as Models.
- Collision: simple boxes/wedges; decorative clutter `CanCollide=false` when it cannot trap a player.
- Cap local lights and particle emitters; no per-frame world scripts on props.
- Keep StreamingEnabled. Distant landmarks should remain large silhouettes.

Measured budgets will replace these notes after the Phase 3 scene pass.

---

## 6. Replacement path

When a real asset is approved:

1. Match pivot, scale, collision, and interaction anchors.
2. Swap the Studio instance.
3. Mark the polish row `Replaced` and record the asset ID.
4. Re-run a navigation + mobile readability check.
