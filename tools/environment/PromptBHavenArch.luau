--!strict
-- Prompt B Frontier Haven architecture. Buildings are assembled from framed bays,
-- real openings and supported roofs. Local +Z is the front.

local Kit = require(script.Parent.PromptBHavenKit)
local C = Kit.C
local M = Kit.M

local Arch = {}

export type Opening = { kind: string, at: number, width: number, height: number, sill: number }

export type Spec = {
	name: string,
	x: number,
	z: number,
	yaw: number,
	w: number,
	d: number,
	storeys: number,
	storeyH: number,
	wall: string,
	roof: string,
	roofMat: string,
	plaster: Color3?,
	front: { Opening }?,
	back: { Opening }?,
	left: { Opening }?,
	right: { Opening }?,
	chimney: string?,
	porch: boolean?,
	jetty: boolean?,
	dormer: boolean?,
	interior: string?,
	civic: boolean?,
	openFront: boolean?,
	floorY: number?,
}

local function yawCF(x: number, y: number, z: number, yaw: number): CFrame
	return CFrame.new(x, y, z) * CFrame.Angles(0, yaw, 0)
end

function Arch.site(x: number, z: number, w: number, d: number, yaw: number): number
	local cf = yawCF(x, 0, z, yaw)
	local hi = -math.huge
	for _, o in { Vector3.new(0, 0, 0), Vector3.new(w / 2, 0, d / 2), Vector3.new(-w / 2, 0, d / 2), Vector3.new(w / 2, 0, -d / 2), Vector3.new(-w / 2, 0, -d / 2) } do
		local p = cf:PointToWorldSpace(o)
		local y = Kit.ground(p.X, p.Z)
		if y > hi then
			hi = y
		end
	end
	return hi
end

local function lowest(x: number, z: number, w: number, d: number, yaw: number): number
	local cf = yawCF(x, 0, z, yaw)
	local lo = math.huge
	for _, o in { Vector3.new(0, 0, 0), Vector3.new(w / 2, 0, d / 2), Vector3.new(-w / 2, 0, d / 2), Vector3.new(w / 2, 0, -d / 2), Vector3.new(-w / 2, 0, -d / 2) } do
		local p = cf:PointToWorldSpace(o)
		local y = Kit.ground(p.X, p.Z)
		if y < lo then
			lo = y
		end
	end
	return lo
end

