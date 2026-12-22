--!strict

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Theme = require(script.Parent.Theme)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local Recipes = require(ReplicatedStorage.Shared.definitions.Recipes)

local CraftingController = {}
CraftingController.__index = CraftingController

function CraftingController.new(life: any, deps: { hud: any })
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local craftRequest = remotes:WaitForChild(RemoteNames.CraftRequest) :: RemoteEvent
	local craftResult = remotes:WaitForChild(RemoteNames.CraftResult) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Crafting"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 85
	gui.Enabled = false
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local panel = Instance.new("Frame")
	panel.Size = UDim2.new(0.85, 0, 0.65, 0)
	panel.Position = UDim2.new(0.075, 0, 0.2, 0)
	panel.BackgroundColor3 = Theme.Panel
	panel.BorderSizePixel = 0
	panel.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -60, 0, 32)
	title.Position = UDim2.new(0, 12, 0, 8)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 20
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Forge"
	title.Parent = panel

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0, 36, 0, 28)
	closeBtn.Position = UDim2.new(1, -48, 0, 10)
	closeBtn.BackgroundColor3 = Theme.Bg
	closeBtn.TextColor3 = Theme.Ivory
	closeBtn.Font = Theme.Font
	closeBtn.Text = "X"
	closeBtn.Parent = panel

	local list = Instance.new("ScrollingFrame")
	list.Size = UDim2.new(0.45, -16, 1, -56)
	list.Position = UDim2.new(0, 12, 0, 48)
	list.BackgroundColor3 = Theme.Bg
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 6
	list.Parent = panel
	local listLayout = Instance.new("UIListLayout")
	listLayout.Padding = UDim.new(0, 6)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Parent = list
	local listPad = Instance.new("UIPadding")
	listPad.PaddingTop = UDim.new(0, 8)
	listPad.PaddingLeft = UDim.new(0, 8)
	listPad.PaddingRight = UDim.new(0, 8)
	listPad.Parent = list

	local preview = Instance.new("TextLabel")
	preview.Size = UDim2.new(0.5, -20, 0, 160)
	preview.Position = UDim2.new(0.5, 0, 0, 48)
	preview.BackgroundTransparency = 1
	preview.Font = Theme.Font
	preview.TextSize = 14
	preview.TextColor3 = Theme.Ivory
	preview.TextWrapped = true
	preview.TextXAlignment = Enum.TextXAlignment.Left
	preview.TextYAlignment = Enum.TextYAlignment.Top
	preview.Text = "Select a recipe"
	preview.Parent = panel

	local qtyLabel = Instance.new("TextLabel")
	qtyLabel.Size = UDim2.new(0.5, -20, 0, 24)
	qtyLabel.Position = UDim2.new(0.5, 0, 0, 220)
	qtyLabel.BackgroundTransparency = 1
	qtyLabel.Font = Theme.Font
	qtyLabel.TextSize = 14
	qtyLabel.TextColor3 = Theme.Muted
	qtyLabel.TextXAlignment = Enum.TextXAlignment.Left
	qtyLabel.Text = "Batch: 1"
	qtyLabel.Parent = panel

	local minusBtn = Instance.new("TextButton")
	minusBtn.Size = UDim2.new(0, 40, 0, 32)
	minusBtn.Position = UDim2.new(0.5, 0, 0, 250)
	minusBtn.BackgroundColor3 = Theme.Bg
	minusBtn.TextColor3 = Theme.Ivory
	minusBtn.Text = "-"
	minusBtn.Parent = panel

	local plusBtn = Instance.new("TextButton")
	plusBtn.Size = UDim2.new(0, 40, 0, 32)
	plusBtn.Position = UDim2.new(0.5, 48, 0, 250)
	plusBtn.BackgroundColor3 = Theme.Bg
	plusBtn.TextColor3 = Theme.Ivory
	plusBtn.Text = "+"
	plusBtn.Parent = panel

	local craftBtn = Instance.new("TextButton")
	craftBtn.Size = UDim2.new(0.5, -20, 0, 40)
	craftBtn.Position = UDim2.new(0.5, 0, 1, -56)
	craftBtn.BackgroundColor3 = Theme.Teal
	craftBtn.TextColor3 = Theme.Bg
	craftBtn.Font = Theme.FontTitle
	craftBtn.TextSize = 16
	craftBtn.Text = "Craft"
	craftBtn.Parent = panel
	local craftCorner = Instance.new("UICorner")
	craftCorner.CornerRadius = UDim.new(0, 8)
	craftCorner.Parent = craftBtn

	local status = Instance.new("TextLabel")
	status.Size = UDim2.new(0.5, -20, 0, 24)
	status.Position = UDim2.new(0.5, 0, 1, -88)
	status.BackgroundTransparency = 1
	status.Font = Theme.Font
	status.TextSize = 13
	status.TextColor3 = Theme.Danger
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.Text = ""
	status.Parent = panel

	local self = setmetatable({
		_gui = gui,
		_list = list,
		_listLayout = listLayout,
		_preview = preview,
		_qtyLabel = qtyLabel,
		_status = status,
		_craftRequest = craftRequest,
		_hud = deps.hud,
		_recipes = {} :: { any },
		_selectedId = nil :: string?,
		_quantity = 1,
		_interactId = nil :: string?,
	}, CraftingController)

	life:Connect(closeBtn.MouseButton1Click, function()
		gui.Enabled = false
	end)
	life:Connect(minusBtn.MouseButton1Click, function()
		self._quantity = math.max(1, self._quantity - 1)
		self:_refreshPreview()
	end)
	life:Connect(plusBtn.MouseButton1Click, function()
		self._quantity = math.min(10, self._quantity + 1)
		self:_refreshPreview()
	end)
	life:Connect(craftBtn.MouseButton1Click, function()
		if self._selectedId == nil then
			return
		end
		status.Text = ""
		craftRequest:FireServer({
			recipeId = self._selectedId,
			quantity = self._quantity,
			interactId = self._interactId,
			clientToken = HttpService:GenerateGUID(false),
		})
	end)
	life:Connect(craftResult.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.ok == true then
			status.TextColor3 = Theme.Good
			status.Text = "Crafted!"
			if self._hud then
				local outId = payload.value and payload.value.outputDefinitionId
				local def = if typeof(outId) == "string" then Items.get(outId) else nil
				self._hud:ShowToast(if def then ("Crafted " .. def.displayName) else "Crafted!")
			end
		else
			status.TextColor3 = Theme.Danger
			status.Text = tostring(payload.message or "Craft failed")
		end
	end)
	life:Connect(listLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
		list.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 16)
	end)

	return self
