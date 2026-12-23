--!strict
-- Crownspire: snowcapped crown range on the empty hill northwest of Frontier Haven.
-- Heightfield sculpt in tiles. Does not clear terrain. Callers supply the existing-height
-- source so a rerun is based on the pre-Crownspire backup rather than the live result.
--
-- Usage from Studio:
--   local S = require(...)
--   S.sculptTile(x0, z0, x1, z1, existingHeightFn)

local RES = 4
local Terrain = workspace.Terrain

local function clamp(v: number, a: number, b: number): number
	return math.clamp(v, a, b)
end

local function smoothstep(a: number, b: number, x: number): number
	local t = clamp((x - a) / (b - a), 0, 1)
	return t * t * (3 - 2 * t)
end

local function noise(x: number, z: number, s: number): number
	return math.noise(x, z, s)
end

local function fbm(x: number, z: number, seed: number): number
	local sum, amp, freq, norm = 0, 1, 1, 0
	for i = 1, 4 do
		sum += amp * noise(x * freq, z * freq, seed + i * 3.17)
		norm += amp
		amp *= 0.5
		freq *= 2.03
	end
	return sum / norm
end

local function ridged(x: number, z: number, seed: number): number
	local n = 1 - math.abs(noise(x, z, seed)) * 1.6
	return clamp(n, 0, 1)
end

type Peak = {
	x: number,
	z: number,
	rx: number,
	rz: number,
	ang: number,
	top: number,
	power: number,
}

-- Spine of the range: x, z, summit, half-width. Cols sit between the summits.
local SPINE: { { number } } = {
	{ -150, 340, 290, 280 },
	{ -90, 470, 350, 300 },
	{ -20, 620, 420, 320 },
	{ 10, 760, 500, 330 },
	{ 40, 900, 430, 310 },
	{ 20, 1040, 350, 290 },
	{ -10, 1180, 300, 270 },
	{ 20, 1320, 250, 240 },
	{ 40, 1440, 210, 210 },
}

-- Secondary horns off the spine.
local HORNS: { Peak } = {
	{ x = -230, z = 560, rx = 250, rz = 210, ang = 0.6, top = 360, power = 1.05 },
	{ x = 180, z = 520, rx = 250, rz = 210, ang = -0.4, top = 370, power = 1.05 },
	{ x = -210, z = 820, rx = 260, rz = 220, ang = 0.8, top = 410, power = 1.05 },
	{ x = 190, z = 860, rx = 250, rz = 210, ang = -0.7, top = 390, power = 1.05 },
	{ x = -150, z = 1080, rx = 240, rz = 200, ang = 0.3, top = 330, power = 1.05 },
	{ x = 150, z = 1120, rx = 230, rz = 200, ang = -0.2, top = 320, power = 1.05 },
	{ x = -250, z = 400, rx = 220, rz = 180, ang = 0.4, top = 280, power = 1.05 },
	{ x = 240, z = 380, rx = 220, rz = 180, ang = -0.5, top = 270, power = 1.05 },
	{ x = -120, z = 1280, rx = 210, rz = 180, ang = 0.2, top = 260, power = 1.05 },
	{ x = 120, z = 1240, rx = 210, rz = 180, ang = -0.3, top = 250, power = 1.05 },
	{ x = -300, z = 700, rx = 200, rz = 180, ang = 0.5, top = 300, power = 1.05 },
	{ x = 260, z = 680, rx = 200, rz = 180, ang = -0.6, top = 300, power = 1.05 },
}

-- Open valleys between the ranks. These are natural climbs, not a trail.
local VALLEYS: { { { number } } } = {
	{ { -40, 250 }, { 40, 420 }, { 70, 560 } },
	{ { -280, 620 }, { -140, 700 }, { -60, 760 } },
	{ { 250, 700 }, { 140, 760 }, { 60, 800 } },
	{ { -200, 980 }, { -80, 960 }, { 20, 980 } },
	{ { 180, 980 }, { 90, 1000 }, { 30, 1040 } },
	{ { -80, 250 }, { -120, 380 } },
	{ { 200, 250 }, { 160, 400 } },
}

