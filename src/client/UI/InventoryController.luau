--!strict

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local Types = require(ReplicatedStorage.Shared.Types)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local ItemIcons = require(ReplicatedStorage.Shared.definitions.ItemIcons)
local EquipmentSlots = require(ReplicatedStorage.Shared.definitions.EquipmentSlots)

type InventorySnapshot = Types.InventorySnapshot
type ItemInstance = Types.ItemInstance

local InventoryController = {}
InventoryController.__index = InventoryController

function InventoryController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.InventoryAction) :: RemoteEvent
	local snapshotRemote = remotes:WaitForChild(RemoteNames.InventorySnapshot) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Inventory"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 80
	gui.Enabled = false
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.new(0.9, 0, 0.7, 0)
	panel.Position = UDim2.new(0.05, 0, 0.18, 0)
	panel.BackgroundColor3 = Theme.Panel
	panel.BorderSizePixel = 0
	panel.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -24, 0, 32)
	title.Position = UDim2.new(0, 12, 0, 8)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 20
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Inventory"
	title.Parent = panel

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0, 36, 0, 28)
	closeBtn.Position = UDim2.new(1, -48, 0, 10)
	closeBtn.BackgroundColor3 = Theme.Bg
	closeBtn.TextColor3 = Theme.Ivory
	closeBtn.Font = Theme.Font
	closeBtn.TextSize = 16
	closeBtn.Text = "X"
	closeBtn.Parent = panel
	local closeCorner = Instance.new("UICorner")
	closeCorner.CornerRadius = UDim.new(0, 6)
	closeCorner.Parent = closeBtn

	local grid = Instance.new("ScrollingFrame")
	grid.Name = "Grid"
	grid.Size = UDim2.new(0.62, -18, 1, -56)
	grid.Position = UDim2.new(0, 12, 0, 48)
	grid.BackgroundColor3 = Theme.Bg
	grid.BorderSizePixel = 0
	grid.ScrollBarThickness = 6
	grid.CanvasSize = UDim2.new(0, 0, 0, 0)
	grid.Parent = panel
	local gridCorner = Instance.new("UICorner")
	gridCorner.CornerRadius = UDim.new(0, 8)
	gridCorner.Parent = grid
	local layout = Instance.new("UIGridLayout")
	layout.CellSize = UDim2.new(0, 88, 0, 88)
	layout.CellPadding = UDim2.new(0, 8, 0, 8)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = grid
	local gridPad = Instance.new("UIPadding")
	gridPad.PaddingTop = UDim.new(0, 8)
	gridPad.PaddingLeft = UDim.new(0, 8)
	gridPad.Parent = grid

	local side = Instance.new("Frame")
	side.Name = "Side"
	side.Size = UDim2.new(0.36, -12, 1, -56)
	side.Position = UDim2.new(0.64, 0, 0, 48)
	side.BackgroundColor3 = Theme.Bg
	side.BorderSizePixel = 0
	side.Parent = panel
	local sideCorner = Instance.new("UICorner")
	sideCorner.CornerRadius = UDim.new(0, 8)
	sideCorner.Parent = side

	local tooltip = Instance.new("TextLabel")
	tooltip.Name = "Tooltip"
	tooltip.Size = UDim2.new(1, -16, 0, 120)
	tooltip.Position = UDim2.new(0, 8, 0, 8)
	tooltip.BackgroundTransparency = 1
	tooltip.Font = Theme.Font
	tooltip.TextSize = 14
	tooltip.TextColor3 = Theme.Ivory
	tooltip.TextWrapped = true
	tooltip.TextXAlignment = Enum.TextXAlignment.Left
	tooltip.TextYAlignment = Enum.TextYAlignment.Top
	tooltip.Text = "Select an item"
	tooltip.Parent = side

	local function makeSideBtn(y: number, text: string, color: Color3, textColor: Color3): TextButton
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -16, 0, 28)
		btn.Position = UDim2.new(0, 8, 0, y)
		btn.BackgroundColor3 = color
		btn.TextColor3 = textColor
		btn.Font = Theme.FontTitle
		btn.TextSize = 14
		btn.Text = text
		btn.Visible = false
		btn.Parent = side
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = btn
		return btn
	end

	local equipBtn = makeSideBtn(118, "Equip", Theme.Teal, Theme.Bg)
	local unequipBtn = makeSideBtn(150, "Unequip", Theme.Gold, Theme.Bg)
	local hotbarBtn = makeSideBtn(182, "Add to Hotbar", Theme.Panel, Theme.Ivory)
	local enhanceBtn = makeSideBtn(214, "Enhance", Color3.fromRGB(90, 70, 140), Theme.Ivory)
	local sellBtn = makeSideBtn(246, "Sell", Theme.Good, Theme.Ivory)
	local dismantleBtn = makeSideBtn(278, "Dismantle", Theme.Danger, Theme.Ivory)
	local useBtn = makeSideBtn(310, "Use", Theme.Teal, Theme.Bg)

	local statsLabel = Instance.new("TextLabel")
	statsLabel.Size = UDim2.new(1, -16, 0, 72)
	statsLabel.Position = UDim2.new(0, 8, 1, -80)
	statsLabel.BackgroundTransparency = 1
	statsLabel.Font = Theme.Font
	statsLabel.TextSize = 13
	statsLabel.TextColor3 = Theme.Muted
	statsLabel.TextXAlignment = Enum.TextXAlignment.Left
	statsLabel.TextYAlignment = Enum.TextYAlignment.Top
	statsLabel.TextWrapped = true
	statsLabel.Text = ""
	statsLabel.Parent = side

	local chrome = Instance.new("ScreenGui")
	chrome.Name = "FF_InventoryChrome"
	chrome.ResetOnSpawn = false
	HudLayout.prepareGui(chrome)
	chrome.DisplayOrder = 60
	chrome.Parent = playerGui
	life:GiveInstance(chrome)

	local openBtn = Instance.new("TextButton")
	openBtn.Name = "OpenInventory"
	openBtn.Size = UDim2.new(0, 110, 0, 40)
	openBtn.Position = UDim2.new(1, -122, 1, -110)
	openBtn.BackgroundColor3 = Theme.Panel
	openBtn.TextColor3 = Theme.Ivory
	openBtn.Font = Theme.Font
	openBtn.TextSize = 15
	openBtn.Text = "Bag (B)"
	openBtn.Parent = chrome
	local openCorner = Instance.new("UICorner")
	openCorner.CornerRadius = UDim.new(0, 8)
	openCorner.Parent = openBtn

	local function applyChromeLayout()
		if HudLayout.isCompact() then
			openBtn.Size = UDim2.new(0, 72, 0, 32)
			openBtn.Position = UDim2.new(1, -140, 1, -70)
			openBtn.TextSize = 12
			openBtn.Text = "Bag"
		else
			openBtn.Size = UDim2.new(0, 110, 0, 40)
			openBtn.Position = UDim2.new(1, -122, 1, -110)
			openBtn.TextSize = 15
			openBtn.Text = "Bag (B)"
		end
	end
	HudLayout.bind(life, applyChromeLayout)

	local self = setmetatable({
		_gui = gui,
		_grid = grid,
		_layout = layout,
		_tooltip = tooltip,
		_equipBtn = equipBtn,
		_unequipBtn = unequipBtn,
		_hotbarBtn = hotbarBtn,
		_enhanceBtn = enhanceBtn,
		_sellBtn = sellBtn,
		_dismantleBtn = dismantleBtn,
		_useBtn = useBtn,
		_statsLabel = statsLabel,
		_actionRemote = actionRemote,
		_snapshot = nil :: InventorySnapshot?,
		_selected = nil :: ItemInstance?,
	}, InventoryController)

	local function toggle()
		gui.Enabled = not gui.Enabled
	end

	life:Connect(closeBtn.MouseButton1Click, function()
		gui.Enabled = false
	end)
	life:Connect(openBtn.MouseButton1Click, toggle)
	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode.B or input.KeyCode == Enum.KeyCode.ButtonY then
			toggle()
		end
	end)

	life:Connect(equipBtn.MouseButton1Click, function()
		if self._selected then
			actionRemote:FireServer({
				action = "Equip",
				instanceId = self._selected.instanceId,
				clientToken = HttpService:GenerateGUID(false),
			})
		end
	end)
	life:Connect(unequipBtn.MouseButton1Click, function()
		if self._selected then
			local def = Items.get(self._selected.definitionId)
			if def and def.equipSlot then
				actionRemote:FireServer({
					action = "Unequip",
					slot = def.equipSlot,
					clientToken = HttpService:GenerateGUID(false),
				})
			end
		end
	end)
	life:Connect(hotbarBtn.MouseButton1Click, function()
		if self._selected then
			actionRemote:FireServer({
				action = "HotbarAddSelected",
				instanceId = self._selected.instanceId,
				clientToken = HttpService:GenerateGUID(false),
			})
		end
	end)
	life:Connect(enhanceBtn.MouseButton1Click, function()
		if self._selected then
			actionRemote:FireServer({
				action = "Enhance",
				instanceId = self._selected.instanceId,
				clientToken = HttpService:GenerateGUID(false),
			})
		end
	end)
	life:Connect(sellBtn.MouseButton1Click, function()
		if self._selected then
			actionRemote:FireServer({
				action = "Sell",
				instanceId = self._selected.instanceId,
				clientToken = HttpService:GenerateGUID(false),
			})
		end
	end)
	life:Connect(dismantleBtn.MouseButton1Click, function()
		if self._selected then
			actionRemote:FireServer({
				action = "Dismantle",
				instanceId = self._selected.instanceId,
				clientToken = HttpService:GenerateGUID(false),
			})
		end
	end)
	life:Connect(useBtn.MouseButton1Click, function()
		if self._selected then
			actionRemote:FireServer({
				action = "Use",
				instanceId = self._selected.instanceId,
				clientToken = HttpService:GenerateGUID(false),
			})
		end
	end)

	life:Connect(snapshotRemote.OnClientEvent, function(snapshot: InventorySnapshot)
		self:ApplySnapshot(snapshot)
	end)

	life:Connect(layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
		grid.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 16)
	end)

	return self
