-- Reconstruct missing live occupancy folders after the terrain-review undo.
-- Keeps live IDs and attributes. Places markers on current terrain. Does not decorate.

local CollectionService = game:GetService("CollectionService")
local Terrain = workspace.Terrain
local world = workspace:FindFirstChild("World")
assert(world, "Workspace.World missing")

local TAG = "FF_Interactable"
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Include
rayParams.FilterDescendantsInstances = { Terrain }

local function groundY(x: number, z: number, fallback: number): number
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rayParams)
	if hit then
		return hit.Position.Y
	end
	return fallback
end

local function folder(parent: Instance, name: string): Folder
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA("Folder") then
		return existing
	end
	if existing then
		existing:Destroy()
	end
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = parent
	return f
end

local function tagInteract(inst: Instance)
	if not CollectionService:HasTag(inst, TAG) then
		CollectionService:AddTag(inst, TAG)
	end
end

local function part(props: { [string]: any }): Part
	local p = Instance.new("Part")
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p:SetAttribute("PLACEHOLDER", true)
	for key, value in pairs(props) do
		(p :: any)[key] = value
	end
	return p
end

local function ensureFolderReset(name: string): Folder
	local existing = world:FindFirstChild(name)
	if existing then
		existing:Destroy()
	end
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = world
	return f
end

-- Hub functional markers. Art.Haven already holds temporary buildings.
local hub = ensureFolderReset("Hub")
local function hubPart(name: string, x: number, z: number, size: Vector3, color: Color3, transparency: number?): Part
	local y = groundY(x, z, 19) + size.Y * 0.5
	local p = part({
		Name = name,
		Size = size,
		CFrame = CFrame.new(x, y, z),
		Color = color,
		Transparency = transparency or 0,
		CanCollide = (transparency or 0) < 1,
	})
	p.Parent = hub
	return p
end

local beacon = Instance.new("Model")
beacon.Name = "TownBeacon_PH"
beacon.Parent = hub
local beaconY = groundY(0, 6, 19)
local shaft = part({
	Name = "Shaft",
	Size = Vector3.new(3, 16, 3),
	CFrame = CFrame.new(0, beaconY + 8, 6),
	Color = Color3.fromRGB(48, 54, 66),
	Material = Enum.Material.Slate,
})
shaft.Parent = beacon
local crown = part({
	Name = "Crown",
	Size = Vector3.new(5, 2, 5),
	CFrame = CFrame.new(0, beaconY + 17, 6),
	Color = Color3.fromRGB(184, 148, 62),
	Material = Enum.Material.Neon,
})
crown.Parent = beacon
beacon.PrimaryPart = shaft

local forge = Instance.new("Model")
forge.Name = "ForgeAnvil_PH"
forge:SetAttribute("InteractId", "craft_forge_01")
forge:SetAttribute("InteractType", "Craft")
forge:SetAttribute("StationType", "Forge")
forge:SetAttribute("InteractRadius", 12)
forge:SetAttribute("DisplayName", "Town Forge")
forge:SetAttribute("PLACEHOLDER", true)
tagInteract(forge)
forge.Parent = hub
local forgeY = groundY(-200, -8, 19)
local forgeBase = part({
	Name = "Base",
	Size = Vector3.new(6, 1.2, 4),
	CFrame = CFrame.new(-200, forgeY + 0.6, -8),
	Color = Color3.fromRGB(62, 48, 40),
	Material = Enum.Material.Slate,
})
forgeBase.Parent = forge
local anvil = part({
	Name = "Anvil",
	Size = Vector3.new(3, 1.4, 1.6),
	CFrame = CFrame.new(-200, forgeY + 1.9, -8),
	Color = Color3.fromRGB(70, 70, 76),
	Material = Enum.Material.Metal,
})
anvil.Parent = forge
forge.PrimaryPart = anvil

local stall = hubPart("MerchantStall_PH", 210, -10, Vector3.new(4, 3, 3), Color3.fromRGB(36, 78, 82), 0.15)
stall:SetAttribute("InteractId", "merchant_frontier_blockout")
stall:SetAttribute("InteractType", "Merchant")
stall:SetAttribute("DefinitionId", "merchant_frontier_01")
stall:SetAttribute("InteractRadius", 12)
stall:SetAttribute("DisplayName", "Frontier Merchant")
tagInteract(stall)

