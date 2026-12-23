-- Temporary route/terrain sculptor. Delete after the pass.
local Terrain = workspace.Terrain
local RES = 4

local function n(x, z, scale, seed)
	return math.noise(x * scale, z * scale, seed)
end

local function saturate(t)
	return math.clamp(t, 0, 1)
end

local function smooth(t)
	t = saturate(t)
	return t * t * (3 - 2 * t)
end

local function lerp(a, b, t)
	return a + (b - a) * t
end

local function dist2(ax, az, bx, bz)
	local dx, dz = ax - bx, az - bz
	return math.sqrt(dx * dx + dz * dz)
end

local function distToSegment(px, pz, ax, az, bx, bz)
	local abx, abz = bx - ax, bz - az
	local apx, apz = px - ax, pz - az
	local ab2 = abx * abx + abz * abz
	local t = 0
	if ab2 > 0 then
		t = math.clamp((apx * abx + apz * abz) / ab2, 0, 1)
	end
	return dist2(px, pz, ax + abx * t, az + abz * t)
end

local function distToPoly(x, z, points)
	local best = 1e9
	for i = 1, #points - 1 do
		local d = distToSegment(x, z, points[i][1], points[i][2], points[i + 1][1], points[i + 1][2])
		if d < best then
			best = d
		end
	end
	return best
end

local function fbm(x, z, seed)
	return n(x, z, 0.0032, seed) * 1.00
		+ n(x, z, 0.0078, seed + 1.7) * 0.54
		+ n(x, z, 0.018, seed + 3.9) * 0.28
		+ n(x, z, 0.041, seed + 6.4) * 0.14
		+ n(x, z, 0.092, seed + 9.1) * 0.07
		+ n(x, z, 0.19, seed + 12.4) * 0.035
end

local function ridged(x, z, seed)
	local v = 1 - math.abs(n(x, z, 0.0072, seed))
	v += (1 - math.abs(n(x, z, 0.017, seed + 2.2))) * 0.48
	v += (1 - math.abs(n(x, z, 0.039, seed + 5.1))) * 0.18
	return v
end

local function billow(x, z, seed)
	return math.abs(n(x, z, 0.028, seed)) * 0.7 + math.abs(n(x, z, 0.07, seed + 3.3)) * 0.3
end

local function warp(x, z, seed, amp)
	return x + fbm(x, z, seed) * amp, z + fbm(x + 40, z - 25, seed + 4.5) * amp
end

local function fadeBox(x, z, x0, x1, z0, z1, fade)
	local wx, wz = 1, 1
	if x < x0 then
		wx = 1 - saturate((x0 - x) / fade)
	elseif x > x1 then
		wx = 1 - saturate((x - x1) / fade)
	end
	if z < z0 then
		wz = 1 - saturate((z0 - z) / fade)
	elseif z > z1 then
		wz = 1 - saturate((z - z1) / fade)
	end
	return smooth(wx) * smooth(wz)
end

local function warpedFade(x, z, x0, x1, z0, z1, fade, seed)
	local wx = x + n(x, z, 0.007, seed) * 70 + n(x, z, 0.018, seed + 1.3) * 28
	local wz = z + n(x + 17, z - 9, 0.007, seed + 2.6) * 70 + n(x, z, 0.02, seed + 3.8) * 24
	return fadeBox(wx, wz, x0, x1, z0, z1, fade)
end