end

function InventoryController:_isEquipped(instanceId: string): boolean
	local snapshot = self._snapshot
	if snapshot == nil then
		return false
	end
	for _, equippedId in pairs(snapshot.equipment) do
		if equippedId == instanceId then
			return true
		end
	end
	return false
end

function InventoryController:_select(item: ItemInstance)
	self._selected = item
	local def = Items.get(item.definitionId)
	if def == nil then
		self._tooltip.Text = "Unknown item"
		self._equipBtn.Visible = false
		self._unequipBtn.Visible = false
		self._hotbarBtn.Visible = false
		self._enhanceBtn.Visible = false
		self._sellBtn.Visible = false
		self._dismantleBtn.Visible = false
		self._useBtn.Visible = false
		return
	end
	local enh = math.floor(item.enhancementLevel or 0)
	local lines = {
		def.displayName .. (if enh > 0 then string.format(" +%d", enh) else ""),
		def.rarity .. " · " .. def.category,
		def.description,
		string.format("x%d", item.quantity),
	}
	if def.equipSlot then
		table.insert(lines, "Slot: " .. def.equipSlot)
		table.insert(lines, string.format("Enhance +%d (costs coin)", enh))
	end
	if def.sellable then
		table.insert(lines, string.format("Sell: %d coin", (def.sellValue or 1) * item.quantity))
	end
	if def.dismantleEligible then
		table.insert(lines, "Dismantle → copper ingot")
	end
	self._tooltip.Text = table.concat(lines, "\n")
	local equipped = self:_isEquipped(item.instanceId)
	self._equipBtn.Visible = def.equipSlot ~= nil and not equipped
	self._unequipBtn.Visible = equipped
	self._hotbarBtn.Visible = def.equipSlot ~= nil
	self._enhanceBtn.Visible = def.equipSlot ~= nil
	self._sellBtn.Visible = def.sellable == true and not equipped
	self._dismantleBtn.Visible = def.dismantleEligible == true and not equipped
	self._useBtn.Visible = def.category == "Consumable"