local bankTalk = hubPart("BankKioskTalk_PH", 222, 26, Vector3.new(4, 4, 4), Color3.fromRGB(80, 80, 80), 1)
bankTalk.CanCollide = false
bankTalk:SetAttribute("InteractId", "storage_bank_kiosk")
bankTalk:SetAttribute("InteractType", "Storage")
bankTalk:SetAttribute("InteractRadius", 12)
bankTalk:SetAttribute("DisplayName", "Bank")
tagInteract(bankTalk)

local marketTalk = hubPart("MarketKioskTalk_PH", 238, 16, Vector3.new(4, 4, 4), Color3.fromRGB(80, 80, 80), 1)
marketTalk.CanCollide = false
marketTalk:SetAttribute("InteractId", "marketplace_kiosk")
marketTalk:SetAttribute("InteractType", "Marketplace")
marketTalk:SetAttribute("InteractRadius", 12)
marketTalk:SetAttribute("DisplayName", "Marketplace")
tagInteract(marketTalk)

local questBoard = hubPart("QuestBoard_PH", 12, 18, Vector3.new(3, 4, 0.4), Color3.fromRGB(92, 64, 36), 0)
questBoard:SetAttribute("InteractId", "quest_board")
questBoard:SetAttribute("InteractType", "Talk")
questBoard:SetAttribute("TalkId", "quest_board")
questBoard:SetAttribute("InteractRadius", 12)
questBoard:SetAttribute("DisplayName", "Quest Board")
tagInteract(questBoard)

local contractBoard = hubPart("ContractBoard_PH", 16, 18, Vector3.new(3, 4, 0.4), Color3.fromRGB(72, 64, 48), 0)
contractBoard:SetAttribute("InteractId", "contract_board")
contractBoard:SetAttribute("InteractType", "Talk")
contractBoard:SetAttribute("TalkId", "contract_board")
contractBoard:SetAttribute("InteractRadius", 12)
contractBoard:SetAttribute("DisplayName", "Contract Board")
tagInteract(contractBoard)

hubPart("SpawnPlaza", 0, -70, Vector3.new(16, 0.4, 16), Color3.fromRGB(90, 92, 96), 1).CanCollide = false
hubPart("HubGround", 0, -20, Vector3.new(8, 0.2, 8), Color3.fromRGB(90, 92, 96), 1).CanCollide = false
hubPart("RegionGateMarker", 0, 200, Vector3.new(6, 0.4, 2), Color3.fromRGB(184, 148, 62), 0.2)
hubPart("PartyGatherPad_PH", -18, -8, Vector3.new(8, 0.3, 8), Color3.fromRGB(56, 140, 136), 0.4)

local yard = folder(hub, "TrainingYard")
local dummyY = groundY(-40, -24, 19)
local dummy = part({
	Name = "TestDummy",
	Size = Vector3.new(2, 5, 2),
	CFrame = CFrame.new(-40, dummyY + 2.5, -24),
	Color = Color3.fromRGB(160, 70, 60),
})
dummy:SetAttribute("FF_TrainingDummy", true)
dummy.Parent = yard

-- Region gates and dungeon entrance.
local region = ensureFolderReset("Region")
for _, name in ipairs({ "SoftwoodVerge", "Lanternmere", "Copperdeep", "OldwatchRuins", "Outpost", "EventGround" }) do
	folder(region, name)
end
local dungeonEntrance = folder(region, "DungeonEntrance")
local gateY = groundY(0, 4020, 20)
local gate = part({
	Name = "DungeonGateTalk_PH",
	Size = Vector3.new(8, 10, 2),
	CFrame = CFrame.new(0, gateY + 5, 4020),
	Color = Color3.fromRGB(70, 74, 82),
	Material = Enum.Material.Limestone,
	Transparency = 0.15,
})
gate:SetAttribute("InteractId", "dungeon_gate")
gate:SetAttribute("InteractType", "Talk")
gate:SetAttribute("TalkId", "dungeon_gate")
gate:SetAttribute("InteractRadius", 14)
gate:SetAttribute("DisplayName", "Hollow Sanctum Gate")
tagInteract(gate)
gate.Parent = dungeonEntrance

