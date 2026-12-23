#!/usr/bin/env python3
"""Write Prompt 0 inventory CSVs from the 2026-12-22 live Edit census."""

from pathlib import Path

ROOT = Path(r"D:\Forgotten_Frontier")

SYSTEMS = [
    ("SYS-ROJO", "toolchain", "Rojo project mapping", "working_and_tested", "default.project.json; rokit.toml", "TE-2026-12-21-ROJO", "Root map; $ignoreUnknownInstances true"),
    ("SYS-BOOT", "runtime", "Server/client bootstrap and service registry", "working_and_tested", "src/server/ServerBootstrap.server.luau; src/client/ClientBootstrap.client.luau; src/server/Services/ServiceRegistry.luau", "TE-2026-12-22-PROMPT1", "Preserve"),
    ("SYS-REMOTES", "networking", "Named remotes and RemoteGate rate limits", "working_and_tested", "src/shared/RemoteNames.luau; src/server/RemotesBootstrap.luau; src/server/Services/RemoteGate.luau", "TE-2026-12-21-PHASE2-GATE", "Validate payloads; do not rename"),
    ("SYS-PROFILE", "persistence", "ProfileService schema v1 session lock fail-closed", "working_and_tested", "src/server/Services/ProfileService.luau; src/server/ProfileDefaults.luau; src/shared/Config.luau", "TE-2026-12-21-PHASE2-GATE", "FF_Dev_PlayerProfiles_v1; SCHEMA_VERSION 1"),
    ("SYS-TX", "persistence", "TransactionService idempotent mutations", "working_and_tested", "src/server/Services/TransactionService.luau", "TE-2026-12-21-PHASE2-GATE", "Preserve"),
    ("SYS-INV", "items", "Inventory equipment capacity 20", "working_and_tested", "src/server/Services/InventoryService.luau; src/shared/definitions/Items.luau", "TE-2026-12-22-PROMPT1", "149 items"),
    ("SYS-PROG", "skills", "Skills XP levels specializations", "working_and_tested", "src/server/Services/ProgressionService.luau; src/shared/definitions/Skills.luau", "TE-2026-12-21-PHASE2-GATE", "Five launch skills"),
    ("SYS-GATHER", "skills", "Mining and woodcutting nodes", "working_and_tested", "src/server/Services/GatheringService.luau; src/shared/definitions/Nodes.luau", "TE-2026-12-22-PROMPT1", "Live nodes are Studio instances with DefinitionId/InteractId"),
    ("SYS-FISH", "skills", "Fishing cast reel spots", "working_and_tested", "src/server/Services/FishingService.luau; src/shared/definitions/FishingSpots.luau", "TE-2026-12-21-PHASE2-GATE", "Not every Prompt 1 spot recast this audit"),
    ("SYS-CRAFT", "crafting", "Smithing recipes stations", "working_and_tested", "src/server/Services/CraftingService.luau; src/shared/definitions/Recipes.luau", "TE-2026-12-22-PROMPT1", "72 recipes; forge interact craft_forge_01"),
    ("SYS-COMBAT", "combat", "Server combat validation death respawn", "working_and_tested", "src/server/Services/CombatService.luau; src/client/Controllers/CombatController.luau", "TE-2026-12-21-PHASE2-GATE", "Client sends intent only"),
    ("SYS-ENEMY", "combat", "Enemy AI spawn population loot hooks", "working_and_tested", "src/server/Services/EnemyService.luau; src/shared/definitions/Enemies.luau", "TE-2026-12-22-PROMPT1", "Reads World.EnemySpawns EnemyDefinitionId"),
    ("SYS-LOOT", "combat", "Loot tables first-clear flags", "working_and_tested", "src/server/Services/LootService.luau; src/shared/definitions/LootTables.luau", "TE-2026-12-22-PROMPT1", "Elite first-clear from live elite kill still open"),
    ("SYS-NPC", "narrative", "Runtime NPC spawn dialogue talk", "working_and_tested", "src/server/Services/NpcService.luau; src/shared/definitions/Npcs.luau; src/shared/definitions/Dialogue.luau", "TE-2026-12-22-PROMPT1", "Spawns from catalog x/z plus Terrain raycast; Y in catalog is fallback"),
    ("SYS-QUEST", "narrative", "Quest engine journal rewards", "working_and_tested", "src/server/Services/QuestService.luau; src/shared/definitions/Quests.luau; src/shared/QuestLogic.luau", "TE-2026-12-22-PHASE4-CLOSEOUT", "54 quests; marker lookup uses World attributes and TownBeacon_PH"),
    ("SYS-CONTRACT", "narrative", "Contracts commissions boards", "present_unverified", "src/server/Services/ContractService.luau; src/shared/definitions/Contracts.luau", "TE-2026-12-22-PROMPT1", "Discover/event/dungeon verbs still Gather/Defeat stand-ins KI-034"),
    ("SYS-WORLD", "world", "Checkpoints discoveries safe zones shortcuts fall recovery", "working_and_tested", "src/server/Services/WorldService.luau; src/shared/definitions/WorldCatalog.luau; src/client/Controllers/WorldController.luau", "TE-2026-12-22-GATE1", "Scans Workspace.World folders and attributes"),
    ("SYS-DUNGEON", "dungeon", "Instance lifecycle reserved hop interior builder", "working_and_tested", "src/server/Services/DungeonService.luau; src/server/DungeonInterior.luau; src/shared/definitions/Dungeons.luau", "TE-2026-12-22-PHASE5-BLOCKERS", "Interior template 53x16.5x219 at z~8295; overworld gate must survive"),
    ("SYS-ENCOUNTER", "dungeon", "Encounter framework boss telegraphs", "working_and_tested", "src/server/Services/EncounterService.luau; src/server/Services/BossService.luau; src/shared/EncounterLogic.luau", "TE-2026-12-22-PHASE5", "Bound Warden placeholder presentation"),
    ("SYS-EVENT", "events", "Regional events Lock Surge contribution", "partial", "src/server/Services/EventService.luau; src/shared/definitions/Events.luau", "TE-2026-12-22-PHASE5", "Natural 25 min timer not waited; EventGround empty in Edit; runtime marker hardcoded (420,14,2100)"),
    ("SYS-CONTRIB", "events", "Contribution and AFK floors", "partial", "src/server/Services/ContributionService.luau", "TE-2026-12-22-PHASE5", "Dungeon AFK chest not separately walked"),
    ("SYS-PARTY", "social", "Experience party invite ready leadership", "partial", "src/server/Services/PartyService.luau; src/shared/PartyLogic.luau; src/client/UI/PartyController.luau", "TE-2026-12-22-PHASE6", "Two-client invite/kick/transfer not run"),
    ("SYS-SOCIAL", "social", "Inspect privacy friends signals TextService filter", "partial", "src/server/Services/SocialService.luau; src/client/UI/SocialController.luau", "TE-2026-12-22-PHASE6", "Live mute/block needs second player"),
    ("SYS-STORAGE", "economy", "Personal bank storage", "present_unverified", "src/server/Services/StorageService.luau", "TE-2026-12-22-PROMPT1", "Deposit/withdraw probed; bank kiosk storage_bank_kiosk"),
    ("SYS-MARKET", "economy", "Fixed-price marketplace", "present_unverified", "src/server/Services/MarketplaceService.luau", "TE-2026-12-22-PROMPT1", "List/cancel probed; two-client buy not run"),
    ("SYS-TRADE", "economy", "Direct player trade", "present_unverified", "src/server/Services/TradeService.luau", "TE-2026-12-22-PROMPT1", "Two-client trade not run"),
    ("SYS-MERCHANT", "economy", "NPC merchant buy sell", "working_and_tested", "src/server/Services/MerchantService.luau; src/shared/definitions/Merchants.luau", "TE-2026-12-22-PROMPT1", "merchant_frontier_blockout and merchant_outpost_stall"),
    ("SYS-ACH", "progression", "Achievements", "present_unverified", "src/server/Services/AchievementService.luau; src/shared/definitions/Achievements.luau", "TE-2026-12-22-PROMPT1", "31 records; not every achievement play-walked"),
    ("SYS-UI", "presentation", "HUD inventory journal dialogue economy party social", "partial", "src/client/UI/*; src/client/Controllers/*", "TE-2026-12-22-PROMPT2", "Functional code-built UI; Prompt 3 restyle not started"),
    ("SYS-ANIM", "presentation", "NPC/gather/combat animation IDs", "partial", "src/shared/definitions/WorldPresentation.luau; ServerStorage.Templates.Animations", "TE-2026-12-22-PROMPT2", "Four clips registered"),
    ("SYS-VFX", "presentation", "Combat/quest/world VFX", "partial", "POLISH_UPDATE.md", "KI-011", "Placeholder telegraphs and effects"),
    ("SYS-AUDIO", "presentation", "World ambience and gameplay SFX", "missing", "Workspace.World.Ambience; POLISH_UPDATE.md", "live Edit census 2026-12-22", "Seven ambience Parts exist with zero AudioPlayer/Sound descendants; no AudioPlayer found in place"),
    ("SYS-ART", "presentation", "World art kits occupancy", "obsolete", "Workspace.World.Art", "live screenshots 2026-12-22", "3605 descendants; 35 House_Medieval clones; replace after allowlist approval"),
    ("SYS-TERRAIN", "world", "Overworld Terrain heightfield", "obsolete", "Workspace.Terrain", "live screenshots 2026-12-22", "Playable but visually failed; rebuild after approval"),
    ("SYS-LB", "social", "Live leaderboards", "missing", "none", "PROJECT_STATUS.md", "Deferred; needs published experience"),
    ("SYS-MON", "economy", "Monetization cosmetics", "missing", "Config.IS_PRODUCTION false", "AGENTS.md", "Intentionally inactive"),
    ("SYS-TEST", "qa", "Unit harness", "working_and_tested", "tests/UnitTest; ServerStorage.UnitTest", "TE-2026-12-22-ROUTE", "Last recorded 82/82; not re-run this read-only prompt"),
    ("SYS-DEBUG", "qa", "Debug panel and debug remotes", "working_and_tested", "src/client/Debug/DebugPanel.luau; src/server/Services/DebugRemoteService.luau", "TE-2026-12-21-FOUNDATION-RUNTIME", "Dev only via FeatureFlags"),
]

