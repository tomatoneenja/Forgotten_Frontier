--!strict
--[[
	Dungeon ready-check, stage progress, and regional event banners. Presentation only.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Theme = require(script.Parent.Parent.UI.Theme)
local HudLayout = require(script.Parent.Parent.UI.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local DungeonController = {}
DungeonController.__index = DungeonController

function DungeonController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.DungeonAction) :: RemoteEvent
	local dungeonRemote = remotes:WaitForChild(RemoteNames.DungeonUpdate) :: RemoteEvent
	local eventRemote = remotes:WaitForChild(RemoteNames.EventUpdate) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_DungeonEvent"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 65
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local banner = Instance.new("TextLabel")
	banner.Name = "Banner"
	banner.Size = UDim2.new(0.7, 0, 0, 36)
	banner.Position = UDim2.new(0.15, 0, 0, 168)
	banner.BackgroundColor3 = Theme.Panel
	banner.BackgroundTransparency = 0.15
	banner.Font = Theme.Font
	banner.TextSize = 14
	banner.TextColor3 = Theme.Ivory
	banner.Text = ""
	banner.Visible = false
	banner.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = banner

	local confirm = Instance.new("TextButton")
	confirm.Name = "Confirm"
	confirm.Size = UDim2.new(0, 160, 0, 32)
	confirm.Position = UDim2.new(0.5, -168, 0, 208)
	confirm.BackgroundColor3 = Theme.Teal
	confirm.TextColor3 = Theme.Ivory
	confirm.Font = Theme.FontTitle
	confirm.TextSize = 14
	confirm.Text = "Confirm entry"
	confirm.Visible = false
	confirm.Parent = gui

	local startNow = Instance.new("TextButton")
	startNow.Name = "StartNow"
	startNow.Size = UDim2.new(0, 160, 0, 32)
	startNow.Position = UDim2.new(0.5, 8, 0, 208)
	startNow.BackgroundColor3 = Theme.Teal
	startNow.TextColor3 = Theme.Ivory
	startNow.Font = Theme.FontTitle
	startNow.TextSize = 14
	startNow.Text = "Enter now"
	startNow.Visible = false
	startNow.Parent = gui

	local abandon = Instance.new("TextButton")
	abandon.Name = "Abandon"
	abandon.Size = UDim2.new(0, 160, 0, 32)
	abandon.Position = UDim2.new(0.5, -80, 0, 208)
	abandon.BackgroundColor3 = Theme.Panel
	abandon.TextColor3 = Theme.Ivory
	abandon.Font = Theme.FontTitle
	abandon.TextSize = 14
	abandon.Text = "Abandon run"
	abandon.Visible = false
	abandon.Parent = gui

	life:Connect(confirm.MouseButton1Click, function()
		actionRemote:FireServer({ action = "Confirm" })
		confirm.Visible = false
	end)
	life:Connect(startNow.MouseButton1Click, function()
		actionRemote:FireServer({ action = "StartNow" })
		confirm.Visible = false
		startNow.Visible = false
	end)
	life:Connect(abandon.MouseButton1Click, function()
		actionRemote:FireServer({ action = "Abandon" })
		abandon.Visible = false
	end)

	life:Connect(dungeonRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.kind == "ReadyCheck" then
			banner.Visible = true
			banner.Text = tostring(payload.message or "Confirm dungeon entry")
			confirm.Visible = true
			startNow.Visible = payload.isInitiator == true
			abandon.Visible = false
		elseif payload.kind == "RunStart" or payload.kind == "Progress" or payload.kind == "BossPhase" or payload.kind == "RunEnd" then
			banner.Visible = payload.kind ~= "RunEnd"
			local objective = payload.objective or payload.message or ""
			local remaining = payload.remaining
			if typeof(remaining) == "number" then
				banner.Text = tostring(objective) .. "  Remaining: " .. tostring(remaining)
			else
				banner.Text = tostring(objective)
			end
			confirm.Visible = false
			startNow.Visible = false
			abandon.Visible = payload.kind ~= "RunEnd"
		end
	end)

	life:Connect(eventRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.kind == "EventAnnounce" or payload.kind == "EventStart" then
			banner.Visible = true
			banner.Text = tostring(payload.message or payload.displayName or "Regional event")
		elseif payload.kind == "EventEnd" then
			banner.Visible = true
			banner.Text = tostring(payload.message or "Event ended")
			task.delay(6, function()
				if banner.Text == tostring(payload.message or "Event ended") then
					banner.Visible = false
				end
			end)
		end
	end)
end

return DungeonController