end


function InventoryController:ApplySnapshot(snapshot: InventorySnapshot)
	if typeof(snapshot) ~= "table" then
		return
	end
	self._snapshot = snapshot
	for _, child in ipairs(self._grid:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end

	for index, item in ipairs(snapshot.items) do
		local def = Items.get(item.definitionId)
		local btn = Instance.new("TextButton")
		btn.Name = item.instanceId
		btn.LayoutOrder = index
		btn.BackgroundColor3 = Theme.Panel
		btn.TextColor3 = Theme.Ivory
		btn.Font = Theme.Font
		btn.TextSize = 12
		btn.TextWrapped = true
		local name = if def then def.displayName else item.definitionId
		local equippedMark = if self:_isEquipped(item.instanceId) then "★ " else ""
		btn.Text = string.format("%s%s\nx%d", equippedMark, name, item.quantity)
		btn.TextYAlignment = Enum.TextYAlignment.Bottom
		local iconId = if def then ItemIcons.get(def.iconKey) else nil
		if iconId then
			local icon = Instance.new("ImageLabel")
			icon.Name = "Icon"
			icon.BackgroundTransparency = 1
			icon.Size = UDim2.new(0, 40, 0, 40)
			icon.Position = UDim2.new(0.5, -20, 0, 4)
			icon.Image = iconId
			icon.Parent = btn
		end
		btn.Parent = self._grid
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 6)
		c.Parent = btn
		btn.MouseButton1Click:Connect(function()
			self:_select(item)
		end)
	end

	local stats = snapshot.derivedStats or {}
	local parts = { "Equipped stats:" }
	for k, v in pairs(stats) do
		table.insert(parts, string.format("%s +%s", k, tostring(v)))
	end
	if #parts == 1 then
		table.insert(parts, "(none)")
	end
	local tool = snapshot.equipment[EquipmentSlots.Tool]
	local weapon1 = snapshot.equipment[EquipmentSlots.Weapon1]
	local weapon2 = snapshot.equipment[EquipmentSlots.Weapon2]
	local accessory = snapshot.equipment[EquipmentSlots.Accessory1]
	table.insert(parts, "")
	table.insert(parts, string.format("Slots %d/%d", #snapshot.items, snapshot.capacity))
	table.insert(parts, "Holding: " .. tostring(snapshot.heldFocus or "?"))
	table.insert(parts, "Weapon: " .. tostring(snapshot.activeWeaponName or "none"))
	table.insert(parts, "Tool: " .. tostring(snapshot.activeToolName or (if tool then "set" else "none")))
	table.insert(parts, "W1/W2: " .. (if weapon1 then "set" else "-") .. "/" .. (if weapon2 then "set" else "-"))
	table.insert(parts, "Accessory: " .. (if accessory then "set" else "empty"))
	table.insert(parts, "Tip: Add tools/sword to hotbar · keys 1–6")
	self._statsLabel.Text = table.concat(parts, "\n")


	if self._selected then
		local still = false
		for _, item in ipairs(snapshot.items) do
			if item.instanceId == self._selected.instanceId then
				self:_select(item)
				still = true
				break
			end
		end
		if not still then
			self._selected = nil
			self._tooltip.Text = "Select an item"
			self._equipBtn.Visible = false
			self._unequipBtn.Visible = false
			self._hotbarBtn.Visible = false
			self._enhanceBtn.Visible = false
			self._sellBtn.Visible = false
			self._dismantleBtn.Visible = false
			self._useBtn.Visible = false
		end
	end
end


return InventoryController
