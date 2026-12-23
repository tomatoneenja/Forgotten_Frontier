--!strict
--[[
	Prompt 1 Phase D detailed terrain sculptor.
	Builds on the approved macro landmass: region relief, routes, water, caves.
	Does not dress the world. Does not call Terrain:Clear() on the whole map.
]]

local Terrain = workspace.Terrain
local RES = 4

local LAND = {
	{ -180, -620 }, { -620, -540 }, { -1080, -360 }, { -1420, -80 }, { -1580, 280 },
	{ -1520, 640 }, { -1280, 980 }, { -980, 1280 }, { -790, 1560 }, { -850, 1880 },
	{ -760, 2280 }, { -690, 2680 }, { -640, 3170 }, { -470, 3600 }, { -330, 3980 },
	{ -110, 4210 }, { 110, 4285 }, { 320, 4105 }, { 455, 3700 }, { 620, 3220 },
	{ 690, 2720 }, { 775, 2320 }, { 855, 1920 }, { 785, 1520 }, { 980, 1180 },
	{ 1280, 860 }, { 1480, 480 }, { 1540, 160 }, { 1460, -120 }, { 1120, -380 },
	{ 680, -520 }, { 240, -600 },
}

type Point = { number }

local ROUTES: { { pts: { Point }, half: number } } = {
	{ pts = { { 0, -30 }, { -160, 20 }, { -320, 80 }, { -460, 140 } }, half = 13 },
	{ pts = { { -460, 140 }, { -590, 228 }, { -700, 310 }, { -780, 420 }, { -900, 510 }, { -980, 590 }, { -1040, 680 } }, half = 12 },
	{ pts = { { -780, 420 }, { -640, 620 }, { -560, 760 }, { -430, 940 }, { -320, 1120 }, { -220, 1280 }, { -120, 1420 }, { -20, 1560 }, { 60, 1680 } }, half = 12 },
	{ pts = { { 0, -30 }, { 180, 10 }, { 330, 55 }, { 460, 100 } }, half = 13 },
	{
		pts = {
			{ 460, 100 },
			{ 500, 138 },
			{ 545, 178 },
			{ 600, 222 },
			{ 655, 268 },
			{ 715, 318 },
			{ 770, 365 },
			{ 820, 408 },
			{ 775, 452 },
			{ 845, 482 },
			{ 915, 506 },
			{ 980, 520 },
		},
		half = 11,
	},
	{ pts = { { 460, 100 }, { 580, 150 }, { 700, 220 }, { 620, 360 }, { 540, 520 }, { 430, 720 }, { 340, 920 }, { 250, 1120 }, { 180, 1320 }, { 110, 1500 }, { 60, 1680 } }, half = 10 },
	{ pts = { { 60, 1680 }, { 36, 1780 }, { 52, 1880 }, { 28, 2000 }, { 4, 2080 }, { 8, 2140 }, { 20, 2220 } }, half = 10 },
	{ pts = { { 20, 2140 }, { -80, 2240 }, { -240, 2340 } }, half = 8 },
	{ pts = { { 20, 2140 }, { 120, 2260 }, { 260, 2380 } }, half = 8 },
	{ pts = { { -240, 2340 }, { -40, 2480 }, { 48, 2560 } }, half = 8 },
	{ pts = { { 260, 2380 }, { 140, 2500 }, { 48, 2560 } }, half = 8 },
	{ pts = { { 48, 2560 }, { 8, 2600 }, { 0, 2620 } }, half = 7 },
	{ pts = { { 48, 2560 }, { 80, 2620 }, { 36, 2700 }, { 20, 2920 }, { 40, 3220 }, { 90, 3300 }, { 160, 3380 }, { 210, 3460 }, { 240, 3540 }, { 140, 3620 }, { 40, 3680 }, { 20, 3720 } }, half = 11 },
	{ pts = { { -460, 140 }, { -560, 40 }, { -640, -8 } }, half = 8 },
	{ pts = { { -1040, 680 }, { -940, 880 }, { -860, 1100 }, { -740, 1360 }, { -620, 1600 }, { -500, 1860 }, { -360, 2100 }, { -260, 2240 }, { -180, 2360 } }, half = 6 },
	{ pts = { { 980, 520 }, { 940, 680 }, { 900, 820 }, { 820, 1000 }, { 760, 1180 }, { 640, 1380 }, { 520, 1580 }, { 490, 1700 }, { 455, 1820 }, { 380, 1900 }, { 320, 1980 }, { 240, 2060 }, { 180, 2140 } }, half = 7 },
	{ pts = { { 700, 220 }, { 780, 120 }, { 860, 40 } }, half = 8 },
	{ pts = { { 20, 2920 }, { -80, 3040 }, { -180, 3140 }, { -220, 3180 } }, half = 8 },
	{ pts = { { 20, 2920 }, { 120, 3060 }, { 240, 3220 } }, half = 8 },
}

local IRON_RIVER: { Point } = {
	{ 468, 4 },
	{ 512, 58 },
	{ 562, 122 },
	{ 618, 186 },
	{ 676, 248 },
	{ 734, 314 },
}

local GREEN_STREAM: { Point } = {
	{ -470, 190 },
	{ -540, 128 },
	{ -610, 68 },
	{ -680, 18 },
	{ -742, -18 },
}

-- North-west shelf, left cave notch, cliff drop, then Silvermere plunge pool.
local FALL_STREAM: { Point } = {
	{ -1136, 196 },
	{ -1112, 186 },
	{ -1092, 178 },
	{ -1076, 170 },
	{ -1062, 162 },
	{ -1052, 154 },
	{ -1044, 144 },
	{ -1036, 132 },
	{ -1028, 120 },
	{ -1022, 110 },
	{ -1016, 100 },
	{ -1010, 90 },
	{ -1002, 80 },
	{ -992, 70 },
	{ -980, 60 },
}
-- Bed and water surface at each FALL_STREAM point. The cliff keeps a full water
-- voxel on every step, and the banks stay above that surface so the sheet stays
-- inside the chute instead of hanging off the face.
local FALL_BED = { 170.2, 185.6, 191.0, 190.4, 158.2, 142.4, 145.6, 146.8, 126.5, 84.0, 38.0, 6.4, 1.4, 1.2, 1.6 }
local FALL_WATER = { 177.4, 192.8, 198.4, 198.0, 166.4, 151.2, 154.8, 156.6, 140.5, 98.5, 52.5, 18.6, 8.6, 8.2, 8.2 }

local SILVER_OUT: { Point } = {
	{ -930, -90 },
	{ -990, -150 },
	{ -1060, -210 },
	{ -1140, -270 },
}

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

local function closestOnSegment(px: number, pz: number, ax: number, az: number, bx: number, bz: number): (number, number, number)
	local abx, abz = bx - ax, bz - az
	local apx, apz = px - ax, pz - az
	local ab2 = abx * abx + abz * abz
	local t = 0
	if ab2 > 0 then
		t = math.clamp((apx * abx + apz * abz) / ab2, 0, 1)
	end
	local qx, qz = ax + abx * t, az + abz * t
	return dist2(px, pz, qx, qz), qx, qz
end

local function distToSegment(px: number, pz: number, ax: number, az: number, bx: number, bz: number): number
	local d = closestOnSegment(px, pz, ax, az, bx, bz)
	return d
end

local function distToPolyline(x: number, z: number, pts: { Point }): (number, number, number)
	local best, along, total = 1e9, 0, 0
	local lengths = table.create(#pts - 1)
	for i = 1, #pts - 1 do
		lengths[i] = dist2(pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2])
		total += lengths[i]
	end
	local walked = 0
	for i = 1, #pts - 1 do
		local d, qx, qz = closestOnSegment(x, z, pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2])
		if d < best then
			best = d
			local seg = lengths[i]
			local t = 0
			if seg > 0 then
				t = dist2(pts[i][1], pts[i][2], qx, qz) / seg
			end
			along = walked + t * seg
		end
		walked += lengths[i]
	end
	return best, along, total
end