-- One natural spine per side region, ending at the closer outpost.
local greenMain = {
	{ -280, 70 }, { -400, 140 }, { -520, 200 }, { -560, 340 }, { -500, 520 },
	{ -400, 740 }, { -280, 940 }, { -160, 1100 }, { -50, 1180 }, { 20, 1220 },
}
local ironMain = {
	{ 280, 40 }, { 400, 70 }, { 470, 100 }, { 490, 220 }, { 460, 400 },
	{ 390, 620 }, { 290, 840 }, { 180, 1020 }, { 80, 1140 }, { 20, 1220 },
}
local havenNorth = {
	{ 0, 0 }, { 0, 200 }, { 6, 480 }, { 12, 780 }, { 16, 1040 }, { 20, 1220 },
}
local outpostRuins = {
	{ 20, 1220 }, { 10, 1500 }, { 0, 1800 }, { 0, 2140 }, { 0, 2500 }, { 0, 3000 }, { 0, 3600 }, { 0, 4020 },
}
local greenBranches = {
	{ { -520, 200 }, { -620, 80 }, { -700, -20 }, { -732, -40 } },
	{ { -500, 520 }, { -680, 500 }, { -820, 520 }, { -900, 520 } },
	{ { -560, 340 }, { -700, 300 }, { -820, 280 } },
	{ { -400, 740 }, { -560, 800 }, { -680, 860 } },
}
local ironBranches = {
	{ { 470, 100 }, { 580, 70 }, { 640, 40 } },
	{ { 490, 220 }, { 640, 200 }, { 760, 180 } },
	{ { 490, 220 }, { 510, 360 }, { 640, 410 }, { 790, 470 }, { 920, 520 } },
	{ { 390, 620 }, { 540, 700 }, { 680, 760 } },
}

local greenStream = {
	{ -748, -48 }, { -730, -16 }, { -700, 16 }, { -668, 46 }, { -636, 68 },
	{ -610, 80 }, { -628, 118 }, { -656, 162 }, { -688, 214 }, { -722, 272 }, { -750, 336 },
}
local ironRiver = {
	{ 735, -70 }, { 710, -28 }, { 682, 8 }, { 652, 38 }, { 628, 72 },
	{ 608, 112 }, { 586, 156 }, { 566, 206 }, { 548, 258 }, { 528, 312 },
}

local function lakeMask(x, z, cx, cz, baseR, seed, squashX, squashZ)
	local dx = (x - cx) / (squashX or 1)
	local dz = (z - cz) / (squashZ or 1)
	local ang = math.atan2(dz, dx)
	local r = baseR
		+ n(math.cos(ang) * 2.4, math.sin(ang) * 2.4, 0.85, seed) * (baseR * 0.34)
		+ n(x, z, 0.022, seed + 1.4) * (baseR * 0.16)
		+ n(x, z, 0.055, seed + 3.1) * (baseR * 0.08)
	r = math.max(baseR * 0.52, r)
	return math.sqrt(dx * dx + dz * dz) / r
end

local function riverMask(x, z, points, width, seed)
	local wobble = n(x, z, 0.018, seed) * 10 + n(x, z, 0.045, seed + 2) * 5
	return distToPoly(x, z, points) / math.max(7, width + wobble)
end

local function rolling(x, z, seed, amp)
	local wx, wz = warp(x, z, seed, 42)
	return fbm(wx, wz, seed + 1.1) * amp
		+ ridged(wx, wz, seed + 2.4) * (amp * 0.38)
		+ billow(wx, wz, seed + 3.6) * (amp * 0.22)
		+ math.sin((wx * 0.009) + fbm(x, z, seed + 5) * 1.4) * (amp * 0.16)
		+ math.cos((wz * 0.008) - fbm(x + 18, z, seed + 6) * 1.2) * (amp * 0.12)
end

local function hinterland(x, z)
	return 12.2 + rolling(x, z, 21.4, 16.4)
end

local function havenHeight(x, z)
	local h = 14.4 + rolling(x, z, 2.4, 9.8)
	local knolls = {
		{ -140, 90, 90, 4.2 }, { 150, 70, 80, 3.8 }, { -90, -160, 70, 3.1 }, { 80, -200, 64, 2.6 },
	}
	for _, k in ipairs(knolls) do
		local d = dist2(x, z, k[1], k[2])
		if d < k[3] then
			h += (1 - d / k[3]) * k[4]
		end
	end
	if z < -240 then
		h -= saturate(((-240) - z) / 220) * 5.2
	end
	local plaza = dist2(x, z, 0, -30)
	if plaza < 78 then
		h = lerp(h, 16.0 + n(x, z, 0.08, 1.7) * 0.28, math.min(1, 1.15 * (1 - plaza / 78)))
	end
	local spawnPad = dist2(x, z, 0, -70)
	if spawnPad < 26 then
		h = lerp(h, 15.6 + n(x, z, 0.1, 1.9) * 0.16, 1 - spawnPad / 26)
	end
	return h