-- Wall segment along local X, centered on the wall line. `face` is the wall CFrame.
local function wallRun(parent: Instance, face: CFrame, length: number, y0: number, height: number, thick: number, openings: { Opening }, style: string, plaster: Color3, civic: boolean)
	local cuts: { { a: number, b: number, o: Opening } } = {}
	for _, o in openings do
		table.insert(cuts, { a = o.at - o.width / 2, b = o.at + o.width / 2, o = o })
	end
	table.sort(cuts, function(p, q)
		return p.a < q.a
	end)

	local function solid(a: number, b: number, ya: number, yb: number)
		local len = b - a
		local h = yb - ya
		if len < 0.05 or h < 0.05 then
			return
		end
		local mid = (a + b) / 2
		local cf = face * CFrame.new(mid, ya + h / 2, 0)
		if style == "stone" then
			Kit.block(parent, "StoneWall", Vector3.new(len, h, thick), cf, C.stone, M.stone)
			-- course bands
			local courses = math.floor(h / 2.2)
			for i = 1, courses do
				Kit.block(parent, "Course", Vector3.new(len, 0.18, thick + 0.12), face * CFrame.new(mid, ya + i * 2.2, 0), C.stoneDark, M.stone, false)
			end
		elseif style == "plank" then
			Kit.block(parent, "PlankWall", Vector3.new(len, h, thick), cf, C.timber, M.plank)
		else
			Kit.block(parent, "Infill", Vector3.new(len, h, thick - 0.3), cf, plaster, M.plaster)
		end
	end

	local cursor = -length / 2
	for _, cut in cuts do
		local a = math.max(cut.a, -length / 2)
		local b = math.min(cut.b, length / 2)
		solid(cursor, a, y0, y0 + height)
		local o = cut.o
		local sill = y0 + o.sill
		solid(a, b, y0, sill)
		solid(a, b, sill + o.height, y0 + height)
		-- opening dressing
		local mid = (a + b) / 2
		local ow = b - a
		if o.kind == "door" then
			Kit.block(parent, "DoorLeaf", Vector3.new(ow - 0.3, o.height - 0.2, 0.35), face * CFrame.new(mid, sill + (o.height - 0.2) / 2, -0.15), C.timberDark, M.plank, false)
			Kit.block(parent, "DoorBand", Vector3.new(ow - 0.4, 0.25, 0.45), face * CFrame.new(mid, sill + 1.6, -0.15), C.iron, M.metal, false)
			Kit.block(parent, "DoorBand2", Vector3.new(ow - 0.4, 0.25, 0.45), face * CFrame.new(mid, sill + o.height - 1.8, -0.15), C.iron, M.metal, false)
			Kit.block(parent, "Latch", Vector3.new(0.25, 0.4, 0.3), face * CFrame.new(mid + ow / 2 - 0.8, sill + 3.6, 0.1), C.ironLight, M.metal, false)
			Kit.block(parent, "Lintel", Vector3.new(ow + 1.2, 0.7, thick + 0.5), face * CFrame.new(mid, sill + o.height + 0.35, 0), if civic then C.stoneLight else C.timberDark, if civic then M.limestone else M.wood, false)
			Kit.block(parent, "JambL", Vector3.new(0.45, o.height, thick + 0.4), face * CFrame.new(a - 0.2, sill + o.height / 2, 0), C.timberDark, M.wood, false)
			Kit.block(parent, "JambR", Vector3.new(0.45, o.height, thick + 0.4), face * CFrame.new(b + 0.2, sill + o.height / 2, 0), C.timberDark, M.wood, false)
		elseif o.kind == "bay" or o.kind == "arch" then
			Kit.block(parent, "BayLintel", Vector3.new(ow + 1.4, 1, thick + 0.6), face * CFrame.new(mid, sill + o.height + 0.5, 0), if style == "stone" then C.stoneLight else C.timberDark, if style == "stone" then M.limestone else M.wood)
			Kit.block(parent, "BayPierL", Vector3.new(0.8, o.height, thick + 0.5), face * CFrame.new(a - 0.3, sill + o.height / 2, 0), if style == "stone" then C.stoneDark else C.timberDark, if style == "stone" then M.stone else M.wood)
			Kit.block(parent, "BayPierR", Vector3.new(0.8, o.height, thick + 0.5), face * CFrame.new(b + 0.3, sill + o.height / 2, 0), if style == "stone" then C.stoneDark else C.timberDark, if style == "stone" then M.stone else M.wood)
		else
			local glass = Kit.block(parent, "Glass", Vector3.new(ow - 0.4, o.height - 0.4, 0.15), face * CFrame.new(mid, sill + o.height / 2, -0.2), C.glass, M.glass, false)
			glass.Transparency = 0.25
			Kit.block(parent, "Sill", Vector3.new(ow + 0.8, 0.35, thick + 0.7), face * CFrame.new(mid, sill - 0.1, 0.15), if style == "stone" then C.stoneLight else C.timber, if style == "stone" then M.limestone else M.wood, false)
			Kit.block(parent, "Head", Vector3.new(ow + 0.6, 0.4, thick + 0.4), face * CFrame.new(mid, sill + o.height + 0.15, 0), C.timberDark, M.wood, false)
			Kit.block(parent, "Mullion", Vector3.new(0.18, o.height - 0.3, 0.25), face * CFrame.new(mid, sill + o.height / 2, 0), C.timberDark, M.wood, false)
			Kit.block(parent, "Transom", Vector3.new(ow - 0.3, 0.18, 0.25), face * CFrame.new(mid, sill + o.height * 0.55, 0), C.timberDark, M.wood, false)
			if style ~= "stone" then
				Kit.block(parent, "ShutterL", Vector3.new(ow * 0.45, o.height, 0.18), face * CFrame.new(a - ow * 0.28, sill + o.height / 2, thick / 2 + 0.1), C.clothGreen, M.plank, false)
				Kit.block(parent, "ShutterR", Vector3.new(ow * 0.45, o.height, 0.18), face * CFrame.new(b + ow * 0.28, sill + o.height / 2, thick / 2 + 0.1), C.clothGreen, M.plank, false)
			end
		end
		cursor = b
	end
	solid(cursor, length / 2, y0, y0 + height)

	-- timber framing on plaster walls
	if style == "frame" then
		local posts = math.max(2, math.floor(length / 5) + 1)
		for i = 0, posts - 1 do
			local px = -length / 2 + 0.3 + i * (length - 0.6) / (posts - 1)
			local blocked = false
			for _, cut in cuts do
				if px > cut.a - 0.2 and px < cut.b + 0.2 then
					blocked = true
				end
			end
			if not blocked then
				Kit.block(parent, "Stud", Vector3.new(0.55, height, thick + 0.25), face * CFrame.new(px, y0 + height / 2, 0), C.timberDark, M.wood, false)
			end
		end
		Kit.block(parent, "Plate", Vector3.new(length, 0.6, thick + 0.35), face * CFrame.new(0, y0 + height - 0.3, 0), C.timberDark, M.wood, false)
		Kit.block(parent, "Rail", Vector3.new(length, 0.45, thick + 0.3), face * CFrame.new(0, y0 + 0.25, 0), C.timberDark, M.wood, false)
	end
	if civic then
		Kit.block(parent, "GoldBand", Vector3.new(length, 0.25, thick + 0.4), face * CFrame.new(0, y0 + height - 0.9, 0), C.gold, M.smooth, false)
	end
