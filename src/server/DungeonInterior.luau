--!strict
--[[
	Runtime modular dungeon graybox. Labelled PLACEHOLDER; Studio templates may mirror this kit.
	Rooms share a continuous floor so players can walk the full expedition route.
]]

local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local DungeonInterior = {}

local SLATE = Color3.fromRGB(48, 54, 66)
local GOLD = Color3.fromRGB(184, 148, 62)
local TEAL = Color3.fromRGB(56, 140, 136)
local FLOOR = Color3.fromRGB(62, 68, 78)
local DOOR_GAP = 10

local function part(props: { [string]: any }): Part
	local p = Instance.new("Part")
	p.Anchored = true
	p.Material = Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p:SetAttribute("PLACEHOLDER", true)
	for key, value in pairs(props) do
		(p :: any)[key] = value
	end
	return p
end

local function wall(parent: Folder, name: string, size: Vector3, position: Vector3, color: Color3)
	local w = part({
		Name = name,
		Size = size,
		CFrame = CFrame.new(position),
		Color = color,
	})
	w.Parent = parent
	return w
end

local function splitWall(
	parent: Folder,
	name: string,
	origin: Vector3,
	roomSize: Vector3,
	zSign: number,
	color: Color3,
	open: boolean
)
	local wallH = 12
	local z = origin.Z + zSign * roomSize.Z * 0.5
	if not open then
		wall(parent, name, Vector3.new(roomSize.X, wallH, 1), Vector3.new(origin.X, origin.Y + wallH * 0.5, z), color)
		return
	end
	local side = (roomSize.X - DOOR_GAP) * 0.5
	if side > 0.5 then
		wall(
			parent,
			name .. "L",
			Vector3.new(side, wallH, 1),
			Vector3.new(origin.X - (DOOR_GAP * 0.5 + side * 0.5), origin.Y + wallH * 0.5, z),
			color
		)
		wall(
			parent,
			name .. "R",
			Vector3.new(side, wallH, 1),
			Vector3.new(origin.X + (DOOR_GAP * 0.5 + side * 0.5), origin.Y + wallH * 0.5, z),
			color
		)
	end
end

local function room(
	parent: Folder,
	name: string,
	origin: Vector3,
	size: Vector3,
	color: Color3,
	openSouth: boolean,
	openNorth: boolean
)
	local folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = parent

	local floor = part({
		Name = "Floor",
		Size = Vector3.new(size.X, 1, size.Z + 0.4),
		CFrame = CFrame.new(origin),
		Color = FLOOR,
	})
	floor.Parent = folder

	local wallH = 12
	wall(folder, "WallW", Vector3.new(1, wallH, size.Z), origin + Vector3.new(-size.X * 0.5, wallH * 0.5, 0), color)
	wall(folder, "WallE", Vector3.new(1, wallH, size.Z), origin + Vector3.new(size.X * 0.5, wallH * 0.5, 0), color)
	splitWall(folder, "WallS", origin, size, -1, color, openSouth)
	splitWall(folder, "WallN", origin, size, 1, color, openNorth)

	local lightPart = part({
		Name = "LightAnchor",
		Size = Vector3.new(1, 1, 1),
		CFrame = CFrame.new(origin + Vector3.new(0, 10, 0)),
		Transparency = 1,
		CanCollide = false,
	})
	lightPart.Parent = folder
	local light = Instance.new("PointLight")
	light.Brightness = 2.4
	light.Range = 36
	light.Color = TEAL
	light.Parent = lightPart

	return folder, floor
end

local function door(parent: Folder, name: string, position: Vector3, size: Vector3): Part
	local d = part({
		Name = name,
		Size = size,
		CFrame = CFrame.new(position),
		Color = GOLD,
	})
	d:SetAttribute("DungeonDoor", true)
	d.Parent = parent
	return d
end

local function marker(parent: Folder, name: string, position: Vector3, color: Color3): Part
	local m = part({
		Name = name,
		Size = Vector3.new(3, 0.4, 3),
		CFrame = CFrame.new(position),
		Color = color,
		CanCollide = false,
		Transparency = 0.25,
	})
	m.Parent = parent
	return m
