--!strict
--[[
	Dialogue panel with bounded choices. Presentation only.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local DialogueController = {}
DialogueController.__index = DialogueController

function DialogueController.new(life: any, deps: { quest: any? }?)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.DialogueAction) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Dialogue"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 90
	gui.Enabled = false
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.new(0.7, 0, 0, 220)
	panel.Position = UDim2.new(0.15, 0, 1, -240)
	panel.BackgroundColor3 = Theme.Panel
	panel.BackgroundTransparency = 0.08
	panel.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = panel

	local portrait = Instance.new("TextLabel")
	portrait.Name = "Portrait"
	portrait.Size = UDim2.new(0, 72, 0, 72)
	portrait.Position = UDim2.new(0, 12, 0, 12)
	portrait.BackgroundColor3 = Theme.Bg
	portrait.TextColor3 = Theme.Gold
	portrait.Font = Theme.FontTitle
	portrait.TextSize = 12
	portrait.TextWrapped = true
	portrait.Text = "PLACEHOLDER\nPortrait"
	portrait.Parent = panel
	local pCorner = Instance.new("UICorner")
	pCorner.CornerRadius = UDim.new(0, 8)
	pCorner.Parent = portrait

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "Name"
	nameLabel.Size = UDim2.new(1, -110, 0, 24)
	nameLabel.Position = UDim2.new(0, 96, 0, 10)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Font = Theme.FontTitle
	nameLabel.TextSize = 18
	nameLabel.TextColor3 = Theme.Gold
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.Text = ""
	nameLabel.Parent = panel

	local body = Instance.new("TextLabel")
	body.Name = "Body"
	body.Size = UDim2.new(1, -110, 0, 80)
	body.Position = UDim2.new(0, 96, 0, 36)
	body.BackgroundTransparency = 1
	body.Font = Theme.Font
	body.TextSize = 15
	body.TextColor3 = Theme.Ivory
	body.TextWrapped = true
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.Text = ""
	body.Parent = panel

	local choiceRow = Instance.new("Frame")
	choiceRow.Name = "Choices"
	choiceRow.Size = UDim2.new(1, -24, 0, 84)
	choiceRow.Position = UDim2.new(0, 12, 1, -96)
	choiceRow.BackgroundTransparency = 1
	choiceRow.Parent = panel
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Vertical
	layout.Padding = UDim.new(0, 6)
	layout.Parent = choiceRow

	local self = setmetatable({
		_gui = gui,
		_name = nameLabel,
		_body = body,
		_portrait = portrait,
		_choices = choiceRow,
		_action = actionRemote,
		_npcId = nil :: string?,
		_quest = deps and deps.quest,
	}, DialogueController)

	local function clearChoices()
		for _, child in ipairs(choiceRow:GetChildren()) do
			if child:IsA("TextButton") then
				child:Destroy()
			end
		end
	end

	local function makeButton(text: string, onClick: () -> ()): TextButton
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 0, 28)
		btn.BackgroundColor3 = Theme.Bg
		btn.TextColor3 = Theme.Ivory
		btn.Font = Theme.Font
		btn.TextSize = 14
		btn.Text = text
		btn.AutoButtonColor = true
		btn.Parent = choiceRow
		local bCorner = Instance.new("UICorner")
		bCorner.CornerRadius = UDim.new(0, 6)
		bCorner.Parent = btn
		life:Connect(btn.MouseButton1Click, onClick)
		return btn
	end

	function self:Close()
		gui.Enabled = false
		self._npcId = nil
	end

	function self:Open(dialogue: any)
		if typeof(dialogue) ~= "table" then
			return
		end
		self._npcId = dialogue.npcId
		nameLabel.Text = tostring(dialogue.displayName or "NPC")
		body.Text = tostring(dialogue.text or "")
		portrait.Text = "PLACEHOLDER\nPortrait"
		clearChoices()
		local first: TextButton? = nil
		if typeof(dialogue.choices) == "table" then
			for _, choice in ipairs(dialogue.choices) do
				local btn = makeButton(tostring(choice.label), function()
					actionRemote:FireServer({
						action = "Choice",
						npcId = dialogue.npcId,
						choiceId = choice.id,
					})
					self:Close()
				end)
				if first == nil then
					first = btn
				end
			end
		end
		if typeof(dialogue.actions) == "table" then
			for _, act in ipairs(dialogue.actions) do
				makeButton(tostring(act.label), function()
					actionRemote:FireServer({
						action = "Quest",
						kind = act.kind,
						questId = act.questId,
					})
					self:Close()
				end)
			end
		end
		makeButton("Continue", function()
			self:Close()
		end)
		local rows = 1
		if typeof(dialogue.choices) == "table" then
			rows += #dialogue.choices
		end
		if typeof(dialogue.actions) == "table" then
			rows += #dialogue.actions
		end
		local height = math.clamp(120 + rows * 34, 200, 420)
		panel.Size = UDim2.new(panel.Size.X.Scale, 0, 0, height)
		panel.Position = UDim2.new(panel.Position.X.Scale, 0, 1, -(height + 20))
		gui.Enabled = true
		if first then
			GuiService.SelectedObject = first
		end
	end

	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed or not gui.Enabled then
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB then
			self:Close()
		end
	end)

	local function applyLayout()
		if HudLayout.isCompact() then
			panel.Size = UDim2.new(0.94, 0, 0, 200)
			panel.Position = UDim2.new(0.03, 0, 1, -210)
			body.TextSize = 13
		else
			panel.Size = UDim2.new(0.7, 0, 0, 220)
			panel.Position = UDim2.new(0.15, 0, 1, -240)
			body.TextSize = 15
		end
	end
	HudLayout.bind(life, applyLayout)

	return self
end

return DialogueController
