--!strict
--[[
	Quest journal, tracker grouping, pin/unpin, markers toggle.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local QuestJournalController = {}
QuestJournalController.__index = QuestJournalController

function QuestJournalController.new(life: any, deps: { hud: any? }?)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local questRemote = remotes:WaitForChild(RemoteNames.QuestUpdate) :: RemoteEvent
	local actionRemote = remotes:WaitForChild(RemoteNames.QuestAction) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_QuestJournal"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 80
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local toggle = Instance.new("TextButton")
	toggle.Name = "JournalToggle"
	toggle.Size = UDim2.new(0, 92, 0, 28)
	toggle.Position = UDim2.new(1, -188, 0, 128)
	toggle.BackgroundColor3 = Theme.Panel
	toggle.TextColor3 = Theme.Gold
	toggle.Font = Theme.FontTitle
	toggle.TextSize = 14
	toggle.Text = "Journal [J]"
	toggle.Parent = gui
	local tCorner = Instance.new("UICorner")
	tCorner.CornerRadius = UDim.new(0, 8)
	tCorner.Parent = toggle

	local tracker = Instance.new("TextLabel")
	tracker.Name = "Tracker"
	tracker.Size = UDim2.new(0.34, 0, 0, 72)
	tracker.Position = UDim2.new(0.64, 0, 0, 164)
	tracker.BackgroundColor3 = Theme.Panel
	tracker.BackgroundTransparency = 0.15
	tracker.Font = Theme.Font
	tracker.TextSize = 13
	tracker.TextColor3 = Theme.Ivory
	tracker.TextWrapped = true
	tracker.TextXAlignment = Enum.TextXAlignment.Left
	tracker.TextYAlignment = Enum.TextYAlignment.Top
	tracker.Text = ""
	tracker.Visible = false
	tracker.Parent = gui
	local trPad = Instance.new("UIPadding")
	trPad.PaddingLeft = UDim.new(0, 8)
	trPad.PaddingTop = UDim.new(0, 6)
	trPad.Parent = tracker
	local trCorner = Instance.new("UICorner")
	trCorner.CornerRadius = UDim.new(0, 8)
	trCorner.Parent = tracker

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.new(0.46, 0, 0.68, 0)
	panel.Position = UDim2.new(0.04, 0, 0.2, 0)
	panel.BackgroundColor3 = Theme.Panel
	panel.Visible = false
	panel.Parent = gui
	local pCorner = Instance.new("UICorner")
	pCorner.CornerRadius = UDim.new(0, 10)
	pCorner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -16, 0, 28)
	title.Position = UDim2.new(0, 8, 0, 8)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 18
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Quest Journal"
	title.Parent = panel

	local markerBtn = Instance.new("TextButton")
	markerBtn.Size = UDim2.new(0, 140, 0, 24)
	markerBtn.Position = UDim2.new(1, -148, 0, 10)
	markerBtn.BackgroundColor3 = Theme.Bg
	markerBtn.TextColor3 = Theme.Ivory
	markerBtn.Font = Theme.Font
	markerBtn.TextSize = 12
	markerBtn.Text = "Markers: On"
	markerBtn.Parent = panel

	local list = Instance.new("ScrollingFrame")
	list.Name = "List"
	list.Size = UDim2.new(1, -16, 1, -48)
	list.Position = UDim2.new(0, 8, 0, 40)
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 6
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.CanvasSize = UDim2.new(0, 0, 0, 0)
	list.Parent = panel
	local listLayout = Instance.new("UIListLayout")
	listLayout.Padding = UDim.new(0, 6)
	listLayout.Parent = list

	local self = setmetatable({
		_gui = gui,
		_panel = panel,
		_list = list,
		_tracker = tracker,
		_markerBtn = markerBtn,
		_payload = nil :: any,
		_hud = deps and deps.hud,
		_action = actionRemote,
	}, QuestJournalController)

	local function clearList()
		for _, child in ipairs(list:GetChildren()) do
			if child:IsA("Frame") or child:IsA("TextLabel") then
				child:Destroy()
			end
		end
	end

	local function addHeader(text: string)
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -8, 0, 22)
		label.BackgroundTransparency = 1
		label.Font = Theme.FontTitle
		label.TextSize = 14
		label.TextColor3 = Theme.Teal
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = text
		label.Parent = list
	end

	local function addQuest(entry: any, pinnedSet: { [string]: boolean })
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, -8, 0, 0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.BackgroundColor3 = Theme.Bg
		row.Parent = list
		local rCorner = Instance.new("UICorner")
		rCorner.CornerRadius = UDim.new(0, 6)
		rCorner.Parent = row
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 8)
		pad.PaddingRight = UDim.new(0, 8)
		pad.PaddingTop = UDim.new(0, 6)
		pad.PaddingBottom = UDim.new(0, 6)
		pad.Parent = row
		local text = Instance.new("TextLabel")
		text.Size = UDim2.new(1, 0, 0, 0)
		text.AutomaticSize = Enum.AutomaticSize.Y
		text.BackgroundTransparency = 1
		text.Font = Theme.Font
		text.TextSize = 13
		text.TextColor3 = Theme.Ivory
		text.TextWrapped = true
		text.TextXAlignment = Enum.TextXAlignment.Left
		text.TextYAlignment = Enum.TextYAlignment.Top
		local lines = {
			string.format("%s  [%s]", tostring(entry.title), tostring(entry.status)),
			tostring(entry.description or ""),
		}
		if entry.stageTitle and entry.stageTitle ~= "" then
			table.insert(lines, "Stage: " .. tostring(entry.stageTitle))
		end
		if typeof(entry.objectives) == "table" then
			for _, obj in ipairs(entry.objectives) do
				local mark = if (obj.current or 0) >= (obj.count or 1) then "[x]" else "[ ]"
				local opt = if obj.optional then " (bonus)" else ""
				table.insert(lines, string.format("%s %s %d/%d%s", mark, tostring(obj.text), obj.current or 0, obj.count or 1, opt))
			end
		end
		if entry.lore then
			table.insert(lines, "Lore: " .. tostring(entry.lore))
		end
		if entry.regionId then
			table.insert(lines, "Location: " .. tostring(entry.regionId))
		end
		if typeof(entry.rewards) == "table" then
			local rewardBits = {}
			if typeof(entry.rewards.primaryCurrency) == "number" and entry.rewards.primaryCurrency > 0 then
				table.insert(rewardBits, tostring(entry.rewards.primaryCurrency) .. " currency")
			end
			if typeof(entry.rewards.skillXP) == "number" and entry.rewards.skillXP > 0 then
				table.insert(rewardBits, tostring(entry.rewards.skillXP) .. " " .. tostring(entry.rewards.skillId or "skill") .. " XP")
			end
			if typeof(entry.rewards.items) == "table" then
				for _, item in ipairs(entry.rewards.items) do
					table.insert(rewardBits, tostring(item.quantity or 1) .. " " .. tostring(item.definitionId))
				end
			end
			if #rewardBits > 0 then
				table.insert(lines, "Rewards: " .. table.concat(rewardBits, ", "))
			end
		end
		text.Text = table.concat(lines, "\n")
		text.Parent = row

		if entry.status == "Active" or entry.status == "ReadyToTurnIn" then
			local pin = Instance.new("TextButton")
			pin.Size = UDim2.new(0, 80, 0, 22)
			pin.BackgroundColor3 = Theme.Panel
			pin.TextColor3 = Theme.Gold
			pin.Font = Theme.Font
			pin.TextSize = 12
			pin.Text = if pinnedSet[entry.id] then "Unpin" else "Pin"
			pin.Parent = row
			pin.MouseButton1Click:Connect(function()
				actionRemote:FireServer({
					action = if pinnedSet[entry.id] then "Unpin" else "Pin",
					questId = entry.id,
				})
			end)
			local abandon = Instance.new("TextButton")
			abandon.Size = UDim2.new(0, 80, 0, 22)
			abandon.Position = UDim2.new(0, 86, 0, 0)
			abandon.BackgroundColor3 = Theme.Panel
			abandon.TextColor3 = Theme.Ivory
			abandon.Font = Theme.Font
			abandon.TextSize = 12
			abandon.Text = "Abandon"
			abandon.Parent = row
			abandon.MouseButton1Click:Connect(function()
				actionRemote:FireServer({ action = "Abandon", questId = entry.id })
			end)
		elseif entry.status == "Abandoned" or entry.status == "Failed" then
			local resume = Instance.new("TextButton")
			resume.Size = UDim2.new(0, 80, 0, 22)
			resume.BackgroundColor3 = Theme.Panel
			resume.TextColor3 = Theme.Gold
			resume.Font = Theme.Font
			resume.TextSize = 12
			resume.Text = "Resume"
			resume.Parent = row
			resume.MouseButton1Click:Connect(function()
				actionRemote:FireServer({ action = "Resume", questId = entry.id })
			end)
		elseif entry.status == "Available" then
			local accept = Instance.new("TextButton")
			accept.Size = UDim2.new(0, 80, 0, 22)
			accept.BackgroundColor3 = Theme.Panel
			accept.TextColor3 = Theme.Gold
			accept.Font = Theme.Font
			accept.TextSize = 12
			accept.Text = "Accept"
			accept.Parent = row
			accept.MouseButton1Click:Connect(function()
				actionRemote:FireServer({ action = "Accept", questId = entry.id })
			end)
		end
	end

	function self:Refresh(payload: any)
		self._payload = payload
		clearList()
		local quests = payload.quests or {}
		if #quests == 0 then
			addHeader("No quests yet. Talk to Mara in the plaza.")
		end
		if typeof(payload.memory) == "table" and #payload.memory > 0 then
			addHeader("Notes")
			for _, note in ipairs(payload.memory) do
				addHeader(tostring(note))
			end
		end
		local pinnedSet = {}
		for _, id in ipairs(payload.pinned or {}) do
			pinnedSet[id] = true
		end
		local groups = { Main = {}, Side = {}, Repeatable = {} }
		for _, entry in ipairs(quests) do
			local bucket = groups[entry.questType] or groups.Side
			table.insert(bucket, entry)
		end
		for _, groupName in ipairs({ "Main", "Side", "Repeatable" }) do
			local bucket = groups[groupName]
			if #bucket > 0 then
				addHeader(groupName)
				for _, entry in ipairs(bucket) do
					addQuest(entry, pinnedSet)
				end
			end
		end
		markerBtn.Text = if payload.markersEnabled == false then "Markers: Off" else "Markers: On"
		local trackLines = {}
		for _, entry in ipairs(quests) do
			if pinnedSet[entry.id] and (entry.status == "Active" or entry.status == "ReadyToTurnIn") then
				table.insert(trackLines, entry.title)
				for _, obj in ipairs(entry.objectives or {}) do
					if not obj.optional then
						table.insert(trackLines, string.format("%s %d/%d", obj.text, obj.current or 0, obj.count or 1))
					end
				end
			end
		end
		tracker.Text = table.concat(trackLines, "\n")
		tracker.Visible = #trackLines > 0
		if payload.markers and self._hud == nil then
			-- markers consumed by WorldController via QuestUpdate
		end
	end

	local function togglePanel()
		panel.Visible = not panel.Visible
		if panel.Visible then
			actionRemote:FireServer({ action = "Journal" })
			GuiService.SelectedObject = markerBtn
		end
	end

	life:Connect(toggle.MouseButton1Click, togglePanel)
	life:Connect(markerBtn.MouseButton1Click, function()
		local enabled = not (self._payload and self._payload.markersEnabled == false)
		actionRemote:FireServer({ action = "SetMarkers", enabled = not enabled })
	end)
	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode.J or input.KeyCode == Enum.KeyCode.ButtonSelect then
			togglePanel()
		end
	end)
	life:Connect(questRemote.OnClientEvent, function(payload: any)
		if typeof(payload) == "table" then
			self:Refresh(payload)
		end
	end)

	local function applyLayout()
		if HudLayout.isCompact() then
			toggle.Position = UDim2.new(1, -156, 0, 80)
			toggle.Size = UDim2.new(0, 78, 0, 24)
			toggle.TextSize = 12
			tracker.Position = UDim2.new(0.58, 0, 0, 108)
			tracker.Size = UDim2.new(0.4, 0, 0, 64)
			panel.Size = UDim2.new(0.7, 0, 0.7, 0)
			markerBtn.Size = UDim2.new(0, 108, 0, 22)
			markerBtn.Position = UDim2.new(1, -116, 0, 10)
			markerBtn.TextSize = 11
		else
			toggle.Position = UDim2.new(1, -188, 0, 128)
			toggle.Size = UDim2.new(0, 92, 0, 28)
			toggle.TextSize = 14
			tracker.Position = UDim2.new(0.64, 0, 0, 164)
			tracker.Size = UDim2.new(0.34, 0, 0, 72)
			panel.Size = UDim2.new(0.46, 0, 0.68, 0)
			markerBtn.Size = UDim2.new(0, 140, 0, 24)
			markerBtn.Position = UDim2.new(1, -148, 0, 10)
			markerBtn.TextSize = 12
		end
	end
	HudLayout.bind(life, applyLayout)

	return self
end

return QuestJournalController
