--!strict
--[[
	Authored terrain sculptor for the Forgotten Frontier terrain-only pass.
	Composition comes from landmass silhouette, ridges, basins, routes, and water.
	Low-frequency variation is used only as surface breakup, not as biome boxes.
]]

local Terrain = workspace.Terrain
local RES = 4

local function saturate(t: number): number
	return math.clamp(t, 0, 1)
end

local function smooth(t: number): number
	t = saturate(t)
	return t * t * (3 - 2 * t)
end

local function lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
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

local function distToPoly(x: number, z: number, points: { { number } }): number
	local best = 1e9
	for i = 1, #points - 1 do
		local d = distToSegment(x, z, points[i][1], points[i][2], points[i + 1][1], points[i + 1][2])
		if d < best then
			best = d
		end
	end
	return best
end

local function n(x: number, z: number, scale: number, seed: number): number
	return math.noise(x * scale, z * scale, seed)
end

local function large(x: number, z: number, seed: number): number
	return n(x, z, 0.0018, seed)
end

local function medium(x: number, z: number, seed: number): number
	return n(x, z, 0.0054, seed)
end

local function ridgeNoise(x: number, z: number, seed: number): number
	return 1 - math.abs(n(x, z, 0.0042, seed))
end

-- Irregular coast. Bays and headlands keep the landmass from reading as a blob.
local LAND = {
	{ -380, -620 },
	{ -760, -560 },
	{ -1180, -500 },
	{ -1560, -220 },
	{ -1760, 80 },
	{ -1840, 360 },
	{ -1700, 720 },
	{ -1580, 980 },
	{ -1380, 1180 },
	{ -1120, 1360 },
	{ -860, 1580 },
	{ -740, 1880 },
	{ -780, 2220 },
	{ -720, 2580 },
	{ -760, 2960 },
	{ -640, 3340 },
	{ -520, 3680 },
	{ -300, 3960 },
	{ -40, 4140 },
	{ 180, 4080 },
	{ 360, 3860 },
	{ 520, 3520 },
	{ 620, 3180 },
	{ 700, 2820 },
	{ 660, 2460 },
	{ 720, 2120 },
	{ 780, 1760 },
	{ 980, 1480 },
	{ 1280, 1180 },
	{ 1560, 860 },
	{ 1740, 520 },
	{ 1820, 220 },
	{ 1700, -80 },
	{ 1420, -280 },
	{ 1040, -400 },
	{ 640, -480 },
	{ 260, -560 },
	{ -40, -640 },
}

local function pointInLand(x: number, z: number): boolean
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

local function distToLandEdge(x: number, z: number): number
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

local greenMain = {
	{ -280, 70 }, { -430, 130 }, { -520, 190 }, { -580, 320 }, { -500, 500 },
	{ -360, 720 }, { -240, 920 }, { -140, 1080 }, { -40, 1180 }, { 20, 1220 },
}
local ironMain = {
	{ 280, 40 }, { 400, 80 }, { 470, 110 }, { 520, 240 }, { 470, 420 },
	{ 360, 640 }, { 250, 860 }, { 160, 1040 }, { 70, 1160 }, { 20, 1220 },
}
local havenWest = { { 0, 0 }, { -160, 18 }, { -280, 70 } }
local havenEast = { { 0, 0 }, { 150, 12 }, { 280, 40 } }
local havenSouth = { { 0, -70 }, { -6, -200 }, { 10, -340 } }
local northRoad = {
	{ 20, 1220 }, { -30, 1460 }, { 40, 1700 }, { -20, 1960 }, { -70, 2140 },
	{ -10, 2360 }, { 50, 2560 }, { -20, 2780 }, { 40, 3040 }, { -10, 3300 },
	{ 20, 3520 }, { 0, 3780 }, { 0, 4020 },
}
local greenStream = {
	{ -780, 300 }, { -800, 200 }, { -820, 100 }, { -830, 10 }, { -820, -60 },
}
local ironRiver = {
	{ 980, 520 }, { 900, 400 }, { 820, 280 }, { 740, 160 }, { 680, 60 }, { 640, -40 },
}
local ridgeLine = {
	{ 620, 140 }, { 740, 260 }, { 860, 400 }, { 940, 540 }, { 1100, 720 }, { 1260, 880 },
}
local greenRidge = {
	{ -1580, -40 }, { -1480, 240 }, { -1320, 540 }, { -1140, 880 },
}
local ironCrossing = {
	{ 700, 1420 }, { 560, 1640 }, { 380, 1860 }, { 180, 2080 },
}
local rootboundSurface = {
	{ -860, 700 }, { -700, 1180 }, { -480, 1680 }, { -220, 2200 }, { -180, 2480 },
}