end

local function greenHeight(x, z)
	local west = saturate((-x - 280) / 820)
	local h = 12.8 + west * 7.2 + rolling(x, z, 5.8, 22.5)
	local ridge = distToSegment(x, z, -980, -160, -640, 560)
	if ridge < 170 then
		h += (1 - ridge / 170) * (14 + ridged(x, z, 6.9) * 6)
	end
	local grove = dist2(x, z, -900, 520)
	if grove < 200 then
		h += (1 - grove / 200) * 10 + billow(x, z, 7.4) * 2
	end
	-- woodland hummocks off the main floor
	h += billow(x + 80, z - 40, 8.1) * 5.8
	local hollows = {
		{ -680, 160, 78, -4.6 }, { -760, 430, 96, 7.4 }, { -620, 610, 84, -3.8 }, { -860, 80, 70, 6.2 },
	}
	for _, k in ipairs(hollows) do
		local d = dist2(x, z, k[1], k[2])
		if d < k[3] then
			h += (1 - d / k[3]) * k[4]
		end
	end
	if x < -1040 then
		h += saturate((-1040 - x) / 90) * 48 + n(x, z, 0.03, 12.2) * 6
	end
	return h
end

local function ironHeight(x, z)
	local east = saturate((x - 280) / 780)
	local north = saturate((z + 40) / 680)
	local h = 16.0 + east * 13 + north * 6 + rolling(x, z, 8.6, 20.4)
	local ridgeD = math.min(
		distToSegment(x, z, 780, 300, 920, 520),
		distToSegment(x, z, 920, 520, 1020, 740)
	)
	if ridgeD < 220 then
		h += (1 - ridgeD / 220) * (28 + north * 16 + ridged(x, z, 9.2) * 6)
	end
	local mine = distToSegment(x, z, 500, 70, 760, 200)
	if mine < 110 then
		h = lerp(h, 19.6 + n(x, z, 0.04, 9.6) * 1.6, (1 - mine / 110) * 0.62)
	end
	local camp = dist2(x, z, 464, 80)
	if camp < 48 then
		h = lerp(h, 18.6 + n(x, z, 0.08, 9.9) * 0.4, 1 - camp / 48)
	end
	if x > 1120 then
		h += saturate((x - 1120) / 80) * 62 + n(x, z, 0.028, 13.7) * 7
	end
	-- north wall only off the main valley
	if z > 760 then
		local d = distToPoly(x, z, ironMain)
		if d > 36 then
			h += saturate((z - 760) / 180) * 18 * saturate((d - 36) / 50)
		end
	end
	-- broken shelves
	h += (1 - math.abs(n(x, z, 0.011, 10.4))) * 3.2
	return h
end

local function corridorHeight(x, z)
	return 13.0 + rolling(x, z, 11.2, 16.2)
end

local function ruinsHeight(x, z)
	local wx, wz = warp(x, z, 14.4, 42)
	local shelf = math.sin((wz + fbm(x, z, 14.1) * 40) * 0.016) * 4.2
	local h = 13.2 + rolling(x, z, 15.2, 16.4) + shelf
	local edge = 300 + n(x, z, 0.012, 17.4) * 70 + n(x, z, 0.03, 18.1) * 28
	if math.abs(x) > edge then
		h += saturate((math.abs(x) - edge) / 90) * 26 + n(x, z, 0.04, 18.8) * 4
	end
	local temple = dist2(x, z, -40, 2500)
	if temple < 90 then
		h -= (1 - temple / 90) * 4.0
	end
	return h
end