WORLD_ROWS = []


def add(path, cls, category, region, stable_id, attrs, scripts, refs, disposition, notes):
    WORLD_ROWS.append(
        (
            path,
            cls,
            category,
            region,
            stable_id,
            attrs,
            scripts,
            refs,
            disposition,
            notes,
        )
    )


# Workspace roots
add("Workspace.Terrain", "Terrain", "A_presentation", "overworld", "", "", "none", "NpcService groundY raycast; gathering/world heights", "replace", "Rebuild voxels after approval; keep the Terrain instance")
add("Workspace.SpawnLocation", "SpawnLocation", "B_gameplay", "hub", "spawn_hub", "pos (0,19.2,-70)", "Decal only", "player spawn", "migrate", "Keep one spawn; reseat after new Haven terrain")
add("Workspace.Baseplate", "Part", "A_presentation", "safety", "", "Transparency 1 Size 2048x16x2048 locked", "Texture child", "legacy hidden floor", "replace", "Hidden; not player-facing geography")
add("Workspace.SafetyPlate_N", "Part", "A_presentation", "safety", "", "pos (0,-40,1500)", "none", "fall catch", "migrate", "Keep fall safety until new bounds exist")
add("Workspace.SafetyPlate_W", "Part", "A_presentation", "safety", "", "pos (-1800,-40,900)", "none", "fall catch", "migrate", "Keep fall safety until new bounds exist")
add("Workspace.SafetyPlate_E", "Part", "A_presentation", "safety", "", "pos (1800,-40,900)", "none", "fall catch", "migrate", "Keep fall safety until new bounds exist")
add("Workspace.Development", "Folder", "C_unknown", "dev", "", "", "none", "EnemyService fallback EnemySpawns path", "owner_review", "Do not delete; contains Blockout fixtures")
add("Workspace.Development.Blockout.TestFloor", "Part", "C_unknown", "dev", "FF_DevFixture", "PLACEHOLDER FF_AssetKey PLACEHOLDER-TEST-FLOOR", "none", "tag FF_DevFixture", "owner_review", "Dev fixture at origin Y 0.5; currently under terrain")
add("Workspace.Development.Blockout.IngotCopper_Mesh_PH", "Part", "C_unknown", "dev", "", "", "none", "none found", "owner_review", "Phase mesh probe; not overworld art")
add("Workspace.Development.Blockout.CopperBracelet_Mesh_PH", "Part", "C_unknown", "dev", "", "", "none", "none found", "owner_review", "Phase mesh probe")
add("Workspace.Development.Blockout.OreCopper_Mesh_PH", "Part", "C_unknown", "dev", "", "", "none", "none found", "owner_review", "Phase mesh probe")
add("Workspace.World", "Folder", "B_gameplay", "overworld", "", "", "none", "WorldService NpcService EnemyService QuestService EventService WorldController", "preserve", "Required container name")

