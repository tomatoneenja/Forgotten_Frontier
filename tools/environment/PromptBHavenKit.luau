--!strict
-- Prompt B Frontier Haven kit. Studio-authored environment art only.
-- Native Parts persist in the place. No gameplay logic.

local Kit = {}

Kit.C = {
	timber = Color3.fromRGB(107, 74, 50),
	timberDark = Color3.fromRGB(72, 48, 32),
	timberLight = Color3.fromRGB(138, 106, 74),
	plaster = Color3.fromRGB(230, 215, 190),
	plasterWarm = Color3.fromRGB(214, 196, 164),
	plasterCool = Color3.fromRGB(222, 214, 196),
	stone = Color3.fromRGB(201, 187, 163),
	stoneDark = Color3.fromRGB(150, 138, 120),
	stoneLight = Color3.fromRGB(216, 204, 182),
	slate = Color3.fromRGB(78, 86, 96),
	slateDark = Color3.fromRGB(58, 64, 74),
	slateLight = Color3.fromRGB(96, 104, 112),
	thatch = Color3.fromRGB(184, 154, 90),
	thatchDark = Color3.fromRGB(150, 122, 70),
	gold = Color3.fromRGB(198, 161, 91),
	teal = Color3.fromRGB(62, 140, 138),
	iron = Color3.fromRGB(52, 56, 62),
	ironLight = Color3.fromRGB(84, 88, 94),
	clothRed = Color3.fromRGB(140, 59, 50),
	clothBlue = Color3.fromRGB(63, 95, 122),
	clothCream = Color3.fromRGB(214, 196, 150),
	clothGreen = Color3.fromRGB(78, 104, 70),
	glass = Color3.fromRGB(86, 108, 116),
	leaf = Color3.fromRGB(62, 104, 58),
	leafLight = Color3.fromRGB(110, 143, 69),
	leafDark = Color3.fromRGB(47, 90, 56),
	bark = Color3.fromRGB(90, 64, 48),
	pave = Color3.fromRGB(168, 154, 132),
	paveDark = Color3.fromRGB(132, 120, 102),
	paveLight = Color3.fromRGB(186, 172, 148),
	earth = Color3.fromRGB(122, 98, 72),
	soot = Color3.fromRGB(48, 42, 38),
	ember = Color3.fromRGB(176, 92, 42),
	water = Color3.fromRGB(70, 120, 128),
	sack = Color3.fromRGB(176, 154, 112),
}

Kit.M = {
	wood = Enum.Material.Wood,
	plank = Enum.Material.WoodPlanks,
	plaster = Enum.Material.Plaster,
	stone = Enum.Material.Cobblestone,
	limestone = Enum.Material.Limestone,
	slate = Enum.Material.Slate,
	cloth = Enum.Material.Fabric,
	metal = Enum.Material.Metal,
	glass = Enum.Material.Glass,
	leaf = Enum.Material.Grass,
	ground = Enum.Material.Ground,
	smooth = Enum.Material.SmoothPlastic,
}

local C = Kit.C
local M = Kit.M

local terrainParams = RaycastParams.new()
terrainParams.FilterType = Enum.RaycastFilterType.Include
terrainParams.FilterDescendantsInstances = { workspace.Terrain }

function Kit.ground(x: number, z: number): (number, Enum.Material)
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -900, 0), terrainParams)
	if hit then
		return hit.Position.Y, hit.Material
	end
	return 24, Enum.Material.Grass
end

function Kit.model(parent: Instance, name: string): Model
	local m = Instance.new("Model")
	m.Name = name
	m.Parent = parent
	m:SetAttribute("FF_HavenKit", true)
	return m
end

function Kit.folder(parent: Instance, name: string): Folder
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = parent
	return f
end

local function finish(p: BasePart, parent: Instance, collide: boolean)
	p.Anchored = true
	p.CanCollide = collide
	p.CanQuery = collide
	p.CanTouch = false
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.CastShadow = true
	p.Parent = parent
