--!strict
-- Prompt 2 Haven builder. Studio-only environment art. Does not award gameplay.

local World = workspace:WaitForChild("World")
local ArtRoot = World:WaitForChild("Art"):WaitForChild("Haven")
local Kits = game.ServerStorage.Templates.Kits.FF_Prompt2

local C = {
	timber = Color3.fromRGB(107, 74, 50),
	dark = Color3.fromRGB(62, 44, 34),
	plaster = Color3.fromRGB(230, 215, 190),
	stone = Color3.fromRGB(200, 192, 176),
	slate = Color3.fromRGB(58, 66, 76),
	gold = Color3.fromRGB(198, 161, 91),
	teal = Color3.fromRGB(62, 140, 138),
	path = Color3.fromRGB(138, 122, 98),
	grass = Color3.fromRGB(86, 112, 64),
	iron = Color3.fromRGB(90, 94, 98),
	waterwood = Color3.fromRGB(92, 68, 46),
	ember = Color3.fromRGB(168, 92, 48),
	glass = Color3.fromRGB(92, 118, 128),
}

local function groundY(x: number, z: number): number
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { World }
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), params)
	return if hit then hit.Position.Y else 24
end

local function folder(parent: Instance, name: string): Folder
	local f = parent:FindFirstChild(name)
	if f and f:IsA("Folder") then
		f:ClearAllChildren()
		return f
	end
	local n = Instance.new("Folder")
	n.Name = name
	n.Parent = parent
	return n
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

local function wedge(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, material: Enum.Material): WedgePart
	local p = Instance.new("WedgePart")
	p.Name = name
	p.Anchored = true
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = material
	p.Parent = parent
	return p
end

local function model(parent: Instance, name: string): Model
	local m = Instance.new("Model")
	m.Name = name
	m.Parent = parent
	return m
end

local function sitClone(kitName: string, parent: Instance, name: string, x: number, z: number, yaw: number, scale: number?): Model?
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
	local bottom = cf.Position.Y - size.Y / 2
	clone:PivotTo(clone:GetPivot() + Vector3.new(x - cf.Position.X, (y + 0.05) - bottom, z - cf.Position.Z))
	for _, d in clone:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.CanTouch = false
		end
	end
	return clone
end

local function lantern(parent: Instance, x: number, z: number)
	local y = groundY(x, z)
	local m = model(parent, "Lantern")
	part(m, "Post", Vector3.new(0.45, 7.2, 0.45), CFrame.new(x, y + 3.6, z), C.dark, Enum.Material.Wood)
	part(m, "Arm", Vector3.new(1.4, 0.25, 0.25), CFrame.new(x + 0.6, y + 6.9, z), C.iron, Enum.Material.Metal, false)
	local lamp = part(m, "Lamp", Vector3.new(0.7, 0.9, 0.7), CFrame.new(x + 1.15, y + 6.5, z), C.gold, Enum.Material.SmoothPlastic, false)
	local light = Instance.new("PointLight")
	light.Brightness = 0.7
	light.Range = 14
	light.Color = Color3.fromRGB(255, 214, 150)
	light.Parent = lamp
end

local function crate(parent: Instance, x: number, z: number, yaw: number)
	local y = groundY(x, z)
	part(parent, "Crate", Vector3.new(2.2, 2.2, 2.2), CFrame.new(x, y + 1.1, z) * CFrame.Angles(0, yaw, 0), C.timber, Enum.Material.WoodPlanks, false)
end

local function barrel(parent: Instance, x: number, z: number)
	local y = groundY(x, z)
	local p = part(parent, "Barrel", Vector3.new(2.1, 2.6, 2.1), CFrame.new(x, y + 1.3, z), C.dark, Enum.Material.Wood, false)
	p.Shape = Enum.PartType.Cylinder
	p.CFrame = CFrame.new(x, y + 1.3, z) * CFrame.Angles(0, 0, math.rad(90))
end

local function bench(parent: Instance, x: number, z: number, yaw: number)
	local y = groundY(x, z)
	local cf = CFrame.new(x, y, z) * CFrame.Angles(0, yaw, 0)
	part(parent, "Seat", Vector3.new(4.4, 0.35, 1.3), cf * CFrame.new(0, 1.5, 0), C.timber, Enum.Material.Wood)
	part(parent, "Back", Vector3.new(4.4, 1.4, 0.25), cf * CFrame.new(0, 2.3, 0.55), C.dark, Enum.Material.Wood)
end