end

local function roofGable(parent: Instance, base: CFrame, w: number, d: number, top: number, rise: number, matName: string, alongX: boolean)
	local over = 1.8
	local color = if matName == "thatch" then C.thatch else C.slate
	local mat = if matName == "thatch" then M.cloth else M.slate
	local thick = if matName == "thatch" then 1.3 else 0.7
	local span = (if alongX then d else w) + over * 2
	local run = (if alongX then w else d) + over * 2
	local half = span / 2
	local slopeLen = math.sqrt(half * half + rise * rise)
	local ang = math.atan2(rise, half)
	local frame = if alongX then base else base * CFrame.Angles(0, math.pi / 2, 0)
	-- two slabs
	for _, side in { 1, -1 } do
		local cf = frame * CFrame.new(0, top + rise / 2, side * half / 2) * CFrame.Angles(side * ang, 0, 0)
		Kit.block(parent, "RoofSlope", Vector3.new(run, thick, slopeLen + 0.3), cf, color, mat)
		-- fascia
		Kit.block(parent, "Fascia", Vector3.new(run, 0.45, 0.35), frame * CFrame.new(0, top - 0.05, side * (half - 0.1)), C.timberDark, M.wood, false)
		if matName ~= "thatch" then
			for i = 1, 3 do
				local t = i / 4
				local z = side * half * (1 - t)
				local y = top + rise * t + thick * 0.55
				Kit.block(parent, "SlateCourse", Vector3.new(run - 0.2, 0.12, 0.25), frame * CFrame.new(0, y, z) * CFrame.Angles(side * ang, 0, 0), C.slateDark, M.slate, false)
			end
		else
			Kit.block(parent, "ThatchLip", Vector3.new(run + 0.2, 0.8, 0.8), frame * CFrame.new(0, top - 0.2, side * half), C.thatchDark, M.cloth, false)
		end
	end
	Kit.block(parent, "Ridge", Vector3.new(run + 0.4, 0.7, 1.1), frame * CFrame.new(0, top + rise + 0.25, 0), if matName == "thatch" then C.thatchDark else C.slateDark, mat, false)
	-- gable ends
	for _, side in { 1, -1 } do
		local gx = side * ((if alongX then w else d) / 2)
		local gableW = if alongX then d else w
		Kit.wedge(parent, "GableA", Vector3.new(0.8, rise, gableW / 2), frame * CFrame.new(gx, top + rise / 2, gableW / 4) * CFrame.Angles(0, math.pi, 0), C.plaster, M.plaster)
		Kit.wedge(parent, "GableB", Vector3.new(0.8, rise, gableW / 2), frame * CFrame.new(gx, top + rise / 2, -gableW / 4), C.plaster, M.plaster)
		Kit.block(parent, "KingPost", Vector3.new(0.5, rise - 0.4, 0.5), frame * CFrame.new(gx + side * 0.45, top + rise / 2 - 0.2, 0), C.timberDark, M.wood, false)
		-- bargeboards
		for _, s2 in { 1, -1 } do
			local cf = frame * CFrame.new(gx + side * (over - 0.2), top + rise / 2, s2 * half / 2) * CFrame.Angles(s2 * ang, 0, 0)
			Kit.block(parent, "Barge", Vector3.new(0.35, 0.7, slopeLen), cf, C.timberDark, M.wood, false)
		end
	end
	-- rafter tails
	local tails = math.max(2, math.floor(run / 4))
	for i = 0, tails do
		local x = -run / 2 + 0.8 + i * (run - 1.6) / tails
		for _, side in { 1, -1 } do
			Kit.block(parent, "Rafter", Vector3.new(0.35, 0.4, 1.6), frame * CFrame.new(x, top - 0.35, side * (half - 1)), C.timberDark, M.wood, false)
		end
	end
