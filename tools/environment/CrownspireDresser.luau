-- Unused. The owner asked for Crownspire terrain only: no foliage or dressing.
-- Crownspire dressing. Clones inspected kits and builds the summit spire.
local Terrain = workspace.Terrain
local world = workspace.World
local art = world.Art
local old = art:FindFirstChild("Crownspire")
if old then
	old:Destroy()
end
local root = Instance.new("Folder")
root.Name = "Crownspire"

local kits = game.ServerStorage.Templates.Kits
local pines = {}
for _, name in { "Pine_A", "Pine_B", "Pine_C", "Pine_D", "Pine_E", "Pine_F" } do
	local k = kits.FF_Inno:FindFirstChild(name)
	if k then
		table.insert(pines, k)
	end
end
local rocks = {}
for _, name in { "Rock_A", "Rock_B", "Rock_C", "RockCluster_A", "RockCluster_B" } do
	local k = kits.FF_Inno:FindFirstChild(name)
	if k then
		table.insert(rocks, k)
	end
end

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Include
params.FilterDescendantsInstances = { Terrain }

local function ground(x, z)
	local r = workspace:Raycast(Vector3.new(x, 900, z), Vector3.new(0, -1200, 0), params)
	if r then
		return r.Position.Y, r.Material
	end
	return nil, nil
end

local rng = Random.new(41)

local function seat(model, x, z, scale, yaw)
	local y = ground(x, z)
	if not y then
		return nil
	end
	local clone = model:Clone()
	clone:ScaleTo(scale)
	local cf, size = clone:GetBoundingBox()
	local bottom = cf.Position.Y - size.Y * 0.5
	local lift = y - bottom - 1.2
	clone:PivotTo(CFrame.new(x, y, z) * CFrame.Angles(0, yaw, 0) * CFrame.new(0, lift - y + cf.Position.Y, 0) * CFrame.new(0, 0, 0))
	-- Place by offset from current pivot.
	local pivot = clone:GetPivot()
	local delta = Vector3.new(x - pivot.Position.X, (y - 1.5) - (pivot.Position.Y - (pivot.Position.Y - bottom)), z - pivot.Position.Z)
	clone:PivotTo(CFrame.new(pivot.Position + delta) * (pivot - pivot.Position))
	clone.Parent = root
	return clone, y
end

local placed = { pine = 0, rock = 0 }

local function tryPine(x, z)
	local y, mat = ground(x, z)
	if not y or mat == Enum.Material.Water then
		return
	end
	if y < 30 or y > 250 then
		return
	end
	local src = pines[rng:NextInteger(1, #pines)]
	local scale = rng:NextNumber(0.22, 0.38)
	local m = src:Clone()
	m:ScaleTo(scale)
	for _, d in m:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.CanCollide = d.Name == "Trunk"
			if d.Name == "Leaves" then
				d.Material = Enum.Material.Grass
				d.Color = Color3.fromRGB(46, 78, 58)
			elseif d.Name == "Trunk" then
				d.Material = Enum.Material.Wood
				d.Color = Color3.fromRGB(74, 56, 44)
			end
		end
	end
	m:PivotTo(CFrame.new(x, y, z))
	local cf, size = m:GetBoundingBox()
	local bottom = cf.Position.Y - size.Y / 2
	m:PivotTo(m:GetPivot() + Vector3.new(0, y - bottom - 1.5, 0))
	m.Parent = root
	placed.pine += 1
end

local function tryRock(x, z)
	local y, mat = ground(x, z)
	if not y or mat == Enum.Material.Water or y < 40 then
		return
	end
	local src = rocks[rng:NextInteger(1, #rocks)]
	local m = src:Clone()
	local scale = rng:NextNumber(0.7, 1.6)
	if m:IsA("Model") then
		m:ScaleTo(scale)
	else
		m.Size = m.Size * scale
	end
	for _, d in m:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.Color = Color3.fromRGB(92, 96, 104)
			d.Material = Enum.Material.Slate
		end
	end
	if m:IsA("BasePart") then
		m.Anchored = true
		m.Color = Color3.fromRGB(92, 96, 104)
		m.Material = Enum.Material.Slate
		m.CFrame = CFrame.new(x, y, z) * CFrame.Angles(0, rng:NextNumber(0, 6.28), 0)
	else
		m:PivotTo(CFrame.new(x, y, z) * CFrame.Angles(0, rng:NextNumber(0, 6.28), 0))
		local cf, size = m:GetBoundingBox()
		local bottom = cf.Position.Y - size.Y / 2
		m:PivotTo(m:GetPivot() + Vector3.new(0, y - bottom - 2, 0))
	end
	m.Parent = root
	placed.rock += 1
end

-- Foothill pine clusters around the range skirt.
for i = 1, 140 do
	local a = rng:NextNumber(0, math.pi * 2)
	local rad = rng:NextNumber(180, 340)
	local x = -70 + math.cos(a) * rad
	local z = 680 + math.sin(a) * rad * 1.15
	local y, mat = ground(x, z)
	if y and y > 40 and y < 230 and mat ~= Enum.Material.Water then
		tryPine(x, z)
	end
end
for i = 1, 70 do
	local a = rng:NextNumber(0, math.pi * 2)
	local rad = rng:NextNumber(120, 320)
	tryRock(-70 + math.cos(a) * rad, 680 + math.sin(a) * rad)
end

root.Parent = art
return "pines " .. placed.pine .. " rocks " .. placed.rock