local oldwatchForge = Instance.new("Model")
oldwatchForge.Name = "ForgeAnvil_Oldwatch_PH"
oldwatchForge:SetAttribute("InteractId", "craft_forge_oldwatch")
oldwatchForge:SetAttribute("InteractType", "Craft")
oldwatchForge:SetAttribute("StationType", "Forge")
oldwatchForge:SetAttribute("InteractRadius", 12)
oldwatchForge:SetAttribute("PLACEHOLDER", true)
tagInteract(oldwatchForge)
oldwatchForge.Parent = region.OldwatchRuins
local owY = groundY(-24, 2480, 20)
local owAnvil = part({
	Name = "Anvil",
	Size = Vector3.new(3, 1.4, 1.6),
	CFrame = CFrame.new(-24, owY + 1.2, 2480),
	Color = Color3.fromRGB(70, 70, 76),
	Material = Enum.Material.Metal,
})
owAnvil.Parent = oldwatchForge
oldwatchForge.PrimaryPart = owAnvil

local outpostStall = part({
	Name = "MerchantStall_Outpost_PH",
	Size = Vector3.new(4, 3, 3),
	CFrame = CFrame.new(48, groundY(48, 1228, 19) + 1.5, 1228),
	Color = Color3.fromRGB(36, 78, 82),
	Transparency = 0.15,
})
outpostStall:SetAttribute("InteractId", "merchant_outpost_stall")
outpostStall:SetAttribute("InteractType", "Merchant")
outpostStall:SetAttribute("DefinitionId", "merchant_outpost_01")
outpostStall:SetAttribute("InteractRadius", 12)
tagInteract(outpostStall)
outpostStall.Parent = region.Outpost

local shortcuts = {
	{ "shortcut_softwood", -640, 520 },
	{ "shortcut_lanternmere", -820, -40 },
	{ "shortcut_copperdeep", 762, 160 },
	{ "shortcut_oldwatch", 0, 2764 },
}
for _, row in ipairs(shortcuts) do
	local id, x, z = row[1], row[2], row[3]
	local y = groundY(x, z, 20)
	local gatePart = part({
		Name = "ShortcutGate_" .. id,
		Size = Vector3.new(10, 12, 2),
		CFrame = CFrame.new(x, y + 6, z),
		Color = Color3.fromRGB(90, 86, 78),
		Material = Enum.Material.Slate,
		Transparency = 0.25,
	})
	gatePart:SetAttribute("ShortcutId", id)
	CollectionService:AddTag(gatePart, "FF_ShortcutGate")
	gatePart.Parent = region
end

