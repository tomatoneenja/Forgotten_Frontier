--!strict
--[[
	Six-slot hotbar for tools and weapons. Keys 1–6 / click slots to draw.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage.Shared.Config)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)

local HotbarController = {}
HotbarController.__index = HotbarController

local SLOT_KEYS = {
	Enum.KeyCode.One,
	Enum.KeyCode.Two,
	Enum.KeyCode.Three,
	Enum.KeyCode.Four,
	Enum.KeyCode.Five,
	Enum.KeyCode.Six,
}

function HotbarController.new(life: any)
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.InventoryAction) :: RemoteEvent
	local snapshotRemote = remotes:WaitForChild(RemoteNames.InventorySnapshot) :: RemoteEvent
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Hotbar"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 55
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local bar = Instance.new("Frame")
	bar.Name = "Bar"
	bar.AnchorPoint = Vector2.new(0.5, 1)
	bar.Size = UDim2.fromOffset(Config.HOTBAR_SIZE * 58 + 12, 70)
	bar.Position = UDim2.new(0.5, 0, 1, -18)
	bar.BackgroundColor3 = Theme.Bg
	bar.BackgroundTransparency = 0.25
	bar.BorderSizePixel = 0
	bar.Parent = gui
	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(0, 10)
	barCorner.Parent = bar
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingRight = UDim.new(0, 6)
	pad.PaddingTop = UDim.new(0, 6)
	pad.PaddingBottom = UDim.new(0, 6)
	pad.Parent = bar
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.Padding = UDim.new(0, 6)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = bar

	local slots: { TextButton } = {}
	for i = 1, Config.HOTBAR_SIZE do
		local btn = Instance.new("TextButton")
		btn.Name = "Slot" .. tostring(i)
		btn.LayoutOrder = i
		btn.Size = UDim2.fromOffset(52, 52)
		btn.BackgroundColor3 = Theme.Panel
		btn.TextColor3 = Theme.Ivory
		btn.Font = Theme.Font
		btn.TextSize = 11
		btn.TextWrapped = true
		btn.Text = tostring(i)
		btn.AutoButtonColor = true
		btn.Parent = bar
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = btn
		local stroke = Instance.new("UIStroke")
		stroke.Name = "ActiveStroke"
		stroke.Thickness = 2
		stroke.Color = Theme.Gold
		stroke.Transparency = 1
		stroke.Parent = btn
		local keyTag = Instance.new("TextLabel")
		keyTag.Name = "Key"
		keyTag.Size = UDim2.fromOffset(14, 14)
		keyTag.Position = UDim2.fromOffset(3, 2)
		keyTag.BackgroundTransparency = 1
		keyTag.Font = Theme.FontTitle
		keyTag.TextSize = 11
		keyTag.TextColor3 = Theme.Muted
		keyTag.Text = tostring(i)
		keyTag.Parent = btn
		slots[i] = btn
	end

	local self = setmetatable({
		_action = actionRemote,
		_slots = slots,
		_heldFocus = "Weapon" :: string,
		_activeIndex = 1,
	}, HotbarController)

	local function activate(index: number)
		actionRemote:FireServer({
			action = "ActivateHotbar",
			slotIndex = index,
			clientToken = HttpService:GenerateGUID(false),
		})
	end

	for i, btn in ipairs(slots) do
		life:Connect(btn.MouseButton1Click, function()
			activate(i)
		end)
	end

	local function applyLayout()
		if HudLayout.isCompact() then
			bar.Size = UDim2.fromOffset(Config.HOTBAR_SIZE * 50 + 12, 56)
			bar.Position = UDim2.new(0.5, 0, 1, -8)
			for _, btn in ipairs(slots) do
				btn.Size = UDim2.fromOffset(44, 44)
			end
		else
			bar.Size = UDim2.fromOffset(Config.HOTBAR_SIZE * 58 + 12, 70)
			bar.Position = UDim2.new(0.5, 0, 1, -18)
			for _, btn in ipairs(slots) do
				btn.Size = UDim2.fromOffset(52, 52)
			end
		end
	end
	HudLayout.bind(life, applyLayout)

	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		for i, key in ipairs(SLOT_KEYS) do
			if input.KeyCode == key then
				activate(i)
				return
			end
		end
	end)

	life:Connect(snapshotRemote.OnClientEvent, function(snapshot: any)
		self:ApplySnapshot(snapshot)
	end)

	return self
end

function HotbarController:GetHeldFocus(): string
	return self._heldFocus
end

function HotbarController:ApplySnapshot(snapshot: any)
	if typeof(snapshot) ~= "table" then
		return
	end
	self._heldFocus = if typeof(snapshot.heldFocus) == "string" then snapshot.heldFocus else "Weapon"
	local active = snapshot.activeHotbarIndex
	if typeof(active) == "number" then
		self._activeIndex = math.clamp(math.floor(active), 1, Config.HOTBAR_SIZE)
	end
	local labels = snapshot.hotbarLabels
	for i = 1, Config.HOTBAR_SIZE do
		local btn = self._slots[i]
		local label: string? = nil
		if typeof(labels) == "table" then
			local raw = labels[i]
			if typeof(raw) == "string" and raw ~= "" then
				label = raw
			end
		end
		btn.Text = if label then label else ""
		local stroke = btn:FindFirstChild("ActiveStroke")
		if stroke and stroke:IsA("UIStroke") then
			stroke.Transparency = if i == self._activeIndex then 0 else 1
		end
		btn.BackgroundColor3 = if i == self._activeIndex then Color3.fromRGB(40, 52, 70) else Theme.Panel
	end
end

return HotbarController
