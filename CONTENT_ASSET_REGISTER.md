# Content Asset Register — Forgotten Frontier

Track Studio-authored and imported assets that live in the place (or exports). Git does **not** fully back up Terrain/world placements.

**Companion files:**

- `ASSET_SOURCING_REGISTER.csv` — every Part II category with sourcing status (seeded `NOT SOURCED` unless noted)
- `assets/placeholders/` — filesystem placeholder briefs/catalogues
- `ASSET_ACCEPTANCE_CHECKLIST.md` — create when first real candidate is accepted (not yet present; use prompt-pack scorecard until then)

---

## Place inventory (verified 2026-12-21, Phase 3 graybox)

| Asset ID / Name | Type | Source | Owner | Location | Approval | Optimized | Usage / notes |
|-----------------|------|--------|-------|----------|----------|-----------|---------------|
| Baseplate | Part | Studio default | Project | `Workspace.Baseplate` | Draft / PLACEHOLDER | N/A | Hidden (`Transparency=1`); walkable graybox floors live under `Workspace.World` |
| SpawnLocation | SpawnLocation | Studio default | Project | `Workspace.SpawnLocation` | Draft / PLACEHOLDER | N/A | Hub plaza spawn `(0, 4.2, -70)` |
| Terrain | Terrain | Studio | Project | `Workspace.Terrain` | Draft / PLACEHOLDER | N/A | Graybox mounds for hills; walkable floors remain Parts |
| World | Folder | Studio MCP | Project | `Workspace.World` | Draft / PLACEHOLDER | Graybox | Hub + Forgotten Frontier hierarchy |
| Hub kit | Folder | Studio MCP | Project | `ServerStorage.Templates.Kits.Hub` | Draft / PLACEHOLDER | N/A | Wall/Roof/Door/Window/Corner/Trim/Pillar/Arch/Floor/Stairs |
| Hub buildings | Model | Studio MCP | Project | `Workspace.World.Hub.*_PH` | Draft / PLACEHOLDER | N/A | Blacksmith, merchant hall, bank/market kiosks, inn; doors non-colliding openings |
| TownBeacon_PH | Model | Studio MCP | Project | `Workspace.World.Hub.TownBeacon_PH` | Draft / PLACEHOLDER | N/A | Magical landmark |
| Region graybox | Folder | Studio MCP | Project | `Workspace.World.Region` | Draft / PLACEHOLDER | N/A | Gathering districts kept large; mine west, fish east, wood front-left, combat front-right; mining underground `Mineshaft_PH` + `MineBusy_PH`; outpost z=2560; dungeon gate z=2920 |
| GrayboxDecor | Folder | Studio MCP | Project | `Workspace.World.GrayboxDecor` | Draft / PLACEHOLDER | N/A | Terrain_PH, PathDress_PH, NatureDress_PH, HubTown_PH, HubApron_PH, HubLink_PH, VillageBusy_PH, TierLook_PH, TierIdentity_PH, DungeonApproach_PH; still PLACEHOLDER graybox |
| Hub island | Part | Studio MCP | Project | `Workspace.World.Hub.HubGround` | Draft / PLACEHOLDER | N/A | Reduced to 800×800; gate marker z=368; services remain inside the smaller town |
| Checkpoints / SafeZones / Discoverables | Parts | Studio MCP | Project | `Workspace.World.{Checkpoints,SafeZones,Discoverables}` | Draft / PLACEHOLDER | N/A | 7 checkpoints, 7 safe volumes, 25 discoverables |
| ResourceNodes | Mixed | Studio MCP | Project | `Workspace.World.ResourceNodes` | Draft / PLACEHOLDER | N/A | Relocated + extra copper/iron/softwood/oak/pond/lake instances |
| EnemySpawns | Parts | Studio MCP | Project | `Workspace.World.EnemySpawns` | Draft / PLACEHOLDER | N/A | 12 wilderness spawn parts; no hub fallback |
| Boundaries | Parts | Studio MCP | Project | `Workspace.World.Boundaries` | Draft / PLACEHOLDER | N/A | Visible cliff walls + non-colliding FallRecovery |
| InteractionMarker | Part | Studio MCP | Project | `Workspace.World.NPCs.InteractionMarker` | Draft / PLACEHOLDER | N/A | Guide talk; InteractId `talk_blockout_marker` |
| ForgeAnvil_PH | Model | Studio MCP | Project | `Workspace.World.Hub.ForgeAnvil_PH` | Draft / PLACEHOLDER | N/A | Hub forge; `craft_forge_01` |
| ForgeAnvil_Oldwatch_PH | Model | Studio MCP | Project | `Workspace.World.Region.OldwatchRuins.ForgeAnvil_Oldwatch_PH` | Draft / PLACEHOLDER | N/A | Regional smithing; `craft_forge_oldwatch` |
| MerchantStall_PH | Part | Studio MCP | Project | `Workspace.World.Hub.MerchantStall_PH` | Draft / PLACEHOLDER | N/A | `merchant_frontier_01` |
| OutpostMerchant_PH | Part | Studio MCP | Project | `Workspace.World.Region.Outpost.OutpostMerchant_PH` | Draft / PLACEHOLDER | N/A | `merchant_outpost_01` |
| Development leftovers | Folder | Studio MCP | Project | `Workspace.Development.Blockout` | Dev fixture | N/A | Mesh samples + TestFloor parked; interactables relocated |
| CopperPickaxe_PH | Tool | Studio MCP | Project | `ServerStorage.Templates.CopperPickaxe_PH` | Draft / PLACEHOLDER | N/A | Starter pickaxe |
| FF_Enemies/* | Model | Runtime EnemyService | Project | `Workspace.FF_Enemies` | Draft / PLACEHOLDER | N/A | Procedural enemy Parts + nameplates |
| Compass / map UI | ScreenGui | Code | Project | `FF_WorldNav` | Draft / PLACEHOLDER | N/A | `WorldController` |
| Remotes / scripts / tests | Code | Rojo | Project | Shared/Server/Client | Code | N/A | Includes WorldCatalog + WorldService |
| RuntimeNPCs_PH | Model folder | Runtime NpcService | Project | `Workspace.World.NPCs.RuntimeNPCs_PH` | Draft / PLACEHOLDER | N/A | 9 named + 4 ambient Part mannequins; spawned each Play; not Studio-authored finals |
| FF_QuestJournal | ScreenGui | Code | Project | `PlayerGui.FF_QuestJournal` | Draft / PLACEHOLDER | N/A | Journal, tracker, pin/abandon, markers toggle |
| FF_Dialogue | ScreenGui | Code | Project | `PlayerGui.FF_Dialogue` | Draft / PLACEHOLDER | N/A | Dialogue panel, bounded choices, PLACEHOLDER portrait |
| Dungeon kit | Folder | Studio MCP | Project | `ServerStorage.Templates.Kits.Dungeon` | Draft / PLACEHOLDER | N/A | Floor/Wall/Door/SpawnMarker/Journal/Chest/ExitPad |
| FF_DungeonInterior_PH | Folder | Studio MCP + runtime builder | Project | `ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH` | Draft / PLACEHOLDER | Graybox | 7-room Sealed Watch template; Play clones via `DungeonInterior.build` |
| EventGround | Folder | Studio MCP | Project | `Workspace.World.Region.EventGround` | Draft / PLACEHOLDER | N/A | `EventMarker_PH` + ring at `(420, 14, 2100)` |
| FF_DungeonEvent | ScreenGui | Code | Project | `PlayerGui.FF_DungeonEvent` | Draft / PLACEHOLDER | N/A | Ready check, progress, abandon, event banner |

No Creator Store imports, licensed audio beds, or approved final meshes. Place saved to Roblox development history as version 59 after the Phase 5 graybox. Runtime NPC/dungeon interiors remain Play-spawned or template placeholders.

---

## Placeholders catalogue

All visual world content is currently **graybox / missing**. Explicit placeholder standard (from prompt pack):

- Label in Studio name or attribute `PLACEHOLDER`
- Final footprint, pivot, collision, interaction anchors
- Palette family (dark slate / gold / teal cues)
- Replacement brief recorded in `ASSET_SOURCING_REGISTER.csv` and/or `assets/placeholders/`

| Placeholder key | Intended final | Studio path today | Replacement brief |
|-----------------|----------------|-------------------|-------------------|
| `PLACEHOLDER-BASEPLATE` | Hub / region ground | `Workspace.Baseplate` (hidden) | Replace with modular terrain + path kits |
| `PLACEHOLDER-SPAWN` | Safe hub spawn plaza | `Workspace.SpawnLocation` | Authored plaza pad still graybox |
| `PLACEHOLDER-TERRAIN` | Region terrain sculpt | `Workspace.Terrain` | Graybox Parts stand in for sculpt |
| Hub kit + buildings | Modular town kit | `ServerStorage.Templates.Kits.Hub`; `Workspace.World.Hub` | See `assets/placeholders/PHASE3_WORLD_BUILDER.md` |
| Region kits | Subarea landmarks/paths | `Workspace.World.Region` | Provisional names; replace in Phase 7 |
| Checkpoints / discoveries | Authored markers | `Workspace.World.Checkpoints` / `Discoverables` | Readable final props |
| `CopperVein_PH` | Copper mining node | `Workspace.World.ResourceNodes` | See Phase 1 briefs |
| `ForgeAnvil_PH` | Forge/anvil station | `Workspace.World.Hub.ForgeAnvil_PH` | See Phase 1 briefs |
| `CopperPickaxe_PH` | Starter pickaxe tool | `ServerStorage.Templates.CopperPickaxe_PH` | See Phase 1 briefs |
| Phase 3 CSV world rows | Final sourced/generated art | `Workspace.World` | CSV `SourcingStatus=PLACEHOLDER` |
| `NPC_*_PH` | Named / ambient NPC rigs | `Workspace.World.NPCs.RuntimeNPCs_PH` | Replace Part mannequins; keep stable NPC IDs |
| Dialogue / journal UI | Authored quest UI | `FF_Dialogue` / `FF_QuestJournal` | Portraits, icons, VFX/SFX still missing |
| Dungeon / boss / events | Authored interior, bosses, event ground, telegraphs | Runtime graybox + ServerStorage templates | See `POLISH_UPDATE.md` PH-DUNGEON-* / PH-BOSS-* / PH-EVENT-* |

Filesystem stubs: `assets/placeholders/README.md`, `assets/placeholders/PHASE1_MINING_SLICE_BRIEFS.md`, `assets/placeholders/PHASE3_WORLD_BUILDER.md`.

---

## Backup note

- Cloud place: Forgotten Frontier — Development (placeId `105526720975275`) is Studio cloud-persisted.
- After meaningful world edits: File → Save to Roblox (**dev place only**) and optionally export `.rbxlx` outside Git if needed.
- Rojo-managed code is versioned in Git; do not treat Git as a full Studio asset backup.
- Formal backup SOP remains thin (KI-005).