end

function Kit.block(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, mat: Enum.Material, collide: boolean?): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = mat
	finish(p, parent, if collide == nil then true else collide)
	return p
end

function Kit.wedge(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, mat: Enum.Material, collide: boolean?): WedgePart
	local p = Instance.new("WedgePart")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Material = mat
	finish(p, parent, if collide == nil then true else collide)
	return p
end

function Kit.cyl(parent: Instance, name: string, height: number, diameter: number, cf: CFrame, color: Color3, mat: Enum.Material, collide: boolean?): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Shape = Enum.PartType.Cylinder
	p.Size = Vector3.new(height, diameter, diameter)
	-- Cylinder axis is X. Rotate so the caller's Y is the cylinder axis.
	p.CFrame = cf * CFrame.Angles(0, 0, math.rad(90))
	p.Color = color
	p.Material = mat
	finish(p, parent, if collide == nil then true else collide)
	return p
end

function Kit.ball(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, mat: Enum.Material, collide: boolean?): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Shape = Enum.PartType.Ball
	p.Size = Vector3.new(math.max(size.X, size.Y, size.Z), math.max(size.X, size.Y, size.Z), math.max(size.X, size.Y, size.Z))
	p.CFrame = cf
	p.Color = color
	p.Material = mat
	finish(p, parent, if collide == nil then false else collide)
	if size.X ~= size.Y or size.Y ~= size.Z then
		p.Shape = Enum.PartType.Block
		p.Size = size
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Sphere
		mesh.Parent = p
	end
	return p
end

-- Chamfered block: a core plus four edge bevels. Used for plinths and carved stone.
function Kit.chamfer(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, mat: Enum.Material, bevel: number, collide: boolean?): Model
	local m = Kit.model(parent, name)
	local b = math.min(bevel, size.X * 0.2, size.Y * 0.35, size.Z * 0.2)
	local col = if collide == nil then true else collide
	Kit.block(m, "Core", Vector3.new(size.X - b * 2, size.Y, size.Z - b * 2), cf, color, mat, col)
	Kit.block(m, "SideX", Vector3.new(size.X, size.Y - b * 2, size.Z - b * 2), cf, color, mat, col)
	Kit.block(m, "SideZ", Vector3.new(size.X - b * 2, size.Y - b * 2, size.Z), cf, color, mat, col)
	-- top bevel ring
	local top = cf * CFrame.new(0, size.Y / 2 - b / 2, 0)
	Kit.wedge(m, "BevelN", Vector3.new(size.X - b * 2, b, b), top * CFrame.new(0, 0, size.Z / 2 - b / 2), color, mat, false)
	Kit.wedge(m, "BevelS", Vector3.new(size.X - b * 2, b, b), top * CFrame.new(0, 0, -size.Z / 2 + b / 2) * CFrame.Angles(0, math.pi, 0), color, mat, false)
	Kit.wedge(m, "BevelE", Vector3.new(size.Z - b * 2, b, b), top * CFrame.new(size.X / 2 - b / 2, 0, 0) * CFrame.Angles(0, -math.pi / 2, 0), color, mat, false)
	Kit.wedge(m, "BevelW", Vector3.new(size.Z - b * 2, b, b), top * CFrame.new(-size.X / 2 + b / 2, 0, 0) * CFrame.Angles(0, math.pi / 2, 0), color, mat, false)
	return m
end

function Kit.pivot(m: Model, cf: CFrame)
	m.WorldPivot = cf
end

function Kit.light(parent: Instance, cf: CFrame, range: number, brightness: number, color: Color3?)
	local holder = Kit.block(parent, "LampCore", Vector3.new(0.7, 0.9, 0.7), cf, Color3.fromRGB(232, 186, 110), Enum.Material.Glass, false)
	holder.Transparency = 0.15
	local l = Instance.new("PointLight")
	l.Name = "WarmLight"
	l.Color = color or Color3.fromRGB(255, 196, 130)
	l.Range = range
	l.Brightness = brightness
	l.Shadows = false
	l.Parent = holder
	return holder