local function fenceRun(parent: Instance, x1: number, z1: number, x2: number, z2: number)
	local dx, dz = x2 - x1, z2 - z1
	local len = math.sqrt(dx * dx + dz * dz)
	local steps = math.max(1, math.floor(len / 6))
	for i = 0, steps do
		local t = i / steps
		local x = x1 + dx * t
		local z = z1 + dz * t
		local y = groundY(x, z)
		part(parent, "FencePost", Vector3.new(0.35, 3.2, 0.35), CFrame.new(x, y + 1.6, z), C.dark, Enum.Material.Wood)
	end
	local mx, mz = (x1 + x2) / 2, (z1 + z2) / 2
	local y = groundY(mx, mz)
	part(parent, "FenceRail", Vector3.new(len, 0.22, 0.22), CFrame.lookAt(Vector3.new(mx, y + 2.2, mz), Vector3.new(x2, y + 2.2, z2)) * CFrame.new(0, 0, -len / 2) * CFrame.Angles(0, math.rad(90), 0), C.timber, Enum.Material.Wood, false)
end

local function roof(parent: Instance, cx: number, cy: number, cz: number, w: number, d: number, rise: number, yaw: number)
	local cf = CFrame.new(cx, cy, cz) * CFrame.Angles(0, yaw, 0)
	wedge(parent, "RoofL", Vector3.new(d + 1.6, rise, w / 2 + 0.8), cf * CFrame.new(-w / 4, rise / 2, 0) * CFrame.Angles(0, math.rad(90), 0), C.slate, Enum.Material.Slate)
	wedge(parent, "RoofR", Vector3.new(d + 1.6, rise, w / 2 + 0.8), cf * CFrame.new(w / 4, rise / 2, 0) * CFrame.Angles(0, math.rad(-90), 0), C.slate, Enum.Material.Slate)
	part(parent, "Ridge", Vector3.new(0.45, 0.35, d + 1.8), cf * CFrame.new(0, rise + 0.1, 0), C.dark, Enum.Material.Wood, false)
end

local function window(parent: Instance, cf: CFrame)
	part(parent, "WindowFrame", Vector3.new(3.2, 4.0, 0.28), cf, C.dark, Enum.Material.Wood, false)
	part(parent, "WindowGlass", Vector3.new(2.5, 3.3, 0.12), cf * CFrame.new(0, 0, -0.08), C.glass, Enum.Material.Glass, false)
end

type HouseOpts = {
	name: string,
	x: number,
	z: number,
	w: number,
	d: number,
	h: number,
	yaw: number,
	plaster: boolean,
	chimney: boolean,
	interior: boolean,
	floors: number,
}

