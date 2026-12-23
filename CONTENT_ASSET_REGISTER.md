# Content Asset Register — Forgotten Frontier

Track Studio-authored and imported assets that live in the place (or exports). Git does **not** fully back up Terrain/world placements.

**Current content/asset guide:** Add and present assets required by `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`, using the acceptance rules in `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md`.

**Companion files:**

- `ASSET_SOURCING_REGISTER.csv` — every Part II category with sourcing status (seeded `NOT SOURCED` unless noted)
- `assets/placeholders/` — filesystem placeholder briefs/catalogues
- `ASSET_ACCEPTANCE_CHECKLIST.md` — create when first real candidate is accepted (not yet present; use prompt-pack scorecard until then)

---

## Place inventory (verified 2026-12-22, Prompt 2 dressing, save 199)

Prompt 2 shortlist: `PROMPT2_ASSET_SHORTLIST.md`. Kit catalogue: `ENVIRONMENT_KIT_CATALOG.csv`. Free Creator Store candidates were quarantined in `ServerStorage.FF_Prompt2Quarantine` and rejected as final language. Original generated meshes live in `ServerStorage.Templates.Kits.FF_Prompt2`. Mesh content IDs below are the live `MeshId` values.

| Asset ID / Name | Type | Source | Owner | Location | Approval | Optimized | Usage / notes |
|-----------------|------|--------|-------|----------|----------|-----------|---------------|
| CityWall | Part Model | Original Studio Part kit | Project | `Workspace.World.Art.Haven.CityWall` | Draft, owner review | Part-built | Straight beveled enclosure, west Greenveil gate and east Ironridge gate. Saved place version 223. Backup `ServerStorage.FF_Haven_PreCityWall`. |
| Tree_Oak | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Tree_Oak` | Inspected draft | 1 MeshPart | Mesh `106140975092441`. Earlier model id `83763691711518` |
| Tree_Pine | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Tree_Pine` | Inspected draft | 1 MeshPart | Mesh `121085918864108`. Earlier model id `128127100019936` |
| Tree_Burnt | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Tree_Burnt` | Inspected draft | 1 MeshPart | Mesh `75922709670128`. Earlier model id `119629429526254` |
| Tree_Hero | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Tree_Hero` | Inspected draft | 1 MeshPart | Mesh `117590141036653` |
| Ruin_Column | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Ruin_Column` | Inspected draft | 1 MeshPart | Mesh `108846296690987`. Stored inverted |
| Foliage_Fern | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Foliage_Fern` | Inspected draft | 1 MeshPart | Mesh `85391540576588` |
| Gate_ArchStudy | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Gate_ArchStudy` | Study only | 1 MeshPart | Mesh `112121127729393` |
| Rock_Boulder | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Rock_Boulder` | Inspected draft | 1 MeshPart | Mesh `93096263664576` |
| Monument_Haven | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Monument_Haven` | Inspected draft | 1 MeshPart | Mesh `103973466656584` |
| Outpost_Tent | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Outpost_Tent` | Inspected draft | 1 MeshPart | Mesh `121759125383596` |
| Ruin_Arch | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Ruin_Arch` | Inspected draft | 1 MeshPart | Mesh `119557967557497` |
| Rock_Basalt | Mesh Model | Original generate_mesh | Project | `ServerStorage.Templates.Kits.FF_Prompt2.Rock_Basalt` | Inspected draft | 1 MeshPart | Mesh `96920377189805` |
| FF_Prompt2_Haven | Part kit | Original Parts | Project | `ServerStorage.Templates.Kits.FF_Prompt2_Haven` | Draft kit | Parts | Walls, doorway, window, roof, beam, chimney, foundation |
| FF_HavenKit | Part kit | Original Studio Parts | Project | `ServerStorage.Templates.Kits.FF_HavenKit` | Draft; awaiting owner review | Parts, wedges, cylinders | Prompt B Haven kit. Source `tools/environment/PromptBHavenKit.luau` and `PromptBHavenArch.luau`. EditableMesh was not used because MeshId did not persist. |
| Haven_PromptB | District art | Original Studio Parts | Project | `Workspace.World.Art.Haven` | Draft; awaiting owner review | About 5,360 BaseParts | Rebuilt Frontier Haven. Backup `ServerStorage.FF_Phase2RebuildBackup_Haven`. No paid assets. |
| FF_Prompt2_Regions | Part kit | Original Parts | Project | `ServerStorage.Templates.Kits.FF_Prompt2_Regions` | Draft kit | Parts | Crate, barrel, mine brace, mine rail, ruin wall, tent |
| FF_Prompt2_Sanctum | Part kit | Original Parts | Project | `ServerStorage.Templates.Kits.FF_Prompt2_Sanctum` | Draft kit | Parts | Pillar, brazier, sarcophagus |
| Quarantine rejects | Folder | Free Creator Store | Mixed | `ServerStorage.FF_Prompt2Quarantine` | Rejected | Mixed | Beautiful Tree, Fantasy House Pack, Stylized Rock Pack, Cartoony Tree, Crate Types |

## Historical place inventory (Prompt 2 compass dressing; place version 88)

| Asset ID / Name | Type | Source | Owner | Location | Approval | Optimized | Usage / notes |
|-----------------|------|--------|-------|----------|----------|-----------|---------------|
| Baseplate | Part | Studio default | Project | `Workspace.Baseplate` | Draft / PLACEHOLDER | N/A | Hidden (`Transparency=1`); walkable graybox floors live under `Workspace.World` |
| SpawnLocation | SpawnLocation | Studio default | Project | `Workspace.SpawnLocation` | Draft / PLACEHOLDER | N/A | Hub plaza spawn `(0, 4.2, -70)` |
| Terrain | Terrain | Studio | Project | `Workspace.Terrain` | Draft / PLACEHOLDER | N/A | Prompt 2 compass terrain: Haven, Greenveil/Silvermere west, Ironridge east, ruins/ashen north. Still not final sculpt. |
| World | Folder | Studio MCP | Project | `Workspace.World` | Draft / PLACEHOLDER | Original Part kits | Hub + compass wilderness. Dressing lives in `Workspace.World.Art`. |
| FF_Art kits | Folder | Original Studio Parts | Project | `ServerStorage.Templates.Kits.FF_Art` | Draft | Part kits | 27 original kits: Haven buildings/props, trees, mine braces/carts, ruin walls/arches, dungeon wall, beacon, dock. |
| FF_Inno kits | Folder | Free Creator Store pack, sanitized clones | Innovatement / asset `18817890736` | `ServerStorage.Templates.Kits.FF_Inno` | Draft / accepted free | MeshPart + Model | 28 kits: pines, rocks, bushes, medieval house, crates, barrels, lanterns, bridges. README script destroyed; never run. Cannot resell. |
| Landmark_Beacon | Model | Original Parts | Project | `ServerStorage.FF_Phase2RebuildBackup_Haven` | Archived | Part landmark | Previous plaza beacon, held in the Haven backup. Live landmark is `Workspace.World.Art.Haven.Plaza.Waystone`. Hub `TownBeacon_PH` kept. |
| World ambience | AudioPlayer | Free library beds | Mixed / rights review remaining | `Workspace.World.Ambience` | Draft | Looping beds | 7 beds. Asset IDs `9116970359`, `9112802475`, `9112829428`, `9119383266`, `9119383380`, `9119643864`. |
| Character templates | Folder | Original R15 | Project | `ServerStorage.Templates.Characters` | Draft | R15 | 14 NPC templates including 6 ambient variants. |
| Enemy templates | Folder | Original rigs | Project | `ServerStorage.Templates.Enemies` | Draft | Mixed | Slime, Wildlife, Bandit, Humanoid, Golem, Boss. |
| Held items | Folder | Original Parts | Project | `ServerStorage.Templates.Items` | Draft | Held | `tool_pickaxe`, `tool_axe`, `tool_rod`, `weapon_sword`. |
| Prompt 2 animations | Animation | Generated in development universe | Project | `ServerStorage.Templates.Animations` | Draft | R15 | npcIdle `82917260566739`, npcTalk `76126120131277`, gatherChop `88945070569858`, meleeAttack `90443457323828`. |
| Prompt 2 item icons | Image | Original 128px uploads | Project | `src/shared/definitions/ItemIcons.luau` / `assets/icons/` | Draft | 128px | 149 icon keys uploaded to the development universe. Prompt 3 restyles inventory chrome. |
| Hub kit | Folder | Studio MCP | Project | `ServerStorage.Templates.Kits.Hub` | Draft / PLACEHOLDER | N/A | Wall/Roof/Door/Window/Corner/Trim/Pillar/Arch/Floor/Stairs |
| Hub buildings | Model | Studio MCP | Project | `Workspace.World.Hub.*_PH` | Draft / PLACEHOLDER | N/A | Blacksmith, merchant hall, bank/market kiosks, inn; doors non-colliding openings |
| TownBeacon_PH | Model | Studio MCP | Project | `Workspace.World.Hub.TownBeacon_PH` | Draft / hidden | N/A | Decision 116 identity kept; visible parts hidden. Readable landmark is `Workspace.World.Art.Haven.Plaza.Waystone`. |
| Region leftovers | Folder | Studio MCP | Project | `Workspace.World.Region` | Draft / PLACEHOLDER | N/A | Compass positions. Copperdeep mine rooms now east of camp. Outpost/dungeon interactables kept. SoftwoodVerge/Lanternmere folders remain ID holders. |
| GrayboxDecor backup | Folder | Studio MCP | Project | `ServerStorage.FF_GrayboxBackup` | Backup | N/A | Former graybox dressing moved out of Workspace. Rejected generated models in `ServerStorage.FF_RejectedGenerated`. |
| Hub island | Part | Studio MCP | Project | `Workspace.World.Hub.HubGround` | Draft / PLACEHOLDER | N/A | Reduced to 800×800; gate marker z=368; services remain inside the smaller town |
| Checkpoints / SafeZones / Discoverables | Parts | Studio MCP | Project | `Workspace.World.{Checkpoints,SafeZones,Discoverables}` | Draft / PLACEHOLDER | N/A | 8 checkpoints, 8 safe volumes, 49 discoverables after Prompt 1 markers |
| ResourceNodes | Mixed | Studio MCP | Project | `Workspace.World.ResourceNodes` | Draft / PLACEHOLDER | N/A | Live copper/iron/softwood/oak/pond/lake plus Prompt 1 labelled T1–T4 mines, trees, and named fishing pads |
| EnemySpawns | Parts | Studio MCP | Project | `Workspace.World.EnemySpawns` | Draft / PLACEHOLDER | N/A | 30 labelled wilderness spawn parts; no hub fallback |
| Ashenwilds checkpoint | Part | Studio MCP | Project | `Workspace.World.Checkpoints.Checkpoint_Ashenwilds` | Draft / PLACEHOLDER | N/A | North approach pad; Prompt 2 replaces shrine art |
| Prompt 1 item/tool/gear icons | iconKey | Original 128px family | Project | `src/shared/definitions/ItemIcons.luau` | Draft | 128px | 149 item records now resolve through uploaded icon IDs. Final illustrated icons still later polish. |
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
| RuntimeNPCs_PH | Model folder | Runtime NpcService | Project | `Workspace.World.NPCs.RuntimeNPCs_PH` | Draft | R15 | 25 runtime R15 templates from `ServerStorage.Templates.Characters`; outfits still draft |
| FF_QuestJournal | ScreenGui | Code | Project | `PlayerGui.FF_QuestJournal` | Draft / PLACEHOLDER | N/A | Journal, tracker, pin/abandon, markers toggle |
| FF_Dialogue | ScreenGui | Code | Project | `PlayerGui.FF_Dialogue` | Draft / PLACEHOLDER | N/A | Dialogue panel, bounded choices, PLACEHOLDER portrait |
| Dungeon kit | Folder | Studio MCP | Project | `ServerStorage.Templates.Kits.Dungeon` | Draft / PLACEHOLDER | N/A | Floor/Wall/Door/SpawnMarker/Journal/Chest/ExitPad |
| FF_DungeonInterior_PH | Folder | Studio MCP + runtime builder | Project | `ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH` | Draft / PLACEHOLDER | Graybox | 7-room Sealed Watch template; Play clones via `DungeonInterior.build` |
| EventGround | Folder | Studio MCP | Project | `Workspace.World.Region.EventGround` | Draft / PLACEHOLDER | N/A | `EventMarker_PH` + ring moved to Shattered Basin `(20, 13, 2480)` |
| FF_DungeonEvent | ScreenGui | Code | Project | `PlayerGui.FF_DungeonEvent` | Draft / PLACEHOLDER | N/A | Ready check, progress, abandon, event banner |

No paid Creator Store imports. Free Inno pack `18817890736` accepted after script strip. Prompt 2 Edit census after handoff save: Workspace BaseParts 2307, MeshParts 802, Models 677, Sounds 0, AudioPlayers 7, lights 230 (55 enabled). Runtime dungeon interior remains slate Part rooms. See `POLISH_UPDATE.md`.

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