local function lakeMask(x: number, z: number, cx: number, cz: number, baseR: number, seed: number, sx: number, sz: number): number
	local dx = (x - cx) / sx
	local dz = (z - cz) / sz
	local ang = math.atan2(dz, dx)
	local r = baseR
		+ n(math.cos(ang) * 2.6, math.sin(ang) * 2.6, 0.9, seed) * (baseR * 0.38)
		+ n(x, z, 0.009, seed + 1.7) * (baseR * 0.18)
		+ n(x, z, 0.03, seed + 3.3) * (baseR * 0.07)
	r = math.max(baseR * 0.55, r)
	return math.sqrt(dx * dx + dz * dz) / r
end

local function riverMask(x: number, z: number, points: { { number } }, width: number, seed: number): number
	local wobble = n(x, z, 0.012, seed) * 10
	return distToPoly(x, z, points) / math.max(8, width + wobble)
end

local function routeInfluence(x: number, z: number, points: { { number } }, floorW: number, sideW: number): number
	local d = distToPoly(x, z, points)
	if d >= sideW then
		return 0
	end
	if d < floorW then
		return 1
	end
	return 1 - (d - floorW) / (sideW - floorW)
end

local function baseHeight(x: number, z: number): number
	local h = 16.6 + large(x, z, 2.2) * 6.2 + medium(x, z, 3.1) * 2.8

	-- Haven: settlement shelf with shoulders, not a flat grass plate.
	local haven = 1 - saturate(dist2(x, z, 0, -20) / 300)
	if haven > 0 then
		local shelf = 17.4 + large(x, z, 4.4) * 1.8 + medium(x, z, 5.1) * 0.8
		h = lerp(h, shelf, smooth(haven) * 0.72)
	end
	local westShoulder = dist2(x, z, -230, 110)
	if westShoulder < 170 then
		h += (1 - westShoulder / 170) * 9.5
	end
	local eastShoulder = dist2(x, z, 250, 90)
	if eastShoulder < 180 then
		h += (1 - eastShoulder / 180) * 10.5
	end
	local northRise = dist2(x, z, 20, 160)
	if northRise < 140 then
		h += (1 - northRise / 140) * 4.5
	end
	local southSlope = dist2(x, z, 10, -280)
	if southSlope < 200 then
		h = lerp(h, 12.8, (1 - southSlope / 200) * 0.55)
	end
	local plaza = dist2(x, z, 0, -30)
	if plaza < 70 then
		h = lerp(h, 17.8, smooth(1 - plaza / 70))
	end
	local spawnPad = dist2(x, z, 0, -70)
	if spawnPad < 26 then
		h = lerp(h, 17.5, 1 - spawnPad / 26)
	end

	-- Greenveil woodland mass
	if x < -200 then
		local west = saturate((-x - 200) / 1200)
		h += west * 8.4 + medium(x, z, 6.2) * 6.4 + large(x, z, 7.4) * 4.8
		local ridgeD = distToPoly(x, z, greenRidge)
		if ridgeD < 190 then
			h += (1 - ridgeD / 190) * (12 + ridgeNoise(x, z, 8.1) * 6)
		end
		local grove = dist2(x, z, -900, 520)
		if grove < 180 then
			h += (1 - grove / 180) * 8
			if grove < 78 then
				h -= (1 - grove / 78) * 4.2
			end
		end
		local deep = dist2(x, z, -740, 380)
		if deep < 170 then
			h += (1 - deep / 170) * 3 + medium(x, z, 9.2) * 3.4
		end
		local outer = dist2(x, z, -520, 180)
		if outer < 120 then
			h = lerp(h, 22.4, (1 - outer / 120) * 0.35)
		end
	end

	-- Ironridge mountain mass. Ridge sits close enough that Lower Pass reads the silhouette.
	if x > 200 then
		local east = saturate((x - 200) / 1200)
		local north = saturate((z + 40) / 820)
		h += east * 16 + north * 8 + medium(x, z, 10.4) * 4.2
		local ridgeD = distToPoly(x, z, ridgeLine)
		if ridgeD < 300 then
			h += (1 - ridgeD / 300) * (36 + north * 18 + ridgeNoise(x, z, 11.3) * 7)
		end
		if x > 1300 then
			h += saturate((x - 1300) / 300) * 30
		end
		local passD = distToPoly(x, z, ironMain)
		if passD < 78 then
			h = lerp(h, 18.6 + n(x, z, 0.02, 12.1) * 1.1, (1 - passD / 78) * 0.72)
		elseif passD < 170 then
			h += (1 - math.abs(passD - 120) / 50) * 14
		end
		local pass = distToSegment(x, z, 430, 70, 560, 220)
		if pass < 90 then
			h = lerp(h, 19.8 + n(x, z, 0.02, 12.1) * 1.2, (1 - pass / 90) * 0.45)
		end
		local mine = distToSegment(x, z, 560, 90, 780, 200)
		if mine < 110 then
			h = lerp(h, 21.2 + n(x, z, 0.02, 12.2) * 1.4, (1 - mine / 110) * 0.62)
		end
		local deepVeins = dist2(x, z, 780, 40)
		if deepVeins < 90 then
			h = lerp(h, 14.5, (1 - deepVeins / 90) * 0.7)
		end
	end

	-- Wayfarer saddle
	local saddle = dist2(x, z, 20, 1220)
	if saddle < 140 then
		h = lerp(h, 17.5 + n(x, z, 0.03, 13.4) * 0.6, (1 - saddle / 140) * 0.86)
	end
	local westMouth = dist2(x, z, -90, 1180)
	if westMouth < 70 then
		h = lerp(h, 18.2, (1 - westMouth / 70) * 0.4)
	end
	local eastMouth = dist2(x, z, 120, 1180)
	if eastMouth < 70 then
		h = lerp(h, 19.0, (1 - eastMouth / 70) * 0.4)
	end

	-- Ruins eroded upland, wider than the old kit corridor.
	if z > 1980 and z < 3020 then
		h = lerp(h, 20.4 + large(x, z, 14.6) * 6.4 + medium(x, z, 15.2) * 3.2, 0.7)
		local edge = 300 + n(x, z, 0.01, 16.1) * 70
		if math.abs(x) > edge then
			h += saturate((math.abs(x) - edge) / 80) * 22
		end
		local temple = dist2(x, z, -180, 2500)
		if temple < 190 then
			h -= (1 - temple / 190) * 16
		end
		local ravine = distToSegment(x, z, -40, 2320, 60, 2680)
		if ravine < 55 then
			h -= (1 - ravine / 55) * 5.5
		end
		local library = dist2(x, z, 180, 2520)
		if library < 120 then
			h = lerp(h, 23.0, (1 - library / 120) * 0.72)
		end
		local causeway = distToSegment(x, z, 0, 2060, 0, 2300)
		if causeway < 80 then
			h += (1 - causeway / 80) * 3.6
		end
		-- Temporary crossing spine from Ironridge toward the Ruins.
		local crossD = distToPoly(x, z, ironCrossing)
		if crossD < 48 then
			h = lerp(h, 24 + n(x, z, 0.02, 17.2) * 1.4, (1 - crossD / 48) * 0.7)
		end
	end

	-- Ashenwilds fractured frontier
	if z > 2980 then
		h = lerp(h, 17.6 + large(x, z, 18.4) * 5.8 + ridgeNoise(x, z, 19.1) * 4.0, 0.78)
		local basin = dist2(x, z, 0, 3600)
		if basin < 250 then
			h -= (1 - basin / 250) * 9
		end
		if basin > 170 and basin < 310 then
			h += (1 - math.abs(basin - 240) / 70) * 7
		end
		local grove = dist2(x, z, 180, 3420)
		if grove < 130 then
			h += (1 - grove / 130) * 5
		end
		local trailGully = distToSegment(x, z, -80, 3120, 90, 3280)
		if trailGully < 40 then
			h -= (1 - trailGully / 40) * 3.2
		end
		if math.abs(x) > 300 then
			h += saturate((math.abs(x) - 300) / 150) * 16
		end
		if z > 3960 then
			h += saturate((z - 3960) / 160) * 6
		end
		-- Seal approach cleft.
		local seal = distToSegment(x, z, 0, 2920, 0, 3040)
		if seal < 36 then
			h = lerp(h, 16.4, (1 - seal / 36) * 0.55)
		end
	end

	return h