local function building(parent: Instance, o: HouseOpts): Model
	local y = groundY(o.x, o.z)
	local m = model(parent, o.name)
	local cf = CFrame.new(o.x, y, o.z) * CFrame.Angles(0, o.yaw, 0)
	local wallColor = if o.plaster then C.plaster else C.timber
	local wallMat = if o.plaster then Enum.Material.SmoothPlastic else Enum.Material.WoodPlanks
	part(m, "Foundation", Vector3.new(o.w + 1.2, 1.1, o.d + 1.2), cf * CFrame.new(0, 0.55, 0), C.stone, Enum.Material.Limestone)
	part(m, "Floor", Vector3.new(o.w - 0.4, 0.4, o.d - 0.4), cf * CFrame.new(0, 1.2, 0), C.timber, Enum.Material.WoodPlanks)
	local wallH = o.h
	local wallY = 1.2 + wallH / 2
	-- Back and sides
	part(m, "WallBack", Vector3.new(o.w, wallH, 0.7), cf * CFrame.new(0, wallY, o.d / 2 - 0.35), wallColor, wallMat)
	part(m, "WallLeft", Vector3.new(0.7, wallH, o.d), cf * CFrame.new(-o.w / 2 + 0.35, wallY, 0), wallColor, wallMat)
	part(m, "WallRight", Vector3.new(0.7, wallH, o.d), cf * CFrame.new(o.w / 2 - 0.35, wallY, 0), wallColor, wallMat)
	-- Front with door gap
	local doorW = 5.4
	local side = (o.w - doorW) / 2
	part(m, "WallFrontL", Vector3.new(side, wallH, 0.7), cf * CFrame.new(-(doorW / 2 + side / 2), wallY, -o.d / 2 + 0.35), wallColor, wallMat)
	part(m, "WallFrontR", Vector3.new(side, wallH, 0.7), cf * CFrame.new(doorW / 2 + side / 2, wallY, -o.d / 2 + 0.35), wallColor, wallMat)
	part(m, "Lintel", Vector3.new(doorW + 0.4, wallH - 8.4, 0.7), cf * CFrame.new(0, 1.2 + 8.4 + (wallH - 8.4) / 2, -o.d / 2 + 0.35), wallColor, wallMat)
	part(m, "DoorLeaf", Vector3.new(5.0, 8.0, 0.28), cf * CFrame.new(1.6, 5.2, -o.d / 2 - 0.05) * CFrame.Angles(0, math.rad(70), 0), C.dark, Enum.Material.Wood, false)
	-- Timber posts
	for _, sx in { -1, 1 } do
		for _, sz in { -1, 1 } do
			part(m, "Post", Vector3.new(0.7, wallH + 0.4, 0.7), cf * CFrame.new(sx * (o.w / 2 - 0.2), wallY, sz * (o.d / 2 - 0.2)), C.dark, Enum.Material.Wood)
		end
	end
	window(m, cf * CFrame.new(-o.w / 2 - 0.05, 6.2, 0) * CFrame.Angles(0, math.rad(90), 0))
	window(m, cf * CFrame.new(o.w / 2 + 0.05, 6.2, 0) * CFrame.Angles(0, math.rad(-90), 0))
	if o.floors > 1 then
		window(m, cf * CFrame.new(-o.w * 0.22, 6.2, -o.d / 2 - 0.05))
		window(m, cf * CFrame.new(o.w * 0.22, 6.2, -o.d / 2 - 0.05))
		part(m, "UpperBand", Vector3.new(o.w + 0.4, 0.45, o.d + 0.4), cf * CFrame.new(0, 12.4, 0), C.dark, Enum.Material.Wood, false)
	end
	roof(m, o.x, y + 1.2 + wallH, o.z, o.w, o.d, 5.2, o.yaw)
	if o.chimney then
		part(m, "Chimney", Vector3.new(2.2, 8.5, 2.2), cf * CFrame.new(o.w * 0.28, wallH + 5.4, o.d * 0.18), C.stone, Enum.Material.Limestone)
	end
	if o.interior then
		part(m, "Counter", Vector3.new(o.w * 0.45, 2.4, 1.6), cf * CFrame.new(0, 2.5, o.d * 0.18), C.timber, Enum.Material.Wood)
		part(m, "Shelf", Vector3.new(o.w * 0.5, 0.3, 1.1), cf * CFrame.new(-o.w * 0.15, 5.4, o.d / 2 - 1.1), C.dark, Enum.Material.Wood, false)
	end
	part(m, "Step", Vector3.new(6.2, 0.45, 2.2), cf * CFrame.new(0, 0.85, -o.d / 2 - 1.0), C.stone, Enum.Material.Limestone)
	return m
end

local function pave(parent: Instance, x: number, z: number, w: number, d: number)
	local y = groundY(x, z)
	part(parent, "Pave", Vector3.new(w, 0.28, d), CFrame.new(x, y + 0.12, z), C.path, Enum.Material.Cobblestone)
end

-- Clear previous Prompt 2 Haven art only.
ArtRoot:ClearAllChildren()

local streets = folder(ArtRoot, "Streets")
local plaza = folder(ArtRoot, "Plaza")
local arrival = folder(ArtRoot, "Arrival")
local hallF = folder(ArtRoot, "Hall")
local forgeF = folder(ArtRoot, "Forge")
local marketF = folder(ArtRoot, "Market")
local storageF = folder(ArtRoot, "Storage")
local trainF = folder(ArtRoot, "Training")
local homes = folder(ArtRoot, "Residences")
local dockF = folder(ArtRoot, "Dock")
local gateF = folder(ArtRoot, "Gate")
local dress = folder(ArtRoot, "Dressing")

pave(streets, 0, -10, 16, 220)
pave(streets, 0, 0, 70, 16)
pave(plaza, 6, 0, 46, 50)
pave(arrival, 0, -84, 36, 28)

