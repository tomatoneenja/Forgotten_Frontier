--!strict
--[[
	Development-only debug overlay. Permission-gated via FeatureFlags + Environment.
	No admin commands that grant currency/XP/items.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FeatureFlags = require(ReplicatedStorage.Shared.FeatureFlags)
local Environment = require(ReplicatedStorage.Shared.Environment)
local Logger = require(ReplicatedStorage.Shared.Logger)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Lifecycle = require(ReplicatedStorage.Shared.utilities.Lifecycle)
local Result = require(ReplicatedStorage.Shared.Result)
local HudLayout = require(script.Parent.Parent.UI.HudLayout)

local SCOPE = "DebugPanel"

local DebugPanel = {}

function DebugPanel.tryStart(): (() -> ())?
	if not FeatureFlags.isEnabled("DEBUG_PANEL") then
		return nil
	end
	if not Environment.allowsDebugTools() then
		return nil
	end

	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local life = Lifecycle.new("DebugPanel")

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_DebugPanel"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 1200
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local frame = Instance.new("Frame")
	frame.Name = "Panel"
	frame.Size = UDim2.fromOffset(280, 96)
	frame.Position = UDim2.new(1, -292, 1, -108)
	frame.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
	frame.BackgroundTransparency = 0.15
	frame.BorderSizePixel = 0
	frame.Parent = gui

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -12, 0, 24)
	title.Position = UDim2.fromOffset(6, 4)
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold
	title.TextSize = 14
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextColor3 = Color3.fromRGB(220, 230, 245)
	title.Text = "FF Debug (dev only)"
	title.Parent = frame

	local status = Instance.new("TextLabel")
	status.Name = "Status"
	status.Size = UDim2.new(1, -12, 0, 20)
	status.Position = UDim2.fromOffset(6, 28)
	status.BackgroundTransparency = 1
	status.Font = Enum.Font.Gotham
	status.TextSize = 12
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.TextColor3 = Color3.fromRGB(180, 200, 220)
	status.Text = "Idle"
	status.Parent = frame

	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, -12, 0, 28)
	button.Position = UDim2.fromOffset(6, 56)
	button.BackgroundColor3 = Color3.fromRGB(36, 70, 88)
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamMedium
	button.TextSize = 13
	button.TextColor3 = Color3.fromRGB(235, 245, 255)
	button.Text = "Ping DebugEcho"
	button.Parent = frame

	local function applyLayout()
		if HudLayout.isCompact() then
			frame.Visible = false
		else
			frame.Visible = true
			frame.Size = UDim2.fromOffset(280, 96)
			frame.Position = UDim2.new(1, -292, 1, -108)
		end
	end
	HudLayout.bind(life, applyLayout)

	life:Connect(button.MouseButton1Click, function()
		status.Text = "Sending…"
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		local echo = remotes and remotes:FindFirstChild(RemoteNames.DebugEcho)
		if echo == nil or not echo:IsA("RemoteFunction") then
			status.Text = "DebugEcho missing"
			return
		end
		local ok, response = pcall(function()
			return (echo :: RemoteFunction):InvokeServer({
				nonce = "ui-" .. tostring(math.floor(os.clock() * 1000) % 100000),
				clientTick = os.clock(),
			})
		end)
		if not ok then
			status.Text = "Invoke failed"
			Logger.warn(SCOPE, "InvokeServer error")
			return
		end
		if typeof(response) ~= "table" then
			status.Text = "Bad response"
			return
		end
		if response.ok == true then
			status.Text = "Echo OK"
		else
			status.Text = tostring(response.code or Result.Codes.INTERNAL)
		end
	end)

	Logger.info(SCOPE, "Debug panel started")
	return function()
		life:Cleanup()
	end
end

return DebugPanel