end

function Kit.lantern(parent: Instance, cf: CFrame, lit: boolean?)
	local m = Kit.model(parent, "Lantern")
	Kit.block(m, "Cap", Vector3.new(1.3, 0.25, 1.3), cf * CFrame.new(0, 0.75, 0), C.iron, M.metal, false)
	Kit.wedge(m, "CapRoof", Vector3.new(1.3, 0.45, 0.65), cf * CFrame.new(0, 1.1, 0.32), C.iron, M.metal, false)
	Kit.wedge(m, "CapRoof2", Vector3.new(1.3, 0.45, 0.65), cf * CFrame.new(0, 1.1, -0.32) * CFrame.Angles(0, math.pi, 0), C.iron, M.metal, false)
	Kit.block(m, "Base", Vector3.new(1.1, 0.2, 1.1), cf * CFrame.new(0, -0.7, 0), C.iron, M.metal, false)
	for _, o in { Vector3.new(0.5, 0, 0.5), Vector3.new(-0.5, 0, 0.5), Vector3.new(0.5, 0, -0.5), Vector3.new(-0.5, 0, -0.5) } do
		Kit.block(m, "Bar", Vector3.new(0.12, 1.3, 0.12), cf * CFrame.new(o), C.iron, M.metal, false)
	end
	if lit ~= false then
		Kit.light(m, cf, 14, 0.7)
	else
		Kit.block(m, "Glass", Vector3.new(0.7, 0.9, 0.7), cf, Color3.fromRGB(210, 176, 120), Enum.Material.Glass, false)
	end
	return m
end

function Kit.lampPost(parent: Instance, pos: Vector3)
	local m = Kit.model(parent, "LampPost")
	local y = Kit.ground(pos.X, pos.Z)
	local base = CFrame.new(pos.X, y, pos.Z)
	Kit.chamfer(m, "Foot", Vector3.new(1.8, 1.1, 1.8), base * CFrame.new(0, 0.35, 0), C.stoneDark, M.stone, 0.2)
	Kit.cyl(m, "Post", 8.2, 0.55, base * CFrame.new(0, 4.6, 0), C.timberDark, M.wood)
	Kit.block(m, "Arm", Vector3.new(0.3, 0.3, 2.2), base * CFrame.new(0, 8.4, 0.9), C.iron, M.metal, false)
	Kit.lantern(m, base * CFrame.new(0, 7.4, 1.8))
	Kit.pivot(m, base)
	return m
end

function Kit.sign(parent: Instance, cf: CFrame, text: string, width: number?)
	local m = Kit.model(parent, "Sign")
	local w = width or 5
	Kit.block(m, "Board", Vector3.new(w, 1.6, 0.3), cf, C.timberLight, M.plank, false)
	Kit.block(m, "FrameT", Vector3.new(w + 0.3, 0.2, 0.4), cf * CFrame.new(0, 0.85, 0), C.timberDark, M.wood, false)
	Kit.block(m, "FrameB", Vector3.new(w + 0.3, 0.2, 0.4), cf * CFrame.new(0, -0.85, 0), C.timberDark, M.wood, false)
	local board = m:FindFirstChild("Board") :: BasePart
	for _, face in { Enum.NormalId.Front, Enum.NormalId.Back } do
		local gui = Instance.new("SurfaceGui")
		gui.Face = face
		gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		gui.PixelsPerStud = 40
		gui.LightInfluence = 1
		gui.Parent = board
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Size = UDim2.fromScale(1, 1)
		label.Font = Enum.Font.Fantasy
		label.TextScaled = true
		label.TextColor3 = Color3.fromRGB(54, 36, 24)
		label.Text = text
		label.Parent = gui
	end
	return m
end