end

function CraftingController:_refreshPreview()
	self._qtyLabel.Text = string.format("Batch: %d", self._quantity)
	if self._selectedId == nil then
		self._preview.Text = "Select a recipe"
		return
	end
	local recipe = Recipes.get(self._selectedId)
	if recipe == nil then
		self._preview.Text = "Unknown recipe"
		return
	end
	local outDef = Items.get(recipe.outputDefinitionId)
	local lines = {
		recipe.displayName,
		"",
		"Requires:",
	}
	for _, ing in ipairs(recipe.ingredients) do
		local def = Items.get(ing.definitionId)
		local name = if def then def.displayName else ing.definitionId
		table.insert(lines, string.format("- %dx %s", ing.quantity * self._quantity, name))
	end
	table.insert(lines, "")
	table.insert(
		lines,
		string.format(
			"Output: %dx %s",
			recipe.outputQuantity * self._quantity,
			if outDef then outDef.displayName else recipe.outputDefinitionId
		)
	)
	self._preview.Text = table.concat(lines, "\n")
end

function CraftingController:Open(stationPayload: any, interactId: string?)
	self._interactId = interactId
	self._gui.Enabled = true
	self._status.Text = ""
	self._recipes = if typeof(stationPayload) == "table" then (stationPayload.recipes or {}) else {}
	for _, child in ipairs(self._list:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	for index, recipeInfo in ipairs(self._recipes) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, 0, 0, 40)
		btn.BackgroundColor3 = Theme.Panel
		btn.TextColor3 = if recipeInfo.canCraft then Theme.Ivory else Theme.Muted
		btn.Font = Theme.Font
		btn.TextSize = 14
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.Text = "  " .. tostring(recipeInfo.displayName or recipeInfo.id)
		btn.LayoutOrder = index
		btn.Parent = self._list
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 6)
		c.Parent = btn
		btn.MouseButton1Click:Connect(function()
			self._selectedId = recipeInfo.id
			self:_refreshPreview()
		end)
	end
	if #self._recipes > 0 then
		self._selectedId = self._recipes[1].id
		self:_refreshPreview()
	end
end

return CraftingController