-- Irregular footprint. 1 inside, 0 outside.
local FOOT: { { number } } = {
	{ -340, 230 },
	{ -180, 205 },
	{ 80, 215 },
	{ 270, 255 },
	{ 400, 360 },
	{ 440, 560 },
	{ 380, 760 },
	{ 300, 980 },
	{ 210, 1180 },
	{ 120, 1400 },
	{ 30, 1520 },
	{ -90, 1480 },
	{ -210, 1320 },
	{ -320, 1120 },
	{ -410, 900 },
	{ -440, 640 },
	{ -420, 420 },
	{ -370, 300 },
}

local function pointInPoly(x: number, z: number, poly: { { number } }): boolean
	local inside = false
	local j = #poly
	for i = 1, #poly do
		local xi, zi = poly[i][1], poly[i][2]
		local xj, zj = poly[j][1], poly[j][2]
		if ((zi > z) ~= (zj > z)) and (x < (xj - xi) * (z - zi) / (zj - zi) + xi) then
			inside = not inside
		end
		j = i
	end
	return inside
end

local function segDist(x: number, z: number, ax: number, az: number, bx: number, bz: number): (number, number)
	local abx, abz = bx - ax, bz - az
	local len2 = abx * abx + abz * abz
	local t = 0
	if len2 > 0 then
		t = clamp(((x - ax) * abx + (z - az) * abz) / len2, 0, 1)
	end
	local px, pz = ax + abx * t, az + abz * t
	local dx, dz = x - px, z - pz
	return math.sqrt(dx * dx + dz * dz), t
end

local function edgeDist(x: number, z: number): number
	local best = 1e9
	local j = #FOOT
	for i = 1, #FOOT do
		local a, b = FOOT[j], FOOT[i]
		local d = segDist(x, z, a[1], a[2], b[1], b[2])
		if d < best then
			best = d
		end
		j = i
	end
	if pointInPoly(x, z, FOOT) then
		return best
	end
	return -best
end

-- Keep these anchors and corridors on their original ground.
type Keep = { x: number, z: number, r: number, fade: number }
local KEEPS: { Keep } = {
	{ x = 0, z = -20, r = 210, fade = 90 }, -- Haven and its wall
	{ x = -460, z = 150, r = 120, fade = 70 }, -- Outerwood
	{ x = -850, z = 400, r = 150, fade = 70 }, -- Deepwood
	{ x = -1040, z = 680, r = 110, fade = 60 }, -- Ancient Grove
	{ x = -660, z = 360, r = 28, fade = 36 }, -- softwood charm
	{ x = -640, z = 520, r = 30, fade = 40 }, -- softwood shortcut
	{ x = -700, z = 520, r = 30, fade = 40 }, -- shortcut gate
	{ x = -640, z = 340, r = 26, fade = 36 }, -- oak
	{ x = 60, z = 1680, r = 110, fade = 70 }, -- Wayfarer
	{ x = 40, z = 200, r = 18, fade = 28 }, -- secret region overlook
	{ x = 0, z = 180, r = 16, fade = 24 }, -- forgotten frontier discoverable
	{ x = 480, z = 140, r = 90, fade = 50 }, -- Ironridge lower pass
}