function Kit.fingerpost(parent: Instance, pos: Vector3, labels: { string }, yaw: number)
	local m = Kit.model(parent, "Fingerpost")
	local y = Kit.ground(pos.X, pos.Z)
	local base = CFrame.new(pos.X, y, pos.Z) * CFrame.Angles(0, yaw, 0)
	Kit.chamfer(m, "Foot", Vector3.new(1.6, 0.8, 1.6), base * CFrame.new(0, 0.2, 0), C.stoneDark, M.stone, 0.15)
	Kit.cyl(m, "Post", 9, 0.6, base * CFrame.new(0, 4.5, 0), C.timberDark, M.wood)
	for i, text in labels do
		local h = 8.2 - (i - 1) * 1.7
		local dir = (i % 2 == 0) and -1 or 1
		local arm = base * CFrame.new(dir * 2.3, h, 0)
		Kit.sign(m, arm, text, 4.4)
		Kit.wedge(m, "Tip", Vector3.new(0.3, 1.6, 0.8), base * CFrame.new(dir * 4.8, h, 0) * CFrame.Angles(0, dir > 0 and -math.pi / 2 or math.pi / 2, 0), C.timberLight, M.plank, false)
	end
	Kit.pivot(m, base)
	return m
end

function Kit.crate(parent: Instance, cf: CFrame, s: number?)
	local m = Kit.model(parent, "Crate")
	local k = s or 2.2
	Kit.block(m, "Body", Vector3.new(k, k, k), cf * CFrame.new(0, k / 2, 0), C.timberLight, M.plank)
	for _, y in { 0.25, k - 0.25 } do
		Kit.block(m, "Band", Vector3.new(k + 0.12, 0.22, k + 0.12), cf * CFrame.new(0, y, 0), C.timberDark, M.wood, false)
	end
	Kit.block(m, "Brace", Vector3.new(0.18, k * 1.2, 0.12), cf * CFrame.new(0, k / 2, k / 2 + 0.04) * CFrame.Angles(0, 0, math.rad(40)), C.timberDark, M.wood, false)
	return m
end

function Kit.barrel(parent: Instance, cf: CFrame, s: number?)
	local m = Kit.model(parent, "Barrel")
	local k = s or 1
	Kit.cyl(m, "Body", 2.6 * k, 1.9 * k, cf * CFrame.new(0, 1.3 * k, 0), C.timber, M.wood)
	Kit.cyl(m, "Belly", 1.2 * k, 2.15 * k, cf * CFrame.new(0, 1.3 * k, 0), C.timberLight, M.wood, false)
	Kit.cyl(m, "HoopA", 0.18 * k, 2.05 * k, cf * CFrame.new(0, 0.45 * k, 0), C.iron, M.metal, false)
	Kit.cyl(m, "HoopB", 0.18 * k, 2.05 * k, cf * CFrame.new(0, 2.15 * k, 0), C.iron, M.metal, false)
	Kit.cyl(m, "Lid", 0.12 * k, 1.7 * k, cf * CFrame.new(0, 2.62 * k, 0), C.timberDark, M.plank, false)
	return m
end

function Kit.sack(parent: Instance, cf: CFrame)
	local m = Kit.model(parent, "Sack")
	Kit.ball(m, "Body", Vector3.new(1.6, 1.8, 1.4), cf * CFrame.new(0, 0.85, 0), C.sack, M.cloth, true)
	Kit.cyl(m, "Neck", 0.5, 0.6, cf * CFrame.new(0, 1.8, 0), C.sack, M.cloth, false)
	return m
end

function Kit.bench(parent: Instance, cf: CFrame, len: number?)
	local m = Kit.model(parent, "Bench")
	local l = len or 6
	Kit.block(m, "Seat", Vector3.new(l, 0.35, 1.6), cf * CFrame.new(0, 1.7, 0), C.timberLight, M.plank)
	Kit.block(m, "Back", Vector3.new(l, 1.3, 0.25), cf * CFrame.new(0, 2.7, -0.7), C.timber, M.plank, false)
	for _, x in { -l / 2 + 0.5, l / 2 - 0.5 } do
		Kit.block(m, "Leg", Vector3.new(0.4, 1.6, 1.4), cf * CFrame.new(x, 0.8, 0), C.timberDark, M.wood)
	end
	return m