# Art
for name, region in [
    ("Haven", "hub"),
    ("Greenveil", "greenveil"),
    ("Ironridge", "ironridge"),
    ("Ruins", "ruins"),
    ("Ashenwilds", "ashenwilds"),
    ("Wayfarer", "outpost"),
    ("SanctumApproach", "dungeon"),
]:
    add(
        f"Workspace.World.Art.{name}",
        "Folder",
        "A_presentation",
        region,
        "",
        "",
        "HavenGardenOak ProceduralGeneration only under Haven" if name == "Haven" else "none found",
        "no gameplay service scans Art",
        "replace",
        "Temporary occupancy; archive clone already in ServerStorage.FF_PreRebuildArchive_20261222.Art",
    )

add(
    "Workspace.World.Art.Haven.HavenGardenOak",
    "ProceduralModel",
    "A_presentation",
    "hub",
    "",
    "tags PrimitiveGen AssistantAIGeneratedAsset",
    "ModuleScript ProceduralGeneration + 4 dependency modules",
    "no gameplay ID",
    "replace",
    "Inspected as presentation; scripts are procedural generators, not remotes",
)
add(
    "Workspace.World.Art.Haven.Prop_Anvil",
    "Model",
    "A_presentation",
    "hub",
    "",
    "tag Yellow Anchor; pivot (-176.3,11.0,-329.5)",
    "none",
    "no InteractId",
    "replace",
    "Decorative; real forge is World.Hub.ForgeAnvil_PH",
)
add(
    "Workspace.World.Art.Haven.Landmark_Beacon",
    "Model",
    "A_presentation",
    "hub",
    "",
    "no gameplay attributes",
    "none",
    "QuestService fallback uses Hub.TownBeacon_PH not this art model",
    "replace",
    "Visual beacon only",
)

# Boundaries
for name, extra in [
    ("Bound_South", "z=-700"),
    ("Bound_South_W", "z=-700"),
    ("Bound_South_E", "z=-700"),
    ("Bound_West", "x=-1900"),
    ("Bound_West_S", "x=-1900"),
    ("Bound_West_N", "x=-1900"),
    ("Bound_East", "x=1880"),
    ("Bound_East_S", "x=1880"),
    ("Bound_East_N", "x=1880"),
    ("Bound_North", "z=4180"),
    ("Bound_North_W", "z=4180"),
    ("Bound_North_E", "z=4180"),
]:
    add(f"Workspace.World.Boundaries.{name}", "Part", "B_gameplay", "bounds", "", extra + "; Transparency 1 CanCollide true", "none", "world collision walls", "migrate", "Invisible walls; rebuild to new landmass")
for name in ["FallRecovery", "FallRecovery_N", "FallRecovery_E", "FallRecovery_W"]:
    add(f"Workspace.World.Boundaries.{name}", "Part", "B_gameplay", "bounds", "", "FallRecovery=true", "none", "WorldService:_scanWorld FallRecovery volumes", "migrate", "Must remain until replacement volumes exist")

