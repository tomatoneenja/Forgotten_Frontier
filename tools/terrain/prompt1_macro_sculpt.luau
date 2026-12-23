--!strict
--[[
	Prompt 1 Phase C macro landmass sculptor.
	Approved geography only: silhouette, ridges, valleys, basins, elevation bands.
	Does not dress the world. Does not call Terrain:Clear() on the whole map.
]]

local Terrain = workspace.Terrain
local RES = 4

local LAND = {
	{ -180, -620 },
	{ -620, -540 },
	{ -1080, -360 },
	{ -1420, -80 },
	{ -1580, 280 },
	{ -1520, 640 },
	{ -1280, 980 },
	{ -980, 1280 },
	{ -760, 1560 },
	{ -620, 1880 },
	{ -560, 2280 },
	{ -520, 2680 },
	{ -500, 3080 },
	{ -460, 3400 },
	{ -280, 3680 },
	{ -80, 3860 },
	{ 80, 3920 },
	{ 260, 3780 },
	{ 420, 3480 },
	{ 500, 3120 },
	{ 540, 2720 },
	{ 580, 2320 },
	{ 640, 1920 },
	{ 760, 1520 },
	{ 980, 1180 },
	{ 1280, 860 },
	{ 1480, 480 },
	{ 1540, 160 },
	{ 1460, -120 },
	{ 1120, -380 },
	{ 680, -520 },
	{ 240, -600 },
}

local function saturate(t: number): number
	return math.clamp(t, 0, 1)
end

local function smooth(t: number): number
	t = saturate(t)
	return t * t * (3 - 2 * t)
end

local function dist2(ax: number, az: number, bx: number, bz: number): number
	local dx, dz = ax - bx, az - bz
	return math.sqrt(dx * dx + dz * dz)
end

local function distToSegment(px: number, pz: number, ax: number, az: number, bx: number, bz: number): number
	local abx, abz = bx - ax, bz - az
	local apx, apz = px - ax, pz - az
	local ab2 = abx * abx + abz * abz
	local t = 0
	if ab2 > 0 then
		t = math.clamp((apx * abx + apz * abz) / ab2, 0, 1)
	end
	return dist2(px, pz, ax + abx * t, az + abz * t)
end

local function pointInPoly(x: number, z: number): boolean
	local inside = false
	local j = #LAND
	for i = 1, #LAND do
		local xi, zi = LAND[i][1], LAND[i][2]
		local xj, zj = LAND[j][1], LAND[j][2]
		if ((zi > z) ~= (zj > z)) and (x < (xj - xi) * (z - zi) / ((zj - zi) + 1e-6) + xi) then
			inside = not inside
		end
		j = i
	end
	return inside
end

