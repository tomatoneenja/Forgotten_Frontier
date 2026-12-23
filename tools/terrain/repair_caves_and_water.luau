-- Local cave, library-pool, and fishing-shore repairs. Does not clear the map.

local Terrain = workspace.Terrain
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Include
rayParams.FilterDescendantsInstances = { Terrain }

local function surfaceY(x: number, z: number): number?
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rayParams)
	return hit and hit.Position.Y or nil
end

local function lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

local CAVES = {
	{
		name = "OldMines",
		points = { { 700, 150 }, { 740, 175 }, { 790, 205 }, { 830, 235 } },
		radius = 10,
		floorDrop = 14,
		mat = Enum.Material.Rock,
	},
	{
		name = "DeepVeins",
		points = { { 740, 50 }, { 780, 30 }, { 820, 8 } },
		radius = 11,
		floorDrop = 14,
		mat = Enum.Material.Slate,
	},
	{
		name = "MineLift",
		points = { { 790, 205 }, { 830, 310 }, { 880, 430 } },
		radius = 8,
		floorDrop = 12,
		mat = Enum.Material.Rock,
	},
	{
		name = "HollowDepths",
		points = { { 0, 2740 }, { -10, 2780 }, { 0, 2840 }, { 20, 2900 } },
		radius = 11,
		floorDrop = 16,
		mat = Enum.Material.Limestone,
	},
	{
		name = "EmberCaves",
		points = { { -40, 3340 }, { -120, 3370 }, { -190, 3400 }, { -250, 3440 } },
		radius = 12,
		floorDrop = 14,
		mat = Enum.Material.Basalt,
	},
	{
		name = "Rootbound",
		points = {
			{ -860, 700 },
			{ -760, 1100 },
			{ -620, 1500 },
			{ -460, 1900 },
			{ -300, 2240 },
			{ -190, 2460 },
		},
		radius = 9,
		floorDrop = 12,
		mat = Enum.Material.Ground,
	},
}

local function samplePath(points: { { number } }, step: number): { { number } }
	local out = {}
	for i = 1, #points - 1 do
		local a, b = points[i], points[i + 1]
		local dx, dz = b[1] - a[1], b[2] - a[2]
		local len = math.sqrt(dx * dx + dz * dz)
		local n = math.max(1, math.floor(len / step))
		for s = 0, n - 1 do
			local t = s / n
			table.insert(out, { lerp(a[1], b[1], t), lerp(a[2], b[2], t) })
		end
	end
	table.insert(out, points[#points])
	return out
end

local carved = 0
for _, cave in ipairs(CAVES) do
	local samples = samplePath(cave.points, 8)
	-- Mouth ramp at the first point.
	local mouth = samples[1]
	local mouthSurf = surfaceY(mouth[1], mouth[2]) or 18
	for i = 0, 4 do
		local t = i / 4
		local y = lerp(mouthSurf - 1, mouthSurf - cave.floorDrop + 5, t)
		Terrain:FillBall(Vector3.new(mouth[1], y, mouth[2] + i * 3), cave.radius * 0.85, Enum.Material.Air)
	end
	for _, sample in ipairs(samples) do
		local x, z = sample[1], sample[2]
		local surf = surfaceY(x, z)
		if surf and surf > 8 then
			local floorY = surf - cave.floorDrop
			local tunnelY = floorY + 5
			Terrain:FillBall(Vector3.new(x, tunnelY, z), cave.radius, Enum.Material.Air)
			Terrain:FillBall(Vector3.new(x, floorY, z), cave.radius * 0.7, cave.mat)
			-- Restore a roof if the surface punched through.
			local after = surfaceY(x, z)
			if after == nil or after < surf - 2.5 then
				Terrain:FillBall(Vector3.new(x, surf - 1, z), cave.radius + 3, cave.mat)
			end
			carved += 1
		end
	end
	task.wait()
end

-- Library pool on the ruins terrace.
do
	local cx, cz = 176, 2524
	Terrain:FillBall(Vector3.new(cx, 14, cz), 18, Enum.Material.Air)
	Terrain:FillCylinder(CFrame.new(cx, 12.5, cz), 8, 16, Enum.Material.Water)
	Terrain:FillBall(Vector3.new(cx, 11, cz), 14, Enum.Material.Mud)
	Terrain:FillCylinder(CFrame.new(cx, 13.2, cz), 4, 14, Enum.Material.Water)
end

-- Soften a few bathtub banks with local sand/mud shelves.
local shores = {
	{ 0, -400, Enum.Material.Sand },
	{ -40, -430, Enum.Material.Sand },
	{ 40, -430, Enum.Material.Sand },
	{ -732, -40, Enum.Material.Sand },
	{ -700, -20, Enum.Material.Mud },
	{ -800, 10, Enum.Material.Sand },
	{ 680, 40, Enum.Material.Sand },
	{ 720, 120, Enum.Material.Sand },
	{ 0, 3520, Enum.Material.Ground },
	{ -80, 3560, Enum.Material.Basalt },
	{ 80, 3560, Enum.Material.Basalt },
}
for _, shore in ipairs(shores) do
	local y = surfaceY(shore[1], shore[2]) or 8
	if y > 7.2 then
		Terrain:FillBall(Vector3.new(shore[1], y - 1.5, shore[2]), 10, shore[3])
	end
end

-- Move fishing markers onto actual water or wet shore.
local nodes = workspace.World:FindFirstChild("ResourceNodes")
local fishMoves = {
	HavenDock_PH = { 16, -430 },
	IronridgeRiver_PH = { 680, 40 },
	LibraryPool_PH = { 176, 2524 },
	FishingPond_PH = { -748, -72 },
	SilvermereDock_PH = { -732, -48 },
	AshenLake_PH = { 0, 3600 },
}
if nodes then
	for name, xz in pairs(fishMoves) do
		local inst = nodes:FindFirstChild(name)
		if inst and inst:IsA("BasePart") then
			local y = surfaceY(xz[1], xz[2]) or 7
			inst.CFrame = CFrame.new(xz[1], y + 0.4, xz[2])
		end
	end
end

return "caves=" .. carved