end

function Kit.table(parent: Instance, cf: CFrame, w: number, d: number)
	local m = Kit.model(parent, "Table")
	Kit.block(m, "Top", Vector3.new(w, 0.35, d), cf * CFrame.new(0, 3.1, 0), C.timberLight, M.plank)
	for _, o in { Vector3.new(w / 2 - 0.4, 0, d / 2 - 0.4), Vector3.new(-w / 2 + 0.4, 0, d / 2 - 0.4), Vector3.new(w / 2 - 0.4, 0, -d / 2 + 0.4), Vector3.new(-w / 2 + 0.4, 0, -d / 2 + 0.4) } do
		Kit.block(m, "Leg", Vector3.new(0.4, 3, 0.4), cf * CFrame.new(o.X, 1.5, o.Z), C.timberDark, M.wood)
	end
	return m
end

function Kit.cart(parent: Instance, cf: CFrame)
	local m = Kit.model(parent, "Handcart")
	Kit.block(m, "Bed", Vector3.new(3.2, 0.4, 5), cf * CFrame.new(0, 2.1, 0), C.timberLight, M.plank)
	Kit.block(m, "SideL", Vector3.new(0.25, 1, 5), cf * CFrame.new(-1.5, 2.7, 0), C.timber, M.plank, false)
	Kit.block(m, "SideR", Vector3.new(0.25, 1, 5), cf * CFrame.new(1.5, 2.7, 0), C.timber, M.plank, false)
	Kit.block(m, "Back", Vector3.new(3.2, 1, 0.25), cf * CFrame.new(0, 2.7, -2.4), C.timber, M.plank, false)
	for _, x in { -1.9, 1.9 } do
		local wheel = Kit.cyl(m, "Wheel", 0.3, 2.4, cf * CFrame.new(x, 1.2, 0) * CFrame.Angles(0, 0, 0), C.timberDark, M.wood, false)
		wheel.CFrame = cf * CFrame.new(x, 1.2, 0)
	end
	Kit.block(m, "ShaftL", Vector3.new(0.25, 0.25, 3.4), cf * CFrame.new(-0.8, 2.1, 4), C.timberDark, M.wood, false)
	Kit.block(m, "ShaftR", Vector3.new(0.25, 0.25, 3.4), cf * CFrame.new(0.8, 2.1, 4), C.timberDark, M.wood, false)
	return m
end

function Kit.fence(parent: Instance, a: Vector3, b: Vector3, height: number?)
	local m = Kit.model(parent, "Fence")
	local h = height or 3.4
	local delta = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
	local len = delta.Magnitude
	if len < 0.5 then
		return m
	end
	local n = math.max(1, math.floor(len / 5))
	local prev: Vector3? = nil
	for i = 0, n do
		local t = i / n
		local p = a:Lerp(b, t)
		local y = Kit.ground(p.X, p.Z)
		local post = Vector3.new(p.X, y, p.Z)
		Kit.block(m, "Post", Vector3.new(0.55, h + 0.6, 0.55), CFrame.new(post + Vector3.new(0, h / 2, 0)), C.timberDark, M.wood)
		Kit.block(m, "Cap", Vector3.new(0.7, 0.2, 0.7), CFrame.new(post + Vector3.new(0, h + 0.35, 0)), C.timber, M.wood, false)
		if prev then
			local mid = (prev + post) / 2
			local seg = (post - prev).Magnitude
			local cf = CFrame.lookAt(mid, post)
			Kit.block(m, "RailHi", Vector3.new(0.25, 0.35, seg), cf * CFrame.new(0, h - 0.6, 0), C.timber, M.wood, false)
			Kit.block(m, "RailLo", Vector3.new(0.25, 0.3, seg), cf * CFrame.new(0, 1.3, 0), C.timber, M.wood, false)
		end
		prev = post
	end
	return m