-- Resource nodes.
local nodes = ensureFolderReset("ResourceNodes")
local nodeRows = {
	{ "CopperVein_PH", "node_copper_vein_01", "mine_copper_vein_01", "Mine", -28, 18, "ore" },
	{ "CopperVein_HubApproach_PH", "node_copper_vein_01", "mine_copper_vein_02", "Mine", 280, 80, "ore" },
	{ "CopperVein_Deep_PH", "node_copper_vein_01", "mine_copper_vein_03", "Mine", 719, 160, "ore" },
	{ "CopperVein_Rare_PH", "node_copper_vein_rare", "mine_copper_rare_01", "Mine", 918, 200, "ore" },
	{ "StoneDeposit_PH", "node_stone_deposit_01", "mine_stone_01", "Mine", -560, 140, "ore" },
	{ "CoalSeam_PH", "node_coal_seam_01", "mine_coal_01", "Mine", -600, 120, "ore" },
	{ "IronVein_PH", "node_iron_vein_01", "node_iron_vein_blockout", "Mine", 762, 180, "ore" },
	{ "IronVein_Deep_PH", "node_iron_vein_01", "mine_iron_vein_02", "Mine", 804, 220, "ore" },
	{ "TinVein_PH", "node_tin_vein_01", "mine_tin_01", "Mine", 733, 140, "ore" },
	{ "LumenCluster_PH", "node_lumen_cluster_01", "mine_lumen_01", "Mine", 705, 120, "ore" },
	{ "SilverVein_PH", "node_silver_vein_01", "mine_silver_01", "Mine", 1003, 300, "ore" },
	{ "GoldVein_PH", "node_gold_vein_01", "mine_gold_01", "Mine", 1045, 340, "ore" },
	{ "AzureCluster_PH", "node_azure_cluster_01", "mine_azure_01", "Mine", 1088, 380, "ore" },
	{ "StarsteelVein_PH", "node_starsteel_vein_01", "mine_starsteel_01", "Mine", 200, 3520, "ore" },
	{ "EmberstoneDeposit_PH", "node_emberstone_deposit_01", "mine_emberstone_01", "Mine", 40, 3480, "ore" },
	{ "AncientCrystal_PH", "node_ancient_crystal_01", "mine_ancient_01", "Mine", 288, 3600, "ore" },
	{ "SoftwoodTree_PH", "node_softwood_tree_01", "node_softwood_blockout", "Chop", -440, 140, "tree" },
	{ "SoftwoodTree_B_PH", "node_softwood_tree_01", "chop_softwood_02", "Chop", -500, 220, "tree" },
	{ "SoftwoodTree_C_PH", "node_softwood_tree_01", "chop_softwood_03", "Chop", -560, 300, "tree" },
	{ "OakTree_PH", "node_oak_tree_01", "node_oak_blockout", "Chop", -640, 360, "tree" },
	{ "OakTree_B_PH", "node_oak_tree_01", "chop_oak_02", "Chop", -700, 400, "tree" },
	{ "BirchTree_PH", "node_birch_tree_01", "chop_birch_01", "Chop", -730, 420, "tree" },
	{ "BarkTree_PH", "node_bark_tree_01", "chop_bark_01", "Chop", -780, 450, "tree" },
	{ "HollowTree_PH", "node_hollow_tree_01", "chop_hollow_01", "Chop", -760, 440, "tree" },
	{ "BlessedTree_PH", "node_blessed_tree_01", "chop_blessed_01", "Chop", -860, 480, "tree" },
	{ "AncientTree_PH", "node_ancient_tree_01", "chop_ancient_01", "Chop", -900, 520, "tree" },
	{ "ElderwoodTree_PH", "node_elderwood_tree_01", "chop_elderwood_01", "Chop", -940, 560, "tree" },
	{ "SilverwoodTree_PH", "node_silverwood_tree_01", "chop_silverwood_01", "Chop", -1000, 620, "tree" },
	{ "CorruptedTree_PH", "node_corrupted_tree_01", "chop_corrupted_01", "Chop", -1020, 650, "tree" },
	{ "HeartwoodTree_PH", "node_heartwood_tree_01", "chop_heartwood_01", "Chop", -1040, 680, "tree" },
	{ "EmberwoodTree_PH", "node_emberwood_tree_01", "chop_emberwood_01", "Chop", -40, 3320, "tree" },
	{ "HavenDock_PH", "spot_haven_dock", "fish_haven_01", "Fish", 16, -330, "fish" },
	{ "FishingPond_PH", "spot_pond_01", "spot_pond_blockout", "Fish", -748, -72, "fish" },
	{ "FishingPond_B_PH", "spot_pond_01", "fish_pond_02", "Fish", -820, -90, "fish" },
	{ "GreenveilStream_PH", "spot_greenveil_stream", "fish_greenveil_01", "Fish", -610, 80, "fish" },
	{ "SilvermereDock_PH", "spot_silvermere_dock", "fish_silvermere_01", "Fish", -732, -40, "fish" },
	{ "FishingLake_PH", "spot_lake_deep_01", "spot_lake_blockout", "Fish", -800, 20, "fish" },
	{ "FishingLake_B_PH", "spot_lake_deep_01", "fish_lake_02", "Fish", -840, 40, "fish" },
	{ "ReedBank_PH", "spot_reed_bank", "fish_reed_01", "Fish", -700, 20, "fish" },
	{ "WaterfallInlet_PH", "spot_waterfall_inlet", "fish_waterfall_01", "Fish", -860, 40, "fish" },
	{ "IslandPool_PH", "spot_island_pool", "fish_island_01", "Fish", -760, 0, "fish" },
	{ "IronridgeRiver_PH", "spot_ironridge_river", "fish_ironridge_01", "Fish", 640, 40, "fish" },
	{ "LibraryPool_PH", "spot_library_pool", "fish_library_01", "Fish", 176, 2524, "fish" },
	{ "HollowDepths_PH", "spot_hollow_depths", "fish_hollow_01", "Fish", 0, 2780, "fish" },
	{ "RuinsHidden_PH", "spot_ruins_hidden", "fish_ruins_01", "Fish", 90, 2720, "fish" },
	{ "AshenLake_PH", "spot_ashen_lake", "fish_ashen_01", "Fish", 0, 3600, "fish" },
	{ "BasinInlet_PH", "spot_basin_inlet", "fish_basin_01", "Fish", -70, 3580, "fish" },
	{ "StarwaterPool_PH", "spot_starwater_pool", "fish_starwater_01", "Fish", 90, 3620, "fish" },
}