end

local function applyRoutes(h: number, x: number, z: number): number
	local routes = {
		{ havenWest, 18, 74 },
		{ havenEast, 18, 74 },
		{ havenSouth, 16, 64 },
		{ greenMain, 20, 92 },
		{ ironMain, 20, 92 },
		{ northRoad, 18, 88 },
		{ ironCrossing, 14, 56 },
	}
	local floorT = 0
	for _, route in ipairs(routes) do
		local f = routeInfluence(x, z, route[1], route[2], route[3])
		if f > floorT then
			floorT = f
		end
	end
	if floorT > 0 then
		local worn = h - 1.05 * smooth(floorT)
		worn = lerp(worn, lerp(h, 16.9 + large(x, z, 21.5) * 1.5, 0.32), 0.28 * floorT)
		h = lerp(h, worn, 0.68 + 0.22 * floorT)
	end

	-- Two-leg Ironridge switchback toward the overlook.
	if x > 500 and x < 980 and z > 280 and z < 560 then
		local legs = {
			{ 540, 340, 700, 400, 24, 38 },
			{ 700, 400, 860, 470, 38, 54 },
			{ 860, 470, 930, 530, 54, 68 },
		}
		for _, leg in ipairs(legs) do
			local climbD = distToSegment(x, z, leg[1], leg[2], leg[3], leg[4])
			if climbD < 22 then
				local span = dist2(leg[1], leg[2], leg[3], leg[4])
				local t = saturate(dist2(x, z, leg[1], leg[2]) / math.max(span, 1))
				local target = lerp(leg[5], leg[6], t)
				h = lerp(h, target, 1 - climbD / 22)
			end
		end
	end

	-- Temporary Broken Causeway land spine over a ravine gap.
	local ravine = distToSegment(x, z, -90, 2184, 90, 2184)
	if ravine < 70 and math.abs(z - 2184) < 28 then
		if math.abs(x) > 16 then
			h = lerp(h, 11.5, (1 - math.abs(z - 2184) / 28) * 0.8)
		else
			h = math.max(h, 20.4)
		end
	end
	return h