local ROAD: { { number } } = {
	{ -460, 140 },
	{ -590, 228 },
	{ -700, 310 },
	{ -780, 420 },
	{ -900, 510 },
	{ -980, 590 },
	{ -1040, 680 },
}
local ROAD2: { { number } } = {
	{ -780, 420 },
	{ -640, 620 },
	{ -560, 760 },
	{ -430, 940 },
	{ -320, 1120 },
	{ -220, 1280 },
	{ -120, 1420 },
}
local HAVEN_WEST: { { number } } = {
	{ 0, -30 },
	{ -160, 20 },
	{ -320, 80 },
	{ -460, 140 },
}
local EAST_ROAD: { { number } } = {
	{ 460, 100 },
	{ 580, 150 },
	{ 700, 220 },
	{ 620, 360 },
	{ 540, 520 },
	{ 430, 720 },
	{ 340, 920 },
	{ 250, 1120 },
	{ 180, 1320 },
	{ 110, 1500 },
	{ 60, 1680 },
}
local NORTH_ROAD: { { number } } = {
	{ 0, 110 },
	{ 10, 220 },
	{ 30, 360 },
	{ 50, 520 },
	{ 70, 700 },
	{ 80, 900 },
	{ 70, 1100 },
}

local function polyDist(x: number, z: number, pts: { { number } }): number
	local best = 1e9
	for i = 1, #pts - 1 do
		local d = segDist(x, z, pts[i][1], pts[i][2], pts[i + 1][1], pts[i + 1][2])
		if d < best then
			best = d
		end
	end
	return best
end

local function keepWeight(x: number, z: number): number
	local w = 0
	for _, k in KEEPS do
		local dx, dz = x - k.x, z - k.z
		local d = math.sqrt(dx * dx + dz * dz)
		local kw = 1 - smoothstep(k.r, k.r + k.fade, d)
		if kw > w then
			w = kw
		end
	end
	local road = math.min(polyDist(x, z, ROAD), polyDist(x, z, ROAD2), polyDist(x, z, HAVEN_WEST), polyDist(x, z, EAST_ROAD))
	local rw = 1 - smoothstep(18, 56, road)
	if rw > w then
		w = rw
	end
	return w
end

local function mask(x: number, z: number): number
	local e = edgeDist(x, z)
	-- Long foothill ramp so the range grows out of the empty meadow.
	local m = smoothstep(-10, 150, e)
	m *= 1 - keepWeight(x, z)
	return m
end

local function horn(x: number, z: number, pk: Peak, lean: number): number
	local dx, dz = x - pk.x, z - pk.z
	local c, s = math.cos(pk.ang), math.sin(pk.ang)
	local u = (dx * c + dz * s) / pk.rx
	local v = (-dx * s + dz * c) / pk.rz
	-- One face is a cliff, the other a long shoulder.
	local leanU = u * (1 + lean * math.tanh(u * 1.4))
	local d = math.sqrt(leanU * leanU + v * v)
	if d >= 1 then
		return 0
	end
	local t = 1 - d
	local body = t ^ pk.power
	local crest = t ^ (pk.power * 2.5)
	return (pk.top - 40) * (body * 0.7 + crest * 0.3)
end

local function smax(a: number, b: number, k: number): number
	local h = clamp(0.5 + 0.5 * (a - b) / k, 0, 1)
	return b + (a - b) * h + k * h * (1 - h)
end