for _, row in ipairs(nodeRows) do
	local name, defId, interactId, interactType, x, z, kind = row[1], row[2], row[3], row[4], row[5], row[6], row[7]
	local y = groundY(x, z, 18)
	if kind == "fish" then
		local disc = part({
			Name = name,
			Size = Vector3.new(8, 0.4, 8),
			CFrame = CFrame.new(x, y + 0.4, z),
			Color = Color3.fromRGB(70, 140, 170),
			Material = Enum.Material.Glass,
			Transparency = 0.45,
			CanCollide = false,
		})
		disc:SetAttribute("DefinitionId", defId)
		disc:SetAttribute("InteractId", interactId)
		disc:SetAttribute("InteractType", "Fish")
		disc:SetAttribute("InteractRadius", 12)
		disc:SetAttribute("DisplayName", name)
		tagInteract(disc)
		disc.Parent = nodes
	else
		local model = Instance.new("Model")
		model.Name = name
		model:SetAttribute("DefinitionId", defId)
		model:SetAttribute("InteractId", interactId)
		model:SetAttribute("InteractType", interactType)
		model:SetAttribute("InteractRadius", 10)
		model:SetAttribute("DisplayName", name)
		model:SetAttribute("PLACEHOLDER", true)
		tagInteract(model)
		model.Parent = nodes
		local body
		if kind == "tree" then
			body = part({
				Name = "Body",
				Size = Vector3.new(1.6, 8, 1.6),
				CFrame = CFrame.new(x, y + 4, z),
				Color = Color3.fromRGB(92, 64, 36),
				Material = Enum.Material.Wood,
			})
			local foliage = part({
				Name = "Foliage",
				Shape = Enum.PartType.Ball,
				Size = Vector3.new(6, 6, 6),
				CFrame = CFrame.new(x, y + 9, z),
				Color = Color3.fromRGB(52, 110, 58),
				Material = Enum.Material.Grass,
			})
			foliage.Parent = model
		else
			body = part({
				Name = "Body",
				Size = Vector3.new(4, 2.4, 4),
				CFrame = CFrame.new(x, y + 1.2, z),
				Color = Color3.fromRGB(120, 96, 64),
				Material = Enum.Material.Slate,
			})
		end
		body.Parent = model
		model.PrimaryPart = body
	end
end

-- Enemy spawns. Live captured XZ kept; remaining markers remapped onto current region footprints.
local enemies = ensureFolderReset("EnemySpawns")
local enemyRows = {
	{ "Spawn_Softwood_Boar_A", "enemy_wildlife_basic", -500, 240 },
	{ "Spawn_Softwood_Boar_B", "enemy_wildlife_basic", -700, 400 },
	{ "Spawn_Softwood_Boar_C", "enemy_wildlife_basic", -980, 640 },
	{ "Spawn_Softwood_Thornling", "mob_thornling", -680, 380 },
	{ "Spawn_Softwood_Wolf", "mob_forest_wolf", -820, 480 },
	{ "Spawn_Softwood_GroveGuardian", "mob_grove_guardian", -1000, 640 },
	{ "Spawn_Lantern_Slime_A", "enemy_slime_basic", -800, 20 },
	{ "Spawn_Lantern_Slime_B", "enemy_slime_basic", -860, 40 },
	{ "Spawn_Copper_Slime_A", "enemy_slime_basic", 620, 100 },
	{ "Spawn_Copper_Slime_B", "enemy_slime_basic", 780, 160 },
	{ "Spawn_Copper_Crawler", "mob_cave_crawler", 740, 140 },
	{ "Spawn_Copper_MountainWolf", "mob_mountain_wolf", 900, 220 },
	{ "Spawn_Copper_Golem", "mob_rock_golem", 980, 280 },
	{ "Spawn_Copper_Elite", "enemy_slime_elite", 1040, 320 },
	{ "Spawn_Copper_MineWarden", "mob_mine_warden", 1120, 380 },
	{ "Spawn_Oldwatch_Boar", "enemy_wildlife_basic", 64, 2246 },
	{ "Spawn_Oldwatch_Stalker", "mob_ruin_stalker", 64, 2246 },
	{ "Spawn_Oldwatch_Bandit_A", "enemy_bandit_basic", 128, 2360 },
	{ "Spawn_Oldwatch_Bandit_C", "enemy_bandit_basic", 192, 2391 },
	{ "Spawn_Oldwatch_Wraith", "mob_hollow_wraith", -96, 2474 },
	{ "Spawn_Oldwatch_Bandit_B", "enemy_bandit_basic", -160, 2515 },
	{ "Spawn_Oldwatch_Sentinel", "mob_ancient_sentinel", 160, 2619 },
	{ "Spawn_Oldwatch_Guardian", "mob_corrupted_guardian", -128, 2723 },
	{ "Spawn_Oldwatch_RuinKeeper", "mob_ruin_keeper", 96, 2860 },
	{ "Spawn_Ashen_Brute", "mob_ashen_brute", 40, 3380 },
	{ "Spawn_Ashen_Beast", "mob_corrupted_beast", 80, 3440 },
	{ "Spawn_Ashen_EmberWraith", "mob_ember_wraith", -40, 3480 },
	{ "Spawn_Ashen_Champion", "mob_ancient_champion", 27, 3665 },
	{ "Spawn_DungeonApproach_Acolyte", "mob_corrupted_acolyte", 50, 3940 },
	{ "Spawn_DungeonApproach_Warden", "mob_sanctum_warden", -50, 3940 },
}
for _, row in ipairs(enemyRows) do
	local name, defId, x, z = row[1], row[2], row[3], row[4]
	local y = groundY(x, z, 18)
	local spawn = part({
		Name = name,
		Size = Vector3.new(2, 0.4, 2),
		CFrame = CFrame.new(x, y + 0.3, z),
		Transparency = 1,
		CanCollide = false,
	})
	spawn:SetAttribute("EnemyDefinitionId", defId)
	spawn.Parent = enemies
