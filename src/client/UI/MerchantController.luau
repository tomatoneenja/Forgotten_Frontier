--!strict
--[[
	NPC merchant shop UI. Buy prices from server catalog only.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Theme = require(script.Parent.Theme)

local MerchantController = {}
MerchantController.__index = MerchantController

function MerchantController.new(life: any, deps: { hud: any }?)
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.MerchantAction) :: RemoteEvent
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Merchant"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 80
	gui.Enabled = false
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local panel = Instance.new("Frame")
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.Size = UDim2.new(0.92, 0, 0.86, 0)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	local panelSize = Instance.new("UISizeConstraint")
	panelSize.MaxSize = Vector2.new(420, 420)
	panelSize.MinSize = Vector2.new(260, 220)
	panelSize.Parent = panel
	panel.BackgroundColor3 = Theme.Bg
	panel.BorderSizePixel = 0
	panel.Parent = gui
	local panelCorner = Instance.new("UICorner")
	panelCorner.CornerRadius = UDim.new(0, 12)
	panelCorner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -60, 0, 32)
	title.Position = UDim2.fromOffset(12, 10)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 20
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Merchant"
	title.Parent = panel

	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.fromOffset(36, 36)
	closeBtn.Position = UDim2.new(1, -44, 0, 8)
	closeBtn.BackgroundColor3 = Theme.Panel
	closeBtn.TextColor3 = Theme.Ivory
	closeBtn.Font = Theme.FontTitle
	closeBtn.TextSize = 18
	closeBtn.Text = "X"
	closeBtn.Parent = panel
	local closeCorner = Instance.new("UICorner")
	closeCorner.CornerRadius = UDim.new(0, 8)
	closeCorner.Parent = closeBtn

	local list = Instance.new("ScrollingFrame")
	list.Size = UDim2.new(1, -24, 1, -70)
	list.Position = UDim2.fromOffset(12, 52)
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 6
	list.CanvasSize = UDim2.new(0, 0, 0, 0)
	list.Parent = panel
	local listLayout = Instance.new("UIListLayout")
	listLayout.Padding = UDim.new(0, 6)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Parent = list

	local self = setmetatable({
		_gui = gui,
		_title = title,
		_list = list,
		_layout = listLayout,
		_action = actionRemote,
		_hud = if deps then deps.hud else nil,
		_merchantId = nil :: string?,
		_interactId = nil :: string?,
	}, MerchantController)

	life:Connect(closeBtn.MouseButton1Click, function()
		gui.Enabled = false
	end)
	life:Connect(listLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
		list.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 8)
	end)

	return self
end

function MerchantController:Open(catalog: any, interactId: string?)
	if typeof(catalog) ~= "table" then
		return
	end
	self._merchantId = catalog.merchantId
	self._interactId = interactId
	self._title.Text = tostring(catalog.displayName or "Merchant")
	for _, child in ipairs(self._list:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	local stock = catalog.stock
	if typeof(stock) == "table" then
		for i, entry in ipairs(stock) do
			local btn = Instance.new("TextButton")
			btn.LayoutOrder = i
			btn.Size = UDim2.new(1, -4, 0, 44)
			btn.BackgroundColor3 = Theme.Panel
			btn.TextColor3 = Theme.Ivory
			btn.Font = Theme.Font
			btn.TextSize = 14
			btn.TextXAlignment = Enum.TextXAlignment.Left
			btn.Text = string.format(
				"  %s  ·  %d coin  [%s]",
				tostring(entry.displayName or entry.definitionId),
				tonumber(entry.buyPrice) or 0,
				tostring(entry.rarity or "")
			)
			btn.Parent = self._list
			local c = Instance.new("UICorner")
			c.CornerRadius = UDim.new(0, 6)
			c.Parent = btn
			local defId = entry.definitionId
			btn.MouseButton1Click:Connect(function()
				if typeof(self._merchantId) ~= "string" or typeof(defId) ~= "string" then
					return
				end
				self._action:FireServer({
					action = "Buy",
					merchantId = self._merchantId,
					definitionId = defId,
					quantity = 1,
					interactId = self._interactId,
					clientToken = HttpService:GenerateGUID(false),
				})
			end)
		end
	end
	local hint = Instance.new("TextLabel")
	hint.LayoutOrder = 999
	hint.Size = UDim2.new(1, -4, 0, 36)
	hint.BackgroundTransparency = 1
	hint.Font = Theme.Font
	hint.TextSize = 12
	hint.TextColor3 = Theme.Muted
	hint.TextWrapped = true
	hint.Text = "Click a row to buy ×1. Sell junk from Bag (B) → Sell."
	hint.Parent = self._list

	self._gui.Enabled = true
end

return MerchantController
