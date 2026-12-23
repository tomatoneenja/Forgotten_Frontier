--!strict
--[[
	Client entry point. Presentation only; never trust local reward/profile mutation.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")

local BootGuard = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("BootGuard"))
local Logger = require(ReplicatedStorage.Shared.Logger)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Types = require(ReplicatedStorage.Shared.Types)
local Lifecycle = require(ReplicatedStorage.Shared.utilities.Lifecycle)
local DebugPanel = require(script.Parent.Debug.DebugPanel)
local HudController = require(script.Parent.UI.HudController)
local InventoryController = require(script.Parent.UI.InventoryController)
local HotbarController = require(script.Parent.UI.HotbarController)
local CraftingController = require(script.Parent.UI.CraftingController)
local MerchantController = require(script.Parent.UI.MerchantController)
local InteractionController = require(script.Parent.UI.InteractionController)
local SkillsController = require(script.Parent.UI.SkillsController)
local CombatController = require(script.Parent.Controllers.CombatController)
local FishingController = require(script.Parent.Controllers.FishingController)
local WorldController = require(script.Parent.Controllers.WorldController)
local DungeonController = require(script.Parent.Controllers.DungeonController)
local QuestJournalController = require(script.Parent.UI.QuestJournalController)
local DialogueController = require(script.Parent.UI.DialogueController)
local PartyController = require(script.Parent.UI.PartyController)
local SocialController = require(script.Parent.UI.SocialController)
local EconomyController = require(script.Parent.UI.EconomyController)


type ProfileClientSnapshot = Types.ProfileClientSnapshot

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui

local function hideDefaultRobloxUi()
	-- CoreGui can reject SetCoreGuiEnabled until ready; retry briefly.
	task.spawn(function()
		local hideTypes = {
			Enum.CoreGuiType.Backpack,
			Enum.CoreGuiType.PlayerList,
			Enum.CoreGuiType.Health,
			Enum.CoreGuiType.EmotesMenu,
			Enum.CoreGuiType.Captures,
		}
		for _ = 1, 12 do
			local allOk = true
			for _, guiType in ipairs(hideTypes) do
				local ok = pcall(function()
					StarterGui:SetCoreGuiEnabled(guiType, false)
				end)
				if not ok then
					allOk = false
				end
			end
			-- Keep chat for Roblox safety / reporting pathways.
			pcall(function()
				StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
			end)
			if allOk then
				break
			end
			task.wait(0.5)
		end
	end)
end


local function createLoadGui(life: any): TextLabel
	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_LoadState"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 1000
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local label = Instance.new("TextLabel")
	label.Name = "Status"
	label.Size = UDim2.new(1, 0, 0, 40)
	label.Position = UDim2.new(0, 0, 0, 0)
	label.BackgroundTransparency = 0.35
	label.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
	label.BorderSizePixel = 0
	label.Font = Enum.Font.GothamMedium
	label.TextSize = 16
	label.TextColor3 = Color3.fromRGB(235, 240, 255)
	label.Text = "Loading profile…"
	label.Parent = gui

	return label
end

local function start()
	if not BootGuard.claim("ClientBootstrap") then
		Logger.error("ClientBootstrap", "Refusing double bootstrap")
		return
	end

	local life = Lifecycle.new("ClientBootstrap")
	Logger.info("ClientBootstrap", "Starting")
	hideDefaultRobloxUi()
	local statusLabel = createLoadGui(life)

	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local profileStatus = remotes:WaitForChild(RemoteNames.ProfileStatus) :: RemoteEvent

	local hud = HudController.new(life)
	local crafting = CraftingController.new(life, { hud = hud })
	local merchant = MerchantController.new(life, { hud = hud })
	local hotbar = HotbarController.new(life)
	InventoryController.new(life)
	local journal = QuestJournalController.new(life, { hud = hud })
	local dialogue = DialogueController.new(life, { quest = journal })
	local economy = EconomyController.new(life)
	InteractionController.new(life, { hud = hud, crafting = crafting, merchant = merchant, dialogue = dialogue, economy = economy })
	SkillsController.new(life)
	CombatController.new(life, { hotbar = hotbar })
	FishingController.new(life)
	WorldController.new(life)
	DungeonController.new(life)
	PartyController.new(life)
	SocialController.new(life, { economy = economy })

	life:Connect(profileStatus.OnClientEvent, function(snapshot: ProfileClientSnapshot)
		if typeof(snapshot) ~= "table" or typeof(snapshot.status) ~= "string" then
			statusLabel.Text = "Invalid profile status from server"
			Logger.warn("ClientBootstrap", "Rejected malformed ProfileStatus payload")
			return
		end

		if snapshot.status == "Loading" then
			statusLabel.Text = snapshot.message or "Loading profile…"
			statusLabel.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
			statusLabel.Parent.Enabled = true
		elseif snapshot.status == "Ready" then
			statusLabel.Text = ""
			statusLabel.Parent.Enabled = false
			hud:ApplySnapshot(snapshot)
			Logger.info("ClientBootstrap", "Profile Ready")
		elseif snapshot.status == "Failed" then
			statusLabel.Parent.Enabled = true
			statusLabel.Text = snapshot.message or "Profile load failed"
			statusLabel.BackgroundColor3 = Color3.fromRGB(80, 24, 24)
			Logger.error("ClientBootstrap", "Profile Failed: " .. tostring(snapshot.message))
		end
	end)

	DebugPanel.tryStart()
	Logger.info("ClientBootstrap", "Ready")
end

local ok, err = pcall(start)
if not ok then
	warn("[ForgottenFrontier] [ERROR] [ClientBootstrap] Fatal: " .. tostring(err))
end