end

local discoveries = ensureFolderReset("Discoverables")
local discoveryRows = {
	{ "Discover_HubBeacon", "landmark_hub_beacon", 0, 6 },
	{ "Discover_collect_haven_old_tree", "collect_haven_old_tree", 18, 14 },
	{ "Discover_lore_first_settlement", "lore_first_settlement", -16, 8 },
	{ "Discover_region_forgotten_frontier", "region_forgotten_frontier", 0, 200 },
	{ "Discover_secret_region_overlook", "secret_region_overlook", 0, 240 },
	{ "Discover_journal_softwood_1", "journal_softwood_1", -540, 200 },
	{ "Discover_collect_softwood_charm", "collect_softwood_charm", -640, 360 },
	{ "Discover_collect_greenveil_camp", "collect_greenveil_camp", -520, 180 },
	{ "Discover_shortcut_softwood", "shortcut_softwood", -640, 520 },
	{ "Discover_quest_side_hollow_tree", "quest_side_hollow_tree", -760, 440 },
	{ "Discover_collect_greenveil_shrine", "collect_greenveil_shrine", -900, 520 },
	{ "Discover_shortcut_rootbound", "shortcut_rootbound", -820, 680 },
	{ "Discover_landmark_softwood_twins", "landmark_softwood_twins", -980, 640 },
	{ "Discover_chest_softwood_hidden", "chest_softwood_hidden", -1020, 660 },
	{ "Discover_journal_lanternmere_1", "journal_lanternmere_1", -732, -20 },
	{ "Discover_collect_silvermere_marker", "collect_silvermere_marker", -732, -40 },
	{ "Discover_landmark_lantern_pier", "landmark_lantern_pier", -732, -40 },
	{ "Discover_collect_lanternmere_shell", "collect_lanternmere_shell", -840, 40 },
	{ "Discover_shortcut_lanternmere", "shortcut_lanternmere", -820, -40 },
	{ "Discover_chest_lanternmere_hidden", "chest_lanternmere_hidden", -860, 10 },
	{ "Discover_journal_copperdeep_1", "journal_copperdeep_1", 480, 90 },
	{ "Discover_collect_ironridge_ledger", "collect_ironridge_ledger", 450, 80 },
	{ "Discover_landmark_copper_shaft", "landmark_copper_shaft", 720, 180 },
	{ "Discover_shortcut_copperdeep", "shortcut_copperdeep", 762, 160 },
	{ "Discover_chest_copperdeep_hidden", "chest_copperdeep_hidden", 918, 200 },
	{ "Discover_collect_copperdeep_crystal", "collect_copperdeep_crystal", 1088, 380 },
	{ "Discover_collect_ironridge_overlook", "collect_ironridge_overlook", 920, 520 },
	{ "Discover_collect_ironridge_vein", "collect_ironridge_vein", 1100, 360 },
	{ "Discover_shortcut_repaired_bridge", "shortcut_repaired_bridge", 780, 1760 },
	{ "Discover_landmark_outpost", "landmark_outpost", 20, 1220 },
	{ "Discover_lore_old_outpost", "lore_old_outpost", 4, 1200 },
	{ "Discover_lore_ancient_seal", "lore_ancient_seal", 0, 2080 },
	{ "Discover_collect_ruins_causeway", "collect_ruins_causeway", 0, 2140 },
	{ "Discover_lore_regional_guardian", "lore_regional_guardian", 0, 2300 },
	{ "Discover_journal_oldwatch_1", "journal_oldwatch_1", 20, 2400 },
	{ "Discover_collect_ruins_library", "collect_ruins_library", 176, 2524 },
	{ "Discover_collect_oldwatch_seal", "collect_oldwatch_seal", 128, 2515 },
	{ "Discover_collect_ruins_temple", "collect_ruins_temple", -180, 2500 },
	{ "Discover_landmark_oldwatch_tower", "landmark_oldwatch_tower", 40, 2680 },
	{ "Discover_shortcut_oldwatch", "shortcut_oldwatch", 0, 2764 },
	{ "Discover_chest_oldwatch_hidden", "chest_oldwatch_hidden", 70, 2800 },
	{ "Discover_shortcut_ancient_seal", "shortcut_ancient_seal", 20, 2960 },
	{ "Discover_lore_lost_expedition", "lore_lost_expedition", 20, 3280 },
	{ "Discover_collect_ashen_expedition", "collect_ashen_expedition", 72, 3257 },
	{ "Discover_lore_ashen_change", "lore_ashen_change", 60, 3400 },
	{ "Discover_collect_ashen_basin", "collect_ashen_basin", -20, 3600 },
	{ "Discover_lore_ruins_dungeon", "lore_ruins_dungeon", 20, 3860 },
	{ "Discover_dungeon_oldwatch_entrance", "dungeon_oldwatch_entrance", 0, 4020 },
	{ "Discover_lore_sanctum_purpose", "lore_sanctum_purpose", 10, 4040 },
}
for _, row in ipairs(discoveryRows) do
	local name, id, x, z = row[1], row[2], row[3], row[4]
	local y = groundY(x, z, 18)
	local stone = part({
		Name = name,
		Size = Vector3.new(2.2, 2.4, 2.2),
		CFrame = CFrame.new(x, y + 1.2, z),
		Color = Color3.fromRGB(168, 162, 148),
		Material = Enum.Material.Limestone,
	})
	stone:SetAttribute("InteractId", id)
	stone:SetAttribute("InteractType", "Discover")
	stone:SetAttribute("DiscoverId", id)
	stone:SetAttribute("InteractRadius", 12)
	stone:SetAttribute("DisplayName", id)
	tagInteract(stone)
	stone.Parent = discoveries