end

local function applyWater(h: number, x: number, z: number): (number, number?)
	local waterY: number? = nil
	local cove = lakeMask(x, z, 12, -490, 158, 22.1, 1.22, 0.78)
	local coveBite = lakeMask(x, z, 90, -430, 62, 22.8, 1.1, 0.9)
	local silver = lakeMask(x, z, -840, -110, 168, 23.4, 1.28, 0.98)
	local silverWest = lakeMask(x, z, -960, -40, 78, 23.9, 1.15, 0.92)
	local silverSouth = lakeMask(x, z, -800, -230, 86, 24.2, 1.05, 1.1)
	local basin = lakeMask(x, z, 10, 3600, 210, 24.8, 1.22, 0.86)
	local basinBiteA = lakeMask(x, z, 120, 3680, 78, 25.6, 1.2, 0.85)
	local basinBiteB = lakeMask(x, z, -110, 3510, 70, 26.1, 0.95, 1.15)
	local lib = lakeMask(x, z, 190, 2520, 52, 25.2, 1.18, 0.9)
	local gRiver = riverMask(x, z, greenStream, 18, 26.3)
	local iRiver = riverMask(x, z, ironRiver, 26, 27.1)

	local function cutLake(mask: number, y: number, depth: number)
		if mask < 1.0 then
			h = y - depth + mask * (depth * 0.7)
			waterY = y
		elseif mask < 1.32 then
			local beach = y + 0.55 + (mask - 1.0) * 9
			h = math.min(h, math.max(beach, y + 0.4))
		elseif mask < 1.62 then
			h = lerp(math.min(h, y + 3.4), h, (mask - 1.32) / 0.3)
		end
	end

	cutLake(cove, 6.3, 5.4)
	cutLake(coveBite, 6.3, 4.6)
	cutLake(silver, 6.2, 6.8)
	cutLake(silverWest, 6.2, 5.4)
	cutLake(silverSouth, 6.2, 5.8)
	cutLake(basin, 6.4, 5.8)
	cutLake(basinBiteA, 6.4, 4.8)
	cutLake(basinBiteB, 6.4, 4.6)
	cutLake(lib, 16.6, 3.0)
	-- Keep the library terrace walkable beside the pool.
	if dist2(x, z, 180, 2520) < 34 then
		local libMask = lakeMask(x, z, 190, 2520, 52, 25.2, 1.18, 0.9)
		if libMask >= 1.05 then
			h = math.max(h, 21.8)
			waterY = nil
		end
	end

	local function cutRiver(mask: number, y: number)
		if mask < 1.0 then
			h = math.min(h, y - 3.2 + mask * 1.1)
			waterY = y
		elseif mask < 2.4 then
			h = lerp(math.min(h, y + 0.7 + (mask - 1) * 4.2), h, (mask - 1) / 1.4)
		end
	end

	-- Greenveil stream descends from Deepwood into Silvermere.
	local gT = saturate((300 - z) / 360)
	cutRiver(gRiver, lerp(14.8, 6.35, smooth(gT)))
	cutRiver(iRiver, 6.7)

	-- Shore pads so live lake markers and later docks stay walkable.
	if dist2(x, z, -732, -40) < 28 then
		h = math.max(h, 9.2)
		waterY = nil
	end
	if dist2(x, z, -760, -40) < 16 then
		h = math.max(h, 8.6)
		waterY = nil
	end
	if dist2(x, z, 8, -330) < 24 then
		h = math.max(h, 12.6)
		waterY = nil
	end
	return h, waterY