local function ashenHeight(x, z)
	local h = 13.2 + rolling(x, z, 19.1, 16.2)
	local rim = dist2(x, z, 0, 3600)
	if rim > 150 and rim < 280 then
		h += (1 - math.abs(rim - 210) / 80) * 7
	end
	if math.abs(x) > 300 then
		h += saturate((math.abs(x) - 300) / 140) * 30
	end
	if z > 3880 then
		h += saturate((z - 3880) / 180) * 8
	end
	if z > 4120 then
		h += saturate((z - 4120) / 70) * 28
	end
	return h
end

local function applyLake(h, x, z, cx, cz, baseR, seed, sx, sz, waterY)
	local t = lakeMask(x, z, cx, cz, baseR, seed, sx, sz)
	if t >= 1.42 then
		return h, t
	end
	if t < 1.0 then
		h = waterY - 4.6 + t * 3.8 + n(x, z, 0.04, seed + 4) * 0.45
	elseif t < 1.2 then
		local beach = waterY + 0.7 + (t - 1.0) * 12 + n(x, z, 0.05, seed + 5) * 0.5
		h = math.min(h, math.max(beach, waterY + 0.55))
	else
		local bank = waterY + 3.0 + (t - 1.2) * 16
		h = lerp(math.min(h, bank + 4), h, (t - 1.2) / 0.22)
	end
	return h, t
end

local function applyRiver(h, x, z, points, width, seed, waterY)
	local sd = riverMask(x, z, points, width, seed)
	if sd >= 3.4 then
		return h, sd
	end
	if sd < 1.0 then
		h = math.min(h, waterY - 3.8 + sd * 1.1)
	else
		local bankH = waterY + 0.7 + (sd - 1.0) * 5.4
		h = lerp(math.min(h, bankH + 2.4), h, (sd - 1.0) / 2.4)
	end
	return h, sd
end

local function routeInfluence(x, z, points, floorWidth, sideWidth)
	local d = distToPoly(x, z, points)
	if d >= sideWidth then
		return 0, 0, d
	end
	if d < floorWidth then
		return 1 - d / floorWidth, 0, d
	end
	return 0, 1 - (d - floorWidth) / (sideWidth - floorWidth), d
end

local function applyRoutes(h, x, z)
	local routes = {
		{ havenNorth, 18, 86, 1.8, 4.6 },
		{ greenMain, 24, 110, 2.4, 7.2 },
		{ ironMain, 24, 110, 2.3, 7.6 },
		{ outpostRuins, 18, 88, 1.6, 4.4 },
	}
	for _, branch in ipairs(greenBranches) do
		table.insert(routes, { branch, 14, 64, 1.5, 3.8 })
	end
	for _, branch in ipairs(ironBranches) do
		table.insert(routes, { branch, 14, 64, 1.4, 4.0 })
	end

	local floorT, sideT = 0, 0
	local depth, lift = 0, 0
	for _, route in ipairs(routes) do
		local f, s = routeInfluence(x, z, route[1], route[2], route[3])
		if f > floorT then
			floorT = f
			depth = route[4]
		end
		if s > sideT then
			sideT = s
			lift = route[5]
		end
	end

	if floorT > 0 then
		local slow = 15.4 + n(x, z, 0.0036, 33.8) * 5.2 + n(x, z, 0.009, 34.6) * 1.7
		local worn = lerp(h, slow, 0.58) - depth * 0.5 * smooth(floorT)
		worn += n(x, z, 0.05, 31.1) * 0.22
		h = lerp(h, worn, 0.7 + 0.24 * floorT)
	elseif sideT > 0 then
		h += lift * smooth(sideT) * (0.65 + billow(x, z, 32.4) * 0.55)
	end
	return h
end

