--!strict
-- Prompt 2 region dresser. Studio-only environment art. Does not award gameplay.

assert(game.PlaceId == 105526720975275, "wrong place")

local World = workspace:WaitForChild("World")
local Art = World:WaitForChild("Art")
local Kits = game.ServerStorage.Templates.Kits.FF_Prompt2
local RegionKits = game.ServerStorage.Templates.Kits.FF_Prompt2_Regions

local function groundY(x: number, z: number): number
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { workspace.Terrain }
	local hit = workspace:Raycast(Vector3.new(x, 500, z), Vector3.new(0, -1000, 0), params)
	return if hit then hit.Position.Y else 20
end

local function distPointSeg(px: number, pz: number, ax: number, az: number, bx: number, bz: number): number
	local dx, dz = bx - ax, bz - az
	local len2 = dx * dx + dz * dz
	if len2 < 1e-4 then
		local ox, oz = px - ax, pz - az
		return math.sqrt(ox * ox + oz * oz)
	end
	local t = math.clamp(((px - ax) * dx + (pz - az) * dz) / len2, 0, 1)
	local qx, qz = ax + dx * t, az + dz * t
	local ox, oz = px - qx, pz - qz
	return math.sqrt(ox * ox + oz * oz)
end

local ROUTES = {
	{ { 0, -30 }, { -160, 20 }, { -320, 80 }, { -460, 140 } },
	{ { -460, 140 }, { -640, 260 }, { -820, 360 }, { -1040, 680 } },
	{ { -1040, 680 }, { -700, 1100 }, { -200, 1500 }, { 60, 1680 } },
	{ { -460, 140 }, { -560, 40 }, { -640, -8 } },
	{ { 0, -30 }, { 180, 10 }, { 330, 55 }, { 460, 100 } },
	{ { 460, 100 }, { 620, 220 }, { 800, 360 }, { 980, 520 } },
	{ { 460, 100 }, { 280, 800 }, { 60, 1680 } },
	{ { 60, 1680 }, { 40, 1960 }, { 20, 2220 } },
	{ { 0, 2060 }, { -240, 2340 } },
	{ { 0, 2060 }, { 260, 2380 }, { 0, 2620 } },
	{ { 20, 2920 }, { 40, 3200 }, { 20, 3720 } },
	{ { 20, 2920 }, { -80, 3040 }, { -180, 3140 }, { -220, 3180 } },
	{ { 20, 2920 }, { 120, 3060 }, { 240, 3220 } },
}

local function nearRoute(x: number, z: number, margin: number): boolean
	for _, route in ROUTES do
		for i = 1, #route - 1 do
			if distPointSeg(x, z, route[i][1], route[i][2], route[i + 1][1], route[i + 1][2]) < margin then
				return true
			end
		end
	end
	return false
end

local function nearMarker(x: number, z: number, radius: number): boolean
	for _, folderName in { "ResourceNodes", "EnemySpawns", "Checkpoints", "Discoverables" } do
		local folder = World:FindFirstChild(folderName)
		if folder then
			for _, inst in folder:GetDescendants() do
				if inst:IsA("BasePart") then
					local dx, dz = inst.Position.X - x, inst.Position.Z - z
					if dx * dx + dz * dz < radius * radius then
						return true
					end
				end
			end
		end
	end
	return false
end

local function folder(parent: Instance, name: string): Folder
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA("Folder") then
		existing:ClearAllChildren()
		return existing
	end
	local created = Instance.new("Folder")
	created.Name = name
	created.Parent = parent
	return created
end

local function sitClone(kitName: string, parent: Instance, name: string, x: number, z: number, yaw: number, scale: number?, collide: boolean?): Model?
	local src = Kits:FindFirstChild(kitName)
	if not (src and src:IsA("Model")) then
		return nil
	end
	local clone = src:Clone()
	clone.Name = name
	if scale and scale ~= 1 then
		clone:ScaleTo(scale)
	end
	clone.Parent = parent
	clone:PivotTo(CFrame.new(clone:GetPivot().Position) * CFrame.Angles(0, yaw, 0))
	local y = groundY(x, z)
	local cf, size = clone:GetBoundingBox()
	clone:PivotTo(clone:GetPivot() + Vector3.new(x - cf.Position.X, (y + 0.04) - (cf.Position.Y - size.Y / 2), z - cf.Position.Z))
	for _, d in clone:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.CanTouch = false
			if collide == false then
				d.CanCollide = false
				d.CanQuery = false
			end
		end
	end
	return clone