end

function Kit.stoneWall(parent: Instance, a: Vector3, b: Vector3, height: number?)
	local m = Kit.model(parent, "StoneWall")
	local h = height or 2.6
	local delta = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
	local len = delta.Magnitude
	local n = math.max(1, math.floor(len / 4))
	for i = 0, n - 1 do
		local p0 = a:Lerp(b, i / n)
		local p1 = a:Lerp(b, (i + 1) / n)
		local mid = (p0 + p1) / 2
		local y = Kit.ground(mid.X, mid.Z)
		local seg = (p1 - p0).Magnitude
		local cf = CFrame.lookAt(Vector3.new(mid.X, y, mid.Z), Vector3.new(p1.X, y, p1.Z))
		Kit.block(m, "Course", Vector3.new(1.3, h, seg + 0.1), cf * CFrame.new(0, h / 2 - 0.3, 0), if i % 2 == 0 then C.stone else C.stoneDark, M.stone)
		Kit.block(m, "Cap", Vector3.new(1.6, 0.35, seg + 0.2), cf * CFrame.new(0, h - 0.15, 0), C.stoneLight, M.limestone, false)
	end
	return m
end

function Kit.planter(parent: Instance, cf: CFrame, len: number)
	local m = Kit.model(parent, "Planter")
	Kit.chamfer(m, "Box", Vector3.new(len, 1.4, 2), cf * CFrame.new(0, 0.7, 0), C.stone, M.limestone, 0.15)
	Kit.block(m, "Soil", Vector3.new(len - 0.5, 0.2, 1.5), cf * CFrame.new(0, 1.35, 0), C.earth, M.ground, false)
	local count = math.max(2, math.floor(len / 1.6))
	for i = 1, count do
		local x = -len / 2 + (i - 0.5) * (len / count)
		local col = if i % 3 == 0 then Color3.fromRGB(176, 92, 78) elseif i % 3 == 1 then C.leafLight else Color3.fromRGB(196, 168, 86)
		Kit.ball(m, "Bloom", Vector3.new(1.1, 0.8, 1.1), cf * CFrame.new(x, 1.7, 0), col, M.leaf, false)
	end
	return m
end

function Kit.shrub(parent: Instance, pos: Vector3, s: number, seed: number)
	local m = Kit.model(parent, "Shrub")
	local y = Kit.ground(pos.X, pos.Z)
	local base = CFrame.new(pos.X, y, pos.Z)
	Kit.ball(m, "A", Vector3.new(2.6 * s, 1.8 * s, 2.4 * s), base * CFrame.new(0, 0.8 * s, 0), C.leafDark, M.leaf, false)
	Kit.ball(m, "B", Vector3.new(1.8 * s, 1.4 * s, 1.7 * s), base * CFrame.new(0.8 * s, 1.1 * s, 0.3 * s), C.leaf, M.leaf, false)
	if seed % 2 == 0 then
		Kit.ball(m, "C", Vector3.new(1.4 * s, 1.1 * s, 1.3 * s), base * CFrame.new(-0.7 * s, 0.9 * s, -0.4 * s), C.leafLight, M.leaf, false)
	end
	return m
end

