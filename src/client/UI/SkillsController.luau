--!strict
--[[
	Compact skills / specialization / mastery panel (P key).
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local Theme = require(script.Parent.Theme)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)
local Skills = require(ReplicatedStorage.Shared.definitions.Skills)

local SkillsController = {}
SkillsController.__index = SkillsController

function SkillsController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local specRemote = remotes:WaitForChild(RemoteNames.SpecializationAction) :: RemoteEvent
	local contractRemote = remotes:WaitForChild(RemoteNames.ContractAction) :: RemoteEvent
	local profileStatus = remotes:WaitForChild(RemoteNames.ProfileStatus) :: RemoteEvent
	local contractUpdate = remotes:WaitForChild(RemoteNames.ContractUpdate) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Skills"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 80
	gui.Enabled = false
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local panel = Instance.new("Frame")
	panel.Size = UDim2.new(0.42, 0, 0.7, 0)
	panel.Position = UDim2.new(0.29, 0, 0.15, 0)
	panel.BackgroundColor3 = Theme.Panel
	panel.BorderSizePixel = 0
	panel.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -24, 0, 32)
	title.Position = UDim2.new(0, 12, 0, 10)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 20
	title.TextColor3 = Theme.Ivory
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Skills & Specializations"
	title.Parent = panel

	local scroll = Instance.new("ScrollingFrame")
	scroll.Size = UDim2.new(1, -24, 1, -56)
	scroll.Position = UDim2.new(0, 12, 0, 48)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 6
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.Parent = panel

	local list = Instance.new("UIListLayout")
	list.Padding = UDim.new(0, 8)
	list.Parent = scroll
	list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		scroll.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 8)
	end)

	local latestSnapshot: any = nil

	local function rebuild()
		for _, child in ipairs(scroll:GetChildren()) do
			if child:IsA("Frame") then
				child:Destroy()
			end
		end
		if latestSnapshot == nil or latestSnapshot.status ~= "Ready" then
			return
		end
		for _, skillId in ipairs(Skills.IDS) do
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, 0, 0, 96)
			row.BackgroundColor3 = Theme.Bg
			row.BorderSizePixel = 0
			row.Parent = scroll
			local rc = Instance.new("UICorner")
			rc.CornerRadius = UDim.new(0, 8)
			rc.Parent = row

			local skill = latestSnapshot.skills and latestSnapshot.skills[skillId]
			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, -12, 0, 22)
			label.Position = UDim2.new(0, 8, 0, 6)
			label.BackgroundTransparency = 1
			label.Font = Theme.Font
			label.TextSize = 15
			label.TextColor3 = Theme.Ivory
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.Text = string.format(
				"%s  Lv %s  XP %s/%s",
				skillId,
				tostring(skill and skill.level or 1),
				tostring(skill and skill.xp or 0),
				tostring(skill and skill.xpToNext or 100)
			)
			label.Parent = row

			local paths = Specializations.forSkill(skillId)
			for i, path in ipairs(paths) do
				local btn = Instance.new("TextButton")
				btn.Size = UDim2.new(0.46, 0, 0, 28)
				btn.Position = UDim2.new(if i == 1 then 0.02 else 0.52, 0, 0, 40)
				btn.BackgroundColor3 = Theme.Teal
				btn.Text = path.displayName
				btn.TextColor3 = Theme.Ivory
				btn.Font = Theme.Font
				btn.TextSize = 13
				btn.Parent = row
				local bc = Instance.new("UICorner")
				bc.CornerRadius = UDim.new(0, 6)
				bc.Parent = btn
				local chosen = latestSnapshot.specializationChoices and latestSnapshot.specializationChoices[skillId]
				if chosen == path.id then
					btn.BackgroundColor3 = Theme.Gold
					btn.Text = path.displayName .. " ✓"
				end
				life:Connect(btn.MouseButton1Click, function()
					specRemote:FireServer({
						action = "Choose",
						specId = path.id,
						clientToken = HttpService:GenerateGUID(false),
					})
				end)
			end

			local hint = Instance.new("TextLabel")
			hint.Size = UDim2.new(1, -12, 0, 18)
			hint.Position = UDim2.new(0, 8, 0, 72)
			hint.BackgroundTransparency = 1
			hint.Font = Theme.Font
			hint.TextSize = 11
			hint.TextColor3 = Theme.Muted
			hint.TextXAlignment = Enum.TextXAlignment.Left
			hint.Text = paths[1] and paths[1].description or ""
			hint.Parent = row
		end

		-- Mastery row
		local masteryRow = Instance.new("Frame")
		masteryRow.Size = UDim2.new(1, 0, 0, 64)
		masteryRow.BackgroundColor3 = Theme.Bg
		masteryRow.BorderSizePixel = 0
		masteryRow.Parent = scroll
		local mc = Instance.new("UICorner")
		mc.CornerRadius = UDim.new(0, 8)
		mc.Parent = masteryRow
		local mLabel = Instance.new("TextLabel")
		mLabel.Size = UDim2.new(1, -12, 1, -8)
		mLabel.Position = UDim2.new(0, 8, 0, 4)
		mLabel.BackgroundTransparency = 1
		mLabel.Font = Theme.Font
		mLabel.TextSize = 13
		mLabel.TextColor3 = Theme.Ivory
		mLabel.TextXAlignment = Enum.TextXAlignment.Left
		mLabel.TextYAlignment = Enum.TextYAlignment.Top
		mLabel.TextWrapped = true
		local parts = { "Weapon Mastery:" }
		if latestSnapshot.weaponMastery then
			for cat, prog in pairs(latestSnapshot.weaponMastery) do
				table.insert(parts, string.format("%s Lv%s", cat, tostring(prog.level)))
			end
		end
		mLabel.Text = table.concat(parts, "  ")
		mLabel.Parent = masteryRow

		-- Contracts refresh
		contractRemote:FireServer({ action = "List", clientToken = HttpService:GenerateGUID(false) })
	end

	life:Connect(profileStatus.OnClientEvent, function(snapshot)
		if typeof(snapshot) == "table" and snapshot.status == "Ready" then
			latestSnapshot = snapshot
			if gui.Enabled then
				rebuild()
			end
		end
	end)

	life:Connect(contractUpdate.OnClientEvent, function(payload)
		if typeof(payload) ~= "table" or typeof(payload.contracts) ~= "table" then
			return
		end
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, 0, 0, 220)
		row.BackgroundColor3 = Theme.Bg
		row.BorderSizePixel = 0
		row.Parent = scroll
		local rc = Instance.new("UICorner")
		rc.CornerRadius = UDim.new(0, 8)
		rc.Parent = row
		local y = 4
		if typeof(payload.refreshExplanation) == "string" then
			local note = Instance.new("TextLabel")
			note.Size = UDim2.new(1, -12, 0, 36)
			note.Position = UDim2.new(0, 6, 0, y)
			note.BackgroundTransparency = 1
			note.Font = Theme.Font
			note.TextSize = 11
			note.TextColor3 = Theme.Muted
			note.TextWrapped = true
			note.TextXAlignment = Enum.TextXAlignment.Left
			note.Text = payload.refreshExplanation
			note.Parent = row
			y += 38
		end
		for _, c in ipairs(payload.contracts) do
			local line = Instance.new("TextButton")
			line.Size = UDim2.new(1, -12, 0, 22)
			line.Position = UDim2.new(0, 6, 0, y)
			line.BackgroundTransparency = 0.4
			line.BackgroundColor3 = Theme.Teal
			line.TextColor3 = Theme.Ivory
			line.Font = Theme.Font
			line.TextSize = 12
			line.TextXAlignment = Enum.TextXAlignment.Left
			line.Text = string.format(
				"[%s] %s %d/%d%s",
				c.skillId,
				c.displayName,
				c.progress or 0,
				c.requiredCount or 0,
				if c.active then " (active)" else ""
			)
			line.Parent = row
			y += 24
			if not c.active then
				life:Connect(line.MouseButton1Click, function()
					contractRemote:FireServer({
						action = "Accept",
						contractId = c.id,
						clientToken = HttpService:GenerateGUID(false),
					})
				end)
			end
		end
	end)

	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode.P or input.KeyCode == Enum.KeyCode.ButtonY then
			gui.Enabled = not gui.Enabled
			if gui.Enabled then
				rebuild()
			end
		end
	end)

	return {}
end

return SkillsController
