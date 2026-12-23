# Lighting and material guide — Prompt 2

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275`  
**Saved place version:** 199

## Baseline

| Setting | Value |
|---|---|
| Screenshot ClockTime | 15.2 |
| Brightness | 2.2 |
| FogStart | 500 |
| FogEnd | 4200 |
| Atmosphere Density | 0.24 |
| Atmosphere Haze | 0.35 |
| StreamingEnabled | true |

Fog is kept long so voxel facets stay visible rather than being hidden. Play sessions advance ClockTime; a late-session Sanctum capture at about 18.3 read as dusk. Review captures should restore 15.2.

## Local lights

`Workspace.World.Art` has 15 lights: 14 in Haven and 1 at Wayfarer. Wilderness regions use daylight and emissive draft materials. Dungeon interior PointLights have `Shadows = false`.

Night review at ClockTime 0.2 showed Haven lantern posts lighting the plaza cobble. ClockTime was restored to 15.2 before save 199.

## Materials

| Role | Material language |
|---|---|
| Haven walls | Plaster ivory and timber umber |
| Haven roofs | Slate |
| Haven paths | Cobblestone |
| Dock | WoodPlanks |
| Ruins | Limestone ivory with teal inlay |
| Ashenwilds | Basalt, charcoal deadwood, restrained ember |
| Sanctum | Limestone arch, slate stems, draft neon brazier |

## Still placeholder

Resource nodes, fishing discs, checkpoint pads, and discovery stones remain gameplay placeholders. Ambience anchors have no AudioPlayer.
