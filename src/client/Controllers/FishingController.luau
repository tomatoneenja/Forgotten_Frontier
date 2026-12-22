--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local FishingController = {}
FishingController.__index = FishingController

function FishingController.new(life: any)
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local action = remotes:WaitForChild(RemoteNames.FishingAction) :: RemoteEvent
	local toast = remotes:WaitForChild(RemoteNames.FeedbackToast) :: RemoteEvent

	local reelArmed = false
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Fishing"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 70
	gui.Enabled = false
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local reelBtn = Instance.new("TextButton")
	reelBtn.Size = UDim2.fromOffset(160, 56)
	reelBtn.Position = UDim2.new(0.5, -80, 0.65, 0)
	reelBtn.BackgroundColor3 = Color3.fromRGB(48, 120, 160)
	reelBtn.Text = "REEL!"
	reelBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	reelBtn.Font = Enum.Font.GothamBold
	reelBtn.TextSize = 22
	reelBtn.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = reelBtn

	local function reel()
		if not reelArmed then
			return
		end
		reelArmed = false
		gui.Enabled = false
		action:FireServer({ action = "Reel", clientToken = HttpService:GenerateGUID(false) })
	end

	life:Connect(reelBtn.MouseButton1Click, reel)
	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if reelArmed and (input.KeyCode == Enum.KeyCode.E or input.KeyCode == Enum.KeyCode.ButtonX or input.UserInputType == Enum.UserInputType.MouseButton1) then
			reel()
		end
	end)

	life:Connect(toast.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.kind == "FishBite" then
			reelArmed = true
			gui.Enabled = true
			local window = if typeof(payload.reelWindow) == "number" then payload.reelWindow else 1.8
			task.delay(window + 0.05, function()
				if reelArmed then
					reelArmed = false
					gui.Enabled = false
				end
			end)
		elseif payload.kind == "FishCatch" or payload.kind == "FishFail" then
			reelArmed = false
			gui.Enabled = false
		end
	end)

	return {}
end

return FishingController