-- Alpine relief above the local foothill base.
local function alpine(x: number, z: number): number
	local wx = x + 40 * fbm(x * 0.004, z * 0.004, 1.1)
	local wz = z + 40 * fbm(x * 0.004 + 4, z * 0.004, 2.2)
	local h = 0
	for i = 1, #SPINE - 1 do
		local a, b = SPINE[i], SPINE[i + 1]
		local d, t = segDist(wx, wz, a[1], a[2], b[1], b[2])
		local along = a[3] + (b[3] - a[3]) * t
		local width = a[4] + (b[4] - a[4]) * t
		local col = math.sin(t * math.pi)
		local crestH = along - 55 * col
		local across = clamp(1 - d / width, 0, 1)
		local ridge = (crestH - 40) * across ^ 1.15
		h = smax(h, ridge, 22)
	end
	for _, pk in HORNS do
		h = smax(h, horn(wx, wz, pk, 0.25), 16)
	end
	for _, p in SPINE do
		local pk: Peak = { x = p[1], z = p[2], rx = p[4] * 0.85, rz = p[4] * 0.7, ang = 0.45, top = p[3], power = 1.05 }
		h = smax(h, horn(wx, wz, pk, 0.35), 16)
	end

	-- Spurs and couloirs running off the crest.
	local spur = ridged(wx * 0.012 + wz * 0.004, wz * 0.008 - wx * 0.006, 4.4)
	local couloir = ridged(wx * 0.02 - wz * 0.01, wz * 0.016 + wx * 0.008, 7.1)
	local lift = smoothstep(40, 220, h)
	h += (spur - 0.55) * 28 * lift
	h -= (1 - couloir) * 22 * lift

	for _, valley in VALLEYS do
		local d = polyDist(wx, wz, valley)
		local cut = 1 - smoothstep(10, 70, d)
		h -= 32 * cut * smoothstep(20, 120, h)
	end
	return math.max(h, 0)
end

local function snowLine(x: number, z: number): number
	return 175 + 18 * fbm(x * 0.008, z * 0.008, 6.6) + 8 * noise(x * 0.03, z * 0.03, 2.2)
end

local function materialAt(x: number, z: number, h: number, slope: number): Enum.Material
	local line = snowLine(x, z)
	local couloir = ridged(x * 0.016 + 2.0, z * 0.016, 5.5)
	-- Couloirs hold snow lower than open faces.
	local localLine = line - 55 * smoothstep(0.55, 0.9, couloir)
	if h > localLine then
		-- Steep faces shed snow and stay rock.
		local bare = 2.6 + 0.6 * noise(x * 0.018, z * 0.018, 9.0)
		if slope > bare then
			local band = math.sin(h * 0.08 + fbm(x * 0.02, z * 0.02, 5.0) * 4)
			if band > 0.65 then
				return Enum.Material.Slate
			end
			return Enum.Material.Rock
		end
		if h > 420 and slope < 0.7 and noise(x * 0.02, z * 0.02, 3.3) > 0.15 then
			return Enum.Material.Glacier
		end
		return Enum.Material.Snow
	end
	if h > localLine - 60 and couloir > 0.62 and slope < 1.9 then
		return Enum.Material.Snow
	end
	if slope > 0.95 then
		local band = math.sin(h * 0.07 + fbm(x * 0.015, z * 0.015, 1.1) * 3)
		if band > 0.55 then
			return Enum.Material.Slate
		end
		return Enum.Material.Rock
	end
	if h > 150 and slope > 0.7 then
		return Enum.Material.Ground
	end
	local meadow = fbm(x * 0.02, z * 0.02, 4.0)
	if meadow > 0.12 then
		return Enum.Material.LeafyGrass
	end
	return Enum.Material.Grass
end

local function mountainHeight(x: number, z: number, existing: number): number
	local m = mask(x, z)
	if m <= 0 then
		return existing
	end
	local relief = alpine(x, z)
	local target = existing + relief * m
	if target > 470 then
		target = 470 + (target - 470) * 0.35
	end
	return target
end

local function waterAt(_x: number, _z: number, _h: number): number?
	return nil
end

local function existingFromTerrain(x: number, z: number): number
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { Terrain }
	local hit = workspace:Raycast(Vector3.new(x, 1200, z), Vector3.new(0, -1600, 0), params)
	if hit then
		return hit.Position.Y
	end
	return 8
end

