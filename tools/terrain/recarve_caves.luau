-- Recarve walkable cave tunnels under existing roofs.
-- Air balls stay below the sampled surface so roofs remain.

local Terrain = workspace.Terrain
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Include
rayParams.FilterDescendantsInstances = { Terrain }

local function surfaceHit(x: number, z: number)
	return workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rayParams)
end

local function lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

local CAVES = {
	{ name = "OldMines", points = { { 700, 150 }, { 740, 175 }, { 790, 205 }, { 830, 235 } }, radius = 6.5, drop = 16, mat = Enum.Material.Rock },
	{ name = "DeepVeins", points = { { 740, 50 }, { 780, 30 }, { 820, 8 } }, radius = 6.5, drop = 16, mat = Enum.Material.Slate },
	{ name = "MineLift", points = { { 790, 205 }, { 860, 320 }, { 900, 460 } }, radius = 6, drop = 14, mat = Enum.Material.Rock },
	{ name = "HollowDepths", points = { { 0, 2740 }, { -10, 2780 }, { 0, 2840 }, { 20, 2900 } }, radius = 6.5, drop = 18, mat = Enum.Material.Limestone },
	{ name = "EmberCaves", points = { { -40, 3340 }, { -120, 3370 }, { -190, 3400 }, { -250, 3440 } }, radius = 7, drop = 16, mat = Enum.Material.Basalt },
	{
		name = "Rootbound",
		points = { { -860, 700 }, { -760, 1100 }, { -620, 1500 }, { -460, 1900 }, { -300, 2240 }, { -190, 2460 } },
		radius = 6,
		drop = 14,
		mat = Enum.Material.Ground,
	},
}

local function samplePath(points, step)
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
local punched = 0
for _, cave in ipairs(CAVES) do
	local samples = samplePath(cave.points, 6)
	local mouth = samples[1]
	local mouthHit = surfaceHit(mouth[1], mouth[2])
	local mouthSurf = mouthHit and mouthHit.Position.Y or 18
	-- Entrance ramp: step down from the mouth without removing the whole hillside.
	for i = 0, 5 do
		local t = i / 5
		local y = lerp(mouthSurf - 2, mouthSurf - cave.drop + 5, t)
		Terrain:FillBall(Vector3.new(mouth[1], y, mouth[2] + i * 2.4), 5, Enum.Material.Air)
	end
	for _, sample in ipairs(samples) do
		local x, z = sample[1], sample[2]
		local hit = surfaceHit(x, z)
		if hit and hit.Position.Y > 9 then
			local surf = hit.Position.Y
			local floorY = surf - cave.drop
			local airY = floorY + 5
			-- Keep the top of the air ball at least 4 studs under the roof.
			if airY + cave.radius < surf - 3.5 then
				Terrain:FillBall(Vector3.new(x, airY, z), cave.radius, Enum.Material.Air)
				Terrain:FillBall(Vector3.new(x, floorY + 1.5, z), cave.radius * 0.55, cave.mat)
				carved += 1
			end
			local after = surfaceHit(x, z)
			if after == nil or after.Position.Y < surf - 2 then
				Terrain:FillBall(Vector3.new(x, surf - 0.5, z), 5, hit.Material)
				punched += 1
			end
		end
	end
	task.wait()
end

-- Library pool: open a shallow basin and fill water without flooding the terrace.
do
	local cx, cz = 176, 2524
	local hit = surfaceHit(cx, cz)
	local surf = hit and hit.Position.Y or 24
	Terrain:FillCylinder(CFrame.new(cx, surf - 3, cz), 8, 14, Enum.Material.Air)
	Terrain:FillCylinder(CFrame.new(cx, surf - 5.5, cz), 3, 12, Enum.Material.Mud)
	Terrain:FillCylinder(CFrame.new(cx, surf - 3.2, cz), 3.2, 11, Enum.Material.Water)
end

return string.format("carved=%d punched=%d", carved, punched)
