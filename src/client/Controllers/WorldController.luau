--!strict
--[[
	Compact compass + discovered map panel. Presentation only.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Theme = require(script.Parent.Parent.UI.Theme)
local HudLayout = require(script.Parent.Parent.UI.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local WorldController = {}
WorldController.__index = WorldController

function WorldController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local worldRemote = remotes:WaitForChild(RemoteNames.WorldUpdate) :: RemoteEvent
	local questRemote = remotes:WaitForChild(RemoteNames.QuestUpdate) :: RemoteEvent
	local eventRemote = remotes:WaitForChild(RemoteNames.EventUpdate) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_WorldNav"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 60
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local compass = Instance.new("TextLabel")
	compass.Name = "Compass"
	compass.Size = UDim2.new(0, 220, 0, 28)
	compass.Position = UDim2.new(0.5, -110, 0, 128)
	compass.BackgroundColor3 = Theme.Panel
	compass.BackgroundTransparency = 0.2
	compass.BorderSizePixel = 0
	compass.Font = Theme.Font
	compass.TextSize = 14
	compass.TextColor3 = Theme.Ivory
	compass.Text = "Compass —"
	compass.Parent = gui
	local compassCorner = Instance.new("UICorner")
	compassCorner.CornerRadius = UDim.new(0, 8)
	compassCorner.Parent = compass

	local mapBtn = Instance.new("TextButton")
	mapBtn.Name = "MapToggle"
	mapBtn.Size = UDim2.new(0, 72, 0, 28)
	mapBtn.Position = UDim2.new(1, -88, 0, 128)
	mapBtn.BackgroundColor3 = Theme.Panel
	mapBtn.TextColor3 = Theme.Gold
	mapBtn.Font = Theme.FontTitle
	mapBtn.TextSize = 14
	mapBtn.Text = "Map [M]"
	mapBtn.Parent = gui
	local mapBtnCorner = Instance.new("UICorner")
	mapBtnCorner.CornerRadius = UDim.new(0, 8)
	mapBtnCorner.Parent = mapBtn

	local panel = Instance.new("Frame")
	panel.Name = "MapPanel"
	panel.Size = UDim2.new(0.42, 0, 0.58, 0)
	panel.Position = UDim2.new(0.55, 0, 0.22, 0)
	local panelSize = Instance.new("UISizeConstraint")
	panelSize.MaxSize = Vector2.new(420, 480)
	panelSize.MinSize = Vector2.new(220, 180)
	panelSize.Parent = panel
	panel.BackgroundColor3 = Theme.Panel
	panel.BackgroundTransparency = 0.08
	panel.Visible = false
	panel.Parent = gui
	local panelCorner = Instance.new("UICorner")
	panelCorner.CornerRadius = UDim.new(0, 10)
	panelCorner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -16, 0, 28)
	title.Position = UDim2.new(0, 8, 0, 8)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 16
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Discovered Map"
	title.Parent = panel

	local list = Instance.new("ScrollingFrame")
	list.Name = "List"
	list.Size = UDim2.new(1, -16, 1, -48)
	list.Position = UDim2.new(0, 8, 0, 40)
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 6
	list.CanvasSize = UDim2.new(0, 0, 0, 0)
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.Parent = panel

	local listText = Instance.new("TextLabel")
	listText.Name = "ListText"
	listText.Size = UDim2.new(1, -8, 0, 0)
	listText.AutomaticSize = Enum.AutomaticSize.Y
	listText.BackgroundTransparency = 1
	listText.Font = Theme.Font
	listText.TextSize = 14
	listText.TextColor3 = Theme.Ivory
	listText.TextXAlignment = Enum.TextXAlignment.Left
	listText.TextYAlignment = Enum.TextYAlignment.Top
	listText.TextWrapped = true
	listText.Text = "Explore landmarks to reveal the map."
	listText.Parent = list

	local self = setmetatable({
		_gui = gui,
		_compass = compass,
		_panel = panel,
		_list = listText,
		_discoveries = {} :: { any },
		_checkpoints = {} :: { any },
		_questMarkers = {} :: { any },
		_markersEnabled = true,
		_eventMarker = nil :: any,
	}, WorldController)

	local function refreshList()
		local lines = { "Checkpoints:" }
		for _, cp in ipairs(self._checkpoints) do
			local mark = if cp.unlocked then "[x] " else "[ ] "
			table.insert(lines, mark .. tostring(cp.displayName))
		end
		table.insert(lines, "")
		table.insert(lines, "Discoveries:")
		if #self._discoveries == 0 then
			table.insert(lines, "None yet.")
		else
			for _, d in ipairs(self._discoveries) do
				table.insert(lines, "- " .. tostring(d.displayName) .. " (" .. tostring(d.kind) .. ")")
			end
		end
		table.insert(lines, "")
		table.insert(lines, "Events:")
		if self._eventMarker then
			table.insert(lines, "- " .. tostring(self._eventMarker.displayName or "Regional event"))
		else
			table.insert(lines, "None active.")
		end
		table.insert(lines, "")
		table.insert(lines, "Quest markers:")
		if self._markersEnabled == false then
			table.insert(lines, "Markers off.")
		elseif #self._questMarkers == 0 then
			table.insert(lines, "None pinned.")
		else
			for _, m in ipairs(self._questMarkers) do
				table.insert(lines, "- " .. tostring(m.label))
			end
		end
		self._list.Text = table.concat(lines, "\n")
	end

	local function toggleMap()
		self._panel.Visible = not self._panel.Visible
	end

	life:Connect(mapBtn.MouseButton1Click, toggleMap)
	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode.M then
			toggleMap()
		end
	end)

	life:Connect(worldRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if typeof(payload.discoveries) == "table" then
			self._discoveries = payload.discoveries
		end
		if typeof(payload.checkpoints) == "table" then
			self._checkpoints = payload.checkpoints
		end
		refreshList()
	end)

	life:Connect(eventRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if (payload.kind == "EventStart" or payload.kind == "EventAnnounce") and typeof(payload.position) == "table" then
			self._eventMarker = payload
			refreshList()
		elseif payload.kind == "EventEnd" then
			self._eventMarker = nil
			refreshList()
		end
	end)

	life:Connect(questRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if typeof(payload.markers) == "table" then
			self._questMarkers = payload.markers
		end
		if payload.markersEnabled ~= nil then
			self._markersEnabled = payload.markersEnabled ~= false
		end
		refreshList()
	end)

	life:Connect(RunService.RenderStepped, function()
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root == nil or not root:IsA("BasePart") then
			return
		end
		local look = root.CFrame.LookVector
		local heading = math.deg(math.atan2(-look.X, -look.Z))
		if heading < 0 then
			heading += 360
		end
		local dirs = { "N", "NE", "E", "SE", "S", "SW", "W", "NW" }
		local idx = math.floor((heading + 22.5) / 45) % 8 + 1
		local hint = "Frontier Gate N"
		local usedQuest = false
		if self._eventMarker and typeof(self._eventMarker.position) == "table" then
			local pos = self._eventMarker.position
			if typeof(pos.x) == "number" and typeof(pos.z) == "number" then
				local target = Vector3.new(pos.x, pos.y or root.Position.Y, pos.z)
				local dist = math.floor((target - root.Position).Magnitude)
				hint = string.format("Event %dm", dist)
				usedQuest = true
			end
		end
		if not usedQuest and self._markersEnabled ~= false then
			for _, marker in ipairs(self._questMarkers) do
				if typeof(marker.x) == "number" and typeof(marker.z) == "number" then
					local target = Vector3.new(marker.x, marker.y or root.Position.Y, marker.z)
					local dist = math.floor((target - root.Position).Magnitude)
					hint = string.format("Quest %dm", dist)
					usedQuest = true
					break
				end
			end
		end
		if not usedQuest then
			local gate = Workspace:FindFirstChild("World")
			if gate then
				local hub = gate:FindFirstChild("Hub")
				local marker = hub and hub:FindFirstChild("RegionGateMarker", true)
				if marker and marker:IsA("BasePart") then
					local delta = marker.Position - root.Position
					local dist = math.floor(delta.Magnitude)
					hint = string.format("Gate %dm", dist)
				end
			end
		end
		self._compass.Text = string.format("%s  %.0f°  ·  %s", dirs[idx], heading, hint)
	end)

	local function applyLayout()
		if HudLayout.isCompact() then
			compass.Size = UDim2.new(0, 168, 0, 24)
			compass.Position = UDim2.new(0.5, -84, 0, 80)
			compass.TextSize = 12
			mapBtn.Size = UDim2.new(0, 68, 0, 24)
			mapBtn.Position = UDim2.new(1, -76, 0, 80)
			mapBtn.TextSize = 12
			panel.Size = UDim2.new(0.7, 0, 0.62, 0)
			panel.Position = UDim2.new(0.28, 0, 0.28, 0)
		else
			compass.Size = UDim2.new(0, 220, 0, 28)
			compass.Position = UDim2.new(0.5, -110, 0, 128)
			compass.TextSize = 14
			mapBtn.Size = UDim2.new(0, 72, 0, 28)
			mapBtn.Position = UDim2.new(1, -88, 0, 128)
			mapBtn.TextSize = 14
			panel.Size = UDim2.new(0.42, 0, 0.58, 0)
			panel.Position = UDim2.new(0.55, 0, 0.22, 0)
		end
	end
	HudLayout.bind(life, applyLayout)

	return self
end

return WorldController