end

local function sitKit(kitName: string, parent: Instance, name: string, x: number, z: number, yaw: number): Model?
	local src = RegionKits:FindFirstChild(kitName)
	if not (src and src:IsA("Model")) then
		return nil
	end
	local clone = src:Clone()
	clone.Name = name
	clone.Parent = parent
	clone:PivotTo(CFrame.new(clone:GetPivot().Position) * CFrame.Angles(0, yaw, 0))
	local y = groundY(x, z)
	local cf, size = clone:GetBoundingBox()
	clone:PivotTo(clone:GetPivot() + Vector3.new(x - cf.Position.X, (y + 0.04) - (cf.Position.Y - size.Y / 2), z - cf.Position.Z))
	for _, d in clone:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.CanTouch = false
		end
	end
	return clone
end

local function part(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, material: Enum.Material, collide: boolean?): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.CanCollide = if collide == nil then true else collide
	p.CanQuery = p.CanCollide
	p.CanTouch = false
	p.Parent = parent
	return p
end

local function scatter(
	parent: Folder,
	kitName: string,
	prefix: string,
	cx: number,
	cz: number,
	count: number,
	radius: number,
	scaleMin: number,
	scaleMax: number,
	routeMargin: number,
	collide: boolean
)
	local placed = 0
	local attempts = 0
	while placed < count and attempts < count * 8 do
		attempts += 1
		local ang = attempts * 2.399
		local r = radius * math.sqrt((attempts % 17) / 17)
		local x = cx + math.cos(ang) * r
		local z = cz + math.sin(ang) * r * 0.85
		if not nearRoute(x, z, routeMargin) and not nearMarker(x, z, 10) then
			local y = groundY(x, z)
			if y > 9.5 then
				placed += 1
				sitClone(kitName, parent, prefix .. placed, x, z, attempts * 0.7, scaleMin + (scaleMax - scaleMin) * ((attempts % 5) / 5), collide)
			end
		end
	end
	return placed
end

-- GREENVEIL
local green = Art:WaitForChild("Greenveil")
green:ClearAllChildren()
local outer = folder(green, "Outerwood")
local deep = folder(green, "Deepwood")
local lake = folder(green, "Silvermere")
local grove = folder(green, "AncientGrove")
scatter(outer, "Tree_Oak", "Oak", -460, 140, 28, 90, 0.75, 1.15, 12, true)
scatter(outer, "Foliage_Fern", "Fern", -460, 140, 18, 80, 0.8, 1.3, 8, false)
scatter(outer, "Rock_Boulder", "Rock", -500, 160, 8, 70, 0.7, 1.1, 10, true)
scatter(deep, "Tree_Oak", "Oak", -860, 400, 26, 110, 0.9, 1.3, 12, true)
scatter(deep, "Tree_Pine", "Pine", -820, 430, 10, 90, 0.8, 1.1, 12, true)
scatter(deep, "Foliage_Fern", "Fern", -860, 400, 16, 90, 0.9, 1.4, 8, false)
scatter(lake, "Foliage_Fern", "Reed", -780, -10, 14, 70, 0.8, 1.2, 8, false)
scatter(lake, "Rock_Boulder", "ShoreRock", -820, 10, 8, 60, 0.6, 1.0, 8, true)
sitClone("Tree_Hero", grove, "GroveHero", -1040, 680, 0.3, 1.25, true)
scatter(grove, "Tree_Oak", "Oak", -1040, 680, 12, 70, 0.8, 1.15, 14, true)
sitClone("Ruin_Column", grove, "GroveColumnA", -1024, 668, 0.2, 1.1, true)
sitClone("Ruin_Column", grove, "GroveColumnB", -1056, 692, 1.1, 0.9, true)
task.wait()