local function valueAlong(pts: { Point }, values: { number }, along: number): number
	local walked = 0
	for i = 1, #pts - 1 do
		local seg = dist2(pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2])
		if along <= walked + seg or i == #pts - 1 then
			local t = 0
			if seg > 0 then
				t = math.clamp((along - walked) / seg, 0, 1)
			end
			return lerp(values[i], values[i + 1], t)
		end
		walked += seg
	end
	return values[#values]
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

local function waterBlob(x: number, z: number, cx: number, cz: number, rx: number, rz: number): number
	local nx = (x - cx) / rx
	local nz = (z - cz) / rz
	local wobble = 0.24 * math.sin(x * 0.015 + z * 0.012) + 0.16 * math.cos(z * 0.019 - x * 0.016)
	wobble += 0.11 * math.sin((x + z) * 0.031)
	wobble += 0.08 * math.cos((x - z) * 0.044)
	wobble += 0.05 * math.sin(x * 0.061 - z * 0.037)
	return math.sqrt(nx * nx + nz * nz) + wobble
end

local function gauss(x: number, z: number, cx: number, cz: number, rx: number, rz: number, rot: number): number
	local c, s = math.cos(rot), math.sin(rot)
	local dx, dz = x - cx, z - cz
	local lx = (dx * c + dz * s) / rx
	local lz = (-dx * s + dz * c) / rz
	return math.exp(-(lx * lx + lz * lz))
end

local function fbm(x: number, z: number, seed: number): number
	local n = 0
	local amp = 1
	local freq = 1
	local sum = 0
	for _ = 1, 5 do
		n += math.noise(x * 0.0028 * freq + seed, z * 0.0028 * freq, seed * 0.13) * amp
		sum += amp
		amp *= 0.52
		freq *= 2.03
	end
	return n / sum
end

local function ridged(x: number, z: number, seed: number): number
	local n = math.noise(x * 0.0022 + seed, z * 0.0022, seed * 0.21)
	local r = 1 - math.abs(n)
	return r * r
end

local function warp(x: number, z: number, seed: number): (number, number)
	local wx = x + fbm(x, z, seed) * 58
	local wz = z + fbm(x + 80, z - 40, seed + 3.7) * 58
	return wx, wz
end

local function nearestRoute(x: number, z: number): (number, number, number, number, number, number)
	local bestD, bestX, bestZ, bestHalf, bestRoute, bestAlong = 1e9, x, z, 8, 1, 0
	for ri, route in ipairs(ROUTES) do
		local walked = 0
		for i = 1, #route.pts - 1 do
			local a = route.pts[i]
			local b = route.pts[i + 1]
			local d, qx, qz = closestOnSegment(x, z, a[1], a[2], b[1], b[2])
			local seg = dist2(a[1], a[2], b[1], b[2])
			if d < bestD then
				local along = walked
				if seg > 0 then
					along += dist2(a[1], a[2], qx, qz)
				end
				bestD, bestX, bestZ, bestHalf, bestRoute, bestAlong = d, qx, qz, route.half, ri, along
			end
			walked += seg
		end
	end
	return bestD, bestX, bestZ, bestHalf, bestRoute, bestAlong
end

local function beachMask(x: number, z: number): number
	local silver = gauss(x, z, -868, -16, 300, 250, 0.4)
	local cove = gauss(x, z, 20, -380, 160, 120, 0)
	local ashen = gauss(x, z, 0, 3460, 200, 180, 0.2)
	return math.max(silver, cove, ashen)
end

local function carveLake(
	h: number,
	waterY: number?,
	shape: number,
	floorY: number,
	shelfY: number,
	bankY: number,
	surface: number
): (number, number?)
	if shape >= 1.78 then
		return h, waterY
	end
	local landH = h
	if shape < 0.80 then
		-- Keep most of the basin deep enough for a full water voxel.
		h = floorY + shape * 0.35
		waterY = surface
	elseif shape < 0.94 then
		local t = smooth((shape - 0.80) / 0.14)
		h = lerp(floorY + 0.3, shelfY, t)
		waterY = surface
	elseif shape < 1.04 then
		local t = smooth((shape - 0.94) / 0.10)
		h = lerp(shelfY, bankY, t)
		if h < surface then
			waterY = surface
		end
	else
		-- Long outer blend so lake rims become slopes instead of cliff walls.
		local t = smooth((shape - 1.04) / 0.74)
		h = lerp(bankY, math.max(landH, bankY + 4.4), t)
	end
	return h, waterY
end

local function rawHeightAndWater(x: number, z: number): (number, number?)
	local inside = pointInPoly(x, z)
	local coast = distToCoast(x, z)
	if not inside then
		local shelf = math.clamp(1 - coast / 140, 0, 1)
		local floorY = 0.8 + shelf * 6.4 + fbm(x, z, 2.1) * 0.55
		return floorY, 8.2
	end

	local wx, wz = warp(x, z, 1.7)
	local nWide = fbm(wx, wz, 1.7)
	local nMid = fbm(x * 1.7, z * 1.7, 6.3)
	local nFine = fbm(x * 2.1, z * 2.1, 4.4)
	local nRidge = ridged(wx, wz, 8.8)

	-- Default connected shelf, then region landforms overwrite it.
	-- Interior hills and a north-south divide keep the travel corridor from reading as a table.
	local h = 20.2 + nWide * 14.0 + nMid * 4.4
	h += 36.0 * gauss(x, z, -90, 540, 150, 210, 0.25)
	h += 32.0 * gauss(x, z, 120, 760, 140, 230, -0.2)
	h += 28.0 * gauss(x, z, -40, 1080, 160, 180, 0.1)
	h += 30.0 * gauss(x, z, 80, 1380, 150, 160, -0.15)
	h -= 22.0 * gauss(x, z, -180, 860, 90, 170, 0.4)
	h -= 20.0 * gauss(x, z, 200, 1040, 86, 160, -0.35)
	h += 18.0 * ridged(wx, wz, 5.1) * gauss(x, z, 20, 980, 220, 520, 0.04)

	-- Haven sheltered shelf with framing shoulders. Service pads stay gentle.
	local haven = blob(x, z, 0, -30, 230, 260)
	if haven < 1.45 then
		h = 20.4 + nWide * 2.1 + nMid * 0.8
		local pad = blob(x, z, 0, -10, 90, 80)
		if pad < 1 then
			h = lerp(h, 21.1 + nWide * 0.4, 0.72 * (1 - pad))
		end
	end
	h += 34.0 * gauss(x, z, -240, 36, 100, 180, 0.15)
	h += 32.0 * gauss(x, z, 250, 22, 96, 170, -0.12)
	h += 24.0 * gauss(x, z, -40, 200, 180, 74, 0.05)
	h += 20.0 * gauss(x, z, 48, -220, 160, 64, 0)
	h += 14.0 * gauss(x, z, -160, -140, 90, 70, 0.4)

	-- Greenveil woodland: Outerwood rolls, Deepwood ridges, lake basin, grove bowl.
	local greenW = smooth((-120 - x) / 150) * smooth((z + 320) / 150) * smooth((1320 - z) / 150)
	if greenW > 0 then
		local greenBase = h
		local deep = saturate((-x - 260) / 500) * saturate((z + 20) / 200)
		-- Large woodland hills and hollows. Fine ridged noise stays low so faces read as slopes, not shards.
		h = 16.4 + nWide * (20.0 + deep * 28.0) + nMid * (5.0 + deep * 6.0) + nFine * 1.4
		h += (16.0 + deep * 26.0) * nRidge
		h += 92.0 * gauss(x, z, -760, 430, 210, 175, 0.55)
		h += 118.0 * gauss(x, z, -980, 280, 185, 240, -0.4)
		h += 96.0 * gauss(x, z, -1180, 520, 160, 195, 0.2)
		h += 88.0 * gauss(x, z, -640, 620, 165, 215, 1.1)
		h += 54.0 * gauss(x, z, -520, 180, 135, 120, 0.3)
		h += 34.0 * gauss(x, z, -300, 40, 120, 108, 0.4)
		h += 30.0 * gauss(x, z, -380, 220, 128, 100, -0.5)
		h += 70.0 * gauss(x, z, -860, 760, 170, 190, 0.7)
		h += 46.0 * gauss(x, z, -1100, 180, 100, 150, -0.6)
		h += 42.0 * gauss(x, z, -1240, 340, 90, 160, 0.35)
		h -= 58.0 * gauss(x, z, -540, 280, 135, 175, 0.6)
		h -= 52.0 * gauss(x, z, -900, 620, 155, 142, -0.3)
		h -= 40.0 * gauss(x, z, -700, 500, 125, 145, 0.2)
		h -= 36.0 * gauss(x, z, -1080, 420, 110, 130, 0.1)
		h -= 30.0 * gauss(x, z, -820, 180, 100, 120, 0.4)
		h -= 28.0 * gauss(x, z, -1160, 640, 90, 120, -0.25)
		h += 18.0 * gauss(x, z, -1040, 680, 210, 188, 0.15)
		local grove = blob(x, z, -1040, 680, 124, 110)
		if grove < 1.24 then
			h -= (1 - math.min(grove, 1)) * 18.5
			h += nMid * 0.8
			h += 14.0 * gauss(x, z, -1040, 680, 28, 26, 0)
		end
		local outer = blob(x, z, -460, 140, 200, 180)
		if outer < 1.12 then
			h = lerp(h, 19.6 + nWide * 8.4 + nMid * 4.2, 0.28 * (1 - math.min(outer, 1)))
		end
		-- Raise a woodland rim, then let it fall away over a long slope instead of a cliff wall.
		local lakeShape = waterBlob(x, z, -868, -16, 140, 124)
		local lakeRim = gauss(x, z, -868, -16, 340, 290, 0.25)
		if lakeShape > 1.02 then
			h += 28.0 * lakeRim * saturate((lakeShape - 1.02) / 0.95)
		end
		h += 22.0 * gauss(x, z, -1120, -40, 90, 150, -0.4)
		h += 18.0 * gauss(x, z, -700, -140, 110, 90, 0.3)
		h += 16.0 * gauss(x, z, -980, 160, 80, 110, 0.6)
		h = lerp(greenBase, h, greenW)
	end

	-- Spine divide between Greenveil and Ironridge north of Haven.
	if z > 240 and z < 1560 then
		local divide = gauss(x, z, 30, 900, 120, 560, 0.05)
		h += 40.0 * divide
		h += 16.0 * ridged(x, z, 3.3) * divide
	end

	-- Ironridge massif, pass valley, mines cut, ridge, peaks, Deep Veins bowl.
	local ironW = smooth((x - 160) / 180) * smooth((z + 260) / 220) * smooth((1320 - z) / 180)
	if ironW > 0 then
		local ironBase = h
		local rise = saturate((x - 180) / 860)
		h = 22.0 + rise * 92 + nWide * (8.0 + rise * 10.0) + nRidge * (14 + rise * 28)
		h += 96 * gauss(x, z, 1080, 540, 250, 230, 0.35)
		h += 176 * gauss(x, z, 1340, 390, 200, 260, -0.2)
		h += 72 * gauss(x, z, 1240, 510, 86, 155, 0.6)
		h += 88 * gauss(x, z, 1260, 710, 165, 205, 0.8)
		h += 28 * nRidge * rise
		h += 58 * gauss(x, z, 980, 280, 150, 180, 0.5)
		h += 118 * gauss(x, z, 1480, 180, 140, 230, -0.4)
		h += 64 * gauss(x, z, 1120, 860, 180, 165, 0.2)
		h += 74 * gauss(x, z, 1180, 120, 130, 170, -0.3)
		h += 52 * gauss(x, z, 1040, 40, 100, 160, 0.8)
		h += 48 * gauss(x, z, 900, 640, 90, 190, -0.5)
		h += 84 * gauss(x, z, 1420, 560, 110, 180, 0.15)
		h += 70 * gauss(x, z, 1160, 980, 120, 150, -0.45)
		local pass = distToSegment(x, z, 300, 40, 820, 340)
		if pass < 150 then
			h -= (1 - smooth(pass / 150)) * 38.0
		end
		-- Side mining valley running off the pass toward Deep Veins.
		local mineValley = distToSegment(x, z, 700, 220, 860, 40)
		if mineValley < 88 then
			h -= (1 - smooth(mineValley / 88)) * 18.0
		end
		local mines = blob(x, z, 700, 220, 176, 154)
		if mines < 1.14 then
			h -= (1 - math.min(mines, 1)) * 16.5
			h += math.sin(mines * 6.4) * 2.8 -- excavated shelves
		end
		local veins = blob(x, z, 860, 40, 210, 190)
		if veins < 1.28 then
			local bowl = 1 - smooth(math.min(veins, 1.28) / 1.28)
			h -= bowl * 46
			h += 16.0 * gauss(x, z, 860, 40, 200, 186, 0) * bowl
		end
		local shelf = gauss(x, z, 980, 520, 86, 64, 0.4)
		h = lerp(h, math.max(h, 92) + nWide * 1.2, shelf * 0.38)
		h = lerp(ironBase, h, ironW)
	end

	-- Wayfarer saddle with readable mouths and shoulder hills.
	local way = blob(x, z, 60, 1680, 150, 168)
	if way < 1.35 then
		h = lerp(h, 22.2 + nWide * 1.2, 0.7 * (1 - math.min(way, 1)))
	end
	h += 32.0 * gauss(x, z, -100, 1680, 90, 175, 0.1)
	h += 30.0 * gauss(x, z, 220, 1680, 90, 175, -0.1)
	h += 22.0 * gauss(x, z, 60, 1518, 175, 68, 0)
	h += 20.0 * gauss(x, z, 40, 1838, 165, 62, 0)

	-- Ruins upland, causeway ravine, temple basin, library terrace, depths cleft.
	local ruinsW = smooth((z - 1700) / 150) * smooth((3280 - z) / 170) * smooth((1000 - math.abs(x)) / 150)
	if ruinsW > 0 then
		local ruinsBase = h
		h = 22.0 + nWide * 28.0 + nMid * 6.0 + nRidge * 18.0
		h += 68.0 * gauss(x, z, -290, 2200, 160, 200, 0.4)
		h += 64.0 * gauss(x, z, 330, 2220, 150, 190, -0.3)
		h += 36.0 * gauss(x, z, 0, 2480, 240, 96, 0)
		h += 34.0 * gauss(x, z, -80, 2680, 170, 130, 0.2)
		h += 28.0 * gauss(x, z, -160, 2120, 100, 80, 0.3)
		h += 24.0 * gauss(x, z, 180, 2500, 90, 72, -0.2)
		h += 40.0 * gauss(x, z, -40, 2420, 120, 70, 0.15)
		-- Warped eroded shelves, not rectangular plates.
		local shelfWave = math.sin((wx + 40) * 0.018) * math.cos((wz - 2200) * 0.016)
		h += 9.0 * shelfWave
		local ravine = distToPolyline(x, z, { { -40, 2040 }, { 10, 2100 }, { 46, 2160 }, { 78, 2228 } })
		if ravine < 210 then
			h -= (1 - smooth(ravine / 210)) * 48.0
		end
		local sideRavine = distToPolyline(x, z, { { -220, 2260 }, { -160, 2360 }, { -90, 2460 } })
		if sideRavine < 110 then
			h -= (1 - smooth(sideRavine / 110)) * 18.0
		end
		-- Future causeway abutments on both ravine lips.
		h += 20.0 * gauss(x, z, -108, 2136, 34, 88, 0.2)
		h += 20.0 * gauss(x, z, 128, 2144, 34, 88, -0.2)
		local temple = waterBlob(x, z, -240, 2340, 182, 164)
		if temple < 1.24 then
			h -= (1 - math.min(temple, 1)) * 46.0
			h += math.sin(temple * 6.6) * 5.2
		end
		local library = blob(x, z, 268, 2392, 142, 126)
		if library < 1.16 then
			h = math.max(h, 38.0 + (1 - math.min(library, 1)) * 7.5 + nWide * 0.5)
		end
		local depths = blob(x, z, 0, 2620, 196, 176)
		if depths < 1.18 then
			h -= (1 - math.min(depths, 1)) * 26.0
		end
		h += 52 * gauss(x, z, -440, 2360, 72, 300, 0.05)
		h += 50 * gauss(x, z, 470, 2360, 72, 300, -0.05)
		-- Outer shelves so the widened Ruins coast is landform, not a flat apron.
		h += 34 * gauss(x, z, -740, 2420, 110, 340, 0.08)
		h += 32 * gauss(x, z, 760, 2380, 108, 320, -0.06)
		h -= 18.0 * gauss(x, z, 40, 2280, 70, 90, 0.2)
		h -= 16.0 * gauss(x, z, -120, 2520, 80, 70, -0.3)
		-- Outer grass ring becomes Ruins ground: plateaus, ravines, and sunken courts.
		h += 40 * gauss(x, z, -680, 2140, 128, 188, 0.2)
		h += 38 * gauss(x, z, 700, 2160, 126, 184, -0.15)
		h += 36 * gauss(x, z, -720, 2580, 138, 208, 0.1)
		h += 34 * gauss(x, z, 730, 2560, 134, 198, -0.08)
		h += 26 * gauss(x, z, -240, 1880, 160, 90, 0.05)
		h += 24 * gauss(x, z, 280, 1900, 150, 86, -0.04)
		h += 28 * gauss(x, z, -180, 3040, 170, 110, 0.12)
		h += 26 * gauss(x, z, 220, 3060, 160, 104, -0.1)
		h += 22 * gauss(x, z, -610, 2360, 70, 90, 0.3)
		h += 20 * gauss(x, z, 640, 2280, 68, 86, -0.25)
		local terrace = math.floor((h + 2) / 10) * 10 + 4
		local outer = smooth((math.abs(x) - 380) / 120) * smooth((z - 1820) / 110) * smooth((3140 - z) / 130)
		h = lerp(h, math.max(h, terrace), 0.68 * outer)
		local westRavine = distToPolyline(x, z, { { -760, 1980 }, { -700, 2140 }, { -640, 2320 }, { -690, 2520 }, { -620, 2720 } })
		if westRavine < 96 then
			h -= (1 - smooth(westRavine / 96)) * 34.0
		end
		local eastRavine = distToPolyline(x, z, { { 780, 2000 }, { 720, 2180 }, { 660, 2380 }, { 710, 2580 }, { 640, 2760 } })
		if eastRavine < 92 then
			h -= (1 - smooth(eastRavine / 92)) * 32.0
		end
		local southCut = distToPolyline(x, z, { { -520, 1840 }, { -460, 1920 }, { -500, 2020 } })
		if southCut < 70 then
			h -= (1 - smooth(southCut / 70)) * 22.0
		end
		local southCutE = distToPolyline(x, z, { { 540, 1840 }, { 500, 1930 }, { 560, 2040 } })
		if southCutE < 70 then
			h -= (1 - smooth(southCutE / 70)) * 22.0
		end
		local sinkA = blob(x, z, -560, 2060, 104, 86)
		if sinkA < 1.2 then
			h -= (1 - math.min(sinkA, 1)) * 26.0
		end
		local sinkB = blob(x, z, 590, 2480, 100, 90)
		if sinkB < 1.2 then
			h -= (1 - math.min(sinkB, 1)) * 24.0
		end
		local sinkC = blob(x, z, -430, 1960, 92, 74)
		if sinkC < 1.16 then
			h -= (1 - math.min(sinkC, 1)) * 20.0
		end
		local sinkD = blob(x, z, 40, 3000, 128, 86)
		if sinkD < 1.18 then
			h -= (1 - math.min(sinkD, 1)) * 16.0
		end
		local sinkE = blob(x, z, -700, 2420, 86, 70)
		if sinkE < 1.16 then
			h -= (1 - math.min(sinkE, 1)) * 18.0
		end
		local sinkF = blob(x, z, 680, 2680, 84, 72)
		if sinkF < 1.16 then
			h -= (1 - math.min(sinkF, 1)) * 18.0
		end
		h = lerp(ruinsBase, h, ruinsW)
	end

	-- Future repaired-bridge ravine on the Ironridge to Ruins approach.
	local bridgeRavine = distToPolyline(x, z, { { 430, 1680 }, { 390, 1760 }, { 340, 1840 } })
	if bridgeRavine < 90 and z > 1640 and z < 1900 then
		h -= (1 - smooth(bridgeRavine / 90)) * 26.0
		h += 16.0 * gauss(x, z, 360, 1720, 28, 50, 0.4)
		h += 16.0 * gauss(x, z, 460, 1800, 28, 50, -0.3)
	end

	-- Ashenwilds dry ridges, gullies, cave mass, grove landform, basin.
	local ashW = smooth((z - 2720) / 210) * smooth((4300 - z) / 180)
	if ashW > 0 then
		local ashBase = h
		h = 16.0 + nWide * 26.0 + nRidge * 32.0 + nMid * 6.0
		h += 64.0 * gauss(x, z, -250, 3120, 160, 200, 0.3)
		h += 62.0 * gauss(x, z, 290, 3080, 155, 180, -0.25)
		h += 44.0 * gauss(x, z, -90, 3340, 180, 92, 0.1)
		h += 54.0 * gauss(x, z, -210, 3280, 128, 158, 0.4)
		h += 38.0 * gauss(x, z, 80, 3000, 140, 120, 0.2)
		h += 32.0 * gauss(x, z, -40, 3600, 100, 78, 0.4)
		h += 30.0 * gauss(x, z, 160, 3380, 80, 100, -0.3)
		h += 36.0 * gauss(x, z, -300, 3480, 90, 140, 0.2)
		h += 34.0 * gauss(x, z, 310, 3520, 88, 130, -0.2)
		-- Widened Ashen shoulders and a longer northern headland.
		h += 30.0 * gauss(x, z, -430, 3380, 110, 200, 0.15)
		h += 28.0 * gauss(x, z, 450, 3340, 108, 190, -0.12)
		h += 26.0 * gauss(x, z, 0, 4120, 170, 150, 0.05)
		-- Outer Ashen shoulders: fractured shelves, dry basins, and cave hills.
		h += 46 * gauss(x, z, -520, 3320, 128, 176, 0.2)
		h += 44 * gauss(x, z, 530, 3280, 126, 170, -0.16)
		h += 38 * gauss(x, z, -500, 3560, 118, 148, 0.08)
		h += 36 * gauss(x, z, 500, 3580, 116, 144, -0.1)
		h += 48 * gauss(x, z, -200, 4020, 138, 128, 0.14)
		h += 42 * gauss(x, z, 210, 3960, 128, 118, -0.12)
		h += 32 * gauss(x, z, -80, 4040, 92, 80, 0.1)
		h += 34 * gauss(x, z, -360, 3060, 108, 126, 0.18)
		h += 32 * gauss(x, z, 380, 3120, 104, 122, -0.14)
		h += 28 * gauss(x, z, -300, 3720, 96, 110, 0.2)
		h += 26 * gauss(x, z, 310, 3900, 94, 108, -0.16)
		local ashStep = math.floor((h + 2) / 9) * 9 + 3
		local ashOuter = smooth((math.abs(x) - 220) / 110) * smooth((z - 2960) / 120)
		h = lerp(h, math.max(h * 0.28 + ashStep * 0.72, h - 6), 0.58 * ashOuter)
		local dryWest = blob(x, z, -470, 3480, 98, 80)
		if dryWest < 1.22 then
			h -= (1 - math.min(dryWest, 1)) * 24.0
		end
		local dryEast = blob(x, z, 460, 3440, 94, 78)
		if dryEast < 1.22 then
			h -= (1 - math.min(dryEast, 1)) * 22.0
		end
		local dryNorth = blob(x, z, 40, 4080, 112, 84)
		if dryNorth < 1.24 then
			h -= (1 - math.min(dryNorth, 1)) * 20.0
		end
		local dryNW = blob(x, z, -280, 3880, 90, 72)
		if dryNW < 1.18 then
			h -= (1 - math.min(dryNW, 1)) * 16.0
		end
		local drySE = blob(x, z, 300, 3860, 88, 70)
		if drySE < 1.18 then
			h -= (1 - math.min(drySE, 1)) * 16.0
		end
		local fissure = distToPolyline(x, z, { { -560, 3180 }, { -500, 3360 }, { -540, 3540 }, { -470, 3720 } })
		if fissure < 64 then
			h -= (1 - smooth(fissure / 64)) * 26.0
		end
		local eastCrack = distToPolyline(x, z, { { 560, 3160 }, { 510, 3340 }, { 540, 3520 }, { 470, 3700 } })
		if eastCrack < 62 then
			h -= (1 - smooth(eastCrack / 62)) * 24.0
		end
		local grove = blob(x, z, 240, 3220, 164, 146)
		if grove < 1.18 then
			h -= (1 - math.min(grove, 1)) * 16.0
			h += 22.0 * gauss(x, z, 240, 3220, 34, 30, 0.2)
		end
		local basin = waterBlob(x, z, 0, 3460, 220, 192)
		if basin < 1.32 then
			h -= (1 - math.min(basin, 1)) * 18.0
		end
		h += 36.0 * gauss(x, z, -180, 3460, 74, 158, 0.1)
		h += 34.0 * gauss(x, z, 190, 3470, 72, 154, -0.1)
		local gate = blob(x, z, 20, 3720, 150, 126)
		if gate < 1.16 then
			h = math.max(h, 22.0 + (1 - math.min(gate, 1)) * 6.5)
		end
		local gully = 1 - math.abs(math.noise(x * 0.0085 + 4.2, z * 0.0065, 2.4))
		if gully > 0.58 then
			h -= (gully - 0.58) * 36
		end
		-- Fractured shelves, not a noise carpet.
		local fracture = math.abs(math.noise(x * 0.009, z * 0.008, 7.1))
		if fracture > 0.28 then
			h += (fracture - 0.28) * 28
		end
		local shard = math.abs(math.noise(x * 0.016, z * 0.014, 3.8))
		if shard > 0.42 then
			h += (shard - 0.42) * 14
		end
		h = lerp(ashBase, h, ashW)
	end

	-- Coast: beaches where water meets the island, cliffs elsewhere.
	-- Cap height by distance from the shore so a coastal range climbs as a slope
	-- instead of standing up as a wall. Inland crests beyond this band stay high.
	if coast < 380 then
		local beach = beachMask(x, z)
		local nearLake = gauss(x, z, -868, -16, 300, 250, 0.2)
		local cliff = saturate((fbm(x * 0.7, z * 0.7, 19.4) + 0.22) * 1.15) * (1 - beach * 0.82) * (1 - nearLake)
		local shore = if cliff > 0.36 then 7.0 + nFine * 0.5 else 8.15
		local run = if cliff > 0.36 then 250 else 220
		h = lerp(shore, h, smooth(coast / run) ^ 0.55)
		local maxSlope = if beach > 0.42 then 0.28 else 0.62
		local cap = shore + coast * maxSlope
		if h > cap then
			h = cap
		end
	end

	local waterY: number? = nil

	-- Silvermere irregular lake, island shelf, deep centre.
	local silver = waterBlob(x, z, -868, -16, 148, 128)
	h, waterY = carveLake(h, waterY, silver, 1.4, 4.0, 12.2, 8.2)
	local reed = waterBlob(x, z, -760, -70, 42, 28)
	if reed < 0.98 then
		h = math.min(h, 4.6 + reed * 2.4)
		if h < 8.2 then
			waterY = 8.2
		end
	end
	local island = waterBlob(x, z, -840, 16, 32, 24)
	if island < 1.16 then
		local top = 15.2 + (1 - math.min(island, 1)) * 4.8 + nMid * 0.45
		if island < 0.62 then
			h = top
			waterY = nil
		else
			h = lerp(top, h, smooth((island - 0.62) / 0.54))
			if h >= 8.35 then
				waterY = nil
			end
		end
	end
	local coveIn = waterBlob(x, z, -986, 36, 50, 38)
	if coveIn < 0.96 then
		h = math.min(h, 3.8 + coveIn * 2.2)
		if h < 8.2 then
			waterY = 8.2
		end
	end

	-- Haven cove.
	local cove = waterBlob(x, z, 18, -360, 128, 92)
	h, waterY = carveLake(h, waterY, cove, 2.4, 4.6, 9.8, 8.2)

	-- Ironridge pass river: channel, floodplain, then a long valley fade. No hard cutoff wall.
	local riverD, riverAlong, riverTotal = distToPolyline(x, z, IRON_RIVER)
	if riverD < 250 and x > 400 and z > -40 and z < 420 then
		local tAlong = riverAlong / math.max(riverTotal, 1)
		local waterHere = 8.35
		local bed = 3.85 - tAlong * 0.3
		local valleyH
		if riverD < 12 then
			valleyH = bed
		elseif riverD < 30 then
			valleyH = lerp(bed, 9.6, smooth((riverD - 12) / 18))
		elseif riverD < 78 then
			valleyH = lerp(9.6, 17.4 + nMid * 1.4, smooth((riverD - 30) / 48))
		else
			valleyH = lerp(17.4 + nMid * 1.4, math.max(h, 20), smooth((riverD - 78) / 152))
		end
		local fade = 1
		if riverD > 196 then
			fade = 1 - smooth((riverD - 196) / 54)
		end
		fade *= smooth((x - 400) / 48)
		fade *= smooth((420 - z) / 36)
		fade *= smooth((z + 40) / 28)
		if fade > 0 then
			if riverD < 12 then
				h = lerp(h, bed, fade)
			else
				h = lerp(h, math.min(h, valleyH), fade)
			end
		end
		if riverD < 14 and h < waterHere then
			waterY = waterHere
		elseif h < waterHere and riverD < 22 then
			waterY = waterHere
		end
	end
	-- Keep Old Mines pads dry beside the pass river.
	local minesPad = blob(x, z, 700, 220, 150, 132)
	if minesPad < 1.08 and riverD > 14 then
		local target = 17.8 + (1 - math.min(minesPad, 1)) * 1.6
		local t = smooth((riverD - 14) / 34)
		h = lerp(h, math.max(h, target), t)
		if riverD > 18 then
			waterY = nil
		end
	end

	-- Greenveil stream toward Silvermere, following falling ground.
	local streamD, streamAlong, streamTotal = distToPolyline(x, z, GREEN_STREAM)
	if streamD < 46 then
		local tAlong = streamAlong / math.max(streamTotal, 1)
		local waterHere = math.max(8.2, 14.6 - tAlong * 6.4)
		local bed = waterHere - 4.5
		h = lerp(bed, h, smooth(streamD / 46))
		if streamD < 12 then
			waterY = waterHere
		end
	end

	-- Silvermere waterfall: wide shelf pour, cliff curtain, splash basin.
	local fallD, fallAlong = distToPolyline(x, z, FALL_STREAM)
	if fallD < 58 then
		local bed = valueAlong(FALL_STREAM, FALL_BED, fallAlong)
		local waterHere = valueAlong(FALL_STREAM, FALL_WATER, fallAlong)
		local plunge = waterHere <= 12
		local drop = waterHere > 12 and bed < 140
		local wobble = math.sin(fallAlong * 0.09) * 2.2
		local channel = (if plunge then 32 elseif drop then 22 else 16) + wobble
		local bank = (if plunge then 64 elseif drop then 74 else 42) + wobble
		if fallD < channel then
			h = bed
			waterY = waterHere
		elseif fallD < bank then
			if plunge then
				-- Plunge banks stay in the lake. Do not raise a dry ring around the landing pool.
				local lakeBed = math.min(h, bed + 1.6)
				h = lerp(bed, lakeBed, smooth((fallD - channel) / math.max(bank - channel, 1)))
				if h < 8.2 then
					waterY = 8.2
				end
			else
				local wall = math.max(h, waterHere + 6.5)
				h = lerp(math.max(bed, waterHere + 0.8), wall, smooth((fallD - channel) / math.max(bank - channel, 1)))
				if h < waterHere then
					h = waterHere + 1.2
				end
			end
		end
	end
	-- Ease the lake-facing cliffs into slopes. The waterfall channel keeps its drop.
	local lakeDist = math.sqrt((x + 868) * (x + 868) + (z + 16) * (z + 16))
	local fallKeep = distToPolyline(x, z, FALL_STREAM)
	if lakeDist > 156 and lakeDist < 360 and fallKeep > 40 and h > 16 then
		local target = 14 + (lakeDist - 156) * 0.38
		if h > target then
			local t = smooth((360 - lakeDist) / 204) * 0.72
			h = lerp(h, target, t)
			if waterY and h >= waterY then
				waterY = nil
			end
		end
	end

	-- Raised impact water so the landing reads as a splash, not a flat seam.
	local splash = waterBlob(x, z, -1000, 78, 26, 18)
	if splash < 1.05 then
		h = math.min(h, 1.6 + splash * 1.4)
		waterY = math.max(waterY or 0, 14.8 - splash * 5.2)
	end

	-- Silvermere south-west outflow, descending away from the lake.
	local outD, outAlong, outTotal = distToPolyline(x, z, SILVER_OUT)
	if outD < 56 then
		local tAlong = outAlong / math.max(outTotal, 1)
		local bed = 3.4 - tAlong * 0.6
		h = lerp(bed, h, smooth(outD / 56))
		if outD < 16 then
			waterY = 8.2
		end
	end

	-- Ashen basin.
	local ashen = waterBlob(x, z, 0, 3460, 168, 148)
	h, waterY = carveLake(h, waterY, ashen, 1.6, 4.2, 11.6, 8.2)
	local spit = waterBlob(x, z, 38, 3492, 22, 16)
	if spit < 1.08 then
		local top = 12.4 + (1 - math.min(spit, 1)) * 3.2
		if spit < 0.58 then
			h = top
			waterY = nil
		else
			h = lerp(top, h, smooth((spit - 0.58) / 0.5))
			if h >= 8.4 then
				waterY = nil
			end
		end
	end

	-- Library terrace pool, kept small so the terrace stays readable.
	local libraryPool = waterBlob(x, z, 214, 2348, 34, 28)
	if libraryPool < 1.18 then
		local floor = if libraryPool < 0.55 then 12.2 else lerp(12.2, 18.4, smooth((libraryPool - 0.55) / 0.63))
		h = math.min(h, floor)
		if h < 16.4 then
			waterY = 16.4
		end
	end
	-- Re-cut the terrace pool after the library shelf is raised.
	if libraryPool < 0.92 then
		h = math.min(h, 13.4 + libraryPool * 2.2)
		waterY = 16.4
	end

	-- Ruins hidden seep.
	local seep = waterBlob(x, z, 90, 2480, 28, 22)
	if seep < 1.12 then
		h = math.min(h, 10.4 + seep * 2.8)
		if h < 13.2 then
			waterY = 13.2
		end
	end

	return h, waterY
end

-- Smooth each route profile so extreme landforms stay beside a walkable grade.
local ROUTE_STEP = 16
local MAX_ROUTE_RISE = 4.4 -- about 15 degrees over 16 studs, leaving voxel margin under 25
local routeProfiles: { { h: { number }, total: number } } = {}

local function buildRouteProfiles()
	table.clear(routeProfiles)
	for _, route in ipairs(ROUTES) do
		local pts = route.pts
		local total = 0
		for i = 1, #pts - 1 do
			total += dist2(pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2])
		end
		local count = math.max(2, math.floor(total / ROUTE_STEP) + 1)
		local heights = table.create(count)
		for i = 1, count do
			local along = math.min(total, (i - 1) * ROUTE_STEP)
			local walked = 0
			local x, z = pts[1][1], pts[1][2]
			for s = 1, #pts - 1 do
				local seg = dist2(pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
				if walked + seg >= along or s == #pts - 1 then
					local t = if seg > 0 then math.clamp((along - walked) / seg, 0, 1) else 0
					x = lerp(pts[s][1], pts[s + 1][1], t)
					z = lerp(pts[s][2], pts[s + 1][2], t)
					break
				end
				walked += seg
			end
			local rh = rawHeightAndWater(x, z)
			heights[i] = rh
		end
		for _ = 1, 4 do
			for i = 2, count do
				heights[i] = math.clamp(heights[i], heights[i - 1] - MAX_ROUTE_RISE, heights[i - 1] + MAX_ROUTE_RISE)
			end
			for i = count - 1, 1, -1 do
				heights[i] = math.clamp(heights[i], heights[i + 1] - MAX_ROUTE_RISE, heights[i + 1] + MAX_ROUTE_RISE)
			end
		end
		table.insert(routeProfiles, { h = heights, total = total })
	end
	-- Junctions must share a height, otherwise the nearest-route switch drops the path.
	for a = 1, #ROUTES do
		for b = a + 1, #ROUTES do
			local endsA = { ROUTES[a].pts[1], ROUTES[a].pts[#ROUTES[a].pts] }
			local endsB = { ROUTES[b].pts[1], ROUTES[b].pts[#ROUTES[b].pts] }
			for ia, pa in ipairs(endsA) do
				for ib, pb in ipairs(endsB) do
					if dist2(pa[1], pa[2], pb[1], pb[2]) < 12 then
						local ha = if ia == 1 then routeProfiles[a].h[1] else routeProfiles[a].h[#routeProfiles[a].h]
						local hb = if ib == 1 then routeProfiles[b].h[1] else routeProfiles[b].h[#routeProfiles[b].h]
						local shared = (ha + hb) * 0.5
						if ia == 1 then
							routeProfiles[a].h[1] = shared
						else
							routeProfiles[a].h[#routeProfiles[a].h] = shared
						end
						if ib == 1 then
							routeProfiles[b].h[1] = shared
						else
							routeProfiles[b].h[#routeProfiles[b].h] = shared
						end
					end
				end
			end
		end
	end
	for _, profile in ipairs(routeProfiles) do
		local heights = profile.h
		local count = #heights
		for _ = 1, 3 do
			for i = 2, count do
				heights[i] = math.clamp(heights[i], heights[i - 1] - MAX_ROUTE_RISE, heights[i - 1] + MAX_ROUTE_RISE)
			end
			for i = count - 1, 1, -1 do
				heights[i] = math.clamp(heights[i], heights[i + 1] - MAX_ROUTE_RISE, heights[i + 1] + MAX_ROUTE_RISE)
			end
		end
	end
	-- Pin every route end onto any nearby route, including interior waypoints.
	local function profileHeight(routeIndex: number, along: number): number
		local profile = routeProfiles[routeIndex]
		local heights = profile.h
		local count = #heights
		local u = math.clamp(along / ROUTE_STEP, 0, count - 1)
		local i = math.floor(u) + 1
		local t = u - math.floor(u)
		return lerp(heights[i], heights[math.min(count, i + 1)], t)
	end
	for _ = 1, 3 do
		for a = 1, #ROUTES do
			local ends = {
				{ p = ROUTES[a].pts[1], i = 1 },
				{ p = ROUTES[a].pts[#ROUTES[a].pts], i = #routeProfiles[a].h },
			}
			for _, endpoint in ipairs(ends) do
				for b = 1, #ROUTES do
					if b ~= a then
						local bestD, bestAlong, walked = 1e9, 0, 0
						local pts = ROUTES[b].pts
						for s = 1, #pts - 1 do
							local d, qx, qz = closestOnSegment(endpoint.p[1], endpoint.p[2], pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
							if d < bestD then
								bestD = d
								bestAlong = walked + dist2(pts[s][1], pts[s][2], qx, qz)
							end
							walked += dist2(pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
						end
						if bestD < 12 then
							local shared = (routeProfiles[a].h[endpoint.i] + profileHeight(b, bestAlong)) * 0.5
							routeProfiles[a].h[endpoint.i] = shared
						end
					end
				end
			end
		end
	end
	local function pointAlong(routeIndex: number, along: number): (number, number)
		local pts = ROUTES[routeIndex].pts
		local walked = 0
		for s = 1, #pts - 1 do
			local seg = dist2(pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
			if walked + seg >= along or s == #pts - 1 then
				local t = if seg > 0 then math.clamp((along - walked) / seg, 0, 1) else 0
				return lerp(pts[s][1], pts[s + 1][1], t), lerp(pts[s][2], pts[s + 1][2], t)
			end
			walked += seg
		end
		return pts[#pts][1], pts[#pts][2]
	end
	-- Shared corridors must agree, otherwise the nearest-route switch drops the path.
	for _ = 1, 4 do
		for a = 1, #ROUTES do
			local profile = routeProfiles[a]
			for i = 1, #profile.h do
				local along = math.min(profile.total, (i - 1) * ROUTE_STEP)
				local x, z = pointAlong(a, along)
				for b = 1, #ROUTES do
					if b ~= a then
						local bestD, bestAlong, walked = 1e9, 0, 0
						local pts = ROUTES[b].pts
						for s = 1, #pts - 1 do
							local d, qx, qz = closestOnSegment(x, z, pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
							if d < bestD then
								bestD = d
								bestAlong = walked + dist2(pts[s][1], pts[s][2], qx, qz)
							end
							walked += dist2(pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
						end
						if bestD < 12 then
							local shared = (profile.h[i] + profileHeight(b, bestAlong)) * 0.5
							profile.h[i] = shared
						end
					end
				end
			end
		end
		for _, profile in ipairs(routeProfiles) do
			local heights = profile.h
			local count = #heights
			for _ = 1, 3 do
				for i = 2, count do
					heights[i] = math.clamp(heights[i], heights[i - 1] - MAX_ROUTE_RISE, heights[i - 1] + MAX_ROUTE_RISE)
				end
				for i = count - 1, 1, -1 do
					heights[i] = math.clamp(heights[i], heights[i + 1] - MAX_ROUTE_RISE, heights[i + 1] + MAX_ROUTE_RISE)
				end
			end
		end
	end
	for _, profile in ipairs(routeProfiles) do
		local heights = profile.h
		local count = #heights
		local startH, endH = heights[1], heights[count]
		for _ = 1, 6 do
			heights[1] = startH
			heights[count] = endH
			for i = 2, count - 1 do
				heights[i] = math.clamp(heights[i], heights[i - 1] - MAX_ROUTE_RISE, heights[i - 1] + MAX_ROUTE_RISE)
			end
			for i = count - 1, 2, -1 do
				heights[i] = math.clamp(heights[i], heights[i + 1] - MAX_ROUTE_RISE, heights[i + 1] + MAX_ROUTE_RISE)
			end
			if count > 2 then
				heights[2] = math.clamp(heights[2], startH - MAX_ROUTE_RISE, startH + MAX_ROUTE_RISE)
				heights[count - 1] = math.clamp(heights[count - 1], endH - MAX_ROUTE_RISE, endH + MAX_ROUTE_RISE)
			end
			heights[1] = startH
			heights[count] = endH
		end
	end
	-- Re-pin junctions after the last grade clamp so a shared endpoint cannot spring back.
	for _ = 1, 6 do
		for a = 1, #ROUTES do
			local ends = {
				{ p = ROUTES[a].pts[1], i = 1 },
				{ p = ROUTES[a].pts[#ROUTES[a].pts], i = #routeProfiles[a].h },
			}
			for _, endpoint in ipairs(ends) do
				local sum, n = routeProfiles[a].h[endpoint.i], 1
				for b = 1, #ROUTES do
					if b ~= a then
						local bestD, bestAlong, walked = 1e9, 0, 0
						local pts = ROUTES[b].pts
						for s = 1, #pts - 1 do
							local d, qx, qz = closestOnSegment(endpoint.p[1], endpoint.p[2], pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
							if d < bestD then
								bestD = d
								bestAlong = walked + dist2(pts[s][1], pts[s][2], qx, qz)
							end
							walked += dist2(pts[s][1], pts[s][2], pts[s + 1][1], pts[s + 1][2])
						end
						if bestD < 12 then
							sum += profileHeight(b, bestAlong)
							n += 1
						end
					end
				end
				if n > 1 then
					routeProfiles[a].h[endpoint.i] = sum / n
				end
			end
		end
	end
	for _, profile in ipairs(routeProfiles) do
		local heights = profile.h
		local count = #heights
		local startH, endH = heights[1], heights[count]
		for _ = 1, 8 do
			heights[1] = startH
			heights[count] = endH
			for i = 2, count - 1 do
				heights[i] = math.clamp(heights[i], heights[i - 1] - MAX_ROUTE_RISE, heights[i - 1] + MAX_ROUTE_RISE)
			end
			for i = count - 1, 2, -1 do
				heights[i] = math.clamp(heights[i], heights[i + 1] - MAX_ROUTE_RISE, heights[i + 1] + MAX_ROUTE_RISE)
			end
			if count > 2 then
				heights[2] = math.clamp(heights[2], startH - MAX_ROUTE_RISE, startH + MAX_ROUTE_RISE)
				heights[count - 1] = math.clamp(heights[count - 1], endH - MAX_ROUTE_RISE, endH + MAX_ROUTE_RISE)
			end
			heights[1] = startH
			heights[count] = endH
		end
	end
end

local function smoothedRouteHeight(routeIndex: number, along: number): number
	local profile = routeProfiles[routeIndex]
	if not profile then
		return 20
	end
	local heights = profile.h
	local count = #heights
	local u = math.clamp(along / ROUTE_STEP, 0, count - 1)
	local i = math.floor(u) + 1
	local t = u - math.floor(u)
	local a = heights[i]
	local b = heights[math.min(count, i + 1)]
	return lerp(a, b, t)
end

buildRouteProfiles()

local function heightAndWater(x: number, z: number): (number?, number?)
	local h, waterY = rawHeightAndWater(x, z)
	local d, _, _, half, routeIndex, along = nearestRoute(x, z)
	local routeH = math.max(smoothedRouteHeight(routeIndex, along), 10.4)
	if d < half then
		h = routeH
		waterY = nil
	else
		-- Deep road cuts get a long shoulder so a mountain road becomes a valley, not a slot canyon.
		local cut = math.max(0, (h or routeH) - routeH)
		local shoulder = half * 3.2 + math.clamp(cut * 1.05, 16, 150)
		if d < shoulder then
			local t = smooth(1 - (d - half) / math.max(shoulder - half, 1))
			h = lerp(h, routeH, t * 0.9)
		end
	end
	-- Keep main roads above the pass river. Water stays in the channel beside the road.
	local riverD = distToPolyline(x, z, IRON_RIVER)
	if d < half * 1.8 and x > 600 and x < 760 and z > 180 and z < 330 then
		h = math.max(h, 16.4)
		waterY = nil
	end
	-- Keep a full water voxel in the pass river except where a route core fords it.
	if d >= half and riverD < 14 and x > 400 and z > -40 and z < 420 then
		h = math.min(h, 3.6)
		waterY = 8.35
	end
	-- Keep the library pool readable even if a nearby route shoulder lifts the terrace.
	local libraryPool = waterBlob(x, z, 214, 2348, 34, 28)
	if libraryPool < 0.92 then
		h = math.min(h, 13.4 + libraryPool * 2.2)
		waterY = 16.4
	end
	if waterY and h >= waterY then
		waterY = nil
	end
	-- Keep dry Ruins and Ashen drainage above FALL_Y. Lake and river beds keep their water.
	if waterY == nil and h ~= nil and h < 8 and z > 1900 then
		h = 10.4
	end
	return h, waterY
end

local function pickMaterial(x: number, z: number, h: number, slope: number, waterY: number?, onRoute: boolean): Enum.Material
	local dither = fbm(x * 1.5, z * 1.5, 11.2)
	local wx = x + dither * 72
	local wz = z + fbm(x, z, 14.6) * 72
	if waterY and h < waterY + 0.15 then
		return Enum.Material.Sand
	end
	if waterY == nil and h >= 7.8 and h < 8.9 and slope < 0.12 then
		local beach = beachMask(x, z)
		if beach > 0.48 then
			return Enum.Material.Sand
		end
	end
	if h < 10.6 and slope < 0.22 and waterY == nil then
		local damp = gauss(x, z, -820, -20, 230, 190, 0.2)
		damp = math.max(damp, gauss(x, z, 18, -360, 140, 100, 0))
		damp = math.max(damp, gauss(x, z, 0, 3460, 180, 150, 0.2))
		if damp > 0.42 then
			return if dither > 0.04 then Enum.Material.Mud else Enum.Material.Ground
		end
	end
	if onRoute and slope < 0.38 and h > 10 then
		if wx > 260 and wz < 1200 then
			return Enum.Material.Ground
		end
		if wz > 2820 then
			return Enum.Material.Ground
		end
		if wz > 1900 then
			return if dither > 0.08 then Enum.Material.Limestone else Enum.Material.Ground
		end
		return Enum.Material.Ground
	end

	-- Warped region weights so biome edges follow landform, not rectangles.
	local iron = smooth((wx - 180) / 360) * smooth((1240 - wz) / 280) * smooth((wz + 220) / 160)
	local ash = smooth((wz - 2920) / 260)
	local ruins = smooth((wz - 1700) / 240) * smooth((3260 - wz) / 200) * smooth((1000 - math.abs(wx)) / 170)
	local green = smooth((-140 - wx) / 280) * smooth((1300 - wz) / 260) * smooth((wz + 300) / 160)

	if iron > 0.42 and iron >= ash and iron >= ruins then
		if slope > 0.92 or h > 148 then
			return Enum.Material.Rock
		end
		if slope > 0.58 or h > 86 then
			return Enum.Material.Slate
		end
		if h > 42 then
			return if dither > 0.05 then Enum.Material.Ground else Enum.Material.Grass
		end
		return if dither > 0.12 then Enum.Material.Ground else Enum.Material.Grass
	end
	if ash > 0.42 and ash >= ruins then
		if slope > 0.42 then
			return Enum.Material.Basalt
		end
		if h < 12.4 then
			return Enum.Material.Slate
		end
		if dither > 0.16 then
			return Enum.Material.Basalt
		end
		return if dither > -0.18 then Enum.Material.Slate else Enum.Material.Ground
	end
	if ruins > 0.42 then
		if slope > 0.58 then
			return Enum.Material.Rock
		end
		if h < 16 then
			return Enum.Material.Ground
		end
		if slope > 0.32 then
			return Enum.Material.Slate
		end
		return Enum.Material.Limestone
	end
	if green > 0.35 then
		if slope > 0.64 then
			return Enum.Material.Rock
		end
		if h > 34 then
			return Enum.Material.Grass
		end
		if h < 14.5 then
			return Enum.Material.Ground
		end
		return Enum.Material.LeafyGrass
	end
	if slope > 0.82 then
		return Enum.Material.Rock
	end
	if slope > 0.58 then
		return Enum.Material.Slate
	end
	return Enum.Material.Grass
end

local function writeTile(x0: number, z0: number, x1: number, z1: number)
	local y0, y1 = -16, 560
	local region = Region3.new(Vector3.new(x0, y0, z0), Vector3.new(x1, y1, z1)):ExpandToGrid(RES)
	local size = region.Size / RES
	local origin = region.CFrame.Position - region.Size / 2
	local nx, ny, nz = size.X, size.Y, size.Z

	-- Sample a halo so slope relaxation matches across tile edges.
	local halo = 8
	local heights = table.create(nx + 1 + halo * 2)
	local waters = table.create(nx + 1 + halo * 2)
	local routes = table.create(nx + 1 + halo * 2)
	for ix = 1 - halo, nx + 1 + halo do
		heights[ix] = {}
		waters[ix] = {}
		routes[ix] = {}
		local wx = origin.X + (ix - 0.5) * RES
		for iz = 1 - halo, nz + 1 + halo do
			local wz = origin.Z + (iz - 0.5) * RES
			local h, waterY = heightAndWater(wx, wz)
			heights[ix][iz] = h
			waters[ix][iz] = waterY
			local d, _, _, half = nearestRoute(wx, wz)
			routes[ix][iz] = d < half
		end
	end

	-- Pull abrupt walls into slopes. Keep lake beds, road cores, and the waterfall channel.
	for _ = 1, 7 do
		local relaxed = table.create(nx + 1 + halo * 2)
		for ix = 1 - halo, nx + 1 + halo do
			relaxed[ix] = {}
			for iz = 1 - halo, nz + 1 + halo do
				local h = heights[ix][iz]
				local waterY = waters[ix][iz]
				local wx = origin.X + (ix - 0.5) * RES
				local wz = origin.Z + (iz - 0.5) * RES
				local fallD = distToPolyline(wx, wz, FALL_STREAM)
				if h == nil or routes[ix][iz] or fallD < 24 or (waterY ~= nil and h < waterY - 0.35) then
					relaxed[ix][iz] = h
				else
					local sum, count = h, 1
					local lowest, highest = h, h
					for _, offset in ipairs({ { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 }, { -2, 0 }, { 2, 0 }, { 0, -2 }, { 0, 2 } }) do
						local row = heights[ix + offset[1]]
						local nh = row and row[iz + offset[2]]
						if nh ~= nil then
							sum += nh
							count += 1
							lowest = math.min(lowest, nh)
							highest = math.max(highest, nh)
						end
					end
					-- Northern landforms keep terraces and fissures; only true walls are eased.
					local wall = if wz > 1800 then 11 else 5
					local blend = if wz > 1800 then 0.24 else 0.46
					if highest - lowest > wall then
						relaxed[ix][iz] = lerp(h, sum / count, blend)
					else
						relaxed[ix][iz] = h
					end
				end
			end
		end
		for ix = 1 - halo, nx + 1 + halo do
			for iz = 1 - halo, nz + 1 + halo do
				local waterY = waters[ix][iz]
				local h = relaxed[ix][iz]
				if waterY and h and h >= waterY then
					waters[ix][iz] = nil
				end
			end
		end
		heights = relaxed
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
					local mat = pickMaterial(wx, wz, h, slope, waterY, routes[ix][iz] == true)
					if h >= cellTop then
						solidOcc = 1
						solidMat = mat
					elseif h > cellBottom then
						solidOcc = math.clamp((h - cellBottom) / RES, 0, 1)
						solidMat = mat
					end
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

-- Cave volumes: chambers and passages carved after the heightfield exists.
local CAVES = {
	-- Deep Veins
	{ kind = "chamber", x = 860, y = 10, z = 40, rx = 38, ry = 14, rz = 34 },
	{ kind = "chamber", x = 894, y = 9, z = 6, rx = 26, ry = 12, rz = 22 },
	{ kind = "chamber", x = 826, y = 11, z = 64, rx = 20, ry = 11, rz = 18 },
	{ kind = "passage", x0 = 860, y0 = 28, z0 = 96, x1 = 860, y1 = 10, z1 = 40, r = 11 },
	{ kind = "passage", x0 = 860, y0 = 10, z0 = 40, x1 = 894, y1 = 9, z1 = 6, r = 8 },
	{ kind = "passage", x0 = 860, y0 = 10, z0 = 40, x1 = 826, y1 = 11, z1 = 64, r = 8 },
	-- Old Mines loop
	{ kind = "chamber", x = 720, y = 8, z = 210, rx = 22, ry = 7, rz = 20 },
	{ kind = "chamber", x = 748, y = 7, z = 238, rx = 16, ry = 6, rz = 14 },
	{ kind = "passage", x0 = 700, y0 = 16, z0 = 188, x1 = 720, y1 = 8, z1 = 210, r = 7 },
	{ kind = "passage", x0 = 720, y0 = 8, z0 = 210, x1 = 748, y1 = 7, z1 = 238, r = 7 },
	{ kind = "passage", x0 = 748, y0 = 7, z0 = 238, x1 = 708, y1 = 7, z1 = 254, r = 7 },
	-- Return mouth stays off the Old Mines road so the cave roof cannot pit the route.
	{ kind = "passage", x0 = 708, y0 = 7, z0 = 254, x1 = 668, y1 = 12, z1 = 268, r = 6 },
	-- Hollow Depths
	{ kind = "chamber", x = 0, y = 8, z = 2620, rx = 40, ry = 15, rz = 36 },
	{ kind = "chamber", x = -32, y = 7, z = 2654, rx = 26, ry = 13, rz = 24 },
	{ kind = "chamber", x = 34, y = 8, z = 2586, rx = 24, ry = 12, rz = 22 },
	{ kind = "chamber", x = 8, y = 9, z = 2690, rx = 20, ry = 11, rz = 18 },
	{ kind = "passage", mouth = true, x0 = 0, y0 = 20, z0 = 2546, x1 = 0, y1 = 9, z1 = 2620, r = 11 },
	{ kind = "passage", x0 = 0, y0 = 8, z0 = 2620, x1 = -32, y1 = 7, z1 = 2654, r = 8 },
	{ kind = "passage", x0 = 0, y0 = 8, z0 = 2620, x1 = 34, y1 = 8, z1 = 2586, r = 8 },
	{ kind = "passage", x0 = -32, y0 = 7, z0 = 2654, x1 = 8, y1 = 9, z1 = 2690, r = 8 },
	-- Ember Caves: main volcanic network under the Ashen cave hill.
	{ kind = "chamber", x = -220, y = 15, z = 3180, rx = 48, ry = 17, rz = 42 },
	{ kind = "chamber", x = -258, y = 14, z = 3224, rx = 34, ry = 15, rz = 30 },
	{ kind = "chamber", x = -186, y = 16, z = 3148, rx = 28, ry = 14, rz = 26 },
	{ kind = "chamber", x = -236, y = 17, z = 3270, rx = 26, ry = 14, rz = 24 },
	{ kind = "chamber", x = -292, y = 13, z = 3146, rx = 24, ry = 13, rz = 22 },
	{ kind = "passage", mouth = true, x0 = -112, y0 = 72, z0 = 3048, x1 = -150, y1 = 54, z1 = 3094, r = 16 },
	{ kind = "passage", mouth = true, x0 = -150, y0 = 54, z0 = 3094, x1 = -186, y1 = 28, z1 = 3148, r = 15 },
	{ kind = "passage", x0 = -186, y0 = 28, z0 = 3148, x1 = -220, y1 = 16, z1 = 3180, r = 12 },
	{ kind = "passage", x0 = -220, y0 = 16, z0 = 3180, x1 = -258, y1 = 15, z1 = 3224, r = 11 },
	{ kind = "passage", x0 = -258, y0 = 15, z0 = 3224, x1 = -236, y1 = 18, z1 = 3270, r = 11 },
	{ kind = "passage", x0 = -220, y0 = 16, z0 = 3180, x1 = -292, y1 = 14, z1 = 3146, r = 10 },
	-- West vent cave on the widened Ashen shoulder.
	{ kind = "chamber", x = -412, y = 29, z = 3308, rx = 36, ry = 15, rz = 34 },
	{ kind = "chamber", x = -438, y = 27, z = 3344, rx = 24, ry = 13, rz = 22 },
	{ kind = "chamber", x = -384, y = 30, z = 3276, rx = 22, ry = 12, rz = 20 },
	{ kind = "passage", mouth = true, x0 = -542, y0 = 34, z0 = 3254, x1 = -500, y1 = 42, z1 = 3280, r = 16 },
	{ kind = "passage", mouth = true, x0 = -500, y0 = 42, z0 = 3280, x1 = -438, y1 = 32, z1 = 3344, r = 15 },
	{ kind = "passage", x0 = -438, y0 = 30, z0 = 3344, x1 = -412, y1 = 30, z1 = 3308, r = 11 },
	{ kind = "passage", x0 = -412, y0 = 30, z0 = 3308, x1 = -384, y1 = 31, z1 = 3276, r = 10 },
	-- East fissure cave.
	{ kind = "chamber", x = 400, y = 31, z = 3148, rx = 34, ry = 15, rz = 32 },
	{ kind = "chamber", x = 432, y = 29, z = 3184, rx = 24, ry = 13, rz = 22 },
	{ kind = "chamber", x = 372, y = 32, z = 3116, rx = 22, ry = 12, rz = 20 },
	{ kind = "passage", mouth = true, x0 = 552, y0 = 36, z0 = 3218, x1 = 506, y1 = 40, z1 = 3196, r = 20 },
	{ kind = "passage", mouth = true, x0 = 506, y0 = 40, z0 = 3196, x1 = 432, y1 = 34, z1 = 3184, r = 18 },
	{ kind = "passage", x0 = 432, y0 = 32, z0 = 3184, x1 = 400, y1 = 32, z1 = 3148, r = 11 },
	{ kind = "passage", x0 = 400, y0 = 32, z0 = 3148, x1 = 372, y1 = 33, z1 = 3116, r = 10 },
	-- North headland throat, clear of the dungeon gate.
	{ kind = "chamber", x = -80, y = 27, z = 4040, rx = 32, ry = 14, rz = 28 },
	{ kind = "chamber", x = -112, y = 25, z = 4072, rx = 22, ry = 12, rz = 20 },
	{ kind = "passage", mouth = true, x0 = -128, y0 = 74, z0 = 3936, x1 = -100, y1 = 58, z1 = 3984, r = 16 },
	{ kind = "passage", mouth = true, x0 = -100, y0 = 58, z0 = 3984, x1 = -80, y1 = 36, z1 = 4040, r = 15 },
	{ kind = "passage", x0 = -80, y0 = 30, z0 = 4040, x1 = -112, y1 = 26, z1 = 4072, r = 10 },
	-- Southwest cinder cave.
	{ kind = "chamber", x = -412, y = 29, z = 3064, rx = 32, ry = 14, rz = 28 },
	{ kind = "chamber", x = -444, y = 27, z = 3092, rx = 22, ry = 12, rz = 20 },
	{ kind = "passage", mouth = true, x0 = -524, y0 = 34, z0 = 2988, x1 = -480, y1 = 42, z1 = 3020, r = 16 },
	{ kind = "passage", mouth = true, x0 = -480, y0 = 42, z0 = 3020, x1 = -412, y1 = 34, z1 = 3064, r = 15 },
	{ kind = "passage", x0 = -412, y0 = 32, z0 = 3064, x1 = -444, y1 = 28, z1 = 3092, r = 10 },
	-- Basin crack cave, east of the lake and off the spine road.
	{ kind = "chamber", x = 340, y = 25, z = 3560, rx = 30, ry = 14, rz = 26 },
	{ kind = "chamber", x = 368, y = 23, z = 3592, rx = 21, ry = 12, rz = 18 },
	{ kind = "passage", mouth = true, x0 = 434, y0 = 31, z0 = 3654, x1 = 390, y1 = 36, z1 = 3610, r = 16 },
	{ kind = "passage", mouth = true, x0 = 390, y0 = 36, z0 = 3610, x1 = 340, y1 = 30, z1 = 3560, r = 15 },
	{ kind = "passage", x0 = 340, y0 = 28, z0 = 3560, x1 = 368, y1 = 24, z1 = 3592, r = 10 },
	-- Northwest ash throat, west of the dungeon gate.
	{ kind = "chamber", x = -300, y = 17, z = 3720, rx = 32, ry = 13, rz = 28 },
	{ kind = "chamber", x = -328, y = 15, z = 3756, rx = 22, ry = 11, rz = 18 },
	{ kind = "passage", mouth = true, x0 = -384, y0 = 34, z0 = 3646, x1 = -340, y1 = 30, z1 = 3690, r = 16 },
	{ kind = "passage", mouth = true, x0 = -340, y0 = 30, z0 = 3690, x1 = -300, y1 = 22, z1 = 3720, r = 15 },
	{ kind = "passage", x0 = -300, y0 = 22, z0 = 3720, x1 = -328, y1 = 16, z1 = 3756, r = 10 },
	-- Southeast vent on the north headland, off the spine.
	{ kind = "chamber", x = 300, y = 19, z = 3900, rx = 30, ry = 13, rz = 26 },
	{ kind = "chamber", x = 328, y = 17, z = 3932, rx = 21, ry = 11, rz = 18 },
	{ kind = "passage", mouth = true, x0 = 352, y0 = 28, z0 = 3826, x1 = 320, y1 = 26, z1 = 3870, r = 16 },
	{ kind = "passage", mouth = true, x0 = 320, y0 = 26, z0 = 3870, x1 = 300, y1 = 22, z1 = 3900, r = 15 },
	{ kind = "passage", x0 = 300, y0 = 22, z0 = 3900, x1 = 328, y1 = 18, z1 = 3932, r = 10 },
	-- Rootbound throat toward the Ruins
	{ kind = "passage", x0 = -1040, y0 = 26, z0 = 700, x1 = -1000, y1 = 14, z1 = 760, r = 7 },
	{ kind = "chamber", x = -990, y = 13, z = 780, rx = 20, ry = 11, rz = 18 },
	{ kind = "passage", x0 = -990, y0 = 13, z0 = 780, x1 = -900, y1 = 14, z1 = 1040, r = 8 },
	{ kind = "chamber", x = -860, y = 14, z = 1120, rx = 18, ry = 10, rz = 16 },
	{ kind = "passage", x0 = -860, y0 = 14, z0 = 1120, x1 = -620, y1 = 15, z1 = 1560, r = 8 },
	{ kind = "chamber", x = -540, y = 15, z = 1760, rx = 18, ry = 10, rz = 16 },
	{ kind = "passage", x0 = -540, y0 = 15, z0 = 1760, x1 = -280, y1 = 16, z1 = 2140, r = 8 },
	{ kind = "chamber", x = -230, y = 12, z = 2280, rx = 16, ry = 7, rz = 14 },
	{ kind = "passage", mouth = true, x0 = -230, y0 = 12, z0 = 2280, x1 = -180, y1 = 14, z1 = 2360, r = 7 },
}

local function chamberSDF(x: number, y: number, z: number, c: any): number
	local nx = (x - c.x) / c.rx
	local ny = (y - c.y) / c.ry
	local nz = (z - c.z) / c.rz
	local wobble = 0.11 * math.noise(x * 0.035, y * 0.04, z * 0.035)
	return math.sqrt(nx * nx + ny * ny + nz * nz) + wobble - 1
end

local function passageSDF(x: number, y: number, z: number, c: any): number
	local abx, aby, abz = c.x1 - c.x0, c.y1 - c.y0, c.z1 - c.z0
	local apx, apy, apz = x - c.x0, y - c.y0, z - c.z0
	local ab2 = abx * abx + aby * aby + abz * abz
	local t = 0
	if ab2 > 0 then
		t = math.clamp((apx * abx + apy * aby + apz * abz) / ab2, 0, 1)
	end
	local dx, dy, dz = x - (c.x0 + abx * t), y - (c.y0 + aby * t), z - (c.z0 + abz * t)
	local wobble = 0.85 * math.noise(x * 0.045, z * 0.045, 1.7)
	return math.sqrt(dx * dx + dy * dy + dz * dz) + wobble - c.r
end

local function caveSample(x: number, y: number, z: number): (number, number?, boolean)
	local best = 1e9
	local floorY: number? = nil
	local mouth = false
	for _, c in ipairs(CAVES) do
		local sdf = if c.kind == "chamber" then chamberSDF(x, y, z, c) else passageSDF(x, y, z, c)
		if sdf < best then
			best = sdf
		end
		if sdf < 0.55 and c.mouth == true then
			mouth = true
		end
		if sdf < 0.35 then
			local fy = if c.kind == "chamber" then (c.y - c.ry * 0.58) else (math.min(c.y0, c.y1) - 2.2)
			floorY = if floorY then math.min(floorY, fy) else fy
		end
	end
	return best, floorY, mouth
end

local function carveTile(x0: number, z0: number, x1: number, z1: number)
	local y0, y1 = -8, 180
	local region = Region3.new(Vector3.new(x0, y0, z0), Vector3.new(x1, y1, z1)):ExpandToGrid(RES)
	local channels = Terrain:ReadVoxelChannels(region, RES, { "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" })
	local size = channels.Size
	local origin = region.CFrame.Position - region.Size / 2
	local changed = false
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Include
	rayParams.FilterDescendantsInstances = { Terrain }
	for ix = 1, size.X do
		local wx = origin.X + (ix - 0.5) * RES
		for iz = 1, size.Z do
			local wz = origin.Z + (iz - 0.5) * RES
			local surfHit = workspace:Raycast(Vector3.new(wx, 240, wz), Vector3.new(0, -320, 0), rayParams)
			local surfY = if surfHit then surfHit.Position.Y else 240
			local volcanic = wz > 2880
			for iy = 1, size.Y do
				local wy = origin.Y + (iy - 0.5) * RES
			local sdf, floorY, mouth = caveSample(wx, wy, wz)
			if floorY and sdf < 0.55 then
				-- Keep a roof unless this voxel belongs to an authored cave mouth.
				if mouth or wy < surfY - 6 then
				local existing = channels.SolidOccupancy[ix][iy][iz]
				if wy > floorY + 1.4 then
					-- Only remove terrain. Never paint a rock shell above the authored surface.
					local occ = math.clamp((sdf + 0.15) / 0.7, 0, 1)
					if occ < existing then
						if occ < 0.08 then
							channels.SolidMaterial[ix][iy][iz] = Enum.Material.Air
							channels.SolidOccupancy[ix][iy][iz] = 0
						else
							channels.SolidMaterial[ix][iy][iz] = if volcanic then Enum.Material.Basalt else Enum.Material.Rock
							channels.SolidOccupancy[ix][iy][iz] = occ
						end
						channels.LiquidOccupancy[ix][iy][iz] = 0
						changed = true
					end
				elseif wy > floorY - 2.4 and existing < 0.95 then
					local floorMat = if volcanic then Enum.Material.Basalt else Enum.Material.Rock
					if volcanic and math.abs(wx) % 17 < 4 then
						floorMat = Enum.Material.CrackedLava
					end
					channels.SolidMaterial[ix][iy][iz] = floorMat
					channels.SolidOccupancy[ix][iy][iz] = math.max(existing, math.clamp((floorY - (wy - 2.2)) / 4, 0.4, 1))
					changed = true
				end
				end
			end
			end
		end
	end
	if changed then
		Terrain:WriteVoxelChannels(region, RES, {
			SolidMaterial = channels.SolidMaterial,
			SolidOccupancy = channels.SolidOccupancy,
			LiquidOccupancy = channels.LiquidOccupancy,
		})
	end
end

-- Underground pool in Hollow Depths after the chamber is carved.
local function fillDepthsPool()
	local region = Region3.new(Vector3.new(-28, 0, 2592), Vector3.new(28, 16, 2648)):ExpandToGrid(RES)
	local channels = Terrain:ReadVoxelChannels(region, RES, { "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" })
	local size = channels.Size
	local origin = region.CFrame.Position - region.Size / 2
	for ix = 1, size.X do
		for iz = 1, size.Z do
			for iy = 1, size.Y do
				local wy = origin.Y + (iy - 0.5) * RES
				if channels.SolidOccupancy[ix][iy][iz] < 0.2 and wy > 4 and wy < 8.4 then
					channels.LiquidOccupancy[ix][iy][iz] = math.clamp((8.2 - (wy - 2)) / 4, 0, 1)
					if channels.SolidOccupancy[ix][iy][iz] < 0.05 then
						channels.SolidMaterial[ix][iy][iz] = Enum.Material.Air
					end
				end
			end
		end
	end
	Terrain:WriteVoxelChannels(region, RES, {
		SolidMaterial = channels.SolidMaterial,
		SolidOccupancy = channels.SolidOccupancy,
		LiquidOccupancy = channels.LiquidOccupancy,
	})
end

return {
	writeTile = writeTile,
	carveTile = carveTile,
	fillDepthsPool = fillDepthsPool,
	heightAndWater = heightAndWater,
}