-- Layered yard tree. Trunk is tapered; canopy is several offset masses.
function Kit.tree(parent: Instance, pos: Vector3, kind: string, scale: number, seed: number)
	local m = Kit.model(parent, "Tree_" .. kind)
	local y = Kit.ground(pos.X, pos.Z)
	local base = CFrame.new(pos.X, y - 0.4, pos.Z) * CFrame.Angles(0, seed * 1.7, 0)
	local s = scale
	if kind == "pine" then
		Kit.cyl(m, "Trunk", 10 * s, 1.3 * s, base * CFrame.new(0, 5 * s, 0), C.bark, M.wood)
		for i = 0, 3 do
			local h = (4 + i * 3.2) * s
			local d = (9 - i * 1.8) * s
			Kit.ball(m, "Tier", Vector3.new(d, 4.2 * s, d), base * CFrame.new(0, h, 0), if i % 2 == 0 then C.leafDark else C.leaf, M.leaf, false)
		end
	elseif kind == "old" then
		Kit.cyl(m, "Trunk", 9 * s, 3.2 * s, base * CFrame.new(0, 4.5 * s, 0), C.bark, M.wood)
		Kit.cyl(m, "TrunkUp", 6 * s, 2.2 * s, base * CFrame.new(0.6 * s, 11 * s, 0.2 * s) * CFrame.Angles(0, 0, math.rad(-8)), C.bark, M.wood)
		for i = 0, 3 do
			local a = i * math.pi / 2 + 0.4
			Kit.block(m, "Root", Vector3.new(1.2 * s, 1.1 * s, 4.5 * s), base * CFrame.Angles(0, a, 0) * CFrame.new(0, 0.5 * s, 2.4 * s) * CFrame.Angles(math.rad(12), 0, 0), C.bark, M.wood, false)
		end
		Kit.block(m, "Limb", Vector3.new(1.1 * s, 1.1 * s, 7 * s), base * CFrame.new(2.5 * s, 10 * s, 0) * CFrame.Angles(0, math.rad(70), math.rad(25)), C.bark, M.wood, false)
		local blobs = {
			{ 0, 15, 0, 11, 6.5, 10, C.leafDark },
			{ 4.5, 13.5, 1.5, 7.5, 5, 7, C.leaf },
			{ -4, 14, -1, 7, 5.2, 7.2, C.leaf },
			{ 1, 17.5, -2.5, 7, 4.5, 6.5, C.leafLight },
			{ -1.5, 13, 4, 6.5, 4.4, 6, C.leafDark },
		}
		for _, b in blobs do
			Kit.ball(m, "Canopy", Vector3.new(b[4] * s, b[5] * s, b[6] * s), base * CFrame.new(b[1] * s, b[2] * s, b[3] * s), b[7], M.leaf, false)
		end
	elseif kind == "orchard" then
		Kit.cyl(m, "Trunk", 6 * s, 1.2 * s, base * CFrame.new(0, 3 * s, 0), C.bark, M.wood)
		Kit.block(m, "Fork", Vector3.new(0.7 * s, 3 * s, 0.7 * s), base * CFrame.new(0.8 * s, 6.2 * s, 0) * CFrame.Angles(0, 0, math.rad(-30)), C.bark, M.wood, false)
		Kit.ball(m, "Canopy", Vector3.new(7 * s, 4.6 * s, 6.6 * s), base * CFrame.new(0, 8.2 * s, 0), C.leaf, M.leaf, false)
		Kit.ball(m, "Canopy2", Vector3.new(4.5 * s, 3.4 * s, 4.2 * s), base * CFrame.new(1.6 * s, 9.6 * s, 0.8 * s), C.leafLight, M.leaf, false)
		for i = 1, 4 do
			local a = i * 1.6
			Kit.ball(m, "Fruit", Vector3.new(0.45, 0.45, 0.45), base * CFrame.new(math.cos(a) * 3 * s, 7.6 * s, math.sin(a) * 3 * s), Color3.fromRGB(168, 64, 48), M.smooth, false)
		end
	else
		Kit.cyl(m, "Trunk", 8 * s, 1.6 * s, base * CFrame.new(0, 4 * s, 0), C.bark, M.wood)
		Kit.block(m, "Limb", Vector3.new(0.8 * s, 0.8 * s, 4 * s), base * CFrame.new(1.2 * s, 7.5 * s, 0) * CFrame.Angles(math.rad(-20), math.rad(80), 0), C.bark, M.wood, false)
		Kit.ball(m, "Canopy", Vector3.new(8.5 * s, 5.5 * s, 8 * s), base * CFrame.new(0, 10.5 * s, 0), C.leafDark, M.leaf, false)
		Kit.ball(m, "Canopy2", Vector3.new(6 * s, 4.4 * s, 5.5 * s), base * CFrame.new(2.2 * s, 12 * s, 1 * s), C.leaf, M.leaf, false)
		Kit.ball(m, "Canopy3", Vector3.new(5 * s, 3.8 * s, 5 * s), base * CFrame.new(-2 * s, 11.2 * s, -1.2 * s), C.leafLight, M.leaf, false)
	end
	Kit.pivot(m, base)
	return m