-- Plaza landmark: generated standing stone, with a part fallback.
do
	local used = sitClone("Monument_Haven", plaza, "HavenMonument", 0, 6, 0, 1)
	if not used then
		local y = groundY(0, 6)
		local mon = model(plaza, "HavenMonument")
		part(mon, "Plinth", Vector3.new(10, 1.6, 10), CFrame.new(0, y + 0.8, 6), C.stone, Enum.Material.Limestone)
		part(mon, "Shaft", Vector3.new(4.2, 22, 4.2), CFrame.new(0, y + 12.4, 6), C.stone, Enum.Material.Limestone)
		part(mon, "Inlay", Vector3.new(4.5, 1.1, 4.5), CFrame.new(0, y + 16.5, 6), C.teal, Enum.Material.SmoothPlastic, false)
		part(mon, "GoldBand", Vector3.new(4.7, 0.45, 4.7), CFrame.new(0, y + 20.8, 6), C.gold, Enum.Material.Metal, false)
		part(mon, "Crown", Vector3.new(5.4, 2.2, 5.4), CFrame.new(0, y + 24.4, 6), C.slate, Enum.Material.Slate)
	end
	sitClone("Tree_Oak", plaza, "PlazaOak", 16, 14, 0.4, 1.15)
	sitClone("Rock_Boulder", plaza, "PlazaRock", -18, 18, 0.6, 0.7)
end

building(hallF, { name = "AdventurersHall", x = 0, z = -42, w = 34, d = 26, h = 16, yaw = 0, plaster = true, chimney = true, interior = true, floors = 2 })
do
	local y = groundY(0, -28)
	part(hallF, "BannerPole", Vector3.new(0.4, 14, 0.4), CFrame.new(-14, y + 7, -28), C.dark, Enum.Material.Wood)
	part(hallF, "Banner", Vector3.new(0.2, 6, 3.2), CFrame.new(-13.6, y + 10, -28), C.teal, Enum.Material.Fabric, false)
end
building(forgeF, { name = "Blacksmith", x = -70, z = 10, w = 28, d = 22, h = 14, yaw = math.rad(-90), plaster = false, chimney = true, interior = true, floors = 1 })
building(storageF, { name = "StorageHouse", x = 62, z = 62, w = 26, d = 22, h = 13, yaw = 0, plaster = false, chimney = false, interior = true, floors = 1 })
building(trainF, { name = "TrainingShed", x = -78, z = 70, w = 16, d = 12, h = 10, yaw = math.rad(-90), plaster = false, chimney = false, interior = false, floors = 1 })
building(marketF, { name = "MarketHall", x = 88, z = 8, w = 22, d = 18, h = 13, yaw = math.rad(90), plaster = true, chimney = false, interior = true, floors = 1 })

-- Market stalls
for i, spec in {
	{ 64, 4, 0 },
	{ 76, 10, 0.2 },
	{ 68, 18, -0.15 },
} do
	local y = groundY(spec[1], spec[2])
	local stall = model(marketF, "Stall" .. i)
	part(stall, "Deck", Vector3.new(10, 0.5, 8), CFrame.new(spec[1], y + 0.4, spec[2]), C.timber, Enum.Material.WoodPlanks)
	part(stall, "PostL", Vector3.new(0.4, 7, 0.4), CFrame.new(spec[1] - 4.4, y + 3.7, spec[2] - 3.4), C.dark, Enum.Material.Wood)
	part(stall, "PostR", Vector3.new(0.4, 7, 0.4), CFrame.new(spec[1] + 4.4, y + 3.7, spec[2] - 3.4), C.dark, Enum.Material.Wood)
	part(stall, "Awning", Vector3.new(11, 0.28, 8.6), CFrame.new(spec[1], y + 7.2, spec[2]), if i == 2 then C.teal else C.gold, Enum.Material.Fabric, false)
	part(stall, "Counter", Vector3.new(8.5, 2.2, 1.5), CFrame.new(spec[1], y + 1.6, spec[2] - 2.4), C.timber, Enum.Material.Wood)
end

building(homes, { name = "HomeWestCottage", x = -92, z = -36, w = 18, d = 20, h = 11, yaw = math.rad(80), plaster = false, chimney = true, interior = false, floors = 1 })
building(homes, { name = "HomeWestJetty", x = -96, z = -8, w = 18, d = 22, h = 16, yaw = math.rad(95), plaster = true, chimney = true, interior = false, floors = 2 })
building(homes, { name = "HomeEastLong", x = 94, z = -34, w = 24, d = 16, h = 12, yaw = math.rad(-85), plaster = false, chimney = false, interior = false, floors = 1 })
building(homes, { name = "HomeEastPlaster", x = 98, z = -6, w = 18, d = 18, h = 13, yaw = math.rad(-100), plaster = true, chimney = true, interior = false, floors = 1 })
building(homes, { name = "HomeFisher", x = -28, z = -118, w = 16, d = 18, h = 11, yaw = 0.1, plaster = false, chimney = true, interior = false, floors = 1 })