local function heightOnly(x, z)
	local h = hinterland(x, z)
	local wHaven = fadeBox(x, z, -250, 250, -530, 220, 120)
	local wGreen = fadeBox(x, z, -1120, -240, -320, 1240, 160)
	local wIron = fadeBox(x, z, 240, 1240, -260, 1240, 160)
	local wWay = fadeBox(x, z, -180, 220, 200, 1280, 130)
	local wRuins = fadeBox(x, z, -500, 500, 2060, 2980, 140)
	local wAshen = fadeBox(x, z, -460, 460, 2980, 4180, 140)

	if wHaven > 0 then
		h = lerp(h, havenHeight(x, z), wHaven)
	end
	if wGreen > 0 then
		h = lerp(h, greenHeight(x, z), wGreen)
	end
	if wIron > 0 then
		h = lerp(h, ironHeight(x, z), wIron)
	end
	if wWay > 0 then
		h = lerp(h, corridorHeight(x, z), wWay * 0.72)
	end
	if wRuins > 0 then
		h = lerp(h, ruinsHeight(x, z), wRuins)
	end
	if wAshen > 0 then
		h = lerp(h, ashenHeight(x, z), wAshen)
	end

	h = applyRoutes(h, x, z)

	local saddle = dist2(x, z, 20, 1220)
	if saddle < 110 then
		h = lerp(h, 16.6 + n(x, z, 0.06, 40.2) * 0.45, (1 - saddle / 110) * 0.86)
	end

	local plaza = dist2(x, z, 0, -30)
	if plaza < 78 then
		h = lerp(h, 16.2 + n(x, z, 0.08, 1.7) * 0.22, math.min(1, 1.2 * (1 - plaza / 78)))
	end
	local spawnPad = dist2(x, z, 0, -70)
	if spawnPad < 26 then
		h = lerp(h, 15.7 + n(x, z, 0.1, 1.9) * 0.12, 1 - spawnPad / 26)
	end

	if x > 450 and x < 960 and z > 70 and z < 560 then
		local climbD = distToSegment(x, z, 560, 380, 920, 520)
		if climbD < 26 and distToPoly(x, z, ironMain) > 24 then
			local t = saturate(dist2(x, z, 560, 380) / dist2(560, 380, 920, 520))
			local target = 24.0 + t * 42 + n(x, z, 0.07, 33.3) * 0.55
			h = lerp(h, target, 1 - climbD / 26)
		end
	end

	-- Cut water after route smoothing so paths cannot refill riverbeds.
	h = applyLake(h, x, z, 8, -470, 118, 11.2, 1.22, 0.78, 6.3)
	h = applyLake(h, x, z, -748, -78, 126, 16.6, 1.28, 0.92, 6.2)
	h = applyLake(h, x, z, 0, 3600, 148, 22.5, 1.22, 0.88, 6.4)
	h = applyLake(h, x, z, 178, 2522, 28, 24.8, 1.15, 0.9, 14.8)
	h = applyRiver(h, x, z, greenStream, 18, 14.4, 6.3)
	h = applyRiver(h, x, z, ironRiver, 26, 18.1, 6.6)

	if dist2(x, z, -748, -48) < 18 then
		h = math.max(h, 8.6)
	end
	if dist2(x, z, 4, -318) < 26 then
		h = math.max(h, 13.2)
	end

	return math.clamp(h, -2, 122)
end

local function dither(x, z, t, seed)
	return t + n(x, z, 0.038, seed) * 0.24 + n(x, z, 0.11, seed + 2.1) * 0.1
end