end

function Kit.woodpile(parent: Instance, cf: CFrame)
	local m = Kit.model(parent, "Woodpile")
	for row = 0, 2 do
		local n = 4 - row
		for i = 0, n - 1 do
			local x = (i - (n - 1) / 2) * 0.9
			local log = Kit.cyl(m, "Log", 3.2, 0.85, cf * CFrame.new(x, 0.45 + row * 0.75, 0), if (i + row) % 2 == 0 then C.bark else C.timberLight, M.wood, false)
			log.CFrame = cf * CFrame.new(x, 0.45 + row * 0.75, 0) * CFrame.Angles(0, math.pi / 2, 0)
		end
	end
	return m
end

function Kit.banner(parent: Instance, cf: CFrame, color: Color3)
	local m = Kit.model(parent, "Banner")
	Kit.block(m, "Cloth", Vector3.new(2.4, 6, 0.12), cf * CFrame.new(0, -3, 0), color, M.cloth, false)
	Kit.wedge(m, "Tail", Vector3.new(2.4, 1.2, 0.12), cf * CFrame.new(0, -6.6, 0) * CFrame.Angles(0, 0, 0), color, M.cloth, false)
	Kit.block(m, "Rod", Vector3.new(3, 0.2, 0.2), cf, C.iron, M.metal, false)
	Kit.block(m, "Emblem", Vector3.new(1.1, 1.1, 0.16), cf * CFrame.new(0, -2.4, 0), C.gold, M.cloth, false)
	return m
end

function Kit.well(parent: Instance, pos: Vector3)
	local m = Kit.model(parent, "Well")
	local y = Kit.ground(pos.X, pos.Z)
	local base = CFrame.new(pos.X, y, pos.Z)
	for i = 0, 7 do
		local a = i * math.pi / 4
		Kit.block(m, "Ring", Vector3.new(2.3, 2.6, 1.1), base * CFrame.Angles(0, a, 0) * CFrame.new(0, 1.2, 2.6), if i % 2 == 0 then C.stone else C.stoneDark, M.stone)
	end
	Kit.cyl(m, "Water", 0.2, 4.4, base * CFrame.new(0, 1.6, 0), C.water, M.glass, false)
	Kit.block(m, "PostL", Vector3.new(0.6, 6.5, 0.6), base * CFrame.new(-2.6, 4.5, 0), C.timberDark, M.wood)
	Kit.block(m, "PostR", Vector3.new(0.6, 6.5, 0.6), base * CFrame.new(2.6, 4.5, 0), C.timberDark, M.wood)
	Kit.block(m, "Beam", Vector3.new(6.2, 0.5, 0.5), base * CFrame.new(0, 7.6, 0), C.timber, M.wood, false)
	Kit.wedge(m, "RoofA", Vector3.new(6.8, 1.6, 2.2), base * CFrame.new(0, 8.6, 1.1) * CFrame.Angles(0, math.pi, 0), C.slate, M.slate, false)
	Kit.wedge(m, "RoofB", Vector3.new(6.8, 1.6, 2.2), base * CFrame.new(0, 8.6, -1.1), C.slate, M.slate, false)
	Kit.cyl(m, "Bucket", 1, 0.9, base * CFrame.new(0.4, 5.2, 0), C.timberLight, M.wood, false)
	Kit.pivot(m, base)
	return m
end

return Kit
