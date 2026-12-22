--!strict
--[[
	Party panel, invites, privacy, ready check. Presentation only.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local PartyController = {}
PartyController.__index = PartyController

local function button(parent: Instance, name: string, text: string, size: UDim2, pos: UDim2, color: Color3): TextButton
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = size
	btn.Position = pos
	btn.BackgroundColor3 = color
	btn.TextColor3 = Theme.Ivory
	btn.Font = Theme.FontTitle
	btn.TextSize = 13
	btn.Text = text
	btn.AutoButtonColor = true
	btn.Parent = parent
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn
	return btn
end

function PartyController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.PartyAction) :: RemoteEvent
	local updateRemote = remotes:WaitForChild(RemoteNames.PartyUpdate) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Party"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 72
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local toggle = button(gui, "Toggle", "Party", UDim2.new(0, 84, 0, 32), UDim2.new(1, -96, 0, 88), Theme.Panel)

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.new(0, 280, 0, 400)
	panel.Position = UDim2.new(1, -292, 0, 124)
	panel.BackgroundColor3 = Theme.Panel
	panel.BackgroundTransparency = 0.08
	panel.Visible = false
	panel.Parent = gui
	local panelCorner = Instance.new("UICorner")
	panelCorner.CornerRadius = UDim.new(0, 10)
	panelCorner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -16, 0, 24)
	title.Position = UDim2.new(0, 8, 0, 8)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 16
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Party"
	title.Parent = panel

	local status = Instance.new("TextLabel")
	status.Name = "Status"
	status.Size = UDim2.new(1, -16, 0, 36)
	status.Position = UDim2.new(0, 8, 0, 32)
	status.BackgroundTransparency = 1
	status.Font = Theme.Font
	status.TextSize = 13
	status.TextColor3 = Theme.Muted
	status.TextWrapped = true
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.Text = "No party. Create one or wait for an invite."
	status.Parent = panel

	local members = Instance.new("Frame")
	members.Name = "Members"
	members.Size = UDim2.new(1, -16, 0, 110)
	members.Position = UDim2.new(0, 8, 0, 70)
	members.BackgroundTransparency = 1
	members.Parent = panel
	local memberLayout = Instance.new("UIListLayout")
	memberLayout.Padding = UDim.new(0, 4)
	memberLayout.Parent = members

	local inviteLabel = Instance.new("TextLabel")
	inviteLabel.Name = "Invites"
	inviteLabel.Size = UDim2.new(1, -16, 0, 36)
	inviteLabel.Position = UDim2.new(0, 8, 0, 184)
	inviteLabel.BackgroundTransparency = 1
	inviteLabel.Font = Theme.Font
	inviteLabel.TextSize = 12
	inviteLabel.TextColor3 = Theme.Teal
	inviteLabel.TextWrapped = true
	inviteLabel.TextXAlignment = Enum.TextXAlignment.Left
	inviteLabel.TextYAlignment = Enum.TextYAlignment.Top
	inviteLabel.Text = ""
	inviteLabel.Parent = panel

	local createBtn = button(panel, "Create", "Create", UDim2.new(0, 80, 0, 28), UDim2.new(0, 8, 0, 224), Theme.Teal)
	local leaveBtn = button(panel, "Leave", "Leave", UDim2.new(0, 80, 0, 28), UDim2.new(0, 96, 0, 224), Theme.Danger)
	local readyBtn = button(panel, "Ready", "Ready", UDim2.new(0, 80, 0, 28), UDim2.new(0, 184, 0, 224), Theme.Good)
	local privacyBtn = button(panel, "Privacy", "InviteOnly", UDim2.new(0, 120, 0, 28), UDim2.new(0, 8, 0, 258), Theme.Bg)
	local inviteBtn = button(panel, "InviteNear", "Invite nearby", UDim2.new(0, 132, 0, 28), UDim2.new(0, 136, 0, 258), Theme.Teal)
	local acceptBtn = button(panel, "Accept", "Accept", UDim2.new(0, 80, 0, 28), UDim2.new(0, 8, 0, 292), Theme.Good)
	local declineBtn = button(panel, "Decline", "Decline", UDim2.new(0, 80, 0, 28), UDim2.new(0, 96, 0, 292), Theme.Danger)
	local disbandBtn = button(panel, "Disband", "Disband", UDim2.new(0, 80, 0, 28), UDim2.new(0, 184, 0, 292), Theme.Danger)
	local kickBtn = button(panel, "Kick", "Kick", UDim2.new(0, 80, 0, 28), UDim2.new(0, 8, 0, 326), Theme.Danger)
	local transferBtn = button(panel, "Transfer", "Transfer", UDim2.new(0, 88, 0, 28), UDim2.new(0, 96, 0, 326), Theme.Gold)
	local muteBtn = button(panel, "Mute", "Mute", UDim2.new(0, 70, 0, 28), UDim2.new(0, 8, 0, 360), Theme.Bg)
	local blockBtn = button(panel, "Block", "Block", UDim2.new(0, 70, 0, 28), UDim2.new(0, 84, 0, 360), Theme.Danger)
	local reportBtn = button(panel, "Report", "Report", UDim2.new(0, 70, 0, 28), UDim2.new(0, 160, 0, 360), Theme.Danger)
	kickBtn.Visible = false
	transferBtn.Visible = false
	muteBtn.Visible = false
	blockBtn.Visible = false
	reportBtn.Visible = false
	acceptBtn.Visible = false
	declineBtn.Visible = false
	leaveBtn.Visible = false
	readyBtn.Visible = false
	privacyBtn.Visible = false
	disbandBtn.Visible = false

	local scroll = Instance.new("ScrollingFrame")
	scroll.Name = "Scroll"
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.Size = UDim2.fromScale(1, 1)
	scroll.CanvasSize = UDim2.new(0, 0, 0, 400)
	scroll.ScrollBarThickness = 6
	scroll.Parent = panel
	for _, child in ipairs(panel:GetChildren()) do
		if child ~= scroll and not child:IsA("UICorner") then
			child.Parent = scroll
		end
	end

	local self = setmetatable({
		_snapshot = nil :: any,
		_pendingInviteId = nil :: string?,
		_selectedUserId = nil :: number?,
		_privacyCycle = { "InviteOnly", "FriendsOnly", "Open" },
	}, PartyController)

	local function applyLayout()
		if HudLayout.isCompact() then
			local view = HudLayout.viewport()
			panel.Size = UDim2.new(0.92, 0, 0, math.max(200, view.Y - 108))
			panel.Position = UDim2.new(0.04, 0, 0, 88)
			toggle.Position = UDim2.new(1, -92, 0, 72)
			members.Size = UDim2.new(1, -16, 0, 48)
			members.Position = UDim2.new(0, 8, 0, 64)
			inviteLabel.Position = UDim2.new(0, 8, 0, 112)
			createBtn.Position = UDim2.new(0, 8, 0, 140)
			leaveBtn.Position = UDim2.new(0, 96, 0, 140)
			readyBtn.Position = UDim2.new(0, 184, 0, 140)
			privacyBtn.Position = UDim2.new(0, 8, 0, 172)
			inviteBtn.Position = UDim2.new(0, 136, 0, 172)
			acceptBtn.Position = UDim2.new(0, 8, 0, 204)
			declineBtn.Position = UDim2.new(0, 96, 0, 204)
			disbandBtn.Position = UDim2.new(0, 184, 0, 204)
			kickBtn.Position = UDim2.new(0, 8, 0, 236)
			transferBtn.Position = UDim2.new(0, 96, 0, 236)
			muteBtn.Position = UDim2.new(0, 8, 0, 268)
			blockBtn.Position = UDim2.new(0, 84, 0, 268)
			reportBtn.Position = UDim2.new(0, 160, 0, 268)
			scroll.CanvasSize = UDim2.new(0, 0, 0, 304)
		else
			panel.Size = UDim2.new(0, 280, 0, 400)
			panel.Position = UDim2.new(1, -292, 0, 124)
			toggle.Position = UDim2.new(1, -96, 0, 88)
			members.Size = UDim2.new(1, -16, 0, 110)
			members.Position = UDim2.new(0, 8, 0, 70)
			inviteLabel.Position = UDim2.new(0, 8, 0, 184)
			createBtn.Position = UDim2.new(0, 8, 0, 224)
			leaveBtn.Position = UDim2.new(0, 96, 0, 224)
			readyBtn.Position = UDim2.new(0, 184, 0, 224)
			privacyBtn.Position = UDim2.new(0, 8, 0, 258)
			inviteBtn.Position = UDim2.new(0, 136, 0, 258)
			acceptBtn.Position = UDim2.new(0, 8, 0, 292)
			declineBtn.Position = UDim2.new(0, 96, 0, 292)
			disbandBtn.Position = UDim2.new(0, 184, 0, 292)
			kickBtn.Position = UDim2.new(0, 8, 0, 326)
			transferBtn.Position = UDim2.new(0, 96, 0, 326)
			muteBtn.Position = UDim2.new(0, 8, 0, 360)
			blockBtn.Position = UDim2.new(0, 84, 0, 360)
			reportBtn.Position = UDim2.new(0, 160, 0, 360)
			scroll.CanvasSize = UDim2.new(0, 0, 0, 400)
		end
	end
	HudLayout.bind(life, applyLayout)

	life:Connect(toggle.MouseButton1Click, function()
		panel.Visible = not panel.Visible
	end)
	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode.Y then
			panel.Visible = not panel.Visible
		end
	end)

	life:Connect(createBtn.MouseButton1Click, function()
		actionRemote:FireServer({ action = "Create" })
	end)
	life:Connect(leaveBtn.MouseButton1Click, function()
		actionRemote:FireServer({ action = "Leave" })
	end)
	life:Connect(disbandBtn.MouseButton1Click, function()
		actionRemote:FireServer({ action = "Disband" })
	end)
	life:Connect(readyBtn.MouseButton1Click, function()
		local ready = true
		if self._snapshot and self._snapshot.members then
			for _, member in ipairs(self._snapshot.members) do
				if member.userId == player.UserId then
					ready = member.ready ~= true
				end
			end
		end
		actionRemote:FireServer({ action = "SetReady", ready = ready })
	end)
	life:Connect(privacyBtn.MouseButton1Click, function()
		if self._snapshot == nil or self._snapshot.isLeader ~= true then
			return
		end
		local current = self._snapshot.privacy or "InviteOnly"
		local nextPrivacy = "FriendsOnly"
		if current == "FriendsOnly" then
			nextPrivacy = "Open"
		elseif current == "Open" then
			nextPrivacy = "InviteOnly"
		end
		actionRemote:FireServer({ action = "SetPrivacy", privacy = nextPrivacy })
	end)
	life:Connect(inviteBtn.MouseButton1Click, function()
		local localRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local best: Player? = nil
		local bestDist = 40
		if localRoot and localRoot:IsA("BasePart") then
			for _, other in ipairs(Players:GetPlayers()) do
				if other ~= player then
					local root = other.Character and other.Character:FindFirstChild("HumanoidRootPart")
					if root and root:IsA("BasePart") then
						local dist = (root.Position - localRoot.Position).Magnitude
						if dist < bestDist then
							bestDist = dist
							best = other
						end
					end
				end
			end
		end
		if best then
			actionRemote:FireServer({ action = "Invite", targetUserId = best.UserId })
		end
	end)
	life:Connect(acceptBtn.MouseButton1Click, function()
		if self._pendingInviteId then
			actionRemote:FireServer({ action = "Accept", inviteId = self._pendingInviteId })
		end
	end)
	life:Connect(declineBtn.MouseButton1Click, function()
		if self._pendingInviteId then
			actionRemote:FireServer({ action = "Decline", inviteId = self._pendingInviteId })
		end
	end)
	life:Connect(kickBtn.MouseButton1Click, function()
		if self._selectedUserId then
			actionRemote:FireServer({ action = "Kick", targetUserId = self._selectedUserId })
		end
	end)
	life:Connect(transferBtn.MouseButton1Click, function()
		if self._selectedUserId then
			actionRemote:FireServer({ action = "TransferLeader", targetUserId = self._selectedUserId })
		end
	end)
	life:Connect(muteBtn.MouseButton1Click, function()
		local other = if self._selectedUserId then Players:GetPlayerByUserId(self._selectedUserId) else nil
		if other == nil then
			status.Text = "Select a party member, then mute with Roblox /mute. Mute only hides chat for you."
			return
		end
		pcall(function()
			local channels = TextChatService:FindFirstChild("TextChannels")
			local general = channels and channels:FindFirstChild("RBXGeneral")
			if general and general:IsA("TextChannel") then
				general:SendAsync("/mute " .. other.Name)
			end
		end)
		status.Text = "Mute uses Roblox /mute. It does not ban or kick."
	end)
	life:Connect(blockBtn.MouseButton1Click, function()
		local other = if self._selectedUserId then Players:GetPlayerByUserId(self._selectedUserId) else nil
		if other == nil then
			status.Text = "Select a party member to open the Roblox block prompt."
			return
		end
		local ok = pcall(function()
			StarterGui:SetCore("PromptBlockPlayer", other)
		end)
		if not ok then
			status.Text = "Block prompt unavailable. Use the Roblox player list to block."
		end
	end)
	life:Connect(reportBtn.MouseButton1Click, function()
		status.Text = "Report uses Roblox reporting from chat, the player list, or a profile. This game does not collect a free-text report."
	end)

	life:Connect(updateRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		self._snapshot = payload
		for _, child in ipairs(members:GetChildren()) do
			if child:IsA("TextButton") then
				child:Destroy()
			end
		end
		if payload.inParty == true then
			status.Text = string.format(
				"%s · %d/%d · %s",
				tostring(payload.privacy or "InviteOnly"),
				if payload.members then #payload.members else 0,
				payload.cap or 4,
				tostring(payload.activity or "Idle")
			)
			for _, member in ipairs(payload.members or {}) do
				local mark = if member.role == "Leader" then "★ " else "• "
				local ready = if member.ready then " ready" else ""
				local card = button(
					members,
					"Member_" .. tostring(member.userId),
					mark .. tostring(member.displayName) .. " · " .. tostring(member.connection) .. ready,
					UDim2.new(1, 0, 0, 24),
					UDim2.new(),
					if self._selectedUserId == member.userId then Theme.Teal else Theme.Bg
				)
				card.MouseButton1Click:Connect(function()
					self._selectedUserId = member.userId
				end)
			end
			privacyBtn.Text = tostring(payload.privacy or "InviteOnly")
			privacyBtn.Visible = payload.isLeader == true
			disbandBtn.Visible = payload.isLeader == true
			kickBtn.Visible = payload.isLeader == true
			transferBtn.Visible = payload.isLeader == true
			leaveBtn.Visible = true
			readyBtn.Visible = true
			createBtn.Visible = false
			muteBtn.Visible = true
			blockBtn.Visible = true
			reportBtn.Visible = true
		else
			status.Text = "No party. Create one or wait for an invite."
			self._selectedUserId = nil
			privacyBtn.Visible = false
			disbandBtn.Visible = false
			kickBtn.Visible = false
			transferBtn.Visible = false
			leaveBtn.Visible = false
			readyBtn.Visible = false
			createBtn.Visible = true
			muteBtn.Visible = false
			blockBtn.Visible = false
			reportBtn.Visible = false
		end
		local inbound = payload.inbound or {}
		if #inbound > 0 then
			self._pendingInviteId = inbound[1].inviteId
			inviteLabel.Text = "Invite from " .. tostring(inbound[1].fromName)
			acceptBtn.Visible = true
			declineBtn.Visible = true
			panel.Visible = true
		else
			self._pendingInviteId = nil
			inviteLabel.Text = ""
			acceptBtn.Visible = false
			declineBtn.Visible = false
		end
	end)

	return self
end

return PartyController