local function pickMaterial(x, z, h, slope)
	local moist = fbm(x, z, 44.4)
	local speck = n(x, z, 0.065, 45.2)
	local rockEdge = 0.68 + speck * 0.1
	local wearEdge = 0.38 + speck * 0.08

	if slope > rockEdge then
		if z > 2980 then
			return Enum.Material.Basalt
		elseif x > 220 then
			return (dither(x, z, 0.55, 46.1) > 0.48) and Enum.Material.Slate or Enum.Material.Rock
		elseif z > 2000 then
			return Enum.Material.Limestone
		end
		return Enum.Material.Rock
	end

	local wGreen = warpedFade(x, z, -1120, -240, -320, 1240, 220, 61.1)
	local wIron = warpedFade(x, z, 240, 1240, -260, 1240, 220, 62.4)
	local wHaven = warpedFade(x, z, -250, 250, -530, 220, 180, 63.2)
	local wRuins = warpedFade(x, z, -500, 500, 2060, 2980, 200, 64.5)
	local wAshen = warpedFade(x, z, -460, 460, 2980, 4180, 200, 65.8)

	if slope > wearEdge then
		if wIron > 0.22 then
			return (dither(x, z, slope, 47.2) > 0.5) and Enum.Material.Rock or Enum.Material.Ground
		elseif wAshen > 0.22 then
			return (speck > 0) and Enum.Material.Basalt or Enum.Material.Ground
		elseif wRuins > 0.22 then
			return (moist > 0) and Enum.Material.Ground or Enum.Material.Limestone
		end
		return (moist > 0.02) and Enum.Material.Ground or Enum.Material.LeafyGrass
	end

	if wAshen > 0.16 then
		local t = dither(x, z, wAshen, 48.1)
		if t > 0.7 then
			return (speck > 0.08) and Enum.Material.Basalt or Enum.Material.Ground
		elseif t > 0.38 then
			return (moist > 0) and Enum.Material.Ground or Enum.Material.Grass
		end
	end
	if wRuins > 0.16 then
		local t = dither(x, z, wRuins, 48.8)
		if t > 0.52 then
			if h > 24 + speck * 4 then
				return Enum.Material.Rock
			end
			return (moist > -0.04) and Enum.Material.Ground or Enum.Material.Limestone
		elseif t > 0.28 then
			return (moist > 0) and Enum.Material.LeafyGrass or Enum.Material.Ground
		end
	end
	if wIron > 0.14 then
		local t = dither(x, z, wIron, 49.3)
		if h > 38 + speck * 5 and t > 0.42 then
			return (dither(x, z, 0.5, 49.9) > 0.48) and Enum.Material.Slate or Enum.Material.Rock
		end
		if t > 0.58 then
			if h > 28 then
				return (speck > 0) and Enum.Material.Rock or Enum.Material.Ground
			end
			return (moist > 0.04) and Enum.Material.Ground or Enum.Material.Grass
		elseif t > 0.28 then
			return (moist > 0) and Enum.Material.LeafyGrass or Enum.Material.Ground
		end
	end
	if wGreen > 0.14 then
		local t = dither(x, z, wGreen, 50.2)
		if t > 0.55 then
			if moist > 0.08 then
				return Enum.Material.LeafyGrass
			end
			return (speck > -0.08) and Enum.Material.Grass or Enum.Material.LeafyGrass
		elseif t > 0.26 then
			return (moist > 0) and Enum.Material.LeafyGrass or Enum.Material.Grass
		end
	end
	if wHaven > 0.2 then
		return (moist > 0.06) and Enum.Material.LeafyGrass or Enum.Material.Grass
	end
	if moist > 0.08 then
		return Enum.Material.LeafyGrass
	elseif moist < -0.16 then
		return Enum.Material.Ground
	end
	return Enum.Material.Grass
end

