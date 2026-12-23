-- Voxel cave carve: keep a solid roof, open a walkable tunnel, restore punched mouths.

local Terrain = workspace.Terrain
local RES = 4
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Include
rayParams.FilterDescendantsInstances = { Terrain }

local function surfaceY(x: number, z: number): number?
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rayParams)
	return hit and hit.Position.Y or nil
end

local function lerp(a, b, t)
	return a + (b - a) * t
end

local function distToSeg(px, pz, ax, az, bx, bz)
	local abx, abz = bx - ax, bz - az
	local apx, apz = px - ax, pz - az
	local ab2 = abx * abx + abz * abz
	local t = 0
	if ab2 > 0 then
		t = math.clamp((apx * abx + apz * abz) / ab2, 0, 1)
	end
	local dx, dz = px - (ax + abx * t), pz - (az + abz * t)
	return math.sqrt(dx * dx + dz * dz)
end

local CAVES = {
	{ points = { { 708, 158 }, { 740, 175 }, { 790, 205 }, { 830, 235 } }, radius = 8, drop = 14, roof = 8, mat = Enum.Material.Rock },
	{ points = { { 748, 46 }, { 780, 30 }, { 812, 12 } }, radius = 8, drop = 14, roof = 8, mat = Enum.Material.Slate },
	{ points = { { 800, 220 }, { 850, 320 }, { 890, 450 } }, radius = 7, drop = 13, roof = 8, mat = Enum.Material.Rock },
	{ points = { { 0, 2752 }, { -8, 2780 }, { 0, 2840 }, { 16, 2892 } }, radius = 8, drop = 16, roof = 10, mat = Enum.Material.Limestone },
	{ points = { { -52, 3348 }, { -120, 3370 }, { -190, 3400 }, { -242, 3434 } }, radius = 8, drop = 14, roof = 8, mat = Enum.Material.Basalt },
	{
		points = { { -848, 712 }, { -760, 1100 }, { -620, 1500 }, { -460, 1900 }, { -300, 2240 }, { -200, 2448 } },
		radius = 7,
		drop = 13,
		roof = 8,
		mat = Enum.Material.Ground,
	},
}

local function restoreRoof(x, z, targetY, mat)
	local y = surfaceY(x, z)
	if y == nil or y < targetY - 1.5 then
		Terrain:FillBall(Vector3.new(x, targetY - 1, z), 7, mat)
	end
end

-- Repair previously punched mouths / surfaces first.
local repairs = {
	{ 700, 150, 20, Enum.Material.Rock },
	{ 720, 180, 18, Enum.Material.Rock },
	{ -40, 3340, 16, Enum.Material.Basalt },
	{ -190, 3400, 16, Enum.Material.Basalt },
	{ -860, 700, 22, Enum.Material.LeafyGrass },
	{ -820, 680, 22, Enum.Material.LeafyGrass },
}
for _, r in ipairs(repairs) do
	restoreRoof(r[1], r[2], r[3], r[4])
end
task.wait()

local carved = 0
for _, cave in ipairs(CAVES) do
	local minX, maxX, minZ, maxZ = 1e9, -1e9, 1e9, -1e9
	for _, p in ipairs(cave.points) do
		minX = math.min(minX, p[1])
		maxX = math.max(maxX, p[1])
		minZ = math.min(minZ, p[2])
		maxZ = math.max(maxZ, p[2])
	end
	minX -= 20
	maxX += 20
	minZ -= 20
	maxZ += 20
	for z0 = minZ, maxZ, 32 do
		for x0 = minX, maxX, 32 do
			local x1 = math.min(x0 + 32, maxX)
			local z1 = math.min(z0 + 32, maxZ)
			local region = Region3.new(Vector3.new(x0, -8, z0), Vector3.new(x1, 72, z1)):ExpandToGrid(RES)
			local mats, occ = Terrain:ReadVoxels(region, RES)
			local size = mats.Size
			local origin = region.CFrame.Position - region.Size / 2
			local changed = false
			for ix = 1, size.X do
				for iz = 1, size.Z do
					local wx = origin.X + (ix - 0.5) * RES
					local wz = origin.Z + (iz - 0.5) * RES
					local best = 1e9
					for i = 1, #cave.points - 1 do
						local d = distToSeg(wx, wz, cave.points[i][1], cave.points[i][2], cave.points[i + 1][1], cave.points[i + 1][2])
						if d < best then
							best = d
						end
					end
					if best <= cave.radius then
						local surf = surfaceY(wx, wz)
						if surf and surf > 10 then
							local floorY = surf - cave.drop
							local ceilY = surf - cave.roof
							for iy = 1, size.Y do
								local wy = origin.Y + (iy - 0.5) * RES
								if wy >= floorY and wy <= ceilY then
									mats[ix][iy][iz] = Enum.Material.Air
									occ[ix][iy][iz] = 0
									changed = true
								elseif wy >= floorY - 4 and wy < floorY then
									mats[ix][iy][iz] = cave.mat
									occ[ix][iy][iz] = 1
									changed = true
								end
							end
							carved += 1
						end
					end
				end
			end
			if changed then
				Terrain:WriteVoxels(region, RES, mats, occ)
			end
		end
		task.wait()
	end
end

-- Small authored mouths: a short descending cut on the approach, not a surface crater.
local mouths = {
	{ 700, 150, 708, 158, Enum.Material.Rock },
	{ 740, 50, 748, 46, Enum.Material.Slate },
	{ 0, 2740, 0, 2752, Enum.Material.Limestone },
	{ -40, 3340, -52, 3348, Enum.Material.Basalt },
	{ -860, 700, -848, 712, Enum.Material.Ground },
}
for _, m in ipairs(mouths) do
	local y = surfaceY(m[1], m[2]) or 18
	for i = 0, 4 do
		local t = i / 4
		local x = lerp(m[1], m[3], t)
		local z = lerp(m[2], m[4], t)
		local cy = y - 2 - t * 8
		Terrain:FillBall(Vector3.new(x, cy, z), 4.5, Enum.Material.Air)
	end
end

-- Library pool water.
do
	local cx, cz = 176, 2524
	local y = surfaceY(cx, cz) or 22
	Terrain:FillCylinder(CFrame.new(cx, y - 2.2, cz), 6, 13, Enum.Material.Air)
	Terrain:FillCylinder(CFrame.new(cx, y - 4.4, cz), 2.4, 11, Enum.Material.Mud)
	Terrain:FillCylinder(CFrame.new(cx, y - 2.6, cz), 2.6, 10.5, Enum.Material.Water)
end

return "voxelCaves=" .. carved
