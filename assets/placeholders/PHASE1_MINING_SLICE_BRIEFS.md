# Phase 1 Mining Slice — Placeholder Replacement Briefs

All entries below are **placeholders**. Replace before polish / content lock.

| Placeholder ID | Path / location | Purpose | Replacement brief |
|----------------|-----------------|---------|-------------------|
| CopperVein_PH | `Workspace.Development.Blockout.CopperVein_PH` | Mining node footprint + InteractionAnchor | Stylized copper rock cluster ~6×4×5 studs; readable silhouette; rock material; keep InteractionAnchor; collision on body only |
| ForgeAnvil_PH | `Workspace.Development.Blockout.ForgeAnvil_PH` | Craft station | Fantasy forge + anvil kit; warm metal + ember accents; keep InteractionAnchor in front |
| CopperPickaxe_PH | `ServerStorage.Templates.CopperPickaxe_PH` | Tool grip reference | Pickaxe with Handle + GripAttachment; R15 compatible; copper head / wood haft |
| OreCopper_Mesh_PH | Blockout prop | Ore 3D reference | Small ore chunk mesh; matches icon_ore_copper |
| IngotCopper_Mesh_PH | Blockout prop | Ingot 3D reference | Bar/ingot mesh; matches icon_ingot_copper |
| CopperBracelet_Mesh_PH | Blockout prop | Equipment mesh | Simple bracelet / armband accessory |
| icon_ore_copper | UI icon key | Inventory icon | 128px stylized ore icon; slate border + gold accent |
| icon_ingot_copper | UI icon key | Inventory icon | 128px ingot icon |
| icon_tool_copper_pickaxe | UI icon key | Tool icon | 128px pickaxe icon |
| icon_equip_copper_bracelet | UI icon key | Equipment icon | 128px bracelet icon |
| MiningSwing_Fallback | Animation | Mine swing | Replace with authored swing; until then ProximityPrompt hold only |
| HitSpark_PH | Vein ParticleEmitter | Hit VFX | Short copper spark burst on hit |
| DepleteCue_PH | Node transparency | Depletion visual | Dust puff + dimmed rock |
| RespawnCue_PH | Node restore | Respawn visual | Soft glow restore |
| SFX_MineHit | Audio | Hit sound | Licensed rock hit / pick impact |
| SFX_Pickup | Audio | Loot sound | Soft chime |
| SFX_XP | Audio | XP tick | Soft UI blip |
| SFX_LevelUp | Audio | Level-up | Short fanfare (non-grating) |
| SFX_Forge | Audio | Craft sound | Anvil tap / forge hiss |

Audio: use silent no-ops until licensed sources are registered in `ASSET_SOURCING_REGISTER.csv`.
