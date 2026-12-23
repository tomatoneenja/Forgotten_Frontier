# Prompt 0 audit helper. Generates CONTENT_GAP_MATRIX.csv and CONTENT_ASSET_DELTA_REGISTER.csv.
# Inspect-and-plan only. Does not change gameplay.

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

GAP_FIELDS = [
    "id",
    "display_name",
    "bible_section",
    "record_type",
    "current_implementation",
    "existing_system_api",
    "exact_delta",
    "dependencies",
    "files_studio_location",
    "asset_needs",
    "test",
    "status",
    "notes",
]

ASSET_FIELDS = [
    "delta_id",
    "family",
    "bible_or_content_id",
    "display_name",
    "current_asset",
    "strategy",
    "search_or_create_brief",
    "rights_status",
    "prompt_owner",
    "polish_id",
    "status",
]


def gap(**kwargs):
    row = {k: kwargs.get(k, "") for k in GAP_FIELDS}
    return row


def asset(**kwargs):
    row = {k: kwargs.get(k, "") for k in ASSET_FIELDS}
    return row


def build_gap_rows() -> list[dict]:
    rows: list[dict] = []

    # --- Existing engines / features ---
    engines = [
        ("feat_profile", "Persistent profile/data", "Phase 0-6", "ProfileService + ProfileDefaults schema v1; FF_Dev_PlayerProfiles_v1", "ProfileService", "Preserve; additive fields only for achievements/bestiary/storage if missing", "none", "src/server/Services/ProfileService.luau; src/server/ProfileDefaults.luau", "none", "load/save/rejoin; fail-closed", "already_good", "Do not rebuild. SchemaVersion remains 1 unless a breaking change is approved."),
        ("feat_inventory", "Inventory/equipment/hotbar/loadouts", "§12 / §20", "InventoryService; capacity 20; slots include Boots and Weapon2", "InventoryService; InventoryAction", "Populate bible items into existing catalogue; keep Boots", "item IDs", "src/server/Services/InventoryService.luau; src/shared/definitions/Items.luau", "icons/models later", "grant/equip/full inventory", "incomplete_content", "UI unpolished."),
        ("feat_skills", "Five skills + XP + specializations", "§8", "Combat/Mining/Woodcutting/Fishing/Smithing; two specs per skill; MAX_LEVEL 50", "ProgressionService; Skills; Specializations", "Map bible tiers onto existing curves; do not replace specs", "none", "src/shared/definitions/Skills.luau; Specializations.luau; ProgressionCurves.luau", "skill icons", "XP award + milestone unlock", "incomplete_content", "Bible tier bands 1-9/10-19/20-29/30-39 are proposals; existing milestones currently unlock at 1/3/5."),
        ("feat_gathering", "Mining/woodcutting nodes", "§8-9", "5 node defs: copper, rare copper, iron, softwood, oak", "GatheringService; Nodes", "Add remaining bible node families without rewriting the gather loop", "tool IDs; item IDs", "src/shared/definitions/Nodes.luau; GatheringService.luau; Workspace.World.ResourceNodes", "node meshes", "mine/chop yield + respawn + tool gate", "incomplete_content", ""),
        ("feat_fishing", "Fishing loop", "§8.3", "2 spots; 3 fish", "FishingService; FishingSpots", "Add 12 species, named spots, journal", "rod IDs", "src/shared/definitions/FishingSpots.luau; Items.luau", "fish icons; water spots", "cast/bite/reel", "incomplete_content", "KI-012 previously resolved via probes."),
        ("feat_smithing", "Smithing/refining/crafting", "§8.4 / §11", "15 recipes; copper set + iron pickaxe; smelt copper/iron", "CraftingService; Recipes", "Add remaining refine/tool/gear/consumable/dungeon recipes", "item IDs", "src/shared/definitions/Recipes.luau; CraftingService.luau; ForgeAnvil_PH", "forge/furnace props", "craft + missing ingredient + unlock", "incomplete_content", "Bible refine recipes include Coal; current smelt does not."),
        ("feat_combat", "Combat + four weapon families", "§8.5", "Melee/Heavy/Ranged/Mage locked; copper weapons exist", "CombatService; WeaponCategories", "Add later-bracket weapons in the same four families", "gear IDs", "src/server/Services/CombatService.luau; WeaponCategories.luau", "weapon meshes/anims", "hit validation; dummy combat", "incomplete_content", "Do not invent new archetypes. DL-007."),
        ("feat_enemies", "Enemy AI + spawns", "§13", "4 wilderness + 3 dungeon + 1 event + 2 bosses; procedural Parts", "EnemyService; Enemies; LootTables", "Populate 14 ordinary + 4 elites with bible identities; keep AI framework", "loot item IDs", "src/shared/definitions/Enemies.luau; Workspace.World.EnemySpawns", "creature rigs", "spawn/aggro/leash/reward", "incomplete_content", "Visuals PLACEHOLDER."),
        ("feat_quests", "Quest/dialogue/journal", "§16", "8 main + intro ore + 12 side + 1 dungeon + 1 repeatable; [PH] NPC names", "QuestService; Quests; Dialogue; Npcs", "Reconcile to bible 10/20/8/3/10 without deleting completed IDs", "NPC IDs; item IDs", "src/shared/definitions/Quests.luau; Dialogue.luau; Npcs.luau", "NPC rigs; journal UI", "accept/progress/turn-in/rejoin", "conflicting", "Existing main arc IDs/titles differ from bible. Preserve IDs; map titles."),
        ("feat_world", "Hub + four subareas + outpost + dungeon exterior", "§2-7", "Graybox Magical Frontier Town + Softwood/Lanternmere/Copperdeep/Oldwatch + outpost + sealed gate", "WorldService; WorldCatalog", "Keep geometry/routes; remap display names/districts to bible; add missing districts", "location IDs", "Workspace.World; WorldCatalog.luau", "full world kits", "travel/checkpoint/discovery", "unpolished", "Layout is skill-spoke, not bible south-haven / west-woods / east-mountain / north-ruins / far-north-ash."),
        ("feat_dungeon", "Instanced dungeon", "§15", "dungeon_sealed_watch / The Sealed Watch [PH]; 7-room graybox; Bound Warden", "DungeonService; Encounters; BossService", "Recontent as Hollow Sanctum using existing instance lifecycle", "quest unlocks", "Dungeons.luau; Encounters.luau; DungeonInterior.luau; ServerStorage.Templates.Dungeons", "dungeon kit; boss mesh", "enter/clear/reward/exit/rejoin", "conflicting", "Do not create a second instance system. Names/rooms differ from bible."),
        ("feat_events", "Regional events", "§14", "Frontier Muster waves + Lock Surge boss at Oldwatch EventGround", "EventService; Events", "Keep scheduler/contribution; retarget regional boss to Blightwood Colossus if owner accepts bible identity", "boss IDs", "Events.luau; Bosses.luau; Workspace.World.Region.EventGround", "arena/boss art", "announce/participate/reward", "conflicting", "Natural 25 min timer not waited (KI-025)."),
        ("feat_party", "Experience party", "§19", "PartyService cap 4 [PH]; InviteOnly default", "PartyService", "Preserve; two-client verification still open", "none", "src/server/Services/PartyService.luau; PartyController.luau", "party UI art", "create/invite/ready; two-client later", "unpolished", "KI-014/018/022/028."),
        ("feat_social", "Friends/inspect/privacy/signals/safety", "§19", "SocialService + SocialController; mute/block/report UI", "SocialService", "Preserve; live mute/block needs second player", "none", "src/server/Services/SocialService.luau", "social UI art", "inspect leak check; safety discoverable", "unpolished", ""),
        ("feat_merchant", "NPC merchant buy/sell", "§18", "merchant_frontier_01 and merchant_outpost_01 limited stock", "MerchantService", "Expand stock to bible merchant list; keep server prices", "item IDs", "Merchants.luau; MerchantService.luau", "merchant UI/stall", "buy/sell/invalid", "incomplete_content", ""),
        ("feat_storage", "Personal storage/bank", "§18", "BankKiosk_PH talk target only; no StorageService", "none", "Implement storage on existing interactable using Profile/Transaction APIs", "profile bank field if missing", "Workspace.World.Hub.BankKiosk_PH", "storage UI/building", "deposit/withdraw/full", "missing", "Decision 40 locks bank/storage. Schema currently has no bank collection."),
        ("feat_marketplace", "Fixed-price marketplace", "§18", "MarketKiosk_PH only; no listing service", "none", "Owner previously deferred trading/marketplace; do not implement until owner expands Prompt 1 scope", "economy decisions", "Workspace.World.Hub.MarketKiosk_PH", "marketplace UI", "n/a until approved", "blocked", "Roadmap Phase 6 exit gate still lists marketplace. Owner deferred Prompt 7 social-only."),
        ("feat_trade", "Secure direct trade", "§18", "Not implemented", "none", "Same owner deferral as marketplace", "block lists", "n/a", "trade UI", "n/a until approved", "blocked", "Decision 88 remains locked for eventual implementation."),
        ("feat_achievements", "Achievements/titles/bestiary/collections UI", "§17", "Profile has achievements{} and collections{}; inspect shows counts; no catalogues/screens", "Social inspect payload", "Add data catalogues + server grants; UI screens in Prompt 3", "enemy/item/discovery IDs", "ProfileDefaults.luau; SocialController.luau", "collection UI", "grant once; persist", "missing", ""),
        ("feat_ui_hud", "HUD and core screens", "§20", "Code-built FF_HUD/Inventory/Skills/Crafting/Merchant/Journal/Dialogue/WorldNav/Party/Social/DungeonEvent/Hotbar/Fishing/CombatPad", "client UI controllers", "Prompt 3 visual system; Prompt 1 only needs data hooks", "Theme tokens", "src/client/UI; src/client/Controllers", "full UI art", "desktop Play HUD inspected 2026-12-22 Prompt 0", "unpolished", "Gotham mapped; emoji/temp icons; debug panel visible."),
    ]
    for rec in engines:
        rows.append(gap(
            id=rec[0], display_name=rec[1], bible_section=rec[2], record_type="feature",
            current_implementation=rec[3], existing_system_api=rec[4], exact_delta=rec[5],
            dependencies=rec[6], files_studio_location=rec[7], asset_needs=rec[8],
            test=rec[9], status=rec[10], notes=rec[11],
        ))

    # --- Locations ---
    locations = [
        ("loc_hub", "Frontier Haven / Magical Frontier Town", "§3", "Graybox hub 800 island; beacon; west forge; east merchant/bank/market kiosks", "WorldService hub safe zone", "Dress 10 bible districts on existing hub; keep spawn/routes", "hub kit", "Workspace.World.Hub", "town kit", "spawn + district walk", "unpolished", "Locked working name Magical Frontier Town; bible name Frontier Haven is proposed."),
        ("loc_haven_south_gate", "South Gate / Arrival Green", "§3", "Spawn plaza south of beacon; part signs", "SpawnLocation", "Arrival vista, welcome sign, tutorial guide staging", "npc guide", "Workspace.SpawnLocation; Hub.SpawnPlaza", "gatehouse/sign kit", "first spawn camera", "unpolished", ""),
        ("loc_haven_square", "Town Square", "§3", "Beacon + plaza; fountain graybox in GrayboxDecor", "landmark_hub_beacon", "Central landmark readable from arrival", "collect_haven_old_tree", "Hub.TownBeacon_PH; GrayboxDecor.Fountain*", "tree or carved monument", "discovery", "unpolished", "Bible offers old tree OR carved monument; current landmark is magical beacon (Decision 116). Keep beacon; optional tree as secondary."),
        ("loc_haven_blacksmith", "Blacksmith Row", "§3", "Blacksmith_PH + ForgeAnvil_PH west", "CraftingService forge", "Forge exterior/interior dressing", "npc smith", "Hub.Blacksmith_PH; Hub.ForgeAnvil_PH", "forge kit", "open craft", "unpolished", ""),
        ("loc_haven_market", "Market Lane", "§3", "MerchantHall_PH, stall, MarketKiosk_PH", "MerchantService", "Stall lane dressing; marketplace remains deferred", "npc merchant", "Hub.MerchantHall_PH; MarketKiosk_PH", "stall kit", "buy/sell", "unpolished", ""),
        ("loc_haven_hall", "Adventurer's Hall", "§3", "No dedicated hall; quest/contract boards in plaza/north road", "QuestService boards", "Create hall identity around existing boards or new shell without moving quest logic", "npc steward", "Hub.QuestBoard_PH; ContractBoard_PH", "hall building", "accept from board", "missing", "Service exists; named district building does not."),
        ("loc_haven_storage", "Storage House", "§3", "BankKiosk_PH", "none", "Storage house + working storage after schema/API", "feat_storage", "Hub.BankKiosk_PH", "storage building", "blocked until storage API", "missing", ""),
        ("loc_haven_training", "Training Yard", "§3", "TrainingYard folder + TestDummy", "CombatService", "Instructor + readable dummy yard", "npc instructor", "Hub.TrainingYard", "dummies/racks", "tutorial combat", "unpolished", ""),
        ("loc_haven_dock", "Fishing Dock", "§3", "RearDock_PH on south shore; fishing currently in Lanternmere ponds/lakes", "FishingService", "Beginner dock spots at hub shore or keep Lanternmere as first water; do not duplicate loops", "fish spots", "GrayboxDecor.RearDock_PH; ResourceNodes fishing", "dock/boats", "cast from dock", "incomplete_content", "Bible puts beginner fishing at Haven dock; current first spots are Quiet Pond / Deep Lake."),
        ("loc_haven_residential", "Residential Edge", "§3", "Graybox houses in HubTown_PH / VillageBusy_PH", "none", "3-5 varied homes; ambient NPCs", "ambient NPCs", "GrayboxDecor.HubTown_PH", "house variants", "visual walk", "unpolished", ""),
        ("loc_haven_exit", "Town Exit", "§3", "North gate arch at ~z=368", "region gate", "Signposts to first wilderness routes", "routes", "Hub.GateArch*; RegionGateMarker", "gatehouse", "leave hub", "unpolished", "Current exit faces +Z frontier, not bible south-gate naming."),
        ("loc_greenveil", "Greenveil Woods", "§4", "No Greenveil ID; wood content lives in Softwood Verge", "WorldCatalog area softwood", "Map Greenveil onto Softwood (+ later lake/grove). Add Outerwood/Deepwood/Silvermere/Ancient Grove districts", "region mapping", "Workspace.World.Region.SoftwoodVerge (empty folder); GrayboxDecor", "forest kit", "enter woods", "conflicting", "Preserve areaId softwood unless migration approved."),
        ("loc_greenveil_outerwood", "The Outerwood", "§4", "Softwood T1 graybox trees/boars", "Nodes; EnemySpawns", "Tier I oak/softwood/stone/copper/coal clearing", "nodes", "Softwood dressing / ResourceNodes", "trees/cart/bridge", "first gather", "incomplete_content", ""),
        ("loc_greenveil_deepwood", "The Deepwood", "§4", "Not a named district", "WorldService", "Add Deepwood trails, birch/bark, wolves", "nodes; mobs", "Softwood north/deeper graybox", "deepwood kit", "tier II chop", "missing", ""),
        ("loc_silvermere_lake", "Silvermere Lake", "§4", "Fishing identity currently Lanternmere east of hub", "FishingSpots", "Either relocate fishing presentation to Greenveil lake or map Silvermere onto Lanternmere", "region mapping", "Lanternmere folder empty; fishing nodes east", "lake/dock kit", "fish at named spots", "conflicting", "World brief puts fishing east; bible puts Silvermere inside Greenveil west/northwest."),
        ("loc_ancient_grove", "The Ancient Grove", "§4", "TierIdentity twin grove graybox only", "WorldCatalog", "Hero tree + stone ring + Elderwood/Silverwood", "nodes; elite", "GrayboxDecor.TierIdentity_PH", "ancient tree landmark", "discover grove", "missing", ""),
        ("loc_ironridge", "Ironridge Pass", "§5", "Mining identity currently Copperdeep west of hub", "area copperdeep", "Map Ironridge onto Copperdeep; add Lower Pass/Old Mines/Upper Ridge/Deep Veins", "region mapping", "Region.Copperdeep; Mineshaft_PH", "mine/mountain kit", "enter mines", "conflicting", "Preserve areaId copperdeep."),
        ("loc_ironridge_lower_pass", "Lower Pass", "§5", "Copperdeep camp / surface mine graybox", "nodes copper/iron", "Mountain gate, switchback, copper/stone/coal", "nodes", "Copperdeep", "pass kit", "first mine", "unpolished", ""),
        ("loc_old_mines", "The Old Mines", "§5", "Mineshaft_PH four chambers", "nodes iron", "Tin/lumen, lift, sorting, crawlers/golems", "nodes; shortcut lift", "Copperdeep.Mineshaft_PH", "mine interior kit", "tier II mine", "incomplete_content", "shortcut_copperdeep already exists as ore lift."),
        ("loc_upper_ridge", "Upper Ridge", "§5", "Not authored as ridge/bridge", "WorldService", "Broken bridge, overlook, silver/gold/azure", "side quest bridge", "north of Copperdeep / toward Oldwatch", "ridge kit", "reach overlook", "missing", ""),
        ("loc_deep_veins", "The Deep Veins", "§5", "Deep copper/iron nodes exist; no crystal chamber district", "nodes", "Crystal chamber pocket; no Tier IV ores", "nodes", "Mineshaft deep rooms", "crystal cave kit", "optional pocket", "missing", ""),
        ("loc_ruins", "The Forgotten Ruins", "§6", "Combat/ruins identity currently Oldwatch Ruins front-right", "area oldwatch", "Map Ruins onto Oldwatch; add Causeway/Temple/Library/Depths", "region mapping", "Region.OldwatchRuins", "ruins kit", "enter ruins", "conflicting", "Preserve areaId oldwatch."),
        ("loc_broken_causeway", "Broken Causeway", "§6", "Oldwatch broken walls/tower graybox", "discoveries oldwatch", "Causeway approach, Kael trail, inscriptions", "npc kael", "OldwatchRuins", "causeway kit", "inspect inscriptions", "unpolished", ""),
        ("loc_sunken_temple", "Sunken Temple", "§6", "Missing", "WorldService", "Temple rooms + 3-marker puzzle", "quest_side_006", "new district parented to Oldwatch/Ruins", "temple kit", "puzzle + seal", "missing", ""),
        ("loc_forgotten_library", "Forgotten Library", "§6", "Missing as building; archivist NPC is in hub", "NpcService", "Library district; move later-game Lyra staging", "lore pages", "new district", "library kit", "collect pages", "missing", ""),
        ("loc_hollow_depths", "Hollow Depths", "§6", "Missing", "WorldService", "Lift, crystal cavern, sealed north gate", "route_ruins_ashenwilds", "new district", "depths kit", "open passage", "missing", ""),
        ("loc_ashenwilds", "Ashenwilds", "§7", "No Ashenwilds region; north is outpost + dungeon gate + ocean", "WorldCatalog", "Author fourth major subarea as Ashenwilds without adding a fifth region", "region mapping", "north frontier currently Outpost/DungeonEntrance", "ash kit", "tier IV access", "missing", "Current four subareas are skill spokes; bible fourth region is Ashenwilds. Oldwatch currently occupies combat/ruins, not ash endgame."),
        ("loc_ashen_trail", "Ashen Trail", "§7", "Missing", "WorldService", "Expedition gate, camp, emberwood", "checkpoint", "new", "ash trail kit", "establish checkpoint", "missing", ""),
        ("loc_ember_caves", "Ember Caves", "§7", "Missing", "Nodes", "Starsteel/emberstone/ancient crystal", "tier IV tools", "new", "ember cave kit", "tier IV mine", "missing", ""),
        ("loc_cindered_grove", "Cindered Grove", "§7", "Missing", "Nodes", "Heartwood/emberwood + burnt tree", "nodes", "new", "cinder grove kit", "tier IV chop", "missing", ""),
        ("loc_shattered_basin", "Shattered Basin", "§7", "EventGround at (420,14,2100) near Oldwatch; dungeon gate at z=2820", "EventService", "Basin arena + dungeon approach + T4 fishing", "event; dungeon", "EventGround; DungeonEntrance", "basin kit", "event + dungeon find", "incomplete_content", "Current event pad is Oldwatch-adjacent, not a basin."),
        ("loc_wayfarer", "Wayfarer's Rest", "§2", "Frontier Outpost graybox at z=2560; merchant + landmark", "checkpoint_outpost; merchant_outpost_01", "Refuge dressing; Sella/Orrin staging", "NPCs", "Region.Outpost", "outpost kit", "safe rest", "unpolished", "Keep checkpoint_outpost ID."),
        ("loc_dungeon_exterior", "Hollow Sanctum entrance", "§15", "Sealed Part gate + DungeonEntrance folder", "dungeon_oldwatch_entrance", "Foreshadow sanctum; keep interactable gate", "quest unlock", "Region.DungeonEntrance", "sanctum gate", "discover/enter", "unpolished", ""),
        ("loc_dungeon_interior", "Hollow Sanctum interior", "§15", "7-room Sealed Watch graybox cloned at runtime", "DungeonInterior", "Four bible rooms + miniboss using existing instance", "encounters", "ServerStorage.Templates.Dungeons.FF_DungeonInterior_PH", "dungeon kit", "full run", "conflicting", "Current rooms: entrance, slimes, mixed, boss, reward. Bible: Forgotten Gate, Shattered Halls, Ancient Forge, Guardian Sanctum."),
    ]
    for rec in locations:
        rows.append(gap(
            id=rec[0], display_name=rec[1], bible_section=rec[2], record_type="location",
            current_implementation=rec[3], existing_system_api=rec[4], exact_delta=rec[5],
            dependencies=rec[6], files_studio_location=rec[7], asset_needs=rec[8],
            test=rec[9], status=rec[10], notes=rec[11],
        ))

    routes = [
        ("route_haven_greenveil", "Haven–Greenveil", "Open", "Hub to Softwood path exists", "incomplete_content"),
        ("route_haven_ironridge", "Haven–Ironridge", "Open", "Hub to Copperdeep path exists", "incomplete_content"),
        ("route_greenveil_wayfarer", "Greenveil–outpost", "Early regional milestone", "North paths exist; unlock rule not bible-matched", "incomplete_content"),
        ("route_ironridge_wayfarer", "Ironridge–outpost", "Open", "North connector exists in graybox", "incomplete_content"),
        ("route_wayfarer_ruins", "Outpost–Ruins", "Main story milestone", "Outpost currently sits before dungeon, Oldwatch is southeast of north road", "conflicting"),
        ("route_greenveil_ruins", "Rootbound Passage", "Discover from Ruins side", "shortcut_softwood rope bridge exists; not Rootbound Passage", "missing"),
        ("route_ironridge_ruins", "Repaired Bridge", "Side quest repair", "No broken/repaired Ironridge-Ruins bridge", "missing"),
        ("route_ruins_ashenwilds", "Ancient Seal Gate", "Main story seal", "No Ashenwilds; northern gate is dungeon-related", "missing"),
        ("route_ashenwilds_dungeon", "Ashenwilds–dungeon", "Dungeon intro quest", "Dungeon gate is current north terminus", "incomplete_content"),
    ]
    for rid, name, unlock, current, status in routes:
        rows.append(gap(
            id=rid, display_name=name, bible_section="§2.2", record_type="route",
            current_implementation=current, existing_system_api="WorldService shortcuts/checkpoints",
            exact_delta=f"Implement unlock '{unlock}' on existing routes where possible; add missing shortcuts",
            dependencies="location mapping", files_studio_location="Workspace.World; WorldCatalog",
            asset_needs="gates/signs/bridges", test="walk route; locked explanation", status=status, notes="",
        ))

    # --- NPCs ---
    npcs = [
        ("npc_elara_steward", "Elara Venn", "npc_guide_mara / Mara Venn [PH]", "Guide/main story", "Map role+display; keep npc_guide_mara unless owner approves ID change", "conflicting"),
        ("npc_bram_blacksmith", "Bram Ironhand", "npc_smith_brann / Brann Holt [PH]", "Smith", "Map to existing smith", "conflicting"),
        ("npc_nessa_miner", "Nessa Flint", "npc_miner_tess / Tess Copper [PH]", "Miner", "Map to existing miner", "conflicting"),
        ("npc_tovin_forester", "Tovin Reed", "npc_woodcutter_ash / Ash Rowan [PH]", "Woodcutter", "Map to existing woodcutter", "conflicting"),
        ("npc_mira_angler", "Mira Tide", "npc_fisher_nel / Nel Reed [PH]", "Fisher", "Map to existing fisher", "conflicting"),
        ("npc_rowan_instructor", "Rowan Hale", "npc_warden_rook / Warden Rook [PH] is combat/warden, not training instructor", "Need instructor role", "Add instructor or retarget Rook; do not duplicate smith/guide", "missing"),
        ("npc_lyra_archivist", "Lyra Quill", "npc_archivist_orin / Orin Vale [PH]; merchant is Lira Quill [PH]", "Archivist", "Map archivist; avoid colliding Quill surname with merchant", "conflicting"),
        ("npc_captain_orrin", "Captain Orrin Vale", "npc_scout_sela / Scout Sela [PH] at outpost", "Outpost/dungeon intro", "Need captain role; Sela currently covers outpost scout", "missing"),
        ("npc_pella_merchant", "Pella Moss", "npc_merchant_lira / Lira Quill [PH]", "Merchant", "Map to existing merchant", "conflicting"),
        ("npc_hobb_quartermaster", "Hobb Wren", "BankKiosk_PH only; no NPC id", "Storage", "Add quartermaster NPC bound to storage", "missing"),
        ("npc_sella_outpost", "Sella Thorn", "npc_scout_sela", "Outpost", "Possible map if Orrin is added separately", "conflicting"),
        ("npc_kael_scout", "Kael Ashford", "Not present; missing-initially scout", "Ruins story", "Add Kael; keep absent until Ruins quest", "missing"),
    ]
    for bid, bname, current, role, delta, status in npcs:
        rows.append(gap(
            id=bid, display_name=bname, bible_section="§3 NPCs", record_type="npc",
            current_implementation=current, existing_system_api="NpcService; Npcs; Dialogue",
            exact_delta=delta, dependencies="dialogue rewrite", files_studio_location="Npcs.luau; Dialogue.luau; RuntimeNPCs_PH",
            asset_needs="named NPC rig/outfit/portrait", test="talk + quest giver", status=status,
            notes=f"Role: {role}. Owner has not locked [PH] names.",
        ))
    for aid, aname in [
        ("ambient_haven_guard_a", "Haven Guard A"),
        ("ambient_haven_guard_b", "Haven Guard B"),
        ("ambient_apprentice_smith", "Apprentice Smith"),
        ("ambient_porter", "Porter"),
        ("ambient_dock_worker", "Dock Worker"),
        ("ambient_townsfolk_a", "Townsfolk A"),
        ("ambient_townsfolk_b", "Townsfolk B"),
        ("ambient_traveller", "Traveller"),
        ("ambient_courier", "Courier"),
    ]:
        rows.append(gap(
            id=aid, display_name=aname, bible_section="§3 ambient", record_type="npc",
            current_implementation="4 ambient defs: ambient_town_a/b, ambient_miner, ambient_guard; plus noninteractive crowd Parts",
            existing_system_api="NpcService ambient", exact_delta="Expand to 8-12 reusable ambient variants",
            dependencies="npc rigs", files_studio_location="Npcs.luau; RuntimeNPCs_PH; HubTown crowd",
            asset_needs="ambient outfits", test="idle/talk flavour", status="incomplete_content", notes="",
        ))

    # --- Items: existing mapped + bible missing ---
    existing_items = [
        ("tool_copper_pickaxe", "Copper Pickaxe", "tool_basic_pickaxe Basic Pickaxe", "Keep ID; display may become Basic Pickaxe after name lock", "already_good"),
        ("tool_iron_pickaxe", "Iron Pickaxe", "tool_reinforced_pickaxe Reinforced Pickaxe", "Keep ID; treat as Mining II tool", "incomplete_content"),
        ("tool_copper_axe", "Copper Axe", "tool_basic_axe Basic Axe", "Keep ID", "already_good"),
        ("tool_copper_rod", "Copper Fishing Rod", "tool_basic_rod Basic Fishing Rod", "Keep ID", "already_good"),
        ("tool_smithing_hammer", "Smithing Hammer", "not in bible tool table", "Keep; bible does not require removing it", "already_good"),
        ("ore_copper", "Copper Ore", "mat_copper_ore", "Keep ore_copper; add bible alias in migration map", "already_good"),
        ("ore_iron", "Iron Ore", "mat_iron_ore", "Keep ore_iron", "already_good"),
        ("ingot_copper", "Copper Ingot", "Copper Bar", "Keep ingot_copper; bible says Copper Bar — display alias only", "conflicting"),
        ("ingot_iron", "Iron Ingot", "Iron Bar", "Keep ingot_iron; display alias", "conflicting"),
        ("log_softwood", "Softwood Log", "mat_softwood Softwood", "Keep log_softwood", "already_good"),
        ("log_oak", "Oak Log", "mat_oak_logs Oak Logs", "Keep log_oak", "already_good"),
        ("fish_minnow", "Minnow", "fish_minnow", "Keep", "already_good"),
        ("fish_trout", "Trout", "fish_river_trout River Trout", "Keep fish_trout; display alias", "conflicting"),
        ("fish_golden", "Golden Fish", "not in bible 12; overlaps Golden Perch niche", "Keep collection item; do not also add a duplicate rare without mapping", "conflicting"),
        ("equip_copper_bracelet", "Copper Bracelet", "Adventurer accessory", "Keep; remap to Adventurer bracket", "unpolished"),
        ("equip_copper_ring", "Copper Ring", "Adventurer accessory", "Keep", "unpolished"),
        ("weapon_copper_sword", "Copper Sword", "Adventurer Melee", "Keep; Adventurer bracket", "unpolished"),
        ("weapon_copper_greatsword", "Copper Greatsword", "Adventurer Heavy", "Keep", "unpolished"),
        ("weapon_copper_bow", "Copper Bow", "Adventurer Ranged", "Keep", "unpolished"),
        ("weapon_copper_staff", "Copper Staff", "Adventurer Mage", "Keep", "unpolished"),
        ("armour_copper_helmet", "Copper Helmet", "Adventurer head", "Keep", "unpolished"),
        ("armour_copper_chest", "Copper Chestplate", "Adventurer chest", "Keep", "unpolished"),
        ("armour_copper_legs", "Copper Leggings", "Adventurer legs", "Keep", "unpolished"),
        ("armour_copper_boots", "Copper Boots", "not listed in bible slot list", "Keep Boots; locked/implemented slot", "conflicting"),
        ("unique_frontier_charm", "Frontier Charm", "not a bible relic fragment", "Keep unique; do not delete from live profiles", "already_good"),
        ("quest_watch_seal", "Watch Seal [PH]", "bible uses seal fragments in quest_main_008", "Keep; map to story seals or add fragment IDs without deleting this quest item", "conflicting"),
        ("consumable_healing_salve", "Healing Salve", "cons_small_healing_tonic", "Keep salve; alias tonic", "conflicting"),
    ]
    for iid, name, bible, delta, status in existing_items:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§9-12", record_type="item",
            current_implementation=f"Items.luau present; bible equivalent: {bible}",
            existing_system_api="Items; InventoryService", exact_delta=delta,
            dependencies="icon pipeline", files_studio_location="src/shared/definitions/Items.luau",
            asset_needs="icon + optional world/held model", test="exists; stack; vendor rules",
            status=status, notes="Preserve stable ID.",
        ))

    missing_mats = [
        ("mat_stone", "Stone", "§9", "Mining I"),
        ("mat_coal", "Coal", "§9", "Mining I / refining"),
        ("mat_tin_ore", "Tin Ore", "§9", "Mining II"),
        ("mat_lumen_shard", "Lumen Shard", "§9", "Mining II"),
        ("mat_silver_ore", "Silver Ore", "§9", "Mining III"),
        ("mat_gold_ore", "Gold Ore", "§9", "Mining III"),
        ("mat_azure_crystal", "Azure Crystal", "§9", "Mining III"),
        ("mat_starsteel_ore", "Starsteel Ore", "§9", "Mining IV"),
        ("mat_emberstone", "Emberstone", "§9", "Mining IV"),
        ("mat_ancient_crystal", "Ancient Crystal", "§9", "Mining IV"),
        ("mat_birch_logs", "Birch Logs", "§9", "Wood II"),
        ("mat_hardened_bark", "Hardened Bark", "§9", "Wood II"),
        ("mat_elderwood", "Elderwood", "§9", "Wood III"),
        ("mat_silverwood", "Silverwood", "§9", "Wood III"),
        ("mat_heartwood", "Heartwood", "§9", "Wood IV"),
        ("mat_emberwood", "Emberwood", "§9", "Wood IV"),
        ("mat_slime_gel", "Slime Gel", "§9", "Forest Slime"),
        ("mat_boar_tusk", "Boar Tusk", "§9", "Wild Boar"),
        ("mat_tough_hide", "Tough Hide", "§9", "Wild Boar"),
        ("mat_thorn_fiber", "Thorn Fiber", "§9", "Thornling"),
        ("mat_verdant_essence", "Verdant Essence", "§9", "Thornling"),
        ("mat_wolf_pelt", "Wolf Pelt", "§9", "Wolves"),
        ("mat_wolf_fang", "Wolf Fang", "§9", "Wolves"),
        ("mat_crawler_chitin", "Crawler Chitin", "§9", "Cave Crawler"),
        ("mat_cave_dust", "Cave Dust", "§9", "Cave Crawler"),
        ("mat_scout_token", "Scout Token", "§9", "Bandit Scout"),
        ("mat_worn_supply_pouch", "Worn Supply Pouch", "§9", "Bandit Scout"),
        ("mat_golem_fragment", "Golem Fragment", "§9", "Rock Golem"),
        ("mat_stone_core", "Stone Core", "§9", "Rock Golem"),
        ("mat_ruin_fragment", "Ruin Fragment", "§9", "Ruin Stalker"),
        ("mat_tarnished_token", "Tarnished Token", "§9", "Ruin Stalker"),
        ("mat_sentinel_plate", "Sentinel Plate", "§9", "Ancient Sentinel"),
        ("mat_ancient_dust", "Ancient Dust", "§9", "Ancient Sentinel"),
        ("mat_corrupted_essence", "Corrupted Essence", "§9", "Corrupted Guardian"),
        ("mat_guardian_fragment", "Guardian Fragment", "§6/§9", "Corrupted Guardian drop; named in enemy table, missing from material table"),
        ("mat_wraith_essence", "Wraith Essence", "§6", "Hollow Wraith drop; named in enemy table"),
        ("mat_faded_memory", "Faded Memory", "§9", "Hollow Wraith"),
        ("mat_brute_hide", "Brute Hide", "§9", "Ashen Brute"),
        ("mat_ember_fragment", "Ember Fragment", "§9", "Ashen Brute"),
        ("mat_ember_essence", "Ember Essence", "§9", "Ember Wraith"),
        ("mat_wraith_memory", "Wraith Memory", "§9", "Ember Wraith"),
        ("mat_corrupted_hide", "Corrupted Hide", "§9", "Corrupted Beast"),
        ("mat_beast_claw", "Beast Claw", "§9", "Corrupted Beast"),
        ("mat_champion_mark", "Champion Mark", "§9", "Ancient Champion"),
        ("mat_ancient_alloy_fragment", "Ancient Alloy Fragment", "§9", "Ancient Champion / dungeon"),
        ("mat_guardian_bark", "Guardian Bark", "§9", "Grove Guardian first clear"),
        ("mat_warden_core", "Warden Core", "§9", "Mine Warden first clear"),
        ("mat_keeper_sigil", "Keeper Sigil", "§9", "Ruin Keeper first clear"),
        ("mat_ironridge_sigil", "Ironridge Sigil", "§5", "Mine Warden chance drop"),
        ("mat_grove_sigil", "Grove Sigil", "§4", "Grove Guardian chance drop"),
        ("mat_ancient_core", "Ancient Core", "§6", "Ruin Keeper chance drop"),
        ("mat_mountain_pelt", "Mountain Pelt", "§5", "Mountain Wolf drop"),
        ("mat_colossus_bark", "Colossus Bark", "§9", "Regional boss"),
        ("mat_colossus_core", "Colossus Core", "§9", "Regional boss"),
        ("mat_sanctum_shard", "Sanctum Shard", "§9", "Dungeon"),
        ("mat_guardian_core", "Guardian Core", "§9", "Dungeon boss first clear"),
        ("mat_ancient_alloy", "Ancient Alloy", "§9", "Dungeon crafting"),
        ("mat_relic_fragment", "Relic Fragment", "§9", "Dungeon/exploration"),
        ("mat_copper_bar", "Copper Bar", "§9 refined", "Use existing ingot_copper; do not create second copper bar ID"),
        ("mat_iron_bar", "Iron Bar", "§9 refined", "Use existing ingot_iron"),
        ("mat_tin_component", "Tin Component", "§9 refined", "New"),
        ("mat_silver_bar", "Silver Bar", "§9 refined", "New"),
        ("mat_gold_component", "Gold Component", "§9 refined", "New"),
        ("mat_steel_component", "Steel Component", "§9 refined", "New; bible lists Steel Component without a dedicated ore"),
        ("mat_azure_inlay", "Azure Inlay", "§9 refined", "New"),
        ("mat_starsteel_bar", "Starsteel Bar", "§9 refined", "New"),
        ("mat_emberstone_component", "Emberstone Component", "§9 refined", "New"),
        ("mat_ancient_inlay", "Ancient Inlay", "§9 refined", "New"),
        ("cons_field_ration", "Field Ration", "§9 consumable", "New"),
        ("cons_gathering_snack", "Gathering Snack", "§9 consumable", "New"),
        ("cons_fishing_bait", "Fishing Bait", "§9 consumable", "New"),
        ("cons_advanced_bait", "Advanced Bait", "§9 consumable", "New"),
        ("cons_dungeon_supply", "Dungeon Supply", "§9 consumable", "New"),
    ]
    for iid, name, section, note in missing_mats:
        status = "conflicting" if iid in {"mat_copper_bar", "mat_iron_bar"} else "missing"
        current = "ingot_copper exists" if iid == "mat_copper_bar" else "ingot_iron exists" if iid == "mat_iron_bar" else "absent from Items.luau"
        delta = note if iid in {"mat_copper_bar", "mat_iron_bar"} else f"Add item record; source {note}"
        rows.append(gap(
            id=iid, display_name=name, bible_section=section, record_type="item",
            current_implementation=current, existing_system_api="Items; InventoryService; Loot/Gather/Craft",
            exact_delta=delta, dependencies="nodes/enemies/recipes", files_studio_location="Items.luau",
            asset_needs="icon", test="ID unique; sources resolve", status=status, notes=note,
        ))

    missing_tools = [
        ("tool_steel_pickaxe", "Steel Pickaxe", "Mining III"),
        ("tool_masterwork_pickaxe", "Masterwork Pickaxe", "Mining IV"),
        ("tool_reinforced_axe", "Reinforced Axe", "Wood II"),
        ("tool_steel_axe", "Steel Axe", "Wood III"),
        ("tool_masterwork_axe", "Masterwork Axe", "Wood IV"),
        ("tool_reinforced_rod", "Reinforced Fishing Rod", "Fishing II"),
        ("tool_steel_rod", "Steel Fishing Rod", "Fishing III"),
        ("tool_masterwork_rod", "Masterwork Fishing Rod", "Fishing IV"),
    ]
    for iid, name, note in missing_tools:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§10", record_type="item",
            current_implementation="absent; only copper tools + iron pickaxe exist",
            existing_system_api="Items toolType/minSkillLevel; Gathering/Fishing gates",
            exact_delta=f"Add {note} tool; normalize ingredients to canonical IDs",
            dependencies="refined mats; recipes", files_studio_location="Items.luau; Recipes.luau",
            asset_needs="held tool mesh + icon", test="tier gate + craft", status="missing", notes=note,
        ))
    rows.append(gap(
        id="tool_reinforced_pickaxe", display_name="Reinforced Pickaxe", bible_section="§10", record_type="item",
        current_implementation="tool_iron_pickaxe exists as Mining upgrade",
        existing_system_api="Items; Recipes recipe_iron_pickaxe",
        exact_delta="Alias/map; do not add a second pickaxe ID",
        dependencies="ore_iron/ingot_iron", files_studio_location="Items.luau",
        asset_needs="iron pick mesh", test="unlock at mining 3", status="incomplete_content",
        notes="Bible ingredients 3 Iron Bars + 2 Birch Logs vs current 4 iron ingots + 2 softwood.",
    ))

    fish = [
        ("fish_river_trout", "River Trout", "fish_trout exists"),
        ("fish_common_carp", "Common Carp", "missing"),
        ("fish_silverfin", "Silverfin", "missing"),
        ("fish_golden_perch", "Golden Perch", "missing; fish_golden is a different rare"),
        ("fish_bluegill", "Bluegill", "missing"),
        ("fish_moonfish", "Moonfish", "missing"),
        ("fish_crystal_koi", "Crystal Koi", "missing"),
        ("fish_deepwater_eel", "Deepwater Eel", "missing"),
        ("fish_emberfin", "Emberfin", "missing"),
        ("fish_ancient_sturgeon", "Ancient Sturgeon", "missing"),
        ("fish_starwater", "Starwater Fish", "missing"),
    ]
    for iid, name, current in fish:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§8.3", record_type="item",
            current_implementation=current, existing_system_api="Items; FishingSpots catch tables; collections",
            exact_delta="Add species + journal/collection; map trout ID",
            dependencies="spots; rods", files_studio_location="Items.luau; FishingSpots.luau",
            asset_needs="fish icon", test="catch + journal register",
            status="incomplete_content" if "exists" in current else "missing", notes="",
        ))

    # Gear brackets II-IV generated from existing copper pattern
    brackets = [
        ("frontier", "Frontier", "II"),
        ("veteran", "Veteran", "III"),
        ("relic", "Relic", "IV"),
    ]
    pieces = [
        ("helmet", "Helmet", "Helmet"),
        ("chest", "Chest", "Chest"),
        ("legs", "Legs", "Legs"),
        ("boots", "Boots", "Boots"),
        ("accessory1", "Accessory 1", "Accessory1"),
        ("accessory2", "Accessory 2", "Accessory2"),
        ("sword", "Sword", "Melee"),
        ("greatsword", "Greatsword", "Heavy"),
        ("bow", "Bow", "Ranged"),
        ("staff", "Staff", "Mage"),
    ]
    for bid, bname, tier in brackets:
        for pid, pname, slot in pieces:
            iid = f"gear_{bid}_{pid}"
            rows.append(gap(
                id=iid, display_name=f"{bname} {pname}", bible_section="§12", record_type="item",
                current_implementation="only copper Adventurer set exists",
                existing_system_api="Items; EquipmentSlots; WeaponCategories; Sets",
                exact_delta=f"Add {bname} {pname} using existing slot {slot}; keep rarity independent of bracket",
                dependencies="recipes; materials", files_studio_location="Items.luau; Sets.luau; Recipes.luau",
                asset_needs="icon + appearance", test="equip requirements; stats from existing formula",
                status="missing", notes="Exact stats remain open (bible §24). Boots preserved despite bible omission.",
            ))

    # Nodes / spots
    nodes = [
        ("node_copper_vein_01", "Copper Vein", "present", "already_good"),
        ("node_copper_vein_rare", "Rich Copper Vein", "present variant", "already_good"),
        ("node_iron_vein_01", "Iron Vein", "present; bible gates Mining II / Reinforced Pickaxe", "incomplete_content"),
        ("node_softwood_tree_01", "Softwood Tree / Softwood Sapling", "present", "already_good"),
        ("node_oak_tree_01", "Oak Tree", "present; currently Woodcutting 3, bible Oak is Tier I", "conflicting"),
        ("node_stone_deposit", "Stone Deposit", "missing", "missing"),
        ("node_coal_seam", "Coal Seam", "missing", "missing"),
        ("node_tin_vein", "Tin Vein", "missing", "missing"),
        ("node_lumen_cluster", "Lumen Cluster", "missing", "missing"),
        ("node_silver_vein", "Silver Vein", "missing", "missing"),
        ("node_gold_vein", "Gold Vein", "missing", "missing"),
        ("node_azure_cluster", "Azure Cluster", "missing", "missing"),
        ("node_starsteel_vein", "Starsteel Vein", "missing", "missing"),
        ("node_emberstone_deposit", "Emberstone Deposit", "missing", "missing"),
        ("node_ancient_crystal", "Ancient Crystal node", "missing", "missing"),
        ("node_birch_tree", "Birch Tree", "missing", "missing"),
        ("node_bark_tree", "Hardened Bark Tree", "missing", "missing"),
        ("node_elderwood_tree", "Elderwood Tree", "missing", "missing"),
        ("node_silverwood_tree", "Silverwood Tree", "missing", "missing"),
        ("node_heartwood_tree", "Heartwood Tree", "missing", "missing"),
        ("node_emberwood_tree", "Emberwood Tree", "missing", "missing"),
        ("node_ancient_tree", "Ancient Tree variant", "missing", "missing"),
        ("node_hollow_tree", "Hollow Tree variant", "missing", "missing"),
        ("node_corrupted_tree", "Corrupted Tree variant", "missing", "missing"),
        ("node_blessed_tree", "Blessed Tree variant", "missing", "missing"),
    ]
    for iid, name, current, status in nodes:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§8", record_type="node",
            current_implementation=current, existing_system_api="Nodes; GatheringService; ResourceNodes",
            exact_delta="Keep existing node IDs; add missing families; place on gathering routes",
            dependencies="tools; items", files_studio_location="Nodes.luau; Workspace.World.ResourceNodes",
            asset_needs="node visualFamily mesh", test="tool/level gate; yield; respawn",
            status=status, notes="",
        ))

    spots = [
        ("spot_pond_01", "Quiet Pond", "present T1", "already_good"),
        ("spot_lake_deep_01", "Deep Lake", "present", "already_good"),
        ("spot_haven_dock", "Haven Dock", "missing named bible spot", "missing"),
        ("spot_greenveil_stream", "Greenveil Stream", "missing", "missing"),
        ("spot_silvermere_dock", "Silvermere Dock Pool", "Lanternmere water exists, unnamed as Silvermere", "incomplete_content"),
        ("spot_reed_bank", "Reed Bank", "missing", "missing"),
        ("spot_waterfall_inlet", "Waterfall Inlet", "missing", "missing"),
        ("spot_ironridge_river", "Ironridge River", "missing", "missing"),
        ("spot_island_pool", "Island Pool", "missing", "missing"),
        ("spot_library_pool", "Library Pool", "missing", "missing"),
        ("spot_hollow_depths", "Hollow Depths pool", "missing", "missing"),
        ("spot_ruins_hidden_water", "Hidden Ruins water", "missing", "missing"),
        ("spot_ashen_lake", "Ashen Lake", "missing", "missing"),
        ("spot_basin_inlet", "Basin Inlet", "missing", "missing"),
        ("spot_starwater_pool", "Starwater Pool", "missing", "missing"),
    ]
    for iid, name, current, status in spots:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§8.3", record_type="fishing_spot",
            current_implementation=current, existing_system_api="FishingSpots; FishingService",
            exact_delta="Add named spots and catch tables; keep existing spot IDs",
            dependencies="fish; rods", files_studio_location="FishingSpots.luau; ResourceNodes",
            asset_needs="water/dock visual", test="cast at spot", status=status, notes="",
        ))

    recipes_existing = [
        ("recipe_smelt_copper", "Smelt Copper Ingot", "present; no coal", "recipe_refine_copper", "conflicting"),
        ("recipe_smelt_iron", "Smelt Iron Ingot", "present unlock mining 3; no coal", "recipe_refine_iron", "conflicting"),
        ("recipe_copper_bracelet", "Forge Copper Bracelet", "present", "Adventurer accessory", "already_good"),
        ("recipe_copper_ring", "Forge Copper Ring", "present", "Adventurer accessory", "already_good"),
        ("recipe_iron_pickaxe", "Forge Iron Pickaxe", "present", "maps to reinforced pickaxe", "incomplete_content"),
        ("recipe_copper_axe", "Forge Copper Axe", "present unlock", "basic axe", "already_good"),
        ("recipe_copper_rod", "Forge Copper Rod", "present unlock", "basic rod", "already_good"),
        ("recipe_copper_sword", "Forge Copper Sword", "present", "Adventurer melee", "already_good"),
        ("recipe_copper_greatsword", "Forge Copper Greatsword", "present", "Adventurer heavy", "already_good"),
        ("recipe_copper_bow", "Forge Copper Bow", "present", "Adventurer ranged", "already_good"),
        ("recipe_copper_staff", "Forge Copper Staff", "present", "Adventurer mage", "already_good"),
        ("recipe_copper_helmet", "Forge Copper Helmet", "present", "Adventurer head", "already_good"),
        ("recipe_copper_chest", "Forge Copper Chestplate", "present", "Adventurer chest", "already_good"),
        ("recipe_copper_legs", "Forge Copper Leggings", "present", "Adventurer legs", "already_good"),
        ("recipe_copper_boots", "Forge Copper Boots", "present", "Boots preserved", "already_good"),
    ]
    for iid, name, current, bible, status in recipes_existing:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§11", record_type="recipe",
            current_implementation=current, existing_system_api="Recipes; CraftingService",
            exact_delta=f"Keep ID; reconcile ingredients/unlocks to bible where mapped ({bible})",
            dependencies="items", files_studio_location="Recipes.luau",
            asset_needs="none beyond station", test="craft success/fail", status=status, notes="",
        ))

    recipes_missing = [
        "recipe_refine_tin", "recipe_refine_silver", "recipe_refine_gold", "recipe_refine_azure",
        "recipe_refine_starsteel", "recipe_refine_emberstone", "recipe_refine_ancient", "recipe_refine_ancient_alloy",
        "recipe_steel_component", "recipe_reinforced_axe", "recipe_steel_pickaxe", "recipe_steel_axe",
        "recipe_masterwork_pickaxe", "recipe_masterwork_axe", "recipe_reinforced_rod", "recipe_steel_rod",
        "recipe_masterwork_rod", "recipe_sanctum_ancient_alloy", "recipe_guardian_core_inlay",
        "recipe_relic_warden_chest", "recipe_relic_explorer_accessory", "recipe_colossus_bark_component",
        "recipe_small_healing_tonic", "recipe_field_ration", "recipe_gathering_snack",
        "recipe_fishing_bait", "recipe_advanced_bait", "recipe_dungeon_supply",
    ]
    for iid in recipes_missing:
        rows.append(gap(
            id=iid, display_name=iid.replace("_", " "), bible_section="§11", record_type="recipe",
            current_implementation="absent", existing_system_api="Recipes; CraftingService",
            exact_delta="Add recipe with station, unlock, ingredients, output, XP",
            dependencies="canonical item IDs", files_studio_location="Recipes.luau",
            asset_needs="none", test="unlock + craft", status="missing",
            notes="Steel Component recipe is implied by smithing tier table; bible refine list does not give a steel refine ID.",
        ))
    for bid, bname, _tier in brackets:
        for pid, pname, _slot in pieces:
            iid = f"recipe_{bid}_{pid}"
            rows.append(gap(
                id=iid, display_name=f"Craft {bname} {pname}", bible_section="§11-12", record_type="recipe",
                current_implementation="absent", existing_system_api="Recipes; CraftingService",
                exact_delta="Add bracket recipe; quantities proposed until balance lock",
                dependencies=f"gear_{bid}_{pid}", files_studio_location="Recipes.luau",
                asset_needs="none", test="craft + equip", status="missing", notes="Bible §24 leaves exact variants/stats open.",
            ))

    # Enemies
    enemies = [
        ("mob_forest_slime", "Forest Slime", "enemy_slime_basic Slime", "Map; add gel drop", "conflicting"),
        ("mob_wild_boar", "Wild Boar", "enemy_wildlife_basic Wild Boar", "Map; add tusk/hide", "incomplete_content"),
        ("mob_thornling", "Thornling", "absent", "Add using existing AI family", "missing"),
        ("mob_forest_wolf", "Forest Wolf", "absent", "Add pack identity", "missing"),
        ("mob_cave_crawler", "Cave Crawler", "absent; mines currently spawn slimes", "Add mine enemy", "missing"),
        ("mob_mountain_wolf", "Mountain Wolf", "absent", "Add wolf variant", "missing"),
        ("mob_bandit_scout", "Bandit Scout", "enemy_bandit_basic Bandit", "Map; ranged wind-up if supported", "incomplete_content"),
        ("mob_rock_golem", "Rock Golem", "absent", "Add heavy guardian", "missing"),
        ("mob_ruin_stalker", "Ruin Stalker", "absent; Oldwatch uses bandits", "Add", "missing"),
        ("mob_ancient_sentinel", "Ancient Sentinel", "absent", "Add", "missing"),
        ("mob_corrupted_guardian", "Corrupted Guardian", "absent", "Add", "missing"),
        ("mob_hollow_wraith", "Hollow Wraith", "absent", "Add", "missing"),
        ("mob_ashen_brute", "Ashen Brute", "absent", "Add after Ashenwilds exists", "missing"),
        ("mob_ember_wraith", "Ember Wraith", "absent", "Add", "missing"),
        ("mob_corrupted_beast", "Corrupted Beast", "absent", "Add", "missing"),
        ("mob_ancient_champion", "Ancient Champion", "absent; bible allows as Ashen elite", "Add; do not also invent a fifth elite", "missing"),
        ("mob_grove_guardian", "Grove Guardian", "absent; enemy_slime_elite is current elite", "Add regional elite; keep slime elite only if still needed", "missing"),
        ("mob_mine_warden", "Mine Warden", "absent", "Add", "missing"),
        ("mob_ruin_keeper", "Ruin Keeper", "absent", "Add", "missing"),
        ("mob_blightwood_colossus", "Blightwood Colossus", "boss_lock_surge Lock Surge Warden [PH]", "Recontent event boss; keep event framework", "conflicting"),
        ("mob_sanctum_sentinel", "Sanctum Sentinel", "enemy_dungeon_slime Watch Slime [PH]", "Recontent dungeon trash", "conflicting"),
        ("mob_corrupted_acolyte", "Corrupted Acolyte", "absent; dungeon uses bandit/boar", "Add ranged dungeon enemy", "missing"),
        ("mob_hollow_stalker", "Hollow Stalker", "enemy_dungeon_bandit Watch Raider [PH]", "Recontent", "conflicting"),
        ("mob_ancient_defender", "Ancient Defender", "enemy_dungeon_boar Watch Boar [PH]", "Recontent", "conflicting"),
        ("mob_sanctum_warden", "Sanctum Warden", "absent miniboss", "Add miniboss using Boss/Encounter framework", "missing"),
        ("mob_hollow_guardian", "The Hollow Guardian", "boss_bound_warden The Bound Warden [PH]", "Recontent final boss; keep telegraph framework", "conflicting"),
        ("enemy_slime_elite", "Elite Slime", "present", "Preserve until bible elite roster is live; then decide retirement", "already_good"),
        ("enemy_event_raider", "Muster Raider [PH]", "present", "Keep if Frontier Muster remains; bible lists Colossus as the regional event boss", "conflicting"),
    ]
    for iid, name, current, delta, status in enemies:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§13-15", record_type="enemy",
            current_implementation=current, existing_system_api="Enemies; EnemyService; LootTables; Bosses",
            exact_delta=delta, dependencies="loot items; spawn folders",
            files_studio_location="Enemies.luau; LootTables.luau; EnemySpawns",
            asset_needs="rig/anims/silhouette", test="spawn; kill; loot; elite first-clear",
            status=status, notes="Preserve existing IDs; add aliases.",
        ))

    # Quests — existing
    existing_quests = [
        ("quest_main_arrival", "A Town That Remembers", "maps toward quest_main_001 A New Arrival", "conflicting"),
        ("quest_intro_first_ore", "First Strike", "maps toward mining intro / quest_main_004 fragments", "conflicting"),
        ("quest_main_first_craft", "Heat and Hammer", "maps toward smithing intro", "conflicting"),
        ("quest_main_skill_tour", "Four Roads Out", "maps toward first wilderness tour", "conflicting"),
        ("quest_main_missing_patrol", "The Missing Patrol", "no direct bible title; keep ID", "conflicting"),
        ("quest_main_recover_seals", "Seals in the Deep", "maps toward seal/story recovery", "conflicting"),
        ("quest_main_sealed_gate", "The Cracked Ward", "maps toward gate/story", "conflicting"),
        ("quest_main_resolution", "What the Gate Remembers", "current arc end; bible ends at Hollow Sanctum", "conflicting"),
        ("quest_dungeon_intro", "The Sealed Gate", "maps toward quest_dungeon_001", "conflicting"),
        ("quest_side_slime_sweep", "Plaza Nuisance", "not in bible 8 sides", "already_good"),
        ("quest_side_boar_trouble", "East Branch Boars", "not in bible 8 sides", "already_good"),
        ("quest_side_bandit_watch", "Broken Wall Bandits", "not in bible 8 sides", "already_good"),
        ("quest_side_copper_samples", "Camp Samples", "overlaps quest_mining_001", "conflicting"),
        ("quest_side_softwood_timber", "Marked Loop Timber", "overlaps quest_wood_001", "conflicting"),
        ("quest_side_lantern_catch", "Pier Catch", "overlaps quest_fish_001", "conflicting"),
        ("quest_side_bracelet_commission", "A Useful Circle", "overlaps smithing intro", "conflicting"),
        ("quest_side_overlook", "Four Trails at Once", "exploration side; keep", "already_good"),
        ("quest_side_journal_circuit", "Pages the Town Misplaced", "lore side; keep", "already_good"),
        ("quest_side_orin_lore", "Locks, Not Decorations", "lore side; keep", "already_good"),
        ("quest_side_outpost_delivery", "Ingot for the Outpost", "keep", "already_good"),
        ("quest_side_stand_together", "Stand Together", "party side; keep", "already_good"),
        ("quest_side_dungeon_interior", "Beyond the Seal", "maps toward dungeon quests", "conflicting"),
        ("quest_repeat_frontier_muster", "Frontier Muster", "repeatable event; bible commissions differ", "incomplete_content"),
    ]
    for iid, name, note, status in existing_quests:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§16", record_type="quest",
            current_implementation="present in Quests.luau", existing_system_api="QuestService; Dialogue; Journal",
            exact_delta="Preserve ID and completion state; retitle/retarget only with migration map",
            dependencies="NPC/item IDs", files_studio_location="Quests.luau; Dialogue.luau",
            asset_needs="journal/dialogue polish later", test="accept/progress/turn-in/rejoin",
            status=status, notes=note,
        ))

    bible_quests = [
        ("quest_main_001", "A New Arrival"), ("quest_main_002", "First Steps Beyond the Gate"),
        ("quest_main_003", "The Missing Supply Cart"), ("quest_main_004", "A Mountain of Trouble"),
        ("quest_main_005", "The Old Mine"), ("quest_main_006", "Echoes in Stone"),
        ("quest_main_007", "The Lost Expedition"), ("quest_main_008", "The Northern Passage"),
        ("quest_main_009", "Ashes on the Wind"), ("quest_main_010", "The Hollow Sanctum"),
        ("quest_mining_001", "Copper Samples"), ("quest_mining_002", "Iron and Tin"),
        ("quest_mining_003", "Crystal Survey"), ("quest_mining_004", "Master Mineralist"),
        ("quest_wood_001", "First Timber"), ("quest_wood_002", "Deepwood Survey"),
        ("quest_wood_003", "Ancient Grove"), ("quest_wood_004", "Cindered Specimens"),
        ("quest_fish_001", "First Catch"), ("quest_fish_002", "Silvermere Collection"),
        ("quest_fish_003", "Waters Below"), ("quest_fish_004", "Ashen Waters"),
        ("quest_smith_001", "First Refining"), ("quest_smith_002", "Stronger Components"),
        ("quest_smith_003", "Advanced Alloy"), ("quest_smith_004", "Masterwork"),
        ("quest_combat_001", "Training Yard"), ("quest_combat_002", "Frontier Threats"),
        ("quest_combat_003", "Guardians of the Past"), ("quest_combat_004", "Ashenwilds Veteran"),
        ("quest_side_001", "The Hollow Tree"), ("quest_side_002", "The Angler's Request"),
        ("quest_side_003", "A Miner's Ledger"), ("quest_side_004", "The Broken Bridge"),
        ("quest_side_005", "The Forgotten Inscription"), ("quest_side_006", "The Sealed Chamber"),
        ("quest_side_007", "Expedition Supplies"), ("quest_side_008", "The Colossus Warning"),
        ("quest_dungeon_001", "Beneath the Ashenwilds"), ("quest_dungeon_002", "The Ancient Forge"),
        ("quest_dungeon_003", "Guardian of the Seal"),
    ]
    for iid, name in bible_quests:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§16", record_type="quest",
            current_implementation="bible ID not present; similar beats exist under Phase 4 IDs",
            existing_system_api="QuestService",
            exact_delta="Do not insert duplicate parallel main arc. Map to existing IDs or add as new skill/side IDs after mapping",
            dependencies="CONTENT_MIGRATION_MAP", files_studio_location="Quests.luau",
            asset_needs="none for data", test="chain from synthetic profile",
            status="conflicting" if iid.startswith("quest_main_") or iid.startswith("quest_dungeon_") else "missing",
            notes="Bible v0.1 IDs are proposed.",
        ))

    commissions = [
        ("commission_wood_bundle", "Gather common wood bundle", "contract_chop_softwood_8 / daily oak"),
        ("commission_ore_bundle", "Gather ore bundle", "contract_mine_copper_10 / daily iron"),
        ("commission_fish_delivery", "Deliver requested fish", "contract_catch_minnow_6 / daily trout"),
        ("commission_refine", "Refine bars/components", "contract_smelt_copper_5"),
        ("commission_enemy_family", "Defeat specified enemy family", "contract_defeat_slime_5 / daily bandit"),
        ("commission_elite", "Defeat regional elite", "contract_weekly_elite_1 uses slime elite"),
        ("commission_landmark", "Discover landmark", "no contract; discoveries exist"),
        ("commission_event", "Complete regional event", "quest_repeat_frontier_muster"),
        ("commission_dungeon", "Complete dungeon run", "dungeon quests"),
        ("commission_mixed_bundle", "Deliver mixed material bundle", "missing"),
    ]
    for iid, name, current in commissions:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§16 commissions", record_type="commission",
            current_implementation=current, existing_system_api="ContractService; Contracts; QuestService repeatable",
            exact_delta="Add 10 templates using existing contract/repeatable framework; no attendance penalty",
            dependencies="items/enemies/events", files_studio_location="Contracts.luau; Quests.luau",
            asset_needs="board UI later", test="accept/complete/abandon/refresh",
            status="incomplete_content" if "missing" not in current else "missing", notes="",
        ))

    discoveries = [
        ("collect_haven_old_tree", "Old Frontier Tree", "landmark_hub_beacon is current hub landmark"),
        ("collect_greenveil_camp", "Abandoned Woodland Camp", "missing; softwood cart not authored"),
        ("collect_greenveil_shrine", "Rootbound Shrine", "missing"),
        ("collect_silvermere_marker", "Silvermere Fishing Marker", "landmark_lantern_pier exists"),
        ("collect_ironridge_ledger", "Old Mine Ledger", "journal_copperdeep_1 exists"),
        ("collect_ironridge_overlook", "Upper Ridge Survey Point", "secret_region_overlook exists as region overlook"),
        ("collect_ironridge_vein", "Deep Veins Crystal Chamber", "landmark_copper_shaft exists"),
        ("collect_ruins_causeway", "Broken Causeway Inscription", "journal_oldwatch_1 / landmark_oldwatch_tower"),
        ("collect_ruins_library", "Forgotten Library Archive", "missing"),
        ("collect_ruins_temple", "Sunken Temple Seal", "collect_oldwatch_seal exists"),
        ("collect_ashen_expedition", "Lost Expedition Camp", "missing"),
        ("collect_ashen_basin", "Shattered Basin Monument", "missing"),
    ]
    for iid, name, current in discoveries:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§17", record_type="collectible",
            current_implementation=current, existing_system_api="WorldCatalog discoveries; WorldService",
            exact_delta="Map to existing discovery IDs where equivalent; add missing landmarks",
            dependencies="world placement", files_studio_location="WorldCatalog.luau; Workspace.World.Discoverables",
            asset_needs="authored marker prop", test="discover once; journal; persist",
            status="incomplete_content" if "exist" in current or "current" in current else "missing",
            notes="Existing discovery IDs must be preserved for live profiles.",
        ))

    lore = [
        ("lore_sanctum_purpose", "Hollow Sanctum original purpose"),
        ("lore_ancient_seal", "Ancient seal"),
        ("lore_first_settlement", "First frontier settlement"),
        ("lore_lost_expedition", "Lost expedition"),
        ("lore_ashen_transformation", "Ashenwilds transformation"),
        ("lore_regional_guardian", "Regional guardian"),
        ("lore_ruins_dungeon_link", "Ruins connection to dungeon"),
        ("lore_old_outpost", "Old outpost"),
    ]
    for iid, name in lore:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§17 lore", record_type="lore",
            current_implementation="Phase 4 journal pages exist under old IDs; bible lore set not authored",
            existing_system_api="WorldCatalog journal discoveries; Dialogue lore strings",
            exact_delta="Author 8-12 short optional entries; reuse journal discovery pipeline",
            dependencies="locations", files_studio_location="WorldCatalog.luau; Quests.luau lore fields",
            asset_needs="journal prop/icon", test="discover; does not gate story", status="missing", notes="",
        ))

    achievements = [
        "ach_first_steps", "ach_into_the_mountains", "ach_echoes_of_the_past", "ach_beyond_the_frontier",
        "ach_cartographer", "ach_hidden_places", "ach_novice_miner", "ach_master_mineralist",
        "ach_forester", "ach_master_forester", "ach_first_catch", "ach_master_angler",
        "ach_skilled_smith", "ach_master_smith", "ach_first_victory", "ach_frontier_defender",
        "ach_guardians_challenge", "ach_colossus_challenger", "ach_bestiary_beginner", "ach_bestiary_keeper",
        "ach_into_the_sanctum", "ach_forge_restored", "ach_seal_guardian", "ach_first_expedition",
        "ach_relic_seeker", "ach_repeat_explorer", "ach_first_refinement", "ach_first_craft",
        "ach_frontier_merchant", "ach_helpful_adventurer", "ach_party_of_explorers",
    ]
    for iid in achievements:
        rows.append(gap(
            id=iid, display_name=iid.replace("ach_", "").replace("_", " ").title(),
            bible_section="§17 achievements", record_type="achievement",
            current_implementation="profile.achievements table exists; no achievement definitions or grant service",
            existing_system_api="ProfileDefaults.achievements; Social inspect count",
            exact_delta="Add server-verifiable achievement catalogue and grants; titles cosmetic only",
            dependencies="quest/skill/enemy/dungeon events", files_studio_location="new shared definitions + Progression or dedicated grant path",
            asset_needs="achievement icons", test="grant once; persist; no client grant",
            status="missing", notes="25-35 target; this list is the named bible set.",
        ))

    # UI
    ui = [
        ("ui_hud", "Always-visible HUD", "FF_HUD present", "unpolished"),
        ("ui_hotbar", "Hotbar/equipped tool", "FF_Hotbar present; temp icons", "unpolished"),
        ("ui_loading", "Loading/main menu", "FF_LoadState text only; no main menu", "incomplete_content"),
        ("ui_tutorial", "First-time tutorial", "quest arrival + controls hint; no dedicated tutorial flow", "incomplete_content"),
        ("ui_inventory", "Inventory", "FF_Inventory present", "unpolished"),
        ("ui_equipment", "Equipment", "inside inventory/loadouts; no dedicated polished loadout screen", "unpolished"),
        ("ui_skills", "Skill overview", "FF_Skills present", "unpolished"),
        ("ui_crafting", "Smithing/refining", "FF_Crafting present", "unpolished"),
        ("ui_merchant", "Merchant buy/sell", "FF_Merchant present", "unpolished"),
        ("ui_storage", "Storage", "missing", "missing"),
        ("ui_journal", "Quest journal", "FF_QuestJournal present", "unpolished"),
        ("ui_map", "World map", "FF_WorldNav compass+list map", "unpolished"),
        ("ui_fishing_journal", "Fishing journal", "collection exists in profile; no dedicated journal screen", "missing"),
        ("ui_bestiary", "Bestiary", "missing", "missing"),
        ("ui_collections", "Collection/landmark journal", "discoveries stored; no collection screen", "missing"),
        ("ui_achievements", "Achievements", "missing", "missing"),
        ("ui_profile", "Player profile", "FF_Social inspect", "unpolished"),
        ("ui_party", "Party panel", "FF_Party present", "unpolished"),
        ("ui_group_finder", "Group finder", "missing", "missing"),
        ("ui_trade", "Direct trade", "missing; owner deferred", "blocked"),
        ("ui_marketplace", "Marketplace", "missing; owner deferred", "blocked"),
        ("ui_dungeon_ready", "Dungeon entry/ready check", "FF_DungeonEvent present", "unpolished"),
        ("ui_settings", "Settings", "partial settings in profile; no dedicated settings screen found", "missing"),
        ("ui_toasts", "Notifications/reward toasts", "FeedbackToast / LootNotify", "unpolished"),
        ("ui_death", "Death/respawn feedback", "respawn timers exist; presentation thin", "unpolished"),
        ("ui_event", "Event announcement and contribution", "FF_DungeonEvent banner", "unpolished"),
        ("ui_dialogue", "Dialogue", "FF_Dialogue present", "unpolished"),
        ("ui_interaction", "Interaction prompt", "FF_Interaction present", "unpolished"),
        ("ui_fishing_reel", "Fishing reel prompt", "FF_Fishing present", "unpolished"),
        ("ui_combat_pad", "Mobile combat pad", "FF_CombatPad present", "unpolished"),
    ]
    for iid, name, current, status in ui:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§20", record_type="ui",
            current_implementation=current, existing_system_api="client UI controllers",
            exact_delta="Prompt 3 visual system; add missing screens after data exists",
            dependencies="Theme; content data", files_studio_location="src/client/UI; PlayerGui FF_*",
            asset_needs="UI art/icons", test="open/close; empty/error; desktop Prompt 0 HUD capture",
            status=status, notes="",
        ))

    events = [
        ("event_blightwood_colossus", "Blightwood Colossus", "event_lock_surge + boss_lock_surge", "conflicting"),
        ("event_frontier_muster", "Frontier Muster [PH]", "present waves event; not named in bible", "already_good"),
        ("dungeon_hollow_sanctum", "Hollow Sanctum", "dungeon_sealed_watch", "conflicting"),
        ("dungeon_sealed_watch", "The Sealed Watch [PH]", "present", "already_good"),
    ]
    for iid, name, current, status in events:
        rows.append(gap(
            id=iid, display_name=name, bible_section="§14-15", record_type="event_or_dungeon",
            current_implementation=current, existing_system_api="EventService; DungeonService",
            exact_delta="Reconcile names/rewards; keep frameworks",
            dependencies="quests; bosses", files_studio_location="Events.luau; Dungeons.luau",
            asset_needs="arena/dungeon/boss", test="announce/run/reward", status=status, notes="",
        ))

    return rows


