# Content and Asset Production Pipeline

**Current content guide:** Decide *what* content and assets to add from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. Run production through `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`. This pipeline remains the asset inspect/approve/register process.

## Standard pipeline

1. **Define:** write the asset's gameplay purpose, visual role, target platform and performance budget.
2. **Draft:** create a graybox or AI-generated draft. Do not treat generated output as approved content.
3. **Inspect:** review silhouette, scale, readability, collision, animation/rig fit, moderation status and ownership/usage permission.
4. **Test:** place it in the development experience; test gameplay interactions, lighting, mobile visibility and performance.
5. **Optimize:** reduce unnecessary geometry, textures, particles, physics and script overhead.
6. **Approve:** creator reviews the final draft before main integration.
7. **Register:** add stable asset ID, name, type, source/provenance, location, dependencies, owner, approval status and version to the central asset catalogue.
8. **Integrate:** use the registered asset in the intended scene/system and capture visual QA evidence.

## Priority order

Spend bespoke effort on signature landmarks, important NPCs, bosses, distinctive gathering resources, hero equipment appearances and major UI moments. Use reusable modular kits and restrained variations for background buildings, props and repeated environment pieces.

## Asset record fields

- `assetId` (stable internal ID)
- `displayName`
- `category` and `subCategory`
- `robloxAssetId` or source path
- `sourceType` (Studio, generated, licensed/Creator Store, custom)
- `creator/owner` and usage-rights note
- `moderation/approval status`
- `region/system usage`
- `scale/collision/rig notes`
- `performance notes`
- `version`, `createdAt`, `approvedAt`

## Animation acceptance

Check rig compatibility, movement path, timing, transitions, looping, hit/interaction readability, clipping, event timing and mobile performance. Use a draft/test rig; register only approved animation assets.

## Environment acceptance

Graybox traversal first. Confirm readable routes, landmarks, line-of-sight, safe zones, resource density and enemy placement before art polish. Test with the actual camera and character scale. Use streaming or region-loading techniques only when measurements justify them.

## UI acceptance

Use shared design tokens and reusable components. Verify text hierarchy, touch targets, safe areas, navigation, state feedback, loading/empty/error states and accessibility options. Test at multiple aspect ratios and on a real mobile device.