-- IRONRIDGE
local iron = Art:WaitForChild("Ironridge")
iron:ClearAllChildren()
local pass = folder(iron, "LowerPass")
local mines = folder(iron, "OldMines")
local ridge = folder(iron, "UpperRidge")
local veins = folder(iron, "DeepVeins")
scatter(pass, "Tree_Pine", "Pine", 460, 100, 14, 70, 0.8, 1.15, 12, true)
scatter(pass, "Rock_Boulder", "Rock", 500, 120, 8, 60, 0.8, 1.3, 10, true)
sitKit("Mine_Brace", pass, "PassBraceA", 448, 118, 0.2)
sitKit("Mine_Rail", pass, "PassRailA", 470, 108, 0.4)
sitKit("Prop_Crate", pass, "CampCrate", 478, 92, 0.3)
scatter(mines, "Rock_Boulder", "Rock", 720, 210, 8, 40, 0.7, 1.1, 8, true)
sitKit("Mine_Brace", mines, "MineBraceA", 704, 196, 0)
sitKit("Mine_Brace", mines, "MineBraceB", 716, 214, 0.4)
sitKit("Mine_Rail", mines, "MineRailA", 720, 208, 0.2)
sitKit("Prop_Barrel", mines, "OreBarrel", 728, 200, 0)
scatter(ridge, "Tree_Pine", "Pine", 980, 520, 10, 60, 0.7, 1.05, 12, true)
scatter(ridge, "Rock_Boulder", "Rock", 980, 520, 8, 50, 0.9, 1.4, 10, true)
sitClone("Rock_Boulder", veins, "CrystalShoulder", 848, 48, 0.5, 1.2, true)
sitKit("Mine_Brace", veins, "VeinBrace", 856, 88, 0.1)
task.wait()

-- WAYFARER
local way = Art:WaitForChild("Wayfarer")
way:ClearAllChildren()
local camp = folder(way, "Outpost")
sitClone("Outpost_Tent", camp, "TentA", 48, 1694, 0.4, 1.05, true)
sitClone("Outpost_Tent", camp, "TentB", 74, 1672, -0.6, 0.95, true)
sitKit("Prop_Crate", camp, "SupplyCrateA", 66, 1688, 0.2)
sitKit("Prop_Crate", camp, "SupplyCrateB", 69, 1685, -0.3)
sitKit("Prop_Barrel", camp, "SupplyBarrel", 54, 1676, 0)
local y = groundY(60, 1680)
part(camp, "SignPost", Vector3.new(0.4, 7, 0.4), CFrame.new(60, y + 3.5, 1664), Color3.fromRGB(62, 44, 34), Enum.Material.Wood)
part(camp, "SignBoard", Vector3.new(6, 2.2, 0.3), CFrame.new(60, y + 6.2, 1664), Color3.fromRGB(107, 74, 50), Enum.Material.WoodPlanks, false)
part(camp, "FireRing", Vector3.new(4, 0.5, 4), CFrame.new(58, y + 0.3, 1682), Color3.fromRGB(90, 94, 98), Enum.Material.Slate, false)
task.wait()

-- RUINS
local ruins = Art:WaitForChild("Ruins")
ruins:ClearAllChildren()
local causeway = folder(ruins, "Causeway")
local temple = folder(ruins, "SunkenTemple")
local library = folder(ruins, "Library")
local depths = folder(ruins, "HollowDepths")
for i = 0, 5 do
	sitClone("Ruin_Column", causeway, "CausewayColL" .. i, -10, 2040 + i * 12, 0, 1.05, true)
	sitClone("Ruin_Column", causeway, "CausewayColR" .. i, 10, 2040 + i * 12, 0, 1.0, true)
end
sitClone("Ruin_Arch", causeway, "CausewayArch", 0, 2088, 0, 1.3, true)
for i = 0, 3 do
	sitClone("Ruin_Column", temple, "TempleCol" .. i, -18 + i * 12, 2348, 0, 1.2, true)