end

local npcs = ensureFolderReset("NPCs")
local markerY = groundY(8, -4, 19)
local marker = part({
	Name = "InteractionMarker",
	Size = Vector3.new(2, 2, 2),
	CFrame = CFrame.new(8, markerY + 1, -4),
	Transparency = 1,
	CanCollide = false,
})
marker:SetAttribute("InteractId", "npc_npc_guide_mara")
marker:SetAttribute("InteractType", "Talk")
marker:SetAttribute("NpcId", "npc_guide_mara")
marker:SetAttribute("TalkId", "npc_guide_mara")
marker:SetAttribute("InteractRadius", 12)
tagInteract(marker)
marker.Parent = npcs

local ambience = ensureFolderReset("Ambience")
local beds = {
	{ "HavenBirds", 0, -20 },
	{ "GreenveilBirds", -520, 180 },
	{ "SilvermereWater", -760, -80 },
	{ "IronridgeWindBirds", 720, 180 },
	{ "RuinsAir", 0, 2500 },
	{ "AshenWind", 20, 3380 },
	{ "WayfarerBirds", 20, 1220 },
}
for _, row in ipairs(beds) do
	local name, x, z = row[1], row[2], row[3]
	local y = groundY(x, z, 18)
	local bed = part({
		Name = name,
		Size = Vector3.new(4, 4, 4),
		CFrame = CFrame.new(x, y + 8, z),
		Transparency = 1,
		CanCollide = false,
	})
	bed.Parent = ambience
end