end

local function heightAndWater(x: number, z: number): (number?, number?)
	if not pointInLand(x, z) then
		return nil, nil
	end
	local h = baseHeight(x, z)
	h = applyRoutes(h, x, z)
	local edge = distToLandEdge(x, z)
	if edge < 88 then
		h = lerp(h, 8.2, smooth(1 - edge / 88) * 0.38)
	end
	local waterY
	h, waterY = applyWater(h, x, z)
	return math.clamp(h, 3.5, 128), waterY
end

local function pickMaterial(x: number, z: number, h: number, slope: number, waterY: number?): Enum.Material
	if waterY then
		if h > waterY - 1.2 then
			return Enum.Material.Sand
		end
		return Enum.Material.Mud
	end
	if slope > 0.78 then
		if z > 2980 then
			return Enum.Material.Basalt
		elseif x > 240 then
			return Enum.Material.Rock
		elseif z > 2000 then
			return Enum.Material.Limestone
		end
		return Enum.Material.Rock
	end
	if z > 2980 then
		if slope > 0.4 then
			return Enum.Material.Basalt
		end
		return if medium(x, z, 30.1) > 0.08 then Enum.Material.Ground else Enum.Material.Slate
	end
	if z > 2000 then
		if h > 28 and slope > 0.28 then
			return Enum.Material.Limestone
		end
		return if slope > 0.36 then Enum.Material.Rock else Enum.Material.Ground
	end
	if x > 240 then
		if h > 48 then
			return Enum.Material.Slate
		elseif h > 28 then
			return Enum.Material.Rock
		end
		return if slope > 0.32 then Enum.Material.Ground else Enum.Material.Grass
	end
	if x < -240 then
		if slope > 0.36 then
			return Enum.Material.Ground
		end
		return if medium(x, z, 31.4) > 0 then Enum.Material.LeafyGrass else Enum.Material.Grass
	end
	if h < 9.2 then
		return Enum.Material.Sand
	end
	return if medium(x, z, 32.2) > 0.05 then Enum.Material.LeafyGrass else Enum.Material.Grass