end

local function chimney(parent: Instance, base: CFrame, x: number, z: number, y0: number, height: number, big: boolean)
	local s = if big then 3.4 else 2.2
	Kit.block(parent, "Chimney", Vector3.new(s, height, s), base * CFrame.new(x, y0 + height / 2, z), C.stoneDark, M.stone)
	Kit.chamfer(parent, "ChimneyCap", Vector3.new(s + 0.8, 0.7, s + 0.8), base * CFrame.new(x, y0 + height + 0.3, z), C.stoneLight, M.limestone, 0.15, false)
	Kit.block(parent, "Flue", Vector3.new(s * 0.45, 0.3, s * 0.45), base * CFrame.new(x, y0 + height + 0.7, z), C.soot, M.slate, false)
	Kit.block(parent, "Soot", Vector3.new(s + 0.05, 1.4, s + 0.05), base * CFrame.new(x, y0 + height - 0.8, z), C.soot, M.stone, false)
end

local function porch(parent: Instance, base: CFrame, w: number, d: number, floorY: number, civic: boolean)
	local depth = 4.5
	local pw = math.min(w - 2, if civic then 12 else 8)
	local z = d / 2 + depth / 2
	Kit.block(parent, "PorchDeck", Vector3.new(pw, 0.5, depth), base * CFrame.new(0, floorY - 0.25, z), C.timberLight, M.plank)
	for _, x in { -pw / 2 + 0.4, pw / 2 - 0.4 } do
		Kit.block(parent, "PorchPost", Vector3.new(0.6, 8.5, 0.6), base * CFrame.new(x, floorY + 4.2, d / 2 + depth - 0.4), C.timberDark, M.wood)
		Kit.block(parent, "Bracket", Vector3.new(0.4, 1.2, 1.2), base * CFrame.new(x, floorY + 8, d / 2 + depth - 1), C.timber, M.wood, false)
	end
	Kit.block(parent, "PorchBeam", Vector3.new(pw + 0.4, 0.6, 0.6), base * CFrame.new(0, floorY + 8.6, d / 2 + depth - 0.4), C.timberDark, M.wood, false)
	Kit.block(parent, "PorchRoof", Vector3.new(pw + 1.6, 0.45, depth + 1.2), base * CFrame.new(0, floorY + 9.3, z + 0.2) * CFrame.Angles(math.rad(12), 0, 0), C.slate, M.slate)
	Kit.block(parent, "Step", Vector3.new(pw * 0.6, 0.5, 1.2), base * CFrame.new(0, floorY - 0.7, d / 2 + depth + 0.5), C.stone, M.stone)
	Kit.lantern(parent, base * CFrame.new(pw / 2 - 1.2, floorY + 7.2, d / 2 + depth - 0.4))
end