# Checkpoints / safe zones filled later from known census
CHECKPOINTS = [
    ("Checkpoint_Hub", "checkpoint_hub", "hub", "(0,19.4,-40)"),
    ("Checkpoint_Softwood", "checkpoint_softwood", "greenveil", "(-520,21.9,180)"),
    ("Checkpoint_Lanternmere", "checkpoint_lanternmere", "greenveil", "(-732,14.2,-40)"),
    ("Checkpoint_Copperdeep", "checkpoint_copperdeep", "ironridge", "(464.2,26.5,80)"),
    ("Checkpoint_Outpost", "checkpoint_outpost", "outpost", "(20,19.4,1220)"),
    ("Checkpoint_Oldwatch", "checkpoint_oldwatch", "ruins", "(0,24.2,2183.7)"),
    ("Checkpoint_Ashenwilds", "checkpoint_ashenwilds", "ashenwilds", "(126,14.3,3385.7)"),
    ("Checkpoint_Dungeon", "checkpoint_dungeon", "dungeon", "(0,22.5,4020)"),
]
for name, sid, region, pos in CHECKPOINTS:
    add(
        f"Workspace.World.Checkpoints.{name}",
        "Part",
        "B_gameplay",
        region,
        sid,
        f"CheckpointId={sid}; FF_Interactable; {pos}",
        "BillboardGui on Ashenwilds only" if "Ashen" in name else "none",
        "WorldService checkpoints",
        "migrate",
        "Keep ID; reseat to new terrain",
    )

SAFE = [
    ("SafeZone_Hub", "hub", "hub", "480x90x580"),
    ("SafeZone_SoftwoodCP", "", "greenveil", "28x20x28"),
    ("SafeZone_LanternCP", "", "greenveil", "28x20x28"),
    ("SafeZone_CopperCP", "", "ironridge", "40x24x40"),
    ("SafeZone_Outpost", "outpost", "outpost", "280x40x220"),
    ("SafeZone_OldwatchCP", "", "ruins", "28x20x28"),
    ("SafeZone_AshenwildsCP", "", "ashenwilds", "28x20x28"),
    ("SafeZone_DungeonCP", "", "dungeon", "28x20x28"),
]
for name, sid, region, size in SAFE:
    add(f"Workspace.World.SafeZones.{name}", "Part", "B_gameplay", region, sid, f"size {size}; Transparency 1", "none", "WorldService safe volumes; EnemyService skips safe spawns", "migrate", "Resize/reseat with new geography")

# Hub gameplay
HUB = [
    ("TownBeacon_PH", "Model", "landmark_hub_beacon", "QuestService fallback TownBeacon_PH", "migrate", "Visual placeholder used as quest marker fallback"),
    ("ForgeAnvil_PH", "Model", "craft_forge_01", "Crafting station Forge", "migrate", "FF_Interactable Craft"),
    ("MerchantStall_PH", "Part", "merchant_frontier_blockout", "MerchantService DefinitionId merchant_frontier_01", "migrate", "FF_Interactable Merchant"),
    ("BankKioskTalk_PH", "Part", "storage_bank_kiosk", "StorageService", "migrate", "FF_Interactable Storage"),
    ("MarketKioskTalk_PH", "Part", "marketplace_kiosk", "MarketplaceService", "migrate", "FF_Interactable Marketplace"),
    ("QuestBoard_PH", "Part", "quest_board", "Talk quest board", "migrate", "FF_Interactable Talk"),
    ("ContractBoard_PH", "Part", "contract_board", "Talk contract board", "migrate", "FF_Interactable Talk"),
    ("SpawnPlaza", "Part", "", "no code reference found", "owner_review", "Invisible marker; SpawnLocation is actual spawn"),
    ("HubGround", "Part", "", "no code reference found", "owner_review", "Invisible 8x0.2x8 marker"),
    ("RegionGateMarker", "Part", "", "WorldController compass fallback", "migrate", "Client compass uses this name"),
    ("PartyGatherPad_PH", "Part", "", "no code reference found", "owner_review", "Placeholder pad; preserve until party gather confirmed unused"),
]
for name, cls, sid, refs, disp, notes in HUB:
    add(f"Workspace.World.Hub.{name}", cls, "B_gameplay" if disp != "owner_review" else "C_unknown", "hub", sid, "PLACEHOLDER on most hub parts", "none", refs, disp, notes)
add("Workspace.World.Hub.TrainingYard.TestDummy", "Part", "C_unknown", "hub", "FF_TrainingDummy", "FF_TrainingDummy=true", "none", "no src reference found", "owner_review", "Preserve; combat dummy purpose not confirmed in current source")

# Region
for empty in ["SoftwoodVerge", "Lanternmere", "Copperdeep"]:
    add(f"Workspace.World.Region.{empty}", "Folder", "B_gameplay", empty.lower(), "", "empty folder", "none", "legacy region folders", "preserve", "Empty; keep names")
add("Workspace.World.Region.OldwatchRuins.ForgeAnvil_Oldwatch_PH", "Model", "B_gameplay", "ruins", "craft_forge_oldwatch", "StationType Forge FF_Interactable", "none", "CraftingService", "migrate", "Second forge")
add("Workspace.World.Region.Outpost.MerchantStall_Outpost_PH", "Part", "B_gameplay", "outpost", "merchant_outpost_stall", "DefinitionId merchant_outpost_01", "none", "MerchantService", "migrate", "")
add("Workspace.World.Region.EventGround", "Folder", "B_gameplay", "ashenwilds", "", "empty in Edit", "none", "EventService:_ensureGround", "preserve", "Runtime creates EventMarker_PH at hardcoded (420,14,2100)")
add("Workspace.World.Region.DungeonEntrance.DungeonGateTalk_PH", "Part", "B_gameplay", "dungeon", "dungeon_gate", "TalkId dungeon_gate pos (0,27.2,4020)", "none", "WorldService dungeon gate", "migrate", "Must keep name and TalkId")
for sid, pos in [
    ("shortcut_softwood", "(-640,23.3,520)"),
    ("shortcut_lanternmere", "(-820,12.4,-40)"),
    ("shortcut_copperdeep", "(762,12.6,160)"),
    ("shortcut_oldwatch", "(0,30.1,2764)"),
]:
    add(f"Workspace.World.Region.ShortcutGate_{sid}", "Part", "B_gameplay", "routes", sid, f"ShortcutId={sid}; FF_ShortcutGate; {pos}", "none", "WorldService shortcut gates", "migrate", "Keep tag and ShortcutId")