end

local function writeChunk(x0: number, z0: number, x1: number, z1: number, y0: number, y1: number)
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
					if wy + 2 <= h then
						solidOcc = 1
						solidMat = mat
					elseif wy - 2 < h then
						solidOcc = math.clamp((h - (wy - 2)) / 4, 0, 1)
						solidMat = mat
					end
					if waterY and solidOcc < 0.98 and wy < waterY and wy > h - 1 then
						liquid = math.clamp((waterY - math.max(wy - 2, h)) / 4, 0, 1)
						if liquid > 0 and solidOcc < 0.05 then
							solidMat = Enum.Material.Air
							solidOcc = 0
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

local CAVES = {
	{
		name = "OldMines",
		points = { { 700, 20, 150 }, { 740, 14, 175 }, { 790, 12, 205 }, { 830, 11, 235 } },
		radius = 11,
		floorMat = Enum.Material.Rock,
	},
	{
		name = "DeepVeins",
		points = { { 740, 16, 50 }, { 780, 10, 30 }, { 820, 8, 8 } },
		radius = 12,
		floorMat = Enum.Material.Slate,
	},
	{
		name = "MineLift",
		points = { { 790, 12, 205 }, { 830, 22, 310 }, { 880, 36, 430 } },
		radius = 9,
		floorMat = Enum.Material.Rock,
	},
	{
		name = "HollowDepths",
		points = { { 0, 16, 2740 }, { -10, 8, 2780 }, { 0, 5, 2840 }, { 20, 5, 2900 } },
		radius = 12,
		floorMat = Enum.Material.Limestone,
	},
	{
		name = "EmberCaves",
		points = { { -40, 16, 3340 }, { -120, 8, 3370 }, { -190, 6, 3400 }, { -250, 6, 3440 } },
		radius = 13,
		floorMat = Enum.Material.Basalt,
	},
	{
		name = "Rootbound",
		points = {
			{ -860, 18, 700 },
			{ -760, 10, 1100 },
			{ -620, 8, 1500 },
			{ -460, 8, 1900 },
			{ -300, 9, 2240 },
			{ -190, 10, 2460 },
		},
		radius = 10,
		floorMat = Enum.Material.Ground,
	},
}

local function distToCave(px: number, py: number, pz: number, points: { { number } }): (number, number)
	local best = 1e9
	local floorY = points[1][2]
	for i = 1, #points - 1 do
		local ax, ay, az = points[i][1], points[i][2], points[i][3]
		local bx, by, bz = points[i + 1][1], points[i + 1][2], points[i + 1][3]
		local abx, aby, abz = bx - ax, by - ay, bz - az
		local apx, apy, apz = px - ax, py - ay, pz - az
		local ab2 = abx * abx + aby * aby + abz * abz
		local t = 0
		if ab2 > 0 then
			t = math.clamp((apx * abx + apy * aby + apz * abz) / ab2, 0, 1)
		end
		local cx, cy, cz = ax + abx * t, ay + aby * t, az + abz * t
		local d = math.sqrt((px - cx) ^ 2 + (py - cy) ^ 2 + (pz - cz) ^ 2)
		if d < best then
			best = d
			floorY = cy
		end
	end
	return best, floorY