-- Arrival and gate
do
	local y = groundY(0, -96)
	part(arrival, "ArchL", Vector3.new(2.2, 12, 2.2), CFrame.new(-8, y + 6, -96), C.stone, Enum.Material.Limestone)
	part(arrival, "ArchR", Vector3.new(2.2, 12, 2.2), CFrame.new(8, y + 6, -96), C.stone, Enum.Material.Limestone)
	part(arrival, "ArchTop", Vector3.new(18.4, 1.6, 2.4), CFrame.new(0, y + 12.4, -96), C.timber, Enum.Material.Wood)
	sitClone("Gate_ArchStudy", gateF, "NorthGateArch", 0, 110, 0, 1.8)
end

-- Dock along live cove
do
	local shoreZ = -258
	for i = 0, 17 do
		local z = shoreZ - i * 6
		local y = math.max(groundY(18, z), 9.1)
		part(dockF, "Pier", Vector3.new(10, 0.55, 6.2), CFrame.new(18, y + 0.4, z), C.waterwood, Enum.Material.WoodPlanks)
		part(dockF, "PostL", Vector3.new(0.6, 5.2, 0.6), CFrame.new(13.4, y - 1.6, z), C.dark, Enum.Material.Wood)
		part(dockF, "PostR", Vector3.new(0.6, 5.2, 0.6), CFrame.new(22.6, y - 1.6, z), C.dark, Enum.Material.Wood)
	end
	building(dockF, { name = "FishHut", x = 34, z = -248, w = 14, d = 12, h = 10, yaw = math.rad(200), plaster = false, chimney = false, interior = true, floors = 1 })
	pave(streets, 8, -200, 10, 220)
end

-- Dressing clusters
bench(plaza, -12, -8, 0.2)
bench(plaza, 12, -8, -0.2)
bench(plaza, -14, 16, math.rad(180))
lantern(dress, -10, -70)
lantern(dress, 10, -70)
lantern(dress, -10, -20)
lantern(dress, 10, -20)
lantern(dress, -10, 24)
lantern(dress, 10, 24)
lantern(dress, -10, 70)
lantern(dress, 10, 70)
lantern(dress, 26, -250)
do
	local y = groundY(-52, 10)
	part(forgeF, "Hearth", Vector3.new(6, 3.2, 4), CFrame.new(-52, y + 2.0, 10), C.stone, Enum.Material.Limestone)
	local glow = part(forgeF, "ForgeGlow", Vector3.new(3.2, 1.4, 2.2), CFrame.new(-52, y + 2.4, 10), C.ember, Enum.Material.Neon, false)
	local fire = Instance.new("PointLight")
	fire.Brightness = 1.1
	fire.Range = 16
	fire.Color = Color3.fromRGB(255, 148, 72)
	fire.Parent = glow
end
crate(forgeF, -58, 2, 0.3)
crate(forgeF, -56, 6, -0.4)
barrel(forgeF, -60, 16)
crate(marketF, 82, 4, 0.5)
barrel(marketF, 84, 12)
crate(storageF, 52, 54, 0.2)
crate(storageF, 50, 58, -0.3)
barrel(dockF, 28, -246)
crate(dockF, 30, -252, 0.4)
sitClone("Foliage_Fern", dress, "ArrivalFernA", -16, -88, 0.4, 1.1)
sitClone("Foliage_Fern", dress, "ArrivalFernB", 18, -90, 1.2, 0.9)
sitClone("Tree_Oak", homes, "YardOakWest", -110, -22, 0.7, 0.85)
sitClone("Tree_Pine", homes, "YardPineEast", 112, -20, 1.1, 0.8)

fenceRun(trainF, -90, 50, -50, 50)
fenceRun(trainF, -90, 50, -90, 78)
fenceRun(homes, -104, -48, -80, -48)

-- Training dummies stay gameplay; add readable posts
do
	local y = groundY(-68, 64)
	part(trainF, "DummyPostA", Vector3.new(0.5, 5, 0.5), CFrame.new(-64, y + 2.5, 62), C.dark, Enum.Material.Wood)
	part(trainF, "DummyPostB", Vector3.new(0.5, 5, 0.5), CFrame.new(-72, y + 2.5, 66), C.dark, Enum.Material.Wood)
end

return {
	ok = true,
	havenChildren = #ArtRoot:GetChildren(),
	monumentY = groundY(0, 6),
}