add("Workspace.World.NPCs.InteractionMarker", "Part", "B_gameplay", "hub", "npc_guide_mara", "TalkId/NpcId npc_guide_mara; pos (8,19.8,-4)", "none", "NpcService relabels marker; InteractionService", "migrate", "RuntimeNPCs_PH folder is Play-only")
add("Workspace.World.NPCs", "Folder", "B_gameplay", "overworld", "", "Edit contains only InteractionMarker", "none", "NpcService parents RuntimeNPCs_PH here", "preserve", "")

# Resource nodes, enemies, discoverables, ambience from live census strings
NODES = """
CopperVein_PH|node_copper_vein_01|mine_copper_vein_01|hub|(-28,19.9,18)
CopperVein_HubApproach_PH|node_copper_vein_01|mine_copper_vein_02|ironridge|(280,25.9,80)
CopperVein_Deep_PH|node_copper_vein_01|mine_copper_vein_03|ironridge|(719,10.3,160)
CopperVein_Rare_PH|node_copper_vein_rare|mine_copper_rare_01|ironridge|(918,51.6,200)
StoneDeposit_PH|node_stone_deposit_01|mine_stone_01|greenveil|(-560,23.8,140)
CoalSeam_PH|node_coal_seam_01|mine_coal_01|greenveil|(-600,25,120)
IronVein_PH|node_iron_vein_01|node_iron_vein_blockout|ironridge|(762,10.6,180)
IronVein_Deep_PH|node_iron_vein_01|mine_iron_vein_02|ironridge|(804,6.6,220)
TinVein_PH|node_tin_vein_01|mine_tin_01|ironridge|(733,7.9,140)
LumenCluster_PH|node_lumen_cluster_01|mine_lumen_01|ironridge|(705,7.8,120)
SilverVein_PH|node_silver_vein_01|mine_silver_01|ironridge|(1003,54.8,300)
GoldVein_PH|node_gold_vein_01|mine_gold_01|ironridge|(1045,53.2,340)
AzureCluster_PH|node_azure_cluster_01|mine_azure_01|ironridge|(1088,51.1,380)
StarsteelVein_PH|node_starsteel_vein_01|mine_starsteel_01|ashenwilds|(200,7.6,3520)
EmberstoneDeposit_PH|node_emberstone_deposit_01|mine_emberstone_01|ashenwilds|(40,7.6,3480)
AncientCrystal_PH|node_ancient_crystal_01|mine_ancient_01|ashenwilds|(288,11.2,3600)
SoftwoodTree_PH|node_softwood_tree_01|node_softwood_blockout|greenveil|(-440,24.6,140)
SoftwoodTree_B_PH|node_softwood_tree_01|chop_softwood_02|greenveil|(-500,25.2,220)
SoftwoodTree_C_PH|node_softwood_tree_01|chop_softwood_03|greenveil|(-560,25.9,300)
OakTree_PH|node_oak_tree_01|node_oak_blockout|greenveil|(-640,27,360)
OakTree_B_PH|node_oak_tree_01|chop_oak_02|greenveil|(-700,27.3,400)
BirchTree_PH|node_birch_tree_01|chop_birch_01|greenveil|(-730,25.3,420)
BarkTree_PH|node_bark_tree_01|chop_bark_01|greenveil|(-780,24.8,450)
HollowTree_PH|node_hollow_tree_01|chop_hollow_01|greenveil|(-760,24.4,440)
BlessedTree_PH|node_blessed_tree_01|chop_blessed_01|greenveil|(-860,28.3,480)
AncientTree_PH|node_ancient_tree_01|chop_ancient_01|greenveil|(-900,29.5,520)
ElderwoodTree_PH|node_elderwood_tree_01|chop_elderwood_01|greenveil|(-940,37.9,560)
SilverwoodTree_PH|node_silverwood_tree_01|chop_silverwood_01|greenveil|(-1000,32.6,620)
CorruptedTree_PH|node_corrupted_tree_01|chop_corrupted_01|greenveil|(-1020,29.7,650)
HeartwoodTree_PH|node_heartwood_tree_01|chop_heartwood_01|greenveil|(-1040,29,680)
EmberwoodTree_PH|node_emberwood_tree_01|chop_emberwood_01|ashenwilds|(-40,27.9,3320)
HavenDock_PH|spot_haven_dock|fish_haven_01|hub|(16,6.8,-430)
FishingPond_PH|spot_pond_01|spot_pond_blockout|greenveil|(-748,10.5,-72)
FishingPond_B_PH|spot_pond_01|fish_pond_02|greenveil|(-820,6.4,-90)
GreenveilStream_PH|spot_greenveil_stream|fish_greenveil_01|greenveil|(-610,24.3,80)
SilvermereDock_PH|spot_silvermere_dock|fish_silvermere_01|greenveil|(-732,12.1,-48)
FishingLake_PH|spot_lake_deep_01|spot_lake_blockout|greenveil|(-800,6.4,20)
FishingLake_B_PH|spot_lake_deep_01|fish_lake_02|greenveil|(-840,7.7,40)
ReedBank_PH|spot_reed_bank|fish_reed_01|greenveil|(-700,9.5,20)
WaterfallInlet_PH|spot_waterfall_inlet|fish_waterfall_01|greenveil|(-860,6.4,40)
IslandPool_PH|spot_island_pool|fish_island_01|greenveil|(-760,6.4,0)
IronridgeRiver_PH|spot_ironridge_river|fish_ironridge_01|ironridge|(680,6.9,40)
LibraryPool_PH|spot_library_pool|fish_library_01|ruins|(176,24.8,2524)
HollowDepths_PH|spot_hollow_depths|fish_hollow_01|ruins|(0,39.3,2780)
RuinsHidden_PH|spot_ruins_hidden|fish_ruins_01|ruins|(90,20.5,2720)
AshenLake_PH|spot_ashen_lake|fish_ashen_01|ashenwilds|(0,6.6,3600)
BasinInlet_PH|spot_basin_inlet|fish_basin_01|ashenwilds|(-70,6.6,3580)
StarwaterPool_PH|spot_starwater_pool|fish_starwater_01|ashenwilds|(90,6.6,3620)
""".strip().splitlines()
for line in NODES:
    name, defid, iid, region, pos = line.split("|")
    add(
        f"Workspace.World.ResourceNodes.{name}",
        "Part" if name.endswith(("Dock_PH", "Pond_PH", "Pond_B_PH", "Stream_PH", "Lake_PH", "Lake_B_PH", "Bank_PH", "Inlet_PH", "Pool_PH", "River_PH", "Depths_PH", "Hidden_PH")) or "Fishing" in name or "HavenDock" in name or "SilvermereDock" in name or "ReedBank" in name or "Waterfall" in name or "IslandPool" in name or "IronridgeRiver" in name or "LibraryPool" in name or "HollowDepths" in name or "RuinsHidden" in name or "AshenLake" in name or "BasinInlet" in name or "Starwater" in name else "Model",
        "B_gameplay",
        region,
        defid,
        f"DefinitionId={defid}; InteractId={iid}; {pos}",
        "placeholder mesh children",
        "InteractionService GatheringService FishingService",
        "migrate",
        "Keep IDs; replace placeholder mesh later; reseat to new water/terrain",
    )