local function interior(parent: Instance, base: CFrame, w: number, d: number, floorY: number, kind: string)
	local m = Kit.model(parent, "Interior")
	local y = floorY
	if kind == "hall" then
		Kit.table(m, base * CFrame.new(0, y, -d * 0.1), 7, 3.2)
		Kit.bench(m, base * CFrame.new(0, y, -d * 0.1 + 2.6), 6)
		Kit.bench(m, base * CFrame.new(0, y, -d * 0.1 - 2.6) * CFrame.Angles(0, math.pi, 0), 6)
		Kit.block(m, "MapBoard", Vector3.new(6, 3.4, 0.3), base * CFrame.new(0, y + 5, -d / 2 + 0.8), C.clothCream, M.cloth, false)
		Kit.block(m, "MapInk", Vector3.new(3.5, 0.15, 0.35), base * CFrame.new(0.4, y + 5.2, -d / 2 + 0.8), C.clothBlue, M.cloth, false)
		Kit.block(m, "Rack", Vector3.new(0.4, 5, 5), base * CFrame.new(w / 2 - 1.2, y + 2.5, 0), C.timberDark, M.wood, false)
		for i = 0, 2 do
			Kit.block(m, "Spear", Vector3.new(0.15, 5.5, 0.15), base * CFrame.new(w / 2 - 1.5, y + 3, -1.6 + i * 1.6), C.ironLight, M.metal, false)
		end
		Kit.block(m, "Trophy", Vector3.new(1.6, 1.4, 0.5), base * CFrame.new(-w / 2 + 1, y + 6.5, 1), C.gold, M.smooth, false)
		Kit.light(m, base * CFrame.new(0, y + 8, 0), 16, 0.6)
	elseif kind == "forge" then
		Kit.light(m, base * CFrame.new(0, y + 7, 0), 14, 0.45, Color3.fromRGB(255, 170, 100))
	elseif kind == "storage" then
		for i = 0, 2 do
			local z = -d / 2 + 2 + i * 3.2
			Kit.block(m, "Shelf", Vector3.new(1.6, 7, 2.6), base * CFrame.new(-w / 2 + 1.6, y + 3.5, z), C.timberDark, M.wood)
			Kit.crate(m, base * CFrame.new(-w / 2 + 1.6, y + 0.2, z), 1.4)
			Kit.block(m, "ShelfB", Vector3.new(1.6, 7, 2.6), base * CFrame.new(w / 2 - 1.6, y + 3.5, z), C.timberDark, M.wood)
			Kit.sack(m, base * CFrame.new(w / 2 - 1.6, y, z))
		end
		Kit.table(m, base * CFrame.new(0, y, d / 2 - 3), 6, 2.2)
		Kit.block(m, "Ledger", Vector3.new(1.2, 0.2, 0.9), base * CFrame.new(0.8, y + 3.4, d / 2 - 3), C.clothRed, M.cloth, false)
		Kit.light(m, base * CFrame.new(0, y + 8, 0), 14, 0.55)
	elseif kind == "shop" then
		Kit.block(m, "Counter", Vector3.new(w - 4, 3.4, 1.8), base * CFrame.new(0, y + 1.7, d / 2 - 2.5), C.timber, M.plank)
		Kit.block(m, "CounterTop", Vector3.new(w - 3.6, 0.3, 2.2), base * CFrame.new(0, y + 3.5, d / 2 - 2.5), C.timberLight, M.plank, false)
		for i = 0, 2 do
			Kit.block(m, "Goods", Vector3.new(1, 0.8, 0.8), base * CFrame.new(-3 + i * 3, y + 4, d / 2 - 2.5), if i == 1 then C.clothBlue else C.sack, M.cloth, false)
		end
		Kit.crate(m, base * CFrame.new(-w / 2 + 2, y, -d / 2 + 2))
		Kit.barrel(m, base * CFrame.new(w / 2 - 2, y, -d / 2 + 2))
		Kit.light(m, base * CFrame.new(0, y + 7.5, 0), 12, 0.5)
	elseif kind == "home" then
		Kit.table(m, base * CFrame.new(-w * 0.15, y, 0), 4, 2.6)
		Kit.bench(m, base * CFrame.new(-w * 0.15, y, 2.2), 3.6)
		Kit.block(m, "Bed", Vector3.new(3.4, 1.2, 5.5), base * CFrame.new(w / 2 - 2.6, y + 0.6, -d / 2 + 3.4), C.timber, M.plank)
		Kit.block(m, "Blanket", Vector3.new(3.2, 0.3, 4), base * CFrame.new(w / 2 - 2.6, y + 1.3, -d / 2 + 3.8), C.clothBlue, M.cloth, false)
		Kit.block(m, "Hearth", Vector3.new(3, 3, 1.4), base * CFrame.new(-w / 2 + 1.2, y + 1.5, -d / 2 + 1.4), C.stoneDark, M.stone)
		Kit.barrel(m, base * CFrame.new(w / 2 - 1.8, y, d / 2 - 2), 0.8)
	elseif kind == "hut" then
		Kit.table(m, base * CFrame.new(0, y, -1), 4.5, 2.4)
		Kit.crate(m, base * CFrame.new(-w / 2 + 1.8, y, -d / 2 + 1.8), 1.8)
		Kit.barrel(m, base * CFrame.new(w / 2 - 1.6, y, -d / 2 + 1.6), 0.9)
	end