-- Reseat remaining live markers by whole instance, never per descendant.
local function reseatPart(p: BasePart, extra: number)
	local y = groundY(p.Position.X, p.Position.Z, p.Position.Y)
	p.CFrame = CFrame.new(p.Position.X, y + extra, p.Position.Z) * (p.CFrame - p.CFrame.Position)
end

if world:FindFirstChild("Checkpoints") then
	for _, child in ipairs(world.Checkpoints:GetChildren()) do
		if child:IsA("BasePart") then
			reseatPart(child, child.Size.Y * 0.5)
		elseif child:IsA("Model") then
			local pivot = child:GetPivot()
			local y = groundY(pivot.Position.X, pivot.Position.Z, pivot.Position.Y)
			child:PivotTo(CFrame.new(pivot.Position.X, y + 1.2, pivot.Position.Z) * (pivot - pivot.Position))
		end
	end
end

local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
if spawn then
	reseatPart(spawn, spawn.Size.Y * 0.5 + 0.2)
end

-- Reseat Art models so occupancy sits on the rebuilt landforms.
local art = world:FindFirstChild("Art")
local reseated = 0
if art then
	for _, regionFolder in ipairs(art:GetChildren()) do
		for _, child in ipairs(regionFolder:GetChildren()) do
			if child:IsA("Model") then
				local pivot = child:GetPivot()
				local minY = math.huge
				for _, d in ipairs(child:GetDescendants()) do
					if d:IsA("BasePart") then
						minY = math.min(minY, d.Position.Y - d.Size.Y * 0.5)
					end
				end
				local y = groundY(pivot.Position.X, pivot.Position.Z, pivot.Position.Y)
				if minY < math.huge then
					local delta = y - minY
					if math.abs(delta) > 0.4 then
						child:PivotTo(pivot + Vector3.new(0, delta, 0))
						reseated += 1
					end
				end
			elseif child:IsA("BasePart") then
				local y = groundY(child.Position.X, child.Position.Z, child.Position.Y)
				local delta = y - (child.Position.Y - child.Size.Y * 0.5)
				if math.abs(delta) > 0.4 then
					child.CFrame = child.CFrame + Vector3.new(0, delta, 0)
					reseated += 1
				end
			end
		end
		task.wait()
	end
end

-- Tighten leftover rectangle bounds onto the irregular envelope.
local bounds = world:FindFirstChild("Boundaries")
if bounds then
	local function setBound(name: string, pos: Vector3, size: Vector3)
		local p = bounds:FindFirstChild(name)
		if p and p:IsA("BasePart") then
			p.Size = size
			p.CFrame = CFrame.new(pos)
			p.Transparency = 1
			p.CanCollide = true
		end
	end
	setBound("Bound_West", Vector3.new(-1900, 40, 400), Vector3.new(8, 80, 2048))
	setBound("Bound_West_S", Vector3.new(-1900, 40, -400), Vector3.new(8, 80, 700))
	setBound("Bound_West_N", Vector3.new(-1900, 40, 3176), Vector3.new(8, 80, 2048))
	setBound("Bound_East", Vector3.new(1880, 40, 400), Vector3.new(8, 80, 2048))
	setBound("Bound_East_S", Vector3.new(1880, 40, -400), Vector3.new(8, 80, 700))
	setBound("Bound_East_N", Vector3.new(1880, 40, 3176), Vector3.new(8, 80, 2048))
	setBound("Bound_South", Vector3.new(0, 40, -700), Vector3.new(2048, 80, 8))
	setBound("Bound_South_W", Vector3.new(-1400, 40, -700), Vector3.new(1000, 80, 8))
	setBound("Bound_South_E", Vector3.new(1400, 40, -700), Vector3.new(1000, 80, 8))
	setBound("Bound_North", Vector3.new(0, 40, 4540), Vector3.new(2048, 80, 8))
	setBound("Bound_North_W", Vector3.new(-1400, 40, 4540), Vector3.new(1000, 80, 8))
	setBound("Bound_North_E", Vector3.new(1400, 40, 4540), Vector3.new(1000, 80, 8))
end

return string.format(
	"restored hub=%d nodes=%d enemies=%d discoveries=%d artReseated=%d spawnY=%.1f",
	#hub:GetChildren(),
	#nodes:GetChildren(),
	#enemies:GetChildren(),
	#discoveries:GetChildren(),
	reseated,
	spawn and spawn.Position.Y or -1
)