local function sampleCached(x, z, h, hx, hz)
	local slope = math.sqrt((hx - h) * (hx - h) + (hz - h) * (hz - h)) / 4
	local waterLevel = nil
	local mat = pickMaterial(x, z, h, slope)

	local cove = lakeMask(x, z, 8, -470, 118, 11.2, 1.22, 0.78)
	local silver = lakeMask(x, z, -748, -78, 126, 16.6, 1.28, 0.92)
	local basin = lakeMask(x, z, 0, 3600, 148, 22.5, 1.22, 0.88)
	local lib = lakeMask(x, z, 178, 2522, 28, 24.8, 1.15, 0.9)
	local gRiver = riverMask(x, z, greenStream, 18, 14.4)
	local iRiver = riverMask(x, z, ironRiver, 26, 18.1)

	if cove < 1.0 then
		waterLevel = 6.3
		mat = (cove > 0.7 + n(x, z, 0.08, 51.1) * 0.08) and Enum.Material.Sand or Enum.Material.Mud
	elseif silver < 1.0 then
		waterLevel = 6.2
		mat = (silver > 0.72 + n(x, z, 0.08, 51.4) * 0.08) and Enum.Material.Sand or Enum.Material.Mud
	elseif basin < 1.0 then
		waterLevel = 6.4
		mat = Enum.Material.Basalt
	elseif lib < 1.0 then
		waterLevel = 14.8
		mat = Enum.Material.Mud
	elseif gRiver < 1.0 then
		waterLevel = 6.65
		mat = Enum.Material.Mud
	elseif iRiver < 1.0 then
		waterLevel = 6.95
		mat = Enum.Material.Mud
	elseif cove < 1.22 or silver < 1.22 then
		local shore = math.max(cove < 1.22 and (1.22 - cove) or 0, silver < 1.22 and (1.22 - silver) or 0)
		if dither(x, z, shore, 52.2) > 0.08 then
			mat = Enum.Material.Sand
		elseif mat == Enum.Material.Grass or mat == Enum.Material.LeafyGrass then
			mat = Enum.Material.Ground
		end
	elseif (gRiver < 1.55 or iRiver < 1.55) and mat ~= Enum.Material.Rock and mat ~= Enum.Material.Slate then
		mat = (dither(x, z, 0.5, 52.8) > 0.45) and Enum.Material.Ground or Enum.Material.Mud
	end

	if dist2(x, z, -748, -48) < 18 then
		waterLevel = nil
		mat = Enum.Material.Sand
	end
	if dist2(x, z, 4, -318) < 26 then
		waterLevel = nil
		mat = Enum.Material.Sand
	end

	return h, mat, waterLevel
end

local function sample(x, z)
	local h = heightOnly(x, z)
	return sampleCached(x, z, h, heightOnly(x + 4, z), heightOnly(x, z + 4))
end

local function writeChunk(x0, z0, x1, z1, y0, y1)
	local region = Region3.new(Vector3.new(x0, y0, z0), Vector3.new(x1, y1, z1)):ExpandToGrid(RES)
	local size = region.Size / RES
	local origin = region.CFrame.Position - region.Size / 2
	local nx, ny, nz = size.X, size.Y, size.Z
	local heights = table.create(nx + 1)
	for ix = 1, nx + 1 do
		heights[ix] = table.create(nz + 1)
		local wx = origin.X + (ix - 0.5) * RES
		for iz = 1, nz + 1 do
			local wz = origin.Z + (iz - 0.5) * RES
			heights[ix][iz] = heightOnly(wx, wz)
		end
	end

	local cols = table.create(nx)
	for ix = 1, nx do
		cols[ix] = table.create(nz)
		local wx = origin.X + (ix - 0.5) * RES
		for iz = 1, nz do
			local wz = origin.Z + (iz - 0.5) * RES
			local h = heights[ix][iz]
			local hx = heights[ix + 1][iz]
			local hz = heights[ix][iz + 1]
			local _, mat, waterLevel = sampleCached(wx, wz, h, hx, hz)
			cols[ix][iz] = { h, mat, waterLevel }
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
				local col = cols[ix][iz]
				local h, mat, waterLevel = col[1], col[2], col[3]
				local solidOcc = 0
				local liquid = 0
				local solidMat = Enum.Material.Air
				if wy + 2 <= h then
					solidOcc = 1
					solidMat = mat
				elseif wy - 2 < h then
					solidOcc = math.clamp((h - (wy - 2)) / 4, 0, 1)
					solidMat = mat
				end
				if waterLevel and solidOcc < 0.98 and wy < waterLevel and wy > h - 1 then
					liquid = math.clamp((waterLevel - math.max(wy - 2, h)) / 4, 0, 1)
					if liquid > 0 and solidOcc < 0.05 then
						solidMat = Enum.Material.Air
						solidOcc = 0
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

local M = {}

function M.sample(x, z)
	return sample(x, z)
end

function M.height(x, z)
	return heightOnly(x, z)
end

function M.sculptBand(x0, x1, z0, z1)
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

return M