end
sitClone("Ruin_Arch", temple, "TempleArch", 0, 2360, 0, 1.6, true)
sitKit("Ruin_Wall", temple, "TempleWallA", -22, 2372, 0.2)
sitKit("Ruin_Wall", temple, "TempleWallB", 22, 2372, -0.2)
sitKit("Ruin_Wall", library, "LibraryWallA", 236, 2352, 1.4)
sitKit("Ruin_Wall", library, "LibraryWallB", 248, 2370, 1.5)
local ly = groundY(242, 2364)
part(library, "ShelfA", Vector3.new(8, 6, 1.2), CFrame.new(238, ly + 3.2, 2356), Color3.fromRGB(107, 74, 50), Enum.Material.Wood)
part(library, "Desk", Vector3.new(5, 2.2, 2.4), CFrame.new(244, ly + 1.3, 2366), Color3.fromRGB(92, 68, 46), Enum.Material.Wood)
sitClone("Ruin_Column", depths, "DepthsColA", -8, 2560, 0, 1.1, true)
sitClone("Ruin_Column", depths, "DepthsColB", 8, 2560, 0, 1.1, true)
sitClone("Ruin_Arch", depths, "DepthsArch", 0, 2546, 0, 1.4, true)
task.wait()

-- ASHENWILDS
local ash = Art:WaitForChild("Ashenwilds")
ash:ClearAllChildren()
local trail = folder(ash, "Trail")
local ember = folder(ash, "EmberCaves")
local cinder = folder(ash, "CinderedGrove")
local basin = folder(ash, "ShatteredBasin")
scatter(trail, "Tree_Burnt", "Burnt", 20, 2920, 16, 70, 0.8, 1.2, 12, true)
scatter(trail, "Rock_Basalt", "Basalt", 24, 2960, 10, 60, 0.8, 1.3, 10, true)
sitKit("Prop_Crate", trail, "ExpeditionCrate", 34, 2932, 0.4)
sitKit("Prop_Barrel", trail, "ExpeditionBarrel", 30, 2926, 0)
sitClone("Rock_Basalt", ember, "MouthRockA", -100, 3056, 0.3, 1.4, true)
sitClone("Rock_Basalt", ember, "MouthRockB", -124, 3040, 1.1, 1.2, true)
scatter(cinder, "Tree_Burnt", "Burnt", 240, 3220, 12, 50, 0.9, 1.3, 12, true)
local cy = groundY(240, 3220)
for i = 0, 5 do
	local ang = i * math.pi / 3
	part(cinder, "StoneRing", Vector3.new(2.2, 1.4, 1.2), CFrame.new(240 + math.cos(ang) * 10, cy + 0.7, 3220 + math.sin(ang) * 10), Color3.fromRGB(70, 64, 60), Enum.Material.Basalt)
end
scatter(basin, "Rock_Basalt", "Basalt", 40, 3600, 8, 36, 0.8, 1.2, 16, true)
sitClone("Tree_Burnt", basin, "ArenaSentinel", 18, 3588, 0.4, 1.15, true)
task.wait()

-- SANCTUM APPROACH
local sanctum = Art:WaitForChild("SanctumApproach")
sanctum:ClearAllChildren()
local gate = folder(sanctum, "Gate")
sitClone("Ruin_Arch", gate, "SanctumArch", 20, 3720, 0, 1.8, true)
sitClone("Ruin_Column", gate, "GateColL", 10, 3712, 0, 1.3, true)
sitClone("Ruin_Column", gate, "GateColR", 30, 3712, 0, 1.3, true)
sitKit("Ruin_Wall", gate, "GateWallL", 4, 3728, 0.1)
sitKit("Ruin_Wall", gate, "GateWallR", 36, 3728, -0.1)

return {
	ok = true,
	greenveil = #green:GetDescendants(),
	ironridge = #iron:GetDescendants(),
	wayfarer = #way:GetDescendants(),
	ruins = #ruins:GetDescendants(),
	ashenwilds = #ash:GetDescendants(),
	sanctum = #sanctum:GetDescendants(),
}