ENEMIES = """
Spawn_Softwood_Boar_A|enemy_wildlife_basic|greenveil|(-500,21.7,240)
Spawn_Softwood_Boar_B|enemy_wildlife_basic|greenveil|(-700,23.5,400)
Spawn_Softwood_Boar_C|enemy_wildlife_basic|greenveil|(-980,28.1,640)
Spawn_Softwood_Thornling|mob_thornling|greenveil|(-680,24.6,380)
Spawn_Softwood_Wolf|mob_forest_wolf|greenveil|(-820,24.5,480)
Spawn_Softwood_GroveGuardian|mob_grove_guardian|greenveil|(-1000,27.4,640)
Spawn_Lantern_Slime_A|enemy_slime_basic|greenveil|(-800,6.4,20)
Spawn_Lantern_Slime_B|enemy_slime_basic|greenveil|(-860,6.4,40)
Spawn_Copper_Slime_A|enemy_slime_basic|ironridge|(620,47.8,100)
Spawn_Copper_Slime_B|enemy_slime_basic|ironridge|(780,13.4,160)
Spawn_Copper_Crawler|mob_cave_crawler|ironridge|(740,6.9,140)
Spawn_Copper_MountainWolf|mob_mountain_wolf|ironridge|(900,54.6,220)
Spawn_Copper_Golem|mob_rock_golem|ironridge|(980,53.8,280)
Spawn_Copper_Elite|enemy_slime_elite|ironridge|(1040,52.3,320)
Spawn_Copper_MineWarden|mob_mine_warden|ironridge|(1120,46,380)
Spawn_Oldwatch_Boar|enemy_wildlife_basic|ruins|(64,22,2246)
Spawn_Oldwatch_Stalker|mob_ruin_stalker|ruins|(64,22,2246)
Spawn_Oldwatch_Bandit_A|enemy_bandit_basic|ruins|(128,21.9,2360)
Spawn_Oldwatch_Bandit_C|enemy_bandit_basic|ruins|(192,21.7,2391)
Spawn_Oldwatch_Wraith|mob_hollow_wraith|ruins|(-96,12.1,2474)
Spawn_Oldwatch_Bandit_B|enemy_bandit_basic|ruins|(-160,5.8,2515)
Spawn_Oldwatch_Sentinel|mob_ancient_sentinel|ruins|(160,22.9,2619)
Spawn_Oldwatch_Guardian|mob_corrupted_guardian|ruins|(-128,21.8,2723)
Spawn_Oldwatch_RuinKeeper|mob_ruin_keeper|ruins|(96,20.9,2860)
Spawn_Ashen_Brute|mob_ashen_brute|ashenwilds|(40,13.3,3380)
Spawn_Ashen_Beast|mob_corrupted_beast|ashenwilds|(80,8.8,3440)
Spawn_Ashen_EmberWraith|mob_ember_wraith|ashenwilds|(-40,6.6,3480)
Spawn_Ashen_Champion|mob_ancient_champion|ashenwilds|(27,6.6,3665)
Spawn_DungeonApproach_Acolyte|mob_corrupted_acolyte|dungeon|(50,19.9,3940)
Spawn_DungeonApproach_Warden|mob_sanctum_warden|dungeon|(-50,20.5,3940)
""".strip().splitlines()
for line in ENEMIES:
    name, defid, region, pos = line.split("|")
    add(
        f"Workspace.World.EnemySpawns.{name}",
        "Part",
        "B_gameplay",
        region,
        defid,
        f"EnemyDefinitionId={defid}; {pos}",
        "none",
        "EnemyService:_discoverSpawnPoints",
        "migrate",
        "Invisible spawn marker",
    )