local function sculptTile(x0: number, z0: number, x1: number, z1: number, heightFn: (number, number) -> number, ox: number?, oz: number?)
	local offX, offZ = ox or 0, oz or 0
	local y0, y1 = -24, 560
	local region = Region3.new(Vector3.new(x0 + offX, y0, z0 + offZ), Vector3.new(x1 + offX, y1, z1 + offZ)):ExpandToGrid(RES)
	local channels = Terrain:ReadVoxelChannels(region, RES, { "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" })
	local size = channels.Size
	local origin = region.CFrame.Position - region.Size / 2
	local mats = channels.SolidMaterial
	local occ = channels.SolidOccupancy
	local liq = channels.LiquidOccupancy

	-- Cache heights with a one-cell skirt so slope uses neighbours.
	local hs: { { number } } = {}
	local ms: { { number } } = {}
	for ix = 0, size.X + 1 do
		hs[ix] = {}
		ms[ix] = {}
		for iz = 0, size.Z + 1 do
			local wx = origin.X + (ix - 0.5) * RES - offX
			local wz = origin.Z + (iz - 0.5) * RES - offZ
			local existing = heightFn(wx, wz)
			hs[ix][iz] = mountainHeight(wx, wz, existing)
			ms[ix][iz] = mask(wx, wz)
		end
	end

	local changed = false
	for ix = 1, size.X do
		for iz = 1, size.Z do
			local wx = origin.X + (ix - 0.5) * RES - offX
			local wz = origin.Z + (iz - 0.5) * RES - offZ
			local m = ms[ix][iz]
			if m > 0.001 then
				local h = hs[ix][iz]
				local hx = hs[ix + 1][iz]
				local hz = hs[ix][iz + 1]
				local slope = math.sqrt((hx - h) ^ 2 + (hz - h) ^ 2) / RES
				local waterY = waterAt(wx, wz, h)
				local mat = materialAt(wx, wz, h, slope)
				-- Preserve existing surface materials on the outer skirt.
				local existing = heightFn(wx, wz)
				if m < 0.35 then
					local hit = workspace:Raycast(Vector3.new(wx, 1400, wz), Vector3.new(0, -1800, 0), (function()
						local p = RaycastParams.new()
						p.FilterType = Enum.RaycastFilterType.Include
						p.FilterDescendantsInstances = { Terrain }
						return p
					end)())
					if hit and math.abs(h - existing) < 6 then
						mat = hit.Material
					end
				end
				for iy = 1, size.Y do
					local wy = origin.Y + (iy - 0.5) * RES
					local cellBottom = wy - RES / 2
					local cellTop = wy + RES / 2
					local solidOcc = 0
					local solidMat = Enum.Material.Air
					if h >= cellTop then
						solidOcc = 1
						solidMat = mat
						-- Interior stays rock so snow is a surface skin.
						if wy < h - 10 and (mat == Enum.Material.Snow or mat == Enum.Material.Glacier or mat == Enum.Material.Grass or mat == Enum.Material.LeafyGrass) then
							solidMat = Enum.Material.Rock
						end
					elseif h > cellBottom then
						solidOcc = clamp((h - cellBottom) / RES, 0, 1)
						solidMat = mat
					end
					local liquid = 0
					if waterY and waterY > h then
						local waterBottom = math.max(cellBottom, h)
						local waterTop = math.min(cellTop, waterY)
						if waterTop > waterBottom then
							liquid = math.min(clamp((waterTop - waterBottom) / RES, 0, 1), 1 - solidOcc)
							if solidOcc <= 0 then
								solidMat = Enum.Material.Air
							end
						end
					end
					-- Leave deep unchanged cells alone when this column is only skirt.
					if m < 0.999 and wy < existing - 8 then
						continue
					end
					mats[ix][iy][iz] = solidMat
					occ[ix][iy][iz] = solidOcc
					liq[ix][iy][iz] = liquid
					changed = true
				end
			end
		end
	end
	if changed then
		Terrain:WriteVoxelChannels(region, RES, {
			SolidMaterial = mats,
			SolidOccupancy = occ,
			LiquidOccupancy = liq,
		})
	end
end

return {
	sculptTile = sculptTile,
	mountainHeight = mountainHeight,
	existingFromTerrain = existingFromTerrain,
	mask = mask,
}