def build_asset_rows() -> list[dict]:
    families = [
        ("AST-HUB-KIT", "architecture", "loc_hub", "Haven modular town kit", "ServerStorage.Templates.Kits.Hub Parts", "create_in_studio_or_source_kit", "Search: stylized medieval village modular kit timber slate roof; reject mismatched packs", "not_sourced", "Prompt 2", "PH-HUB-KIT", "needed"),
        ("AST-HUB-BUILDINGS", "architecture", "loc_haven_*", "Haven district buildings", "Blacksmith_PH / MerchantHall_PH / kiosks", "assemble_modular", "Dress existing shells; do not reset hub", "placeholder", "Prompt 2", "PH-HUB-BUILDINGS", "needed"),
        ("AST-FOREST-KIT", "foliage", "loc_greenveil", "Greenveil tree/fern/rock kit", "Part trees NatureDress_PH", "source_or_original_kit", "Search: stylized oak birch forest kit low poly no scripts; reject voxel glow packs", "candidates_rejected_first_pass", "Prompt 2", "PH-WOOD-DRESS", "needed"),
        ("AST-MINE-KIT", "architecture", "loc_ironridge", "Ironridge mine/mountain kit", "Mineshaft_PH slate Parts", "assemble_modular", "Search: stylized mine supports carts rails lanterns", "not_sourced", "Prompt 2", "PH-MINE-DRESS", "needed"),
        ("AST-RUINS-KIT", "architecture", "loc_ruins", "Forgotten Ruins kit", "Oldwatch Part walls", "assemble_modular", "Search: stylized ancient ruin modular walls arches statues", "not_sourced", "Prompt 2", "PH-COMBAT-DRESS", "needed"),
        ("AST-ASH-KIT", "environment", "loc_ashenwilds", "Ashenwilds kit", "absent", "create_or_source", "Search: scorched trees ash ground expedition camp; avoid lava neon", "not_sourced", "Prompt 2", "PH-NORTH-DRESS", "needed"),
        ("AST-DUNGEON-KIT", "architecture", "dungeon_hollow_sanctum", "Sanctum modular kit", "Kits.Dungeon Parts", "assemble_modular", "Reuse dungeon lifecycle; replace Part kit", "placeholder", "Prompt 2", "PH-DUNGEON-KIT", "needed"),
        ("AST-NPC-RIGS", "character", "npc_*", "Named/ambient NPC family", "Runtime Part mannequins", "source_or_original_r15", "R15 compatible stylized outfits; inspect scripts", "not_sourced", "Prompt 2", "PH-NPC-NAMED-RIGS", "needed"),
        ("AST-ENEMY-RIGS", "creature", "mob_*", "Enemy/elite/boss family", "procedural Parts", "source_or_original", "Readable silhouettes; shared rigs", "not_sourced", "Prompt 2", "PH-ENEMY-SLIME", "needed"),
        ("AST-TOOLS", "item", "tool_*", "Gathering tools 12", "CopperPickaxe_PH Parts", "original_or_source", "Held models with correct grip", "placeholder", "Prompt 2", "PH-PICK-COPPER", "needed"),
        ("AST-WEAPONS", "item", "weapon_* / gear_*", "Four weapon families x four brackets", "procedural copper sword", "original_or_source", "Match Melee/Heavy/Ranged/Mage", "placeholder", "Prompt 2", "PH-WPN-SWORD", "needed"),
        ("AST-ICONS", "ui", "icon_*", "Item/skill/quest icon family", "missing; hotbar uses temp glyphs", "generate_original", "One camera/padding/background family", "not_created", "Prompt 3", "PH-ICON-TOOLS", "needed"),
        ("AST-UI-SYSTEM", "ui", "ui_*", "MMO UI component art", "code-built Theme slate/gold/teal", "original_ui", "No glassmorphism; crafted frames", "placeholder", "Prompt 3", "PH-UI-SKILLS", "needed"),
        ("AST-ANIM-PLAYER", "animation", "player", "Player locomotion/gather/combat", "default Roblox + missing gather swings", "source_or_generate", "R15; check ownership", "not_sourced", "Prompt 2/3", "PH-ANIM-MINE", "needed"),
        ("AST-VFX", "vfx", "vfx_*", "Restrained feedback VFX", "HitSpark_PH / Telegraph_PH Parts", "original", "Material-specific; mobile tier", "placeholder", "Prompt 3", "PH-VFX-MINE-HIT", "needed"),
        ("AST-AUDIO", "audio", "sfx_*", "UI/world/combat audio", "0 Sounds in Workspace", "source_licensed_or_original", "No ripped OSRS/SkyBlock audio", "not_sourced", "Prompt 3", "PH-SFX-WORLD-BEDS", "needed"),
        ("AST-NODES", "prop", "node_*", "Resource node models", "CopperVein_PH etc.", "original_or_kit", "Readable at camera distance", "placeholder", "Prompt 2", "PH-COPPER-VEIN", "needed"),
        ("AST-LANDMARKS", "landmark", "collect_*", "12 landmark discoveries", "cyan marker cubes", "original", "Hero silhouettes", "placeholder", "Prompt 2", "PH-DISCOVERABLES", "needed"),
    ]
    rows = []
    for rec in families:
        rows.append(asset(
            delta_id=rec[0], family=rec[1], bible_or_content_id=rec[2], display_name=rec[3],
            current_asset=rec[4], strategy=rec[5], search_or_create_brief=rec[6],
            rights_status=rec[7], prompt_owner=rec[8], polish_id=rec[9], status=rec[10],
        ))
    return rows


def write_csv(path: Path, fields: list[str], rows: list[dict]) -> None:
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def main() -> None:
    gap_rows = build_gap_rows()
    asset_rows = build_asset_rows()
    write_csv(ROOT / "CONTENT_GAP_MATRIX.csv", GAP_FIELDS, gap_rows)
    write_csv(ROOT / "CONTENT_ASSET_DELTA_REGISTER.csv", ASSET_FIELDS, asset_rows)
    print(f"Wrote {len(gap_rows)} gap rows and {len(asset_rows)} asset rows")


if __name__ == "__main__":
    main()