DISCOVER = """
Discover_HubBeacon|landmark_hub_beacon|hub|(0,19.9,6)
Discover_collect_haven_old_tree|collect_haven_old_tree|hub|(18,19.6,14)
Discover_lore_first_settlement|lore_first_settlement|hub|(-16,19.9,8)
Discover_region_forgotten_frontier|region_forgotten_frontier|hub|(0,24.8,200)
Discover_secret_region_overlook|secret_region_overlook|hub|(0,24.1,240)
Discover_journal_softwood_1|journal_softwood_1|greenveil|(-540,23.3,200)
Discover_collect_softwood_charm|collect_softwood_charm|greenveil|(-640,24.2,360)
Discover_collect_greenveil_camp|collect_greenveil_camp|greenveil|(-520,22.8,180)
Discover_shortcut_softwood|shortcut_softwood|greenveil|(-640,18.5,520)
Discover_quest_side_hollow_tree|quest_side_hollow_tree|greenveil|(-760,21.6,440)
Discover_collect_greenveil_shrine|collect_greenveil_shrine|greenveil|(-900,26.7,520)
Discover_shortcut_rootbound|shortcut_rootbound|greenveil|(-820,24.1,680)
Discover_landmark_softwood_twins|landmark_softwood_twins|greenveil|(-980,29.1,640)
Discover_chest_softwood_hidden|chest_softwood_hidden|greenveil|(-1020,26.3,660)
Discover_journal_lanternmere_1|journal_lanternmere_1|greenveil|(-732,17.1,-20)
Discover_collect_silvermere_marker|collect_silvermere_marker|greenveil|(-732,15.1,-40)
Discover_landmark_lantern_pier|landmark_lantern_pier|greenveil|(-732,15.1,-40)
Discover_collect_lanternmere_shell|collect_lanternmere_shell|greenveil|(-840,8.7,40)
Discover_shortcut_lanternmere|shortcut_lanternmere|greenveil|(-820,7.6,-40)
Discover_chest_lanternmere_hidden|chest_lanternmere_hidden|greenveil|(-860,7.4,10)
Discover_journal_copperdeep_1|journal_copperdeep_1|ironridge|(480,28.1,90)
Discover_collect_ironridge_ledger|collect_ironridge_ledger|ironridge|(450,26.1,80)
Discover_landmark_copper_shaft|landmark_copper_shaft|ironridge|(720,26.8,180)
Discover_shortcut_copperdeep|shortcut_copperdeep|ironridge|(762,7.8,160)
Discover_chest_copperdeep_hidden|chest_copperdeep_hidden|ironridge|(918,51.6,200)
Discover_collect_copperdeep_crystal|collect_copperdeep_crystal|ironridge|(1088,51.1,380)
Discover_collect_ironridge_overlook|collect_ironridge_overlook|ironridge|(920,55.1,520)
Discover_collect_ironridge_vein|collect_ironridge_vein|ironridge|(1100,48.3,360)
Discover_shortcut_repaired_bridge|shortcut_repaired_bridge|ironridge|(780,23.4,1760)
Discover_landmark_outpost|landmark_outpost|outpost|(20,20.3,1220)
Discover_lore_old_outpost|lore_old_outpost|outpost|(4,20.8,1200)
Discover_lore_ancient_seal|lore_ancient_seal|ruins|(0,23.7,2080)
Discover_collect_ruins_causeway|collect_ruins_causeway|ruins|(0,25,2140)
Discover_lore_regional_guardian|lore_regional_guardian|ruins|(0,22.9,2300)
Discover_journal_oldwatch_1|journal_oldwatch_1|ruins|(20,20,2400)
Discover_collect_ruins_library|collect_ruins_library|ruins|(176,25.8,2524)
Discover_collect_oldwatch_seal|collect_oldwatch_seal|ruins|(128,20.6,2515)
Discover_collect_ruins_temple|collect_ruins_temple|ruins|(-180,6.7,2500)
Discover_landmark_oldwatch_tower|landmark_oldwatch_tower|ruins|(40,17.3,2680)
Discover_shortcut_oldwatch|shortcut_oldwatch|ruins|(0,25.3,2764)
Discover_chest_oldwatch_hidden|chest_oldwatch_hidden|ruins|(70,21,2800)
Discover_shortcut_ancient_seal|shortcut_ancient_seal|ruins|(20,21.5,2960)
Discover_lore_lost_expedition|lore_lost_expedition|ashenwilds|(20,23.1,3280)
Discover_collect_ashen_expedition|collect_ashen_expedition|ashenwilds|(72,20.9,3257)
Discover_lore_ashen_change|lore_ashen_change|ashenwilds|(60,11.7,3400)
Discover_collect_ashen_basin|collect_ashen_basin|ashenwilds|(-20,7.6,3600)
Discover_lore_ruins_dungeon|lore_ruins_dungeon|dungeon|(20,22,3860)
Discover_dungeon_oldwatch_entrance|dungeon_oldwatch_entrance|dungeon|(0,23.4,4020)
Discover_lore_sanctum_purpose|lore_sanctum_purpose|dungeon|(10,24.3,4040)
""".strip().splitlines()
for line in DISCOVER:
    name, did, region, pos = line.split("|")
    add(
        f"Workspace.World.Discoverables.{name}",
        "Part",
        "B_gameplay",
        region,
        did,
        f"DiscoverId={did}; FF_Interactable; {pos}",
        "none",
        "WorldService discovery; QuestService marker lookup",
        "migrate",
        "Placeholder discovery stone",
    )

