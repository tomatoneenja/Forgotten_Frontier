# POLISH_UPDATE — Forgotten Frontier

Living backlog of every placeholder / missing mesh, icon, animation, VFX, SFX, and UI art.
**Agents must add or update a row here whenever they introduce or leave a placeholder / nonexistent visual, animation, UI, VFX, or sound** (see `AGENTS.md`).

Where `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` or `docs/production/Forgotten_Frontier_MVP_Content_Expansion_Prompt_Pack_v3.md` name `POLISH_BACKLOG.md`, keep this file as the living tracker. Prompt 0 also wrote `POLISH_BACKLOG.md` as the expansion-pack inventory; new placeholders still require a row here in the same task.

| ID | Category | Current state | Intended final | Location/key | Linked system | Priority | Status |
|----|----------|---------------|----------------|--------------|---------------|----------|--------|
| PH-BASEPLATE | World | Hidden graybox plate | Hub/region ground | Workspace.Baseplate | Phase 3 world | P2 | Open |
| PH-AMBIENCE-AUDIO | Audio | Seven `Workspace.World.Ambience` Parts exist with zero AudioPlayer/Sound descendants; live place has 0 AudioPlayers | Region ambience beds | Workspace.World.Ambience | World presentation | P2 | Open |
| PH-SPAWN | World | Placeholder plaza spawn reseated to `(0, 18.2, -70)` on the route-revision Haven ground | Hub spawn plaza | Workspace.SpawnLocation | Phase 3 world | P2 | Open |
| PH-TERRAIN | World | Prompt 1 geological voxel terrain: taller hills, ranges, ravines, and basins. Cliffs and some cuts remain faceted and undressed. | Authored terrain | Workspace.Terrain | Prompt 1 world | P2 | Open |
| PH-CROWNPIRE | World | Crownspire is voxel terrain only: a chain of snowcapped peaks, cols and open valleys. Owner asked for no summit path, foliage or dressing. | Terrain-only snowcapped range | Workspace.Terrain | Crownspire | P2 | Owner review; do not dress or add a summit path |
| PH-GATE1-WATER | World | Prompt 1 water: Haven cove, Silvermere, streams, Ironridge valley river, library pool, Ashen basin. Silvermere cliff waterfall is voxel terrain water. Shores remain graybox; fishing discs remain placeholders. | Authored lake, stream, waterfall, and basin shores | Workspace.Terrain | Prompt 1 world | P2 | Open |
| PH-WATERFALL-SPLASH | VFX | Placeholder spray and mist at the Silvermere waterfall plunge. Built-in smoke particles, no approved splash texture, no mobile quality tier yet. | Authored waterfall splash, mist, and impact foam | Workspace.World.Ambience.WaterfallSplash_PH | Prompt 1 world | P2 | Open |
| PH-GATE1-BOUNDS | World | Invisible collision bound Parts, including extra segments required by the 2048 size cap | Invisible world edge with no visible wall | Workspace.World.Boundaries | Gate 1 world | P2 | Open |
| PH-HUB-KIT | World | Original Part modules in `FF_Prompt2_Haven`; `FF_Art` kept as a temporary study | Fantasy town kit | ServerStorage.Templates.Kits.FF_Prompt2_Haven | Prompt 2 world | P1 | Open |
| PH-HUB-BUILDINGS | World | Compact Haven built from original Part wall, roof, door, and window modules | Varied Haven neighbourhood buildings | Workspace.World.Art.Haven | Prompt 2 world | P1 | Open |
| PH-HAVEN-CITYWALL | World | Part-built city wall, corner towers, and west and east road gates | Approved final Haven enclosure meshes | Workspace.World.Art.Haven.CityWall | Prompt B | P1 | Draft built; awaiting owner review |
| PH-HUB-BEACON | World | Generated standing-stone `HavenMonument`; hidden `TownBeacon_PH` kept for queries | Approved magical plaza landmark | Workspace.World.Art.Haven.Plaza.HavenMonument | Prompt 2 world | P1 | Open |
| PH-HUB-SIGNS | World | Part signs | Readable wayfinding | Workspace.World.Hub.Sign_* | Phase 3 world | P1 | Open |
| PH-BANK-KIOSK | World | Storage interact kiosk PLACEHOLDER (`BankKioskTalk_PH`) | Bank building | Workspace.World.Hub.BankKiosk_PH | Economy | P2 | Open |
| PH-MARKET-KIOSK | World | Marketplace interact kiosk PLACEHOLDER (`MarketKioskTalk_PH`) | Marketplace kiosk | Workspace.World.Hub.MarketKiosk_PH | Economy | P2 | Open |
| PH-SUBAREA-SOFTWOOD | World | Greenveil draft oak, pine, fern, and boulder meshes across Outerwood, Deepwood, and Ancient Grove | Softwood Verge art | Workspace.World.Art.Greenveil | Prompt 2 world | P1 | Open |
| PH-SUBAREA-LANTERN | World | Silvermere reeds, shore rocks, shore oaks, and a Part jetty; fishing discs remain | Lanternmere art | Workspace.World.Art.Greenveil.Silvermere | Prompt 2 world | P1 | Open |
| PH-SUBAREA-COPPER | World | Ironridge pines, boulders, Part mine braces and rails | Copperdeep art | Workspace.World.Art.Ironridge | Prompt 2 world | P1 | Open |
| PH-SUBAREA-OLDWATCH | World | Draft ruin columns, arches, and Part walls at causeway, temple, library, and depths | Oldwatch Ruins art | Workspace.World.Art.Ruins | Prompt 2 world | P1 | Open |
| PH-OUTPOST | World | Wayfarer draft tents, pines, crates, barrels, and one lantern | Frontier outpost | Workspace.World.Art.Wayfarer | Prompt 2 world | P1 | Open |
| PH-DUNGEON-GATE | World | Sanctum arch, columns, Part walls, and draft neon braziers | Dungeon exterior | Workspace.World.Art.SanctumApproach | Prompt 2 world | P1 | Open |
| PH-CHECKPOINTS | World | Slate pads | Checkpoint shrines | Workspace.World.Checkpoints | Exploration | P1 | Open |
| PH-DISCOVERABLES | World | Limestone stones | Landmarks/journals/chests/collectibles | Workspace.World.Discoverables | Exploration | P1 | Open |
| PH-SHORTCUT-GATES | World | Colliding gate Parts | Physical shortcut art | Workspace.World.Region.ShortcutGate_* | Exploration | P1 | Open |
| PH-UI-COMPASS-MAP | UI | Code-built compass + map | Polished compass/discovered map | FF_WorldNav | Exploration | P1 | Open |
| PH-SFX-WORLD-BEDS | Audio | Silent/missing | Hub + subarea ambience | World audio | Phase 3 world | P2 | Open |
| PH-VFX-HUB-BEACON | VFX | Part beacon only | Landmark VFX | TownBeacon_PH | Phase 3 world | P2 | Open |
| PH-TEST-FLOOR | World | Placeholder | Remove | Development.Blockout.TestFloor | Dev fixture | P3 | Open |
| PH-TEST-DUMMY | World | Placeholder | Real NPC/enemy | Workspace.World.Hub.TrainingYard.TestDummy | Combat | P1 | Open |
| PH-INTERACT-MARKER | World | Placeholder | Authored interactable | Workspace.World.NPCs.InteractionMarker | Interaction | P2 | Open |
| PH-COPPER-VEIN | Node | Placeholder mesh | Stylized copper rock cluster | CopperVein_PH | Mining | P0 | Open |
| PH-IRON-VEIN | Node | Placeholder / missing art | Iron ore cluster | node_iron_vein_01 | Mining | P0 | Open |
| PH-RARE-COPPER | Node | Placeholder / missing | Rich copper vein | node_copper_vein_rare | Mining | P1 | Open |
| PH-FORGE | Station | Placeholder | Fantasy forge+anvil | ForgeAnvil_PH | Smithing | P0 | Open |
| PH-FURNACE | Station | Missing | Furnace prop | StationType Furnace | Smithing | P1 | Open |
| PH-PICK-COPPER | Tool | Placeholder Tool | Authored pickaxe | CopperPickaxe_PH / tool_copper_pickaxe | Mining | P0 | Open |
| PH-PICK-IRON | Tool | Missing mesh | Iron pickaxe | tool_iron_pickaxe | Mining | P1 | Open |
| PH-AXE-COPPER | Tool | Missing mesh | Copper axe | tool_copper_axe | Woodcutting | P0 | Open |
| PH-ROD-COPPER | Tool | Missing mesh | Fishing rod | tool_copper_rod | Fishing | P0 | Open |
| PH-HAMMER-SMITH | Tool | Missing mesh | Smithing hammer | tool_smithing_hammer | Smithing | P2 | Open |
| PH-TREE-SOFTWOOD | Node | Placeholder / missing | Softwood tree + stump | node_softwood_tree_01 | Woodcutting | P0 | Open |
| PH-TREE-OAK | Node | Placeholder / missing | Oak tree + stump | node_oak_tree_01 | Woodcutting | P1 | Open |
| PH-FISH-POND | Node | Placeholder / missing | Pond fishing spot | spot_pond_01 | Fishing | P0 | Open |
| PH-FISH-LAKE | Node | Placeholder Part | Deep lake spot | FishingLake_PH / spot_lake_deep_01 | Fishing | P1 | Open |
| PH-MERCHANT-STALL | World | Placeholder Part | Authored merchant stall/NPC | MerchantStall_PH | Economy | P1 | Open |
| PH-UI-MERCHANT | UI | Code-built draft | Polished merchant shop UI | FF_Merchant | Economy | P2 | Open |
| PH-UI-ENHANCE | UI | Code-built bag button | Enhancement station / compare UX | Inventory Enhance | Gear | P2 | Open |
| PH-ORE-COPPER-MESH | Prop | Placeholder | Ore chunk mesh | OreCopper_Mesh_PH | Loot | P1 | Open |
| PH-INGOT-COPPER-MESH | Prop | Placeholder | Ingot mesh | IngotCopper_Mesh_PH | Loot | P1 | Open |
| PH-BRACELET-MESH | Prop | Placeholder | Bracelet accessory | CopperBracelet_Mesh_PH | Gear | P1 | Open |
| PH-WPN-SWORD | Weapon | Procedural PLACEHOLDER Tool | Authored copper sword mesh | weapon_copper_sword | Combat | P0 | Open |
| PH-WPN-SHEATH | Weapon | Procedural back weld | Proper sheathed weapon attach | InventoryService sheath | Combat | P1 | Open |
| PH-WPN-GREATSWORD | Weapon | Missing mesh | Copper greatsword | weapon_copper_greatsword | Combat | P1 | Open |
| PH-WPN-BOW | Weapon | Missing mesh | Copper bow | weapon_copper_bow | Combat | P1 | Open |
| PH-WPN-STAFF | Weapon | Missing mesh | Copper staff | weapon_copper_staff | Combat | P1 | Open |
| PH-ARM-HELMET | Armour | Missing mesh | Copper helmet | armour_copper_helmet | Gear | P1 | Open |
| PH-ARM-CHEST | Armour | Missing mesh | Copper chest | armour_copper_chest | Gear | P1 | Open |
| PH-ARM-LEGS | Armour | Missing mesh | Copper legs | armour_copper_legs | Gear | P1 | Open |
| PH-ARM-BOOTS | Armour | Missing mesh | Copper boots | armour_copper_boots | Gear | P1 | Open |
| PH-ACC-RING | Accessory | Missing mesh | Copper ring | equip_copper_ring | Gear | P1 | Open |
| PH-UNIQUE-CHARM | Unique | Missing mesh | Frontier Charm | unique_frontier_charm | Loot | P2 | Open |
| PH-ENEMY-SLIME | Enemy | Procedural Part PLACEHOLDER | Slime mesh/rig | enemy_slime_basic | Combat | P0 | Open |
| PH-ENEMY-SLIME-ELITE | Enemy | Procedural Part PLACEHOLDER | Elite slime | enemy_slime_elite | Combat | P1 | Open |
| PH-ENEMY-BANDIT | Enemy | Procedural Part PLACEHOLDER | Bandit mesh/rig | enemy_bandit_basic | Combat | P0 | Open |
| PH-ENEMY-WILDLIFE | Enemy | Procedural Part PLACEHOLDER | Boar/wildlife mesh | enemy_wildlife_basic | Combat | P0 | Open |
| PH-ANIM-PLAYER-IDLE | Animation | Missing | Player idle | player | All | P1 | Open |
| PH-ANIM-PLAYER-MOVE | Animation | Missing | Player move | player | All | P1 | Open |
| PH-ANIM-MINE | Animation | Fallback/missing | Mine swing | MiningSwing_Fallback | Mining | P0 | Open |
| PH-ANIM-CHOP | Animation | Missing | Chop swing | Woodcutting | Woodcutting | P0 | Open |
| PH-ANIM-FISH-CAST | Animation | Missing | Cast/reel | Fishing | Fishing | P0 | Open |
| PH-ANIM-CRAFT | Animation | Missing | Forge craft | Smithing | Smithing | P1 | Open |
| PH-ANIM-ATTACK-MELEE | Animation | Missing | Melee attack | Combat | Combat | P0 | Open |
| PH-ANIM-ATTACK-HEAVY | Animation | Missing | Heavy attack | Combat | Combat | P1 | Open |
| PH-ANIM-ATTACK-RANGED | Animation | Missing | Bow attack | Combat | Combat | P1 | Open |
| PH-ANIM-ATTACK-MAGE | Animation | Missing | Staff cast | Combat | Combat | P1 | Open |
| PH-ANIM-HIT-DEFEAT | Animation | Missing | Player hit/defeat | Combat | Combat | P1 | Open |
| PH-ANIM-ENEMY-SET | Animation | Missing hooks | idle/move/alert/attack/hit/defeat | Enemies.avRefs | Combat | P0 | Open |
| PH-VFX-MINE-HIT | VFX | Placeholder | Copper spark | HitSpark_PH | Mining | P1 | Open |
| PH-VFX-TREE-CHIPS | VFX | Missing | Wood chips/leaves | Woodcutting | Woodcutting | P1 | Open |
| PH-VFX-FISH-WATER | VFX | Missing | Ripple/bite cue | Fishing | Fishing | P1 | Open |
| PH-VFX-FORGE | VFX | Missing | Sparks/embers | Smithing | Smithing | P1 | Open |
| PH-VFX-WEAPON | VFX | Missing | Trails/impacts | Combat | Combat | P1 | Open |
| PH-VFX-DAMAGE | VFX | Missing | Hit flash | Combat | Combat | P1 | Open |
| PH-VFX-LOOT-RARE | VFX | Missing | Rare loot burst | Loot | Loot | P1 | Open |
| PH-SFX-MINE | Audio | Silent/missing | Rock hit | SFX_MineHit | Mining | P1 | Open |
| PH-SFX-CHOP | Audio | Missing | Wood chop | Woodcutting | Woodcutting | P1 | Open |
| PH-SFX-FISH | Audio | Missing | Splash/bite/reel | Fishing | Fishing | P1 | Open |
| PH-SFX-FORGE | Audio | Missing | Anvil/forge | SFX_Forge | Smithing | P1 | Open |
| PH-SFX-COMBAT | Audio | Missing | Swing/impact/alert/defeat | Combat | Combat | P1 | Open |
| PH-SFX-XP | Audio | Missing | XP/level-up | SFX_XP / SFX_LevelUp | Progression | P1 | Open |
| PH-SFX-PICKUP | Audio | Missing | Loot pickup | SFX_Pickup | Loot | P1 | Open |
| PH-ICON-ORE-COPPER | UI Icon | Missing | 128px ore | icon_ore_copper | Inventory | P0 | Open |
| PH-ICON-ORE-IRON | UI Icon | Missing | 128px ore | icon_ore_iron | Inventory | P1 | Open |
| PH-ICON-INGOTS | UI Icon | Missing | Ingot icons | icon_ingot_* | Inventory | P1 | Open |
| PH-ICON-LOGS | UI Icon | Missing | Log icons | icon_log_* | Inventory | P1 | Open |
| PH-ICON-FISH | UI Icon | Missing | Fish icons | icon_fish_* | Inventory | P1 | Open |
| PH-ICON-TOOLS | UI Icon | Missing | Tool icons | icon_tool_* | Inventory | P0 | Open |
| PH-ICON-WEAPONS | UI Icon | Missing | Weapon icons | icon_weapon_* | Inventory | P0 | Open |
| PH-ICON-ARMOUR | UI Icon | Missing | Armour icons | icon_armour_* | Inventory | P1 | Open |
| PH-ICON-RARITY | UI | Theme tokens only | Rarity border+symbol set | Rarity.Visual | Inventory | P0 | Open |
| PH-UI-SKILLS | UI | Code-built draft | Polished skills panel | FF_Skills | Progression | P1 | Open |
| PH-UI-COMBAT-PAD | UI | Code-built draft | Polished mobile ATK | FF_CombatPad | Combat | P1 | Open |
| PH-UI-FISH-REEL | UI | Code-built draft | Polished reel prompt | FF_Fishing | Fishing | P1 | Open |
| PH-UI-ENEMY-NAMEPLATE | UI | Code-built draft | Polished nameplate | EnemyService | Combat | P1 | Open |
| PH-UI-LOOT-REWARD | UI | Toast only | Loot reward card | LootNotify | Loot | P1 | Open |
| PH-UI-EQUIP-COMPARE | UI | Missing | Equip compare panel | Inventory | Gear | P2 | Open |
| PH-UI-CONTROLS-HINT | UI | Code-built draft; compact layout hides the long hint | Polished controls / help overlay (dismissible, device-aware) | FF_HUD.ControlsHint + HudLayout | HUD | P2 | Open |
| PH-FRONTIER-LAND | World | Grass/earth Part continent + path shoulders | Authored terrain / island meshes | Workspace.World.GrayboxDecor.FrontierLand_PH | Phase 3 world | P1 | Open |
| PH-HUB-TOWN-DRESS | World | Part houses, stalls, lanterns, hedges, crowd mannequins plus VillageBusy_PH market/houses/fountain | Lively town kit, NPCs, props | Workspace.World.GrayboxDecor.HubTown_PH / VillageBusy_PH | Phase 3 world | P1 | Open |
| PH-PATH-DRESS | World | PathDress_PH lamps/rocks plus HubLink_PH connector roads from the 800 hub; roads still Part plates | Authored road kit | Workspace.World.GrayboxDecor.PathDress_PH / HubLink_PH | Phase 3 world | P1 | Open |
| PH-MINE-DRESS | World | MouthDress_PH plus MineBusy_PH camp office/carts/miners and T1–T4 cave props | Mine camp / cave kit | Workspace.World.Region.Copperdeep.Mineshaft_PH | Mining | P1 | Open |
| PH-WOOD-DRESS | World | NatureDress_PH trees plus TierIdentity_PH T1 coppice / T3 mill / T4 twin grove | Forest / woodcutter kit | Workspace.World.GrayboxDecor.NatureDress_PH / TierIdentity_PH | Woodcutting | P1 | Open |
| PH-COMBAT-DRESS | World | NatureDress_PH rocks/ruins plus TierIdentity_PH T1 yard / T3 bandit camp / T4 tower | Ruins / bandit camp kit | Workspace.World.GrayboxDecor.NatureDress_PH / TierIdentity_PH | Combat | P1 | Open |
| PH-FISH-DRESS | World | NatureDress_PH reeds/skiffs plus TierIdentity_PH T1 dock / T4 lantern harbor | Wetland / fishing village kit | Workspace.World.GrayboxDecor.NatureDress_PH / TierIdentity_PH | Fishing | P1 | Open |
| PH-NORTH-DRESS | World | Outpost/dungeon grounds plus DungeonApproach_PH road, statues, banners; still Part graybox | Outpost village + dungeon exterior | Workspace.World.Region.Outpost / DungeonEntrance / GrayboxDecor.DungeonApproach_PH | Phase 3 world | P1 | Open |
| PH-CROWD-MANNEQUINS | World | Non-interactive Part figures in HubTown_PH and VillageBusy_PH | Ambient town NPCs | HubTown_PH Crowd*_PH / VillageBusy_PH | Hub life | P2 | Open |
| PH-MINESHAFT | World | Four enlarged slate cave chambers + ramp + MouthDress_PH, labelled PLACEHOLDER | Authored mineshaft / cave kit | Workspace.World.Region.Copperdeep.Mineshaft_PH | Mining | P1 | Open |
| PH-SKILL-TIERS | World | 5× T1–T4 graybox bands with NatureDress_PH, TierLook_PH, and TierIdentity_PH landmarks | Readable progression landmarks per skill band | Workspace.World.GrayboxDecor.Terrain_PH spines + TierIdentity_PH | Phase 3 world | P1 | Open |
| PH-HUB-APRON | World | HubApron_PH plates covering the former 1600 hub ring after the island shrink | Authored outskirts / transition ground | Workspace.World.GrayboxDecor.HubApron_PH | Phase 3 world | P2 | Open |
| PH-HUB-GATE | World | Part arch, banner, and invisible RegionGateMarker | Authored town gate | Workspace.World.Hub.GateArch* | Phase 3 world | P1 | Open |
| PH-MINE-SURROUND | World | Clustered MineHillRock_PH parts over the cave | Terrain cliffs / mine hill | Workspace.World.GrayboxDecor.Terrain_PH | Mining | P1 | Open |
| PH-NATURE-DRESS | World | NatureDress_PH Part trees, rocks, bushes, cottages, path tufts | Authored foliage / prop kit | Workspace.World.GrayboxDecor.NatureDress_PH | Phase 3 world | P1 | Open |
| PH-NPC-NAMED-RIGS | Character | Runtime R15 templates with role hats/held items and `[PH]` nameplates | Named NPC rigs, outfits, signature props | ServerStorage.Templates.Characters | Prompt 2 NPCs | P0 | Open |
| PH-NPC-AMBIENT | Character | Six R15 ambient variants | Ambient NPC outfits on shared rig | NPC_Ambient_1..6 | Prompt 2 NPCs | P1 | Open |
| PH-NPC-ANIMS | Animation | Generated idle/talk loops; gesture/service set still missing | NPC idle / talk / gesture / service set | WorldPresentation.Animations | Prompt 2 NPCs | P1 | Open |
| PH-NPC-PORTRAITS | UI | Dialogue portrait label `PLACEHOLDER Portrait` | Per-NPC dialogue portraits | FF_Dialogue Portrait | Phase 4 dialogue | P1 | Open |
| PH-DIALOGUE-UI | UI | Code-built dialogue panel and choice buttons | Authored dialogue panel art | FF_Dialogue | Phase 4 dialogue | P1 | Open |
| PH-QUEST-JOURNAL-UI | UI | Code-built journal, tracker, pin/abandon buttons | Authored journal / tracker art | FF_QuestJournal | Phase 4 quests | P1 | Open |
| PH-QUEST-ICONS | UI | No quest giver / available / turn-in icons | Quest state icons | Journal / NPC prompts | Phase 4 quests | P1 | Open |
| PH-QUEST-MARKERS | UI | Compass distance text + map list; no authored world billboard icons | Compass / map quest icons | WorldController compass/map | Phase 4 quests | P1 | Open |
| PH-QUEST-VFX-SFX | VFX/Audio | Toast text only; no accept/update/complete VFX or SFX | Quest feedback VFX/audio with mobile fallback | QuestService toasts | Phase 4 quests | P1 | Open |
| PH-QUEST-ITEMS | Item | `quest_watch_seal` and `unique_frontier_charm` use placeholder icon keys | Quest item icons/models | Items.luau | Phase 4 quests | P1 | Open |
| PH-QUEST-LORE-PROPS | World | Existing cyan discovery markers stand in for journals/seals | Authored journals, notes, seals, signs | Workspace.World.Discoverables | Phase 4 lore | P1 | Open |
| PH-INTRO-STAGING | World | No intro cinematic camera markers | Optional short intro staging props | Hub spawn / beacon | Phase 4 story | P2 | Open |
| PH-DUNGEON-INTERIOR | World | Runtime Part rooms/doors/lights `FF_DungeonInterior` | Authored Sealed Watch interior kit | Workspace.FF_DungeonInterior / ServerStorage.Templates.Dungeons | Phase 5 dungeon | P0 | Open |
| PH-DUNGEON-KIT | World | ServerStorage dungeon Floor/Wall/Door/Journal/Chest/ExitPad Parts | Modular dungeon kit meshes | ServerStorage.Templates.Kits.Dungeon | Phase 5 dungeon | P1 | Open |
| PH-DUNGEON-PROPS | World | Journal/chest/exit PLACEHOLDER Parts | Authored journal, reward chest, exit pad | FF_DungeonInterior interactables | Phase 5 dungeon | P1 | Open |
| PH-DUNGEON-ENEMIES | Character | Procedural slime/bandit/boar cubes | Dungeon enemy meshes/anims | enemy_dungeon_* | Phase 5 dungeon | P0 | Open |
| PH-BOSS-WARDEN | Character | Large gold cube `The Bound Warden [PH]` | Distinct lock-fused boss mesh/anims | boss_bound_warden | Phase 5 boss | P0 | Open |
| PH-BOSS-TELEGRAPH | VFX | Neon ground Parts `Telegraph_PH` | Readable authored telegraph VFX with mobile tier | Workspace.FF_Telegraphs | Phase 5 boss | P0 | Open |
| PH-EVENT-GROUND | World | Basalt pad at Shattered Basin | Basin event ground landmark | Workspace.World.Region.EventGround | Prompt 2 events | P1 | Open |
| PH-EVENT-RAIDERS | Character | Procedural muster raider cubes | Event enemy meshes/anims | enemy_event_raider | Phase 5 events | P1 | Open |
| PH-BOSS-LOCK-SURGE | Character | Large gold cube event boss | Distinct regional event boss | boss_lock_surge | Phase 5 events | P0 | Open |
| PH-DUNGEON-UI | UI | Code-built ready/progress/abandon banner | Authored dungeon/event HUD | FF_DungeonEvent | Phase 5 UI | P1 | Open |
| PH-DUNGEON-SFX | Audio | Silent/missing | Dungeon ambience, boss tells, event stingers | Dungeon/Event services | Phase 5 audio | P1 | Open |
| PH-DUNGEON-GATE-COPY | World | Existing sealed gate graybox; interior now playable | Authored unlocked gate presentation | Workspace.World.Region.DungeonEntrance | Phase 5 dungeon | P1 | Open |
| PH-PARTY-UI | UI | Code-built party panel, member cards, invite/privacy buttons | Authored party HUD with icons | FF_Party | Phase 6 party | P1 | Open |
| PH-SOCIAL-UI | UI | Code-built friends/inspect/privacy/safety panel | Authored social/profile panel | FF_Social | Phase 6 social | P1 | Open |
| PH-SIGNAL-WHEEL | UI | Code-built preset signal + default Roblox emote buttons | Authored signal/emote wheel art | FF_Social Wheel | Phase 6 social | P1 | Open |
| PH-SOCIAL-SFX | Audio | Silent/missing invite, signal, and commend cues | Party/social SFX with mobile reductions | PartyService / SocialService toasts | Phase 6 audio | P2 | Open |
| PH-EMOTE-ANIMS | Animation | Default Roblox wave/cheer/dance/laugh/point | Optional custom social emotes after polish | SocialCatalog.EMOTES | Phase 6 social | P2 | Open |
| PH-FRIEND-WAYPOINT | VFX | Temporary gold Highlight on same-server friend | Authored friend waypoint marker | FF_FriendWaypoint | Phase 6 friends | P2 | Open |
| PH-P1-NODES | Node | Labelled Part mines/trees for T1–T4 families and variants | Readable node models per visualFamily | Workspace.World.ResourceNodes `*_PH` | Mining / Woodcutting | P0 | Open |
| PH-P1-SPOTS | Node | Labelled water pads for named bible fishing spots | Authored docks, streams, pools | Workspace.World.ResourceNodes `*Dock_PH` / `*Pool_PH` | Fishing | P0 | Open |
| PH-P1-SPAWNS | Character | Transparent/red spawn parts + procedural enemy cubes for new families | Region silhouettes and anims | Workspace.World.EnemySpawns + FF_Enemies | Combat | P0 | Open |
| PH-P1-DISCOVERIES | World | Cyan cubes + billboard labels for bible landmarks, lore, shortcuts | Authored landmark/lore props | Workspace.World.Discoverables | Exploration | P1 | Open |
| PH-P1-ASHEN-CP | World | Gold pad `Checkpoint_Ashenwilds` | Ashenwilds approach shrine | Workspace.World.Checkpoints.Checkpoint_Ashenwilds | Exploration | P1 | Open |
| PH-P1-NPCS | Character | Runtime R15 templates with role palettes; outfits still draft | Named/ambient authored rigs | RuntimeNPCs_PH | NPCs | P0 | Open |
| PH-P1-ITEM-ICONS | UI | Original 128px category silhouettes uploaded; illustrated finals still later | 128px icon family | ItemIcons.luau | Inventory | P1 | Open |
| PH-P1-GEAR-MESH | Item | Frontier/Veteran/Relic gear has no held/world meshes | Bracket appearances | Items appearanceId | Equipment | P1 | Open |
| PH-P1-TOOL-MESH | Tool | Steel/masterwork/iron axe/rod templates missing; copper pickaxe remains only authored tool stub | Held tool models T2–T4 | tool_* | Gathering | P0 | Open |
| PH-P1-STORAGE-UI | UI | Code-built `FF_Economy` storage panel | Authored storage UI | FF_Economy | Storage | P1 | Open |
| PH-P1-MARKET-UI | UI | Code-built `FF_Economy` marketplace panel | Authored marketplace UI | FF_Economy | Marketplace | P1 | Open |
| PH-P1-TRADE-UI | UI | Code-built `FF_Economy` trade panel | Authored trade UI | FF_Economy / FF_Social | Trade | P1 | Open |
| PH-P1-CONSUME-SFX | Audio | Consumable use has no drink/heal SFX | Heal/bait/snack SFX | Inventory Use | Consumables | P2 | Open |
| PH-P1-ACHIEVE-UI | UI | Achievement/title/bestiary data hooks only; no collection screens | Collection UI | Achievements.luau | Prompt 3 | P1 | Open |
| PH-P2-MESH-KITS | World | Original generated meshes in `FF_Prompt2` are inspected drafts. `FF_Art` and `FF_Inno` remain temporary studies | Approved MeshPart kit family | ServerStorage.Templates.Kits.FF_Prompt2 | Prompt 2 world | P1 | Open |
| PH-P2-WORLD-AUDIO | Audio | 8 Ambience anchors; 0 AudioPlayer or Sound instances in Workspace | Hub + region ambience and gameplay SFX | Workspace.World.Ambience | Prompt 2/3 audio | P2 | Open |
| PH-P2-DUNGEON-INTERIOR | World | Runtime Part rooms with trim and four ChamberColumn pillars; `FF_Prompt2_Sanctum` kit stored | Authored sanctum interior kit | DungeonInterior.luau | Dungeon | P0 | Open |
| PH-P2-DOCK | World | Prompt B waterfront: landing, pier, fish hut, woven net, moorings and rowboat, still Part-built | Final waterfront meshes if owner requests | Workspace.World.Art.Haven.Dock | Prompt B | P1 | Draft rebuilt |
| PH-P2-SANCTUM-BRAZIER | World | Part braziers with neon ember blocks at the Sanctum gate | Authored brazier and flame VFX | Workspace.World.Art.SanctumApproach | Prompt 2 world | P2 | Open |
| PH-P2-LANTERN-POSTS | World | FF_Art yellow-cube lantern posts still used on routes | Lantern mesh family | Workspace.World.Art | Prompt 2 world | P2 | Open |
| PH-P2-NODE-SILHOUETTES | World | Restyled Part/cylinder trees, ore clusters, and glass fishing discs | Authored node meshes | Workspace.World.ResourceNodes | Gathering | P1 | Open |
| PH-P2-DISCOVERY-STONES | World | Limestone discovery stones and slate checkpoint pads | Authored markers | Workspace.World.Discoverables / Checkpoints | Exploration | P1 | Open |
| PH-P2R-HAVEN-LAYER | World | Prompt B rebuilt Haven with an original Part kit: framed walls, gables, plinths and dressed districts | Owner-approved final Haven meshes if the Part kit is not accepted | Workspace.World.Art.Haven | Prompt B | P1 | Draft rebuilt; awaiting owner review |
| PH-P2R-FOLIAGE | World | Haven now uses Part-built pine, old, orchard and yard trees with blob canopies. Other regions still use the repeated AI meshes | Custom foliage families with 3+ variants | Workspace.World.Art | Prompt B | P0 | Open |
| PH-P2R-SPAWN-DECAL | World | SpawnLocation and its decal are hidden under the ArrivalStone dressing | Keep the hidden spawn and arrival stone | Workspace.SpawnLocation | Prompt B | P1 | Replaced |
| PH-P2R-RUINS-ASH | World | Buried ruin fragments and repeated red-crack burnt trees | Custom ruins civilisation kit and ash deadwood kit | Workspace.World.Art.Ruins / Ashenwilds | Prompt A audit | P1 | Open |
| PH-P2R-HAVEN-PROPS | World | Haven stalls, dummies, furnace, hall map and trophies are Part-built draft props | Approved prop meshes | Workspace.World.Art.Haven | Prompt B | P2 | Open |
| PH-P2R-REGIONAL-PATHS | World | Greenveil and Ironridge roads leave Haven as paved town roads; outside Haven they remain Roblox dirt | Physical decorated regional paths | Workspace.World | Owner direction 2026-12-23 | P2 | Future |

**Priority legend:** P0 = blocks readable MVP loop polish, P1 = Phase 2 content polish, P2 = can wait for Phase 3+, P3 = remove/dev-only.

**When replacing:** set Status to `Replaced`, add Asset ID / path, and update `CONTENT_ASSET_REGISTER.md` + `ASSET_SOURCING_REGISTER.csv`.
