-- Fine landform repair: authored mounds and bank shelves. Leaves roads, water, and caves intact.

local Terrain = workspace.Terrain
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Include
rayParams.FilterDescendantsInstances = { Terrain }

local function surface(x, z)
	return workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rayParams)
end

local function mound(x, z, radius, lift, mat)
	local hit = surface(x, z)
	if hit == nil or hit.Material == Enum.Material.Water then
		return
	end
	Terrain:FillBall(Vector3.new(x, hit.Position.Y + lift - radius * 0.55, z), radius, mat)
end

-- Haven outer shoulders; keep the plaza shelf walkable.
mound(-190, 40, 36, 8, Enum.Material.Grass)
mound(-170, -90, 28, 6, Enum.Material.LeafyGrass)
mound(190, 30, 34, 8, Enum.Material.Grass)
mound(160, -110, 26, 5, Enum.Material.Ground)
mound(-80, 160, 24, 5, Enum.Material.Grass)
mound(90, 170, 24, 5, Enum.Material.Grass)

-- Greenveil woodland rolls and Deepwood hollow sides.
mound(-620, 260, 32, 7, Enum.Material.LeafyGrass)
mound(-700, 340, 28, 8, Enum.Material.Grass)
mound(-640, 80, 26, 5, Enum.Material.LeafyGrass)
mound(-860, 420, 30, 9, Enum.Material.LeafyGrass)
mound(-940, 540, 26, 7, Enum.Material.Grass)
mound(-780, 200, 22, 4, Enum.Material.Ground)

-- Silvermere irregular banks.
mound(-860, -20, 18, 3, Enum.Material.Sand)
mound(-680, -120, 16, 3, Enum.Material.Sand)
mound(-820, 40, 16, 3, Enum.Material.Mud)
mound(-700, 50, 14, 2, Enum.Material.Sand)

-- Wayfarer saddle lips.
mound(-90, 1220, 28, 7, Enum.Material.Grass)
mound(130, 1210, 28, 7, Enum.Material.LeafyGrass)
mound(20, 1120, 22, 4, Enum.Material.Ground)
mound(30, 1320, 22, 4, Enum.Material.Ground)

-- Ruins eroded sides; keep the north road open.
mound(-140, 2360, 30, 8, Enum.Material.Limestone)
mound(150, 2420, 28, 7, Enum.Material.Ground)
mound(-120, 2620, 26, 6, Enum.Material.Rock)
mound(140, 2680, 26, 6, Enum.Material.Limestone)
mound(-90, 2200, 22, 5, Enum.Material.Ground)

-- Ashen rim breakup.
mound(-140, 3480, 24, 6, Enum.Material.Basalt)
mound(150, 3520, 24, 6, Enum.Material.Slate)
mound(-80, 3720, 20, 5, Enum.Material.Basalt)
mound(90, 3740, 20, 5, Enum.Material.Ground)

-- Soften a few faceted banks with smaller overlapping shelves.
local shelves = {
	{ 16, -400, 12, Enum.Material.Sand },
	{ -20, -450, 10, Enum.Material.Sand },
	{ 50, -450, 10, Enum.Material.Sand },
	{ 680, 20, 10, Enum.Material.Sand },
	{ 700, 100, 10, Enum.Material.Mud },
	{ -40, 3540, 12, Enum.Material.Ground },
	{ 50, 3660, 12, Enum.Material.Basalt },
}
for _, s in ipairs(shelves) do
	local hit = surface(s[1], s[2])
	if hit and hit.Material ~= Enum.Material.Water and hit.Position.Y > 7 then
		Terrain:FillBall(Vector3.new(s[1], hit.Position.Y - 1, s[2]), s[3], s[4])
	end
end

return "fineRefine=ok"