for name, region, pos in [
    ("HavenBirds", "hub", "(0,21,-20)"),
    ("GreenveilBirds", "greenveil", "(-520,23.6,180)"),
    ("SilvermereWater", "greenveil", "(-760,8.2,-80)"),
    ("IronridgeWindBirds", "ironridge", "(720,27.6,180)"),
    ("RuinsAir", "ruins", "(0,18.8,2500)"),
    ("AshenWind", "ashenwilds", "(20,15.6,3380)"),
    ("WayfarerBirds", "outpost", "(20,21.1,1220)"),
]:
    add(
        f"Workspace.World.Ambience.{name}",
        "Part",
        "A_presentation",
        region,
        "",
        f"PLACEHOLDER Transparency 1; {pos}; zero audio descendants",
        "none",
        "no src Ambience reference found",
        "replace",
        "Empty ambience anchors; Prompt 2 claimed AudioPlayers that are not present now",
    )

# ServerStorage preserve
add("ServerStorage.Templates", "Folder", "B_gameplay", "storage", "", "", "templates may contain rigs", "NpcService EnemyService DungeonInterior", "preserve", "Do not delete")
add("ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH", "Folder", "B_gameplay", "dungeon", "dungeon_oldwatch", "PLACEHOLDER; extents 53 x 16.5 x 219 at z 8185-8404", "none in folder census", "DungeonInterior clones/builds Workspace.FF_DungeonInterior", "preserve", "Undersized vs 500x700 plan; not overworld")
add("ServerStorage.FF_GrayboxBackup", "Folder", "A_presentation", "archive", "", "", "none inspected as gameplay", "rollback of older graybox", "archive", "Already inactive")
add("ServerStorage.FF_PreRebuildArchive_20261222", "Folder", "A_presentation", "archive", "", "SourcePlaceVersion 140; 3607 descendants", "cloned HavenGardenOak scripts", "rollback copy of World.Art", "archive", "Created this audit; not in Workspace")
add("ServerStorage.FF_RejectedGenerated", "Folder", "C_unknown", "storage", "", "", "Procedural Generation ModuleScripts", "rejected generated models", "owner_review", "Leave inactive")
add("Lighting", "Lighting", "A_presentation", "lighting", "", "ClockTime 15.2 FogStart 400 FogEnd 5000", "Sky Atmosphere Bloom DepthOfField SunRays", "WorldService day cycle may write Lighting", "preserve", "Not overworld geometry; restyle later")

ALLOW = [
    ("Workspace.World.Art", "Folder", "replace_contents", "yes", "Temporary occupancy kits; clone already archived", "Confirm no FF_Interactable descendants except none found; HavenGardenOak scripts are procedural only"),
    ("Workspace.World.Art.Haven", "Folder", "replace_contents", "yes", "Repeated houses and kit props", "Keep World.Hub gameplay anchors"),
    ("Workspace.World.Art.Greenveil", "Folder", "replace_contents", "yes", "Sparse cloned foliage", ""),
    ("Workspace.World.Art.Ironridge", "Folder", "replace_contents", "yes", "Kit houses and floating meshes", ""),
    ("Workspace.World.Art.Ruins", "Folder", "replace_contents", "yes", "White block corridor", ""),
    ("Workspace.World.Art.Ashenwilds", "Folder", "replace_contents", "yes", "Lollipop trees and primitive rocks", ""),
    ("Workspace.World.Art.Wayfarer", "Folder", "replace_contents", "yes", "Two-building cluster on empty grass", ""),
    ("Workspace.World.Art.SanctumApproach", "Folder", "replace_contents", "yes", "Block gate kit; keep DungeonGateTalk_PH", ""),
    ("Workspace.Terrain", "Terrain", "rebuild_voxels", "yes", "Failed geography", "Do not destroy the Terrain instance; fill after gameplay anchors are migrated"),
    ("Workspace.Baseplate", "Part", "remove_or_replace", "conditional", "Hidden leftover plate", "Keep until new fall safety exists"),
    ("Workspace.World.Ambience", "Folder", "replace_contents", "conditional", "Empty placeholder parts", "No audio currently; recreate anchors after geography"),
    ("Workspace.SafetyPlate_N", "Part", "migrate_or_replace", "conditional", "Fall catch", "Replace only after new recovery volumes exist"),
    ("Workspace.SafetyPlate_W", "Part", "migrate_or_replace", "conditional", "Fall catch", "Replace only after new recovery volumes exist"),
    ("Workspace.SafetyPlate_E", "Part", "migrate_or_replace", "conditional", "Fall catch", "Replace only after new recovery volumes exist"),
]


def csv_escape(value: str) -> str:
    if any(ch in value for ch in [",", '"', "\n"]):
        return '"' + value.replace('"', '""') + '"'
    return value


def write_csv(path: Path, header, rows):
    lines = [",".join(header)]
    for row in rows:
        lines.append(",".join(csv_escape(str(c)) for c in row))
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


write_csv(
    ROOT / "EXISTING_SYSTEMS_STATUS.csv",
    ["id", "domain", "system", "classification", "files", "evidence", "notes"],
    SYSTEMS,
)
write_csv(
    ROOT / "WORLD_OBJECT_PRESERVATION_INVENTORY.csv",
    [
        "path",
        "class",
        "category",
        "region",
        "stable_id",
        "attributes_tags",
        "scripts_descendants",
        "references",
        "disposition",
        "notes",
    ],
    WORLD_ROWS,
)
write_csv(
    ROOT / "WORLD_REBUILD_DELETION_ALLOWLIST.csv",
    ["path", "class", "action", "owner_approval_required", "reason", "precondition"],
    ALLOW,
)
print(f"systems={len(SYSTEMS)} world_rows={len(WORLD_ROWS)} allow={len(ALLOW)}")