end

local function carveCaveChunk(cave: any, x0: number, z0: number, x1: number, z1: number)
	local y0, y1 = -4, 72
	local region = Region3.new(Vector3.new(x0, y0, z0), Vector3.new(x1, y1, z1)):ExpandToGrid(RES)
	local materials, occupancy = Terrain:ReadVoxels(region, RES)
	local size = materials.Size
	local origin = region.CFrame.Position - region.Size / 2
	for ix = 1, size.X do
		for iy = 1, size.Y do
			for iz = 1, size.Z do
				local wx = origin.X + (ix - 0.5) * RES
				local wy = origin.Y + (iy - 0.5) * RES
				local wz = origin.Z + (iz - 0.5) * RES
				local d, floorY = distToCave(wx, wy, wz, cave.points)
				if d < cave.radius + 2 then
					local surface = heightAndWater(wx, wz) or 20
					local mouth = cave.points[1]
					local nearMouth = dist2(wx, wz, mouth[1], mouth[3]) < 22
					local ceiling = if nearMouth then surface + 6 else math.min(floorY + cave.radius * 1.2, surface - 4)
					if wy > floorY + 1.2 and wy < ceiling and d < cave.radius then
						materials[ix][iy][iz] = Enum.Material.Air
						occupancy[ix][iy][iz] = 0
					elseif wy <= floorY + 1.2 and wy >= floorY - 3.2 and d < cave.radius + 1.5 then
						materials[ix][iy][iz] = cave.floorMat
						occupancy[ix][iy][iz] = 1
					end
				end
			end
		end
	end
	Terrain:WriteVoxels(region, RES, materials, occupancy)
end

local M = {}

function M.height(x: number, z: number): number?
	local h = heightAndWater(x, z)
	return h
end

function M.sculptBand(x0: number, x1: number, z0: number, z1: number): number
	local y0, y1 = -16, 140
	local chunks = 0
	for z = z0, z1 - 1, 128 do
		for x = x0, x1 - 1, 128 do
			writeChunk(x, z, math.min(x + 128, x1), math.min(z + 128, z1), y0, y1)
			chunks += 1
			task.wait()
		end
	end
	return chunks
end

function M.clearOutside(x0: number, x1: number, z0: number, z1: number): number
	local chunks = 0
	local y0, y1 = -20, 140
	for z = z0, z1 - 1, 128 do
		for x = x0, x1 - 1, 128 do
			local xa, xb = x, math.min(x + 128, x1)
			local za, zb = z, math.min(z + 128, z1)
			local region = Region3.new(Vector3.new(xa, y0, za), Vector3.new(xb, y1, zb)):ExpandToGrid(RES)
			Terrain:FillRegion(region, RES, Enum.Material.Air)
			chunks += 1
			task.wait()
		end
	end
	return chunks
end

function M.carveCaves(): number
	local carved = 0
	for _, cave in ipairs(CAVES) do
		local minX, maxX, minZ, maxZ = 1e9, -1e9, 1e9, -1e9
		for _, p in ipairs(cave.points) do
			minX = math.min(minX, p[1])
			maxX = math.max(maxX, p[1])
			minZ = math.min(minZ, p[3])
			maxZ = math.max(maxZ, p[3])
		end
		minX -= 24
		maxX += 24
		minZ -= 24
		maxZ += 24
		for z = minZ, maxZ, 64 do
			for x = minX, maxX, 64 do
				carveCaveChunk(cave, x, z, math.min(x + 64, maxX), math.min(z + 64, maxZ))
				carved += 1
				task.wait()
			end
		end
	end
	return carved
end

local existing = game.ServerStorage:FindFirstChild("FF_TerrainAuthor")
if existing then existing:Destroy() end
local holder = Instance.new("Folder")
holder.Name = "FF_TerrainAuthor"
holder.Parent = game.ServerStorage
_G.FFTerrainAuthor = M
return "installed"