local function distToCoast(x: number, z: number): number
	local best = 1e9
	for i = 1, #LAND do
		local a = LAND[i]
		local b = LAND[(i % #LAND) + 1]
		local d = distToSegment(x, z, a[1], a[2], b[1], b[2])
		if d < best then
			best = d
		end
	end
	return best
end

local function blob(x: number, z: number, cx: number, cz: number, rx: number, rz: number): number
	local nx = (x - cx) / rx
	local nz = (z - cz) / rz
	return math.sqrt(nx * nx + nz * nz)
end

-- Macro water bodies stay basin-shaped, but the rim is not a perfect ellipse.
local function waterBlob(x: number, z: number, cx: number, cz: number, rx: number, rz: number): number
	local nx = (x - cx) / rx
	local nz = (z - cz) / rz
	local wobble = 0.10 * math.sin(x * 0.028 + z * 0.017) + 0.08 * math.cos(z * 0.033 - x * 0.012)
	return math.sqrt(nx * nx + nz * nz) + wobble
end

local function heightAndWater(x: number, z: number): (number?, number?)
	local inside = pointInPoly(x, z)
	local coast = distToCoast(x, z)
	if not inside then
		-- Coastal shelf then ocean. Keep floor above FALL_Y -18.
		local shelf = math.clamp(1 - coast / 80, 0, 1)
		local floorY = 2 + shelf * 6
		return floorY, 8.2
	end

	local h = 18

	-- Haven shelf
	local haven = blob(x, z, 0, -30, 260, 300)
	if haven < 1.15 then
		h = 18.2 + (1 - math.min(haven, 1)) * 1.2
	end

	-- Greenveil rolling woodland
	if x < -220 and z > -260 and z < 1100 then
		h = 19 + 3.2 * math.sin(x * 0.011) + 2.4 * math.cos(z * 0.009)
		h += 4 * smooth(1 - blob(x, z, -780, 420, 280, 260)) -- Deepwood rise
		h += 3 * smooth(1 - blob(x, z, -1040, 680, 180, 160)) -- Grove rim
		local grove = blob(x, z, -1040, 680, 90, 80)
		if grove < 1 then
			h -= (1 - grove) * 5 -- Grove bowl
		end
	end

	-- Ironridge rising mass
	if x > 240 and z > -200 and z < 1100 then
		local rise = saturate((x - 240) / 900)
		h = 22 + rise * 46
		h += 16 * smooth(1 - blob(x, z, 1100, 560, 260, 240)) -- Upper Ridge
		h += 36 * smooth(1 - blob(x, z, 1380, 420, 220, 280)) -- east peaks, not a walk route
		local mines = blob(x, z, 700, 220, 140, 120)
		if mines < 1 then
			h -= (1 - mines) * 6
		end
		local veins = blob(x, z, 860, 40, 120, 110)
		if veins < 1 then
			h -= (1 - veins) * 8
		end
	end

	-- Wayfarer saddle
	local way = blob(x, z, 60, 1680, 140, 160)
	if way < 1.2 then
		h = 21.5 + (1 - math.min(way, 1)) * 1.4
	end

	-- Ruins upland
	if z > 1900 and z < 2820 and math.abs(x) < 520 then
		h = 20 + 2.5 * math.sin(x * 0.01) + 1.8 * math.cos(z * 0.008)
		local temple = blob(x, z, -240, 2340, 150, 140)
		if temple < 1 then
			h -= (1 - temple) * 8
		end
		local library = blob(x, z, 260, 2380, 130, 120)
		if library < 1 then
			h = math.max(h, 22)
		end
		local depths = blob(x, z, 0, 2620, 160, 140)
		if depths < 1 then
			h -= (1 - depths) * 7
		end
	end

	-- Ashenwilds
	if z > 2820 and z < 3800 then
		h = 17.5 + 2.2 * math.sin(x * 0.012) + 1.6 * math.cos(z * 0.01)
		h += 4 * smooth(1 - blob(x, z, -220, 3180, 140, 160))
		local grove = blob(x, z, 240, 3220, 130, 120)
		if grove < 1 then
			h -= (1 - grove) * 3
		end
		local basin = blob(x, z, 0, 3460, 180, 160)
		if basin < 1 then
			h -= (1 - basin) * 8
		end
		local gate = blob(x, z, 20, 3720, 120, 100)
		if gate < 1 then
			h = math.max(h, 18)
		end
	end

	-- Macro water basins
	local waterY: number? = nil
	-- Broad floors sit near Y 4 so most of each basin is a full water voxel.
	-- A steep centre-only pit left water buried in mixed sand cells.
	local silver = waterBlob(x, z, -820, -20, 210, 170)
	if silver < 1 then
		if silver < 0.74 then
			h = 3.6 + silver * 0.7
		else
			h = 4.15 + ((silver - 0.74) / 0.26) * 8.4
		end
		if h < 8.2 then
			waterY = 8.2
		end
	end
	local cove = waterBlob(x, z, 18, -360, 110, 80)
	if cove < 1 then
		if cove < 0.70 then
			h = 3.6 + cove * 0.7
		else
			h = 4.1 + ((cove - 0.70) / 0.30) * 8.2
		end
		if h < 8.2 then
			waterY = 8.2
		end
	end
	local river = distToSegment(x, z, 560, 40, 700, 280)
	if river < 36 and x > 480 and z > 20 and z < 320 then
		if river < 18 then
			h = math.min(h, 3.8)
		else
			h = math.min(h, 3.8 + (river - 18) * 0.28)
		end
		if h < 8.3 then
			waterY = 8.3
		end
	end
	local ashen = waterBlob(x, z, 0, 3460, 150, 130)
	if ashen < 1 then
		local floor
		if ashen < 0.72 then
			floor = 3.8 + ashen * 0.7
		else
			floor = 4.3 + ((ashen - 0.72) / 0.28) * 8.0
		end
		h = math.min(h, floor)
		if h < 8.2 then
			waterY = 8.2
		end
	end
	-- Terrace pool sits on the library shelf, above the sea-level water band.
	local libraryPool = waterBlob(x, z, 230, 2360, 40, 36)
	if libraryPool < 1 then
		local floor
		if libraryPool < 0.62 then
			floor = 11.6
		else
			floor = 11.6 + ((libraryPool - 0.62) / 0.38) * 5.4
		end
		h = math.min(h, floor)
		if h < 16.4 then
			waterY = 16.4
		end
	end

	-- Coast drop
	if coast < 70 and waterY == nil then
		local t = smooth(coast / 70)
		h = 8.4 + t * (h - 8.4)
	end

	return h, waterY
end

local function pickMaterial(x: number, z: number, h: number, slope: number, waterY: number?): Enum.Material
	if waterY and h < waterY + 1.2 then
		return Enum.Material.Sand
	end
	if x > 280 and z > -180 and z < 1100 then
		if h > 46 or slope > 0.55 then
			return Enum.Material.Rock
		end
		return Enum.Material.Slate
	end
	if z > 2820 then
		if slope > 0.5 then
			return Enum.Material.Basalt
		end
		return Enum.Material.Ground
	end
	if z > 1900 and z < 2820 then
		if slope > 0.5 then
			return Enum.Material.Rock
		end
		return Enum.Material.Limestone
	end
	if x < -240 then
		if slope > 0.5 then
			return Enum.Material.Rock
		end
		return Enum.Material.LeafyGrass
	end
	return Enum.Material.Grass
end

local function writeTile(x0: number, z0: number, x1: number, z1: number)
	local y0, y1 = -16, 136
	local region = Region3.new(Vector3.new(x0, y0, z0), Vector3.new(x1, y1, z1)):ExpandToGrid(RES)
	local size = region.Size / RES
	local origin = region.CFrame.Position - region.Size / 2
	local nx, ny, nz = size.X, size.Y, size.Z

	local heights = table.create(nx + 1)
	local waters = table.create(nx + 1)
	for ix = 1, nx + 1 do
		heights[ix] = table.create(nz + 1)
		waters[ix] = table.create(nz + 1)
		local wx = origin.X + (ix - 0.5) * RES
		for iz = 1, nz + 1 do
			local wz = origin.Z + (iz - 0.5) * RES
			local h, waterY = heightAndWater(wx, wz)
			heights[ix][iz] = h
			waters[ix][iz] = waterY
		end
	end

	local mats, occ, liq = table.create(nx), table.create(nx), table.create(nx)
	for ix = 1, nx do
		mats[ix] = table.create(ny)
		occ[ix] = table.create(ny)
		liq[ix] = table.create(ny)
		for iy = 1, ny do
			mats[ix][iy] = table.create(nz)
			occ[ix][iy] = table.create(nz)
			liq[ix][iy] = table.create(nz)
			local wy = origin.Y + (iy - 0.5) * RES
			local cellBottom = wy - RES / 2
			local cellTop = wy + RES / 2
			for iz = 1, nz do
				local h = heights[ix][iz]
				local waterY = waters[ix][iz]
				local solidOcc = 0
				local liquid = 0
				local solidMat = Enum.Material.Air
				if h ~= nil then
					local hx = heights[ix + 1][iz] or h
					local hz = heights[ix][iz + 1] or h
					local slope = math.sqrt((hx - h) * (hx - h) + (hz - h) * (hz - h)) / 4
					local wx = origin.X + (ix - 0.5) * RES
					local wz = origin.Z + (iz - 0.5) * RES
					local mat = pickMaterial(wx, wz, h, slope, waterY)
					if h >= cellTop then
						solidOcc = 1
						solidMat = mat
					elseif h > cellBottom then
						solidOcc = math.clamp((h - cellBottom) / RES, 0, 1)
						solidMat = mat
					end
					-- Fill every voxel the water column overlaps, including the surface cell.
					if waterY ~= nil and waterY > h then
						local waterBottom = math.max(cellBottom, h)
						local waterTop = math.min(cellTop, waterY)
						if waterTop > waterBottom then
							liquid = math.clamp((waterTop - waterBottom) / RES, 0, 1)
							liquid = math.min(liquid, 1 - solidOcc)
							if solidOcc <= 0 then
								solidMat = Enum.Material.Air
								solidOcc = 0
							end
						end
					end
				end
				mats[ix][iy][iz] = solidMat
				occ[ix][iy][iz] = solidOcc
				liq[ix][iy][iz] = liquid
			end
		end
	end

	Terrain:WriteVoxelChannels(region, RES, {
		SolidMaterial = mats,
		SolidOccupancy = occ,
		LiquidOccupancy = liq,
	})
end

return {
	writeTile = writeTile,
	heightAndWater = heightAndWater,
}