end

function Arch.building(parent: Instance, spec: Spec): Model
	local m = Kit.model(parent, spec.name)
	local floorY = spec.floorY or (Arch.site(spec.x, spec.z, spec.w, spec.d, spec.yaw) + 1.2)
	local lo = lowest(spec.x, spec.z, spec.w, spec.d, spec.yaw)
	local base = yawCF(spec.x, 0, spec.z, spec.yaw)
	local w, d = spec.w, spec.d
	local plaster = spec.plaster or C.plaster
	local civic = spec.civic == true

	-- foundation from below lowest ground up to floor
	local plinthBottom = lo - 1.5
	local plinthH = floorY - plinthBottom
	Kit.block(m, "Plinth", Vector3.new(w + 1.2, plinthH, d + 1.2), base * CFrame.new(0, plinthBottom + plinthH / 2, 0), C.stoneDark, M.stone)
	Kit.block(m, "PlinthCap", Vector3.new(w + 1.8, 0.45, d + 1.8), base * CFrame.new(0, floorY - 0.15, 0), C.stoneLight, M.limestone)
	Kit.block(m, "Floor", Vector3.new(w - 0.6, 0.4, d - 0.6), base * CFrame.new(0, floorY - 0.1, 0), C.timberLight, M.plank)
	-- corner quoins
	for _, o in { Vector3.new(1, 0, 1), Vector3.new(-1, 0, 1), Vector3.new(1, 0, -1), Vector3.new(-1, 0, -1) } do
		Kit.block(m, "Quoin", Vector3.new(1.3, plinthH + 0.2, 1.3), base * CFrame.new(o.X * (w / 2 + 0.2), plinthBottom + plinthH / 2, o.Z * (d / 2 + 0.2)), C.stone, M.limestone, false)
	end

	local thick = 1
	local y = floorY
	for storey = 1, spec.storeys do
		local h = spec.storeyH
		local jet = if spec.jetty and storey > 1 then 1.4 else 0
		local sw, sd = w + jet * 2, d + jet
		local shift = jet / 2
		local style = spec.wall
		if spec.wall == "mixed" then
			style = if storey == 1 then "stone" else "frame"
		end
		local sb = base * CFrame.new(0, 0, shift)
		local function ops(list: { Opening }?): { Opening }
			if storey == 1 then
				return list or {}
			end
			-- upper windows
			local res: { Opening } = {}
			local n = math.max(1, math.floor(sw / 7))
			for i = 1, n do
				local at = -sw / 2 + (i - 0.5) * sw / n
				table.insert(res, { kind = "window", at = at, width = 2.6, height = 3.2, sill = 3 })
			end
			return res
		end
		local frontOps = ops(spec.front)
		if spec.openFront and storey == 1 then
			frontOps = { { kind = "bay", at = 0, width = sw - 3, height = h - 1.6, sill = 0 } }
		end
		wallRun(m, sb * CFrame.new(0, 0, sd / 2), sw, y, h, thick, frontOps, style, plaster, civic)
		wallRun(m, sb * CFrame.new(0, 0, -sd / 2) * CFrame.Angles(0, math.pi, 0), sw, y, h, thick, ops(spec.back), style, plaster, civic)
		local sideOps = function(list: { Opening }?): { Opening }
			if storey == 1 then
				return list or {}
			end
			return { { kind = "window", at = 0, width = 2.4, height = 3, sill = 3 } }
		end
		wallRun(m, sb * CFrame.new(sw / 2, 0, 0) * CFrame.Angles(0, math.pi / 2, 0), sd, y, h, thick, sideOps(spec.right), style, plaster, civic)
		wallRun(m, sb * CFrame.new(-sw / 2, 0, 0) * CFrame.Angles(0, -math.pi / 2, 0), sd, y, h, thick, sideOps(spec.left), style, plaster, civic)
		-- corner posts
		for _, o in { Vector3.new(1, 0, 1), Vector3.new(-1, 0, 1), Vector3.new(1, 0, -1), Vector3.new(-1, 0, -1) } do
			Kit.block(m, "CornerPost", Vector3.new(1.15, h, 1.15), sb * CFrame.new(o.X * sw / 2, y + h / 2, o.Z * sd / 2), if style == "stone" then C.stoneLight else C.timberDark, if style == "stone" then M.limestone else M.wood)
		end
		if jet > 0 then
			for i = -1, 1 do
				Kit.block(m, "JettyBracket", Vector3.new(0.5, 1.4, 1.6), sb * CFrame.new(i * sw * 0.3, y - 0.6, sd / 2 - 0.6), C.timberDark, M.wood, false)
			end
			Kit.block(m, "JettyFloor", Vector3.new(sw, 0.5, sd), sb * CFrame.new(0, y - 0.2, 0), C.timber, M.plank)
		elseif storey > 1 then
			Kit.block(m, "UpperFloor", Vector3.new(sw - 1, 0.4, sd - 1), sb * CFrame.new(0, y - 0.2, 0), C.timber, M.plank)
		end
		y += h
	end

	local top = y
	local rise = math.clamp(math.min(w, d) * 0.42, 4.5, 9)
	if spec.roof == "hip" then
		-- Hip slabs produced spikes in the live town, so hip requests use a gable.
		roofGable(m, base, w, d, top, rise, spec.roofMat, true)
	elseif spec.roof == "gableZ" then
		roofGable(m, base, w, d, top, rise, spec.roofMat, false)
	elseif spec.roof == "shed" then
		-- A single tilted slab left an open gap above the high wall. Use a shallow gable instead.
		roofGable(m, base, w, d, top, math.min(rise, 3.6), spec.roofMat, true)
	else
		roofGable(m, base, w, d, top, rise, spec.roofMat, true)
	end

	if spec.dormer then
		local dz = d * 0.22
		local dy = top + rise * 0.35
		Kit.block(m, "Dormer", Vector3.new(3.6, 3.2, 3), base * CFrame.new(w * 0.18, dy + 1.2, dz), plaster, M.plaster)
		Kit.block(m, "DormerGlass", Vector3.new(2, 1.8, 0.2), base * CFrame.new(w * 0.18, dy + 1.3, dz + 1.55), C.glass, M.glass, false)
		Kit.wedge(m, "DormerRoofA", Vector3.new(4.2, 1.6, 1.8), base * CFrame.new(w * 0.18, dy + 3.6, dz + 0.9), C.slateDark, M.slate, false)
		Kit.wedge(m, "DormerRoofB", Vector3.new(4.2, 1.6, 1.8), base * CFrame.new(w * 0.18, dy + 3.6, dz - 0.9) * CFrame.Angles(0, math.pi, 0), C.slateDark, M.slate, false)
	end

	if spec.chimney then
		local big = spec.chimney == "forge"
		local cx = if spec.chimney == "side" then w / 2 - 1.2 else -w * 0.28
		local cz = -d * 0.2
		chimney(m, base, cx, cz, floorY, (top - floorY) + rise + (if big then 8 else 3.5), big)
	end

	if spec.porch then
		porch(m, base, w, d, floorY, civic)
	else
		-- threshold step at front
		Kit.block(m, "Threshold", Vector3.new(6, 0.6, 1.6), base * CFrame.new(0, floorY - 0.7, d / 2 + 1.3), C.stone, M.stone)
	end

	-- front lantern beside door
	Kit.lantern(m, base * CFrame.new(3.6, floorY + 7.2, d / 2 + 0.9), true)

	if spec.interior then
		interior(m, base, w, d, floorY, spec.interior)
	end

	m:SetAttribute("FloorY", floorY)
	m:SetAttribute("FrontZ", d / 2)
	Kit.pivot(m, base * CFrame.new(0, floorY, 0))
	return m
end

function Arch.door(at: number): Opening
	return { kind = "door", at = at, width = 5.2, height = 8.4, sill = 0 }
end

function Arch.win(at: number): Opening
	return { kind = "window", at = at, width = 2.8, height = 3.2, sill = 3.2 }
end

function Arch.bay(at: number, width: number): Opening
	return { kind = "bay", at = at, width = width, height = 8.6, sill = 0 }
end

return Arch
