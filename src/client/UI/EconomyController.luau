--!strict
--[[
	Minimal storage, marketplace, and trade panels for Prompt 1 testing.
	Prompt 3 restyles these screens.
]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Theme = require(script.Parent.Theme)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local EconomyController = {}
EconomyController.__index = EconomyController

local function token(): string
	return HttpService:GenerateGUID(false)
end

local function panel(gui: ScreenGui, name: string): Frame
	local frame = Instance.new("Frame")
	frame.Name = name
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Size = UDim2.new(0.9, 0, 0.8, 0)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.BackgroundColor3 = Theme.Panel
	frame.Visible = false
	frame.Parent = gui
	local constraint = Instance.new("UISizeConstraint")
	constraint.MaxSize = Vector2.new(520, 420)
	constraint.MinSize = Vector2.new(280, 240)
	constraint.Parent = frame
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 12)
	corner.Parent = frame
	return frame
end

function EconomyController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local storageAction = remotes:WaitForChild(RemoteNames.StorageAction) :: RemoteEvent
	local storageUpdate = remotes:WaitForChild(RemoteNames.StorageUpdate) :: RemoteEvent
	local marketAction = remotes:WaitForChild(RemoteNames.MarketplaceAction) :: RemoteEvent
	local marketUpdate = remotes:WaitForChild(RemoteNames.MarketplaceUpdate) :: RemoteEvent
	local tradeAction = remotes:WaitForChild(RemoteNames.TradeAction) :: RemoteEvent
	local tradeUpdate = remotes:WaitForChild(RemoteNames.TradeUpdate) :: RemoteEvent
	local inventorySnapshot = remotes:WaitForChild(RemoteNames.InventorySnapshot) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Economy"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 85
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local storagePanel = panel(gui, "Storage")
	local marketPanel = panel(gui, "Marketplace")
	local tradePanel = panel(gui, "Trade")

	local function title(parent: Frame, text: string)
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -48, 0, 28)
		label.Position = UDim2.fromOffset(12, 8)
		label.BackgroundTransparency = 1
		label.Font = Theme.FontTitle
		label.TextSize = 18
		label.TextColor3 = Theme.Gold
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = text
		label.Parent = parent
		return label
	end
	title(storagePanel, "Storage [PH]")
	title(marketPanel, "Marketplace [PH]")
	local tradeTitle = title(tradePanel, "Trade [PH]")

	local function closeBtn(parent: Frame)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.fromOffset(32, 32)
		btn.Position = UDim2.new(1, -40, 0, 8)
		btn.BackgroundColor3 = Theme.Bg
		btn.TextColor3 = Theme.Ivory
		btn.Text = "X"
		btn.Parent = parent
		btn.MouseButton1Click:Connect(function()
			parent.Visible = false
		end)
	end
	closeBtn(storagePanel)
	closeBtn(marketPanel)
	closeBtn(tradePanel)

	local storageList = Instance.new("TextLabel")
	storageList.Size = UDim2.new(1, -24, 1, -88)
	storageList.Position = UDim2.fromOffset(12, 44)
	storageList.BackgroundTransparency = 1
	storageList.Font = Theme.Font
	storageList.TextSize = 14
	storageList.TextColor3 = Theme.Ivory
	storageList.TextXAlignment = Enum.TextXAlignment.Left
	storageList.TextYAlignment = Enum.TextYAlignment.Top
	storageList.TextWrapped = true
	storageList.Text = "Deposit from inventory instance ids via Withdraw/Deposit after selecting."
	storageList.Parent = storagePanel

	local marketList = storageList:Clone()
	marketList.Parent = marketPanel
	local tradeBody = storageList:Clone()
	tradeBody.Parent = tradePanel

	local lastInventory: any = nil
	local lastStorage: any = nil
	local lastMarket: any = nil

	local depositBtn = Instance.new("TextButton")
	depositBtn.Size = UDim2.new(0.45, 0, 0, 32)
	depositBtn.Position = UDim2.new(0.03, 0, 1, -40)
	depositBtn.BackgroundColor3 = Theme.Teal
	depositBtn.Text = "Deposit first bag item"
	depositBtn.TextColor3 = Theme.Bg
	depositBtn.Font = Theme.FontTitle
	depositBtn.Parent = storagePanel
	depositBtn.MouseButton1Click:Connect(function()
		if lastInventory and lastInventory.items and lastInventory.items[1] then
			storageAction:FireServer({
				action = "Deposit",
				instanceId = lastInventory.items[1].instanceId,
				quantity = lastInventory.items[1].quantity,
			})
		end
	end)
	local withdrawBtn = depositBtn:Clone()
	withdrawBtn.Position = UDim2.new(0.52, 0, 1, -40)
	withdrawBtn.Text = "Withdraw first stored"
	withdrawBtn.Parent = storagePanel
	withdrawBtn.MouseButton1Click:Connect(function()
		if lastStorage and lastStorage.items and lastStorage.items[1] then
			storageAction:FireServer({
				action = "Withdraw",
				instanceId = lastStorage.items[1].instanceId,
				quantity = lastStorage.items[1].quantity,
			})
		end
	end)

	local listBtn = depositBtn:Clone()
	listBtn.Text = "List first bag item for 10"
	listBtn.Parent = marketPanel
	listBtn.MouseButton1Click:Connect(function()
		if lastInventory and lastInventory.items and lastInventory.items[1] then
			marketAction:FireServer({
				action = "List",
				instanceId = lastInventory.items[1].instanceId,
				quantity = 1,
				price = 10,
			})
		end
	end)
	local buyBtn = withdrawBtn:Clone()
	buyBtn.Text = "Buy first listing"
	buyBtn.Parent = marketPanel
	buyBtn.MouseButton1Click:Connect(function()
		if lastMarket and lastMarket.listings and lastMarket.listings[1] then
			marketAction:FireServer({
				action = "Buy",
				listingId = lastMarket.listings[1].listingId,
				quantity = 1,
				confirmed = true,
			})
		end
	end)
	local cancelBtn = Instance.new("TextButton")
	cancelBtn.Size = UDim2.new(0.9, 0, 0, 28)
	cancelBtn.Position = UDim2.new(0.05, 0, 1, -76)
	cancelBtn.BackgroundColor3 = Theme.Gold
	cancelBtn.TextColor3 = Theme.Bg
	cancelBtn.Text = "Cancel own first listing / Claim proceeds"
	cancelBtn.Parent = marketPanel
	cancelBtn.MouseButton1Click:Connect(function()
		if lastMarket and lastMarket.listings then
			for _, listing in ipairs(lastMarket.listings) do
				if listing.sellerName == player.DisplayName then
					marketAction:FireServer({ action = "Cancel", listingId = listing.listingId })
					return
				end
			end
		end
		marketAction:FireServer({ action = "Claim" })
	end)

	local confirmTrade = depositBtn:Clone()
	confirmTrade.Text = "Confirm trade"
	confirmTrade.Parent = tradePanel
	confirmTrade.MouseButton1Click:Connect(function()
		tradeAction:FireServer({ action = "Confirm" })
	end)
	local cancelTrade = withdrawBtn:Clone()
	cancelTrade.Text = "Cancel trade"
	cancelTrade.Parent = tradePanel
	cancelTrade.MouseButton1Click:Connect(function()
		tradeAction:FireServer({ action = "Cancel" })
		tradePanel.Visible = false
	end)
	local acceptTrade = Instance.new("TextButton")
	acceptTrade.Size = UDim2.new(0.45, 0, 0, 28)
	acceptTrade.Position = UDim2.new(0.03, 0, 1, -76)
	acceptTrade.BackgroundColor3 = Theme.Gold
	acceptTrade.TextColor3 = Theme.Bg
	acceptTrade.Text = "Accept request"
	acceptTrade.Parent = tradePanel
	acceptTrade.MouseButton1Click:Connect(function()
		tradeAction:FireServer({ action = "Accept" })
	end)
	local offerTrade = acceptTrade:Clone()
	offerTrade.Position = UDim2.new(0.52, 0, 1, -76)
	offerTrade.Text = "Offer first bag item"
	offerTrade.Parent = tradePanel
	offerTrade.MouseButton1Click:Connect(function()
		if lastInventory and lastInventory.items and lastInventory.items[1] then
			tradeAction:FireServer({
				action = "Offer",
				items = { { instanceId = lastInventory.items[1].instanceId, quantity = lastInventory.items[1].quantity } },
				coins = 0,
			})
		else
			tradeAction:FireServer({ action = "Offer", items = {}, coins = 0 })
		end
	end)

	life:Connect(inventorySnapshot.OnClientEvent, function(snapshot)
		lastInventory = snapshot
	end)
	life:Connect(storageUpdate.OnClientEvent, function(payload)
		lastStorage = payload
		storagePanel.Visible = true
		local lines = { string.format("Used %s / %s", tostring(payload.used), tostring(payload.capacity)) }
		for _, item in ipairs(payload.items or {}) do
			table.insert(lines, item.definitionId .. " x" .. tostring(item.quantity))
		end
		storageList.Text = table.concat(lines, "\n")
	end)
	life:Connect(marketUpdate.OnClientEvent, function(payload)
		lastMarket = payload
		marketPanel.Visible = true
		local lines = { "Pending coins: " .. tostring(payload.pendingPrimary or 0) }
		for _, listing in ipairs(payload.listings or {}) do
			table.insert(lines, string.format("%s x%d  %d  %s", listing.displayName, listing.quantity, listing.price, listing.sellerName))
		end
		marketList.Text = table.concat(lines, "\n")
	end)
	life:Connect(tradeUpdate.OnClientEvent, function(payload)
		tradePanel.Visible = payload.status ~= "closed"
		tradeTitle.Text = "Trade [PH] " .. tostring(payload.status)
		tradeBody.Text = "Accept, offer, then both sides confirm. Changing an offer clears confirms."
	end)

	local self = setmetatable({
		_storage = storagePanel,
		_market = marketPanel,
		_trade = tradePanel,
		_storageAction = storageAction,
		_marketAction = marketAction,
		_tradeAction = tradeAction,
	}, EconomyController)
	return self
end

function EconomyController:OpenStorage()
	self._storageAction:FireServer({ action = "Open" })
	self._storage.Visible = true
end

function EconomyController:OpenMarketplace()
	self._marketAction:FireServer({ action = "Browse" })
	self._market.Visible = true
end

function EconomyController:RequestTrade(targetUserId: number)
	self._tradeAction:FireServer({ action = "Request", targetUserId = targetUserId })
	self._trade.Visible = true
end

return EconomyController