end

function DungeonInterior.build(origin: Vector3, runId: string): Folder
	local existing = Workspace:FindFirstChild("FF_DungeonInterior")
	if existing then
		existing:Destroy()
	end

	local root = Instance.new("Folder")
	root.Name = "FF_DungeonInterior"
	root:SetAttribute("PLACEHOLDER", true)
	root:SetAttribute("RunId", runId)
	root.Parent = Workspace

	local rooms = Instance.new("Folder")
	rooms.Name = "Rooms"
	rooms.Parent = root

	-- Abutting rooms along +Z from the entrance centre.
	local specs = {
		{ "room_entrance", Vector3.new(36, 1, 28), SLATE, false, true },
		{ "hall_a", Vector3.new(16, 1, 24), SLATE, true, true },
		{ "room_slimes", Vector3.new(40, 1, 32), SLATE, true, true },
		{ "hall_b", Vector3.new(16, 1, 24), SLATE, true, true },
		{ "room_mixed", Vector3.new(42, 1, 34), SLATE, true, true },
		{ "room_boss", Vector3.new(52, 1, 48), Color3.fromRGB(40, 36, 48), true, true },
		{ "room_reward", Vector3.new(32, 1, 28), SLATE, true, false },
	}
	local cursorZ = origin.Z - 14
	local centres: { [string]: Vector3 } = {}
	for _, spec in ipairs(specs) do
		local size = spec[2] :: Vector3
		local centre = Vector3.new(origin.X, origin.Y, cursorZ + size.Z * 0.5)
		centres[spec[1] :: string] = centre
		room(rooms, spec[1] :: string, centre, size, spec[3] :: Color3, spec[4] :: boolean, spec[5] :: boolean)
		cursorZ += size.Z
	end

	local function northEdge(roomName: string, sizeZ: number): number
		return centres[roomName].Z + sizeZ * 0.5
	end

	local doors = Instance.new("Folder")
	doors.Name = "Doors"
	doors.Parent = root
	door(doors, "door_hall_a", Vector3.new(origin.X, origin.Y + 6, northEdge("room_entrance", 28)), Vector3.new(10, 10, 1.4))
	door(doors, "door_hall_b", Vector3.new(origin.X, origin.Y + 6, northEdge("room_slimes", 32)), Vector3.new(10, 10, 1.4))
	door(doors, "door_boss_gate", Vector3.new(origin.X, origin.Y + 6, northEdge("room_mixed", 34)), Vector3.new(12, 10, 1.6))
	door(doors, "door_reward", Vector3.new(origin.X, origin.Y + 6, northEdge("room_boss", 48)), Vector3.new(10, 10, 1.4))

	local slime = centres.room_slimes
	local mixed = centres.room_mixed
	local boss = centres.room_boss
	local hallB = centres.hall_b
	local reward = centres.room_reward
	local entrance = centres.room_entrance

	local spawns = Instance.new("Folder")
	spawns.Name = "Spawns"
	spawns.Parent = root
	marker(spawns, "spawn_player", entrance + Vector3.new(0, 3, -4), TEAL)
	marker(spawns, "spawn_slime_1", slime + Vector3.new(-8, 3, -4), Color3.fromRGB(90, 200, 120))
	marker(spawns, "spawn_slime_2", slime + Vector3.new(8, 3, 0), Color3.fromRGB(90, 200, 120))
	marker(spawns, "spawn_slime_3", slime + Vector3.new(0, 3, 6), Color3.fromRGB(90, 200, 120))
	marker(spawns, "spawn_slime_4", slime + Vector3.new(-12, 3, 4), Color3.fromRGB(90, 200, 120))
	marker(spawns, "spawn_slime_5", slime + Vector3.new(12, 3, 4), Color3.fromRGB(90, 200, 120))
	marker(spawns, "spawn_slime_6", slime + Vector3.new(0, 3, -6), Color3.fromRGB(90, 200, 120))
	marker(spawns, "spawn_bandit_1", mixed + Vector3.new(-8, 3, -4), Color3.fromRGB(160, 90, 70))
	marker(spawns, "spawn_bandit_2", mixed + Vector3.new(8, 3, 0), Color3.fromRGB(160, 90, 70))
	marker(spawns, "spawn_bandit_3", mixed + Vector3.new(0, 3, 6), Color3.fromRGB(160, 90, 70))
	marker(spawns, "spawn_boar_1", mixed + Vector3.new(-10, 3, 4), Color3.fromRGB(140, 110, 80))
	marker(spawns, "spawn_boar_2", mixed + Vector3.new(10, 3, -4), Color3.fromRGB(140, 110, 80))
	marker(spawns, "spawn_boss", boss + Vector3.new(0, 4, 0), GOLD)

	local journal = part({
		Name = "Journal_SealedWatch_PH",
		Size = Vector3.new(2, 3, 0.4),
		CFrame = CFrame.new(hallB + Vector3.new(6, 2.2, 0)),
		Color = GOLD,
	})
	journal:SetAttribute("InteractId", "journal_sealed_watch")
	journal:SetAttribute("InteractType", "Talk")
	journal:SetAttribute("TalkId", "journal_sealed_watch")
	journal:SetAttribute("InteractRadius", 10)
	CollectionService:AddTag(journal, "FF_Interactable")
	journal.Parent = root

	local chest = part({
		Name = "RewardChest_PH",
		Size = Vector3.new(4, 3, 3),
		CFrame = CFrame.new(reward + Vector3.new(-6, 2, 0)),
		Color = GOLD,
	})
	chest:SetAttribute("InteractId", "dungeon_reward_chest")
	chest:SetAttribute("InteractType", "Talk")
	chest:SetAttribute("TalkId", "dungeon_reward_chest")
	chest:SetAttribute("InteractRadius", 10)
	CollectionService:AddTag(chest, "FF_Interactable")
	chest.Parent = root

	local exitPad = part({
		Name = "ExitPad_PH",
		Size = Vector3.new(6, 1, 6),
		CFrame = CFrame.new(reward + Vector3.new(6, 1.2, 4)),
		Color = TEAL,
	})
	exitPad:SetAttribute("InteractId", "dungeon_exit")
	exitPad:SetAttribute("InteractType", "Talk")
	exitPad:SetAttribute("TalkId", "dungeon_exit")
	exitPad:SetAttribute("InteractRadius", 12)
	CollectionService:AddTag(exitPad, "FF_Interactable")
	exitPad.Parent = root

	local safe = part({
		Name = "Safe_Entrance",
		Size = Vector3.new(34, 16, 26),
		CFrame = CFrame.new(entrance + Vector3.new(0, 8, 0)),
		Transparency = 1,
		CanCollide = false,
	})
	safe.Parent = root

	return root
end

function DungeonInterior.setDoorOpen(doorName: string, open: boolean)
	local root = Workspace:FindFirstChild("FF_DungeonInterior")
	local doors = root and root:FindFirstChild("Doors")
	local doorPart = doors and doors:FindFirstChild(doorName)
	if doorPart and doorPart:IsA("BasePart") then
		doorPart.CanCollide = not open
		doorPart.Transparency = if open then 0.75 else 0
	end
end

function DungeonInterior.spawnCFrame(markerName: string): CFrame?
	local root = Workspace:FindFirstChild("FF_DungeonInterior")
	local spawns = root and root:FindFirstChild("Spawns")
	local markerPart = spawns and spawns:FindFirstChild(markerName)
	if markerPart and markerPart:IsA("BasePart") then
		return markerPart.CFrame + Vector3.new(0, 3, 0)
	end
	return nil
end

function DungeonInterior.destroy()
	local root = Workspace:FindFirstChild("FF_DungeonInterior")
	if root then
		root:Destroy()
	end
end

return DungeonInterior
