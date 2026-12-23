--!strict
--[[
	Friends, inspect, signal/emote wheels, mute/block/report. Presentation only.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local SocialCatalog = require(ReplicatedStorage.Shared.definitions.SocialCatalog)

local SocialController = {}
SocialController.__index = SocialController

local function button(parent: Instance, name: string, text: string, size: UDim2, pos: UDim2, color: Color3): TextButton
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = size
	btn.Position = pos
	btn.BackgroundColor3 = color
	btn.TextColor3 = Theme.Ivory
	btn.Font = Theme.FontTitle
	btn.TextSize = 12
	btn.Text = text
	btn.Parent = parent
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn
	return btn
end

function SocialController.new(life: any, deps: { economy: any? }?)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local actionRemote = remotes:WaitForChild(RemoteNames.SocialAction) :: RemoteEvent
	local updateRemote = remotes:WaitForChild(RemoteNames.SocialUpdate) :: RemoteEvent
	local partyRemote = remotes:WaitForChild(RemoteNames.PartyAction) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Social"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 74
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local socialBtn = button(gui, "SocialToggle", "Social", UDim2.new(0, 84, 0, 32), UDim2.new(1, -96, 0, 124), Theme.Panel)
	local wheelBtn = button(gui, "WheelToggle", "Wheel", UDim2.new(0, 84, 0, 32), UDim2.new(1, -96, 0, 160), Theme.Panel)

	local panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.Size = UDim2.new(0, 300, 0, 360)
	panel.Position = UDim2.new(0, 12, 0, 124)
	panel.BackgroundColor3 = Theme.Panel
	panel.Visible = false
	panel.Parent = gui
	local panelCorner = Instance.new("UICorner")
	panelCorner.CornerRadius = UDim.new(0, 10)
	panelCorner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -16, 0, 22)
	title.Position = UDim2.new(0, 8, 0, 8)
	title.BackgroundTransparency = 1
	title.Font = Theme.FontTitle
	title.TextSize = 16
	title.TextColor3 = Theme.Gold
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "Social"
	title.Parent = panel

	local body = Instance.new("TextLabel")
	body.Name = "Body"
	body.Size = UDim2.new(1, -16, 0, 180)
	body.Position = UDim2.new(0, 8, 0, 34)
	body.BackgroundTransparency = 1
	body.Font = Theme.Font
	body.TextSize = 13
	body.TextColor3 = Theme.Ivory
	body.TextWrapped = true
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.Text = "Inspect a nearby player, or open Friends."
	body.Parent = panel

	local friendsBtn = button(panel, "Friends", "Friends", UDim2.new(0, 88, 0, 28), UDim2.new(0, 8, 0, 220), Theme.Teal)
	local inspectBtn = button(panel, "Inspect", "Inspect nearby", UDim2.new(0, 120, 0, 28), UDim2.new(0, 104, 0, 220), Theme.Teal)
	local privacyBtn = button(panel, "Privacy", "Profile: Public", UDim2.new(0, 140, 0, 28), UDim2.new(0, 8, 0, 254), Theme.Bg)
	local joinBtn = button(panel, "Join", "Join friend", UDim2.new(0, 100, 0, 28), UDim2.new(0, 156, 0, 254), Theme.Good)
	local muteBtn = button(panel, "Mute", "Mute", UDim2.new(0, 70, 0, 28), UDim2.new(0, 8, 0, 288), Theme.Bg)
	local blockBtn = button(panel, "Block", "Block", UDim2.new(0, 70, 0, 28), UDim2.new(0, 84, 0, 288), Theme.Danger)
	local reportBtn = button(panel, "Report", "Report", UDim2.new(0, 70, 0, 28), UDim2.new(0, 160, 0, 288), Theme.Danger)
	local inviteBtn = button(panel, "Invite", "Invite", UDim2.new(0, 70, 0, 28), UDim2.new(0, 8, 0, 322), Theme.Teal)
	local commendBtn = button(panel, "Commend", "Commend", UDim2.new(0, 88, 0, 28), UDim2.new(0, 84, 0, 322), Theme.Gold)
	local tradeBtn = button(panel, "Trade", "Trade", UDim2.new(0, 70, 0, 28), UDim2.new(0, 180, 0, 322), Theme.Teal)

	local socialScroll = Instance.new("ScrollingFrame")
	socialScroll.Name = "Scroll"
	socialScroll.BackgroundTransparency = 1
	socialScroll.BorderSizePixel = 0
	socialScroll.Size = UDim2.fromScale(1, 1)
	socialScroll.CanvasSize = UDim2.new(0, 0, 0, 360)
	socialScroll.ScrollBarThickness = 6
	socialScroll.Parent = panel
	for _, child in ipairs(panel:GetChildren()) do
		if child ~= socialScroll and not child:IsA("UICorner") then
			child.Parent = socialScroll
		end
	end

	local wheel = Instance.new("Frame")
	wheel.Name = "Wheel"
	wheel.Size = UDim2.new(0, 280, 0, 220)
	wheel.Position = UDim2.new(0.5, -140, 1, -280)
	wheel.BackgroundColor3 = Theme.Panel
	wheel.Visible = false
	wheel.Parent = gui
	local wheelCorner = Instance.new("UICorner")
	wheelCorner.CornerRadius = UDim.new(0, 10)
	wheelCorner.Parent = wheel
	local wheelTitle = Instance.new("TextLabel")
	wheelTitle.Size = UDim2.new(1, -12, 0, 20)
	wheelTitle.Position = UDim2.new(0, 6, 0, 6)
	wheelTitle.BackgroundTransparency = 1
	wheelTitle.Font = Theme.Font
	wheelTitle.TextSize = 12
	wheelTitle.TextColor3 = Theme.Muted
	wheelTitle.Text = "System presets · not chat"
	wheelTitle.Parent = wheel

	local signalNote = Instance.new("TextLabel")
	signalNote.Name = "SignalNote"
	signalNote.Size = UDim2.new(0.5, 0, 0, 28)
	signalNote.Position = UDim2.new(0.25, 0, 0.62, 0)
	signalNote.BackgroundColor3 = Theme.Bg
	signalNote.BackgroundTransparency = 0.2
	signalNote.Font = Theme.FontTitle
	signalNote.TextSize = 14
	signalNote.TextColor3 = Theme.Teal
	signalNote.Text = ""
	signalNote.Visible = false
	signalNote.Parent = gui

	local muted: { [number]: boolean } = {}
	local selectedUserId: number? = nil
	local selectedFriendId: number? = nil
	local lastFriends: { any } = {}
	local commendActivityId: string? = nil
	local privacy = "Public"
	local privacyCycle = { "Public", "Friends", "Private" }

	for index, signal in ipairs(SocialCatalog.SIGNALS) do
		local col = (index - 1) % 2
		local row = math.floor((index - 1) / 2)
		local btn = button(
			wheel,
			"Signal_" .. signal.id,
			signal.text,
			UDim2.new(0, 128, 0, 26),
			UDim2.new(0, 8 + col * 136, 0, 32 + row * 30),
			Theme.Teal
		)
		life:Connect(btn.MouseButton1Click, function()
			actionRemote:FireServer({ action = "SendSignal", signalId = signal.id })
		end)
	end
	for index, emote in ipairs(SocialCatalog.EMOTES) do
		local btn = button(
			wheel,
			"Emote_" .. emote.id,
			emote.label,
			UDim2.new(0, 50, 0, 24),
			UDim2.new(0, 8 + (index - 1) * 54, 0, 188),
			Theme.Bg
		)
		life:Connect(btn.MouseButton1Click, function()
			actionRemote:FireServer({ action = "PlayEmote", emoteId = emote.id })
		end)
	end

	local function nearbyPlayer(): Player?
		local localRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		local best: Player? = nil
		local bestDist = 28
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
		return best
	end

	local function applyLayout()
		if HudLayout.isCompact() then
			local view = HudLayout.viewport()
			panel.Size = UDim2.new(0.92, 0, 0, math.max(180, view.Y - 120))
			panel.Position = UDim2.new(0.04, 0, 0, 100)
			socialBtn.Position = UDim2.new(1, -92, 0, 100)
			wheelBtn.Position = UDim2.new(1, -92, 0, 134)
			wheel.Size = UDim2.new(0, 280, 0, 220)
			wheel.Position = UDim2.new(0.5, -140, 1, -228)
			body.Size = UDim2.new(1, -16, 0, 72)
			body.Position = UDim2.new(0, 8, 0, 30)
			friendsBtn.Position = UDim2.new(0, 8, 0, 106)
			inspectBtn.Position = UDim2.new(0, 104, 0, 106)
			privacyBtn.Position = UDim2.new(0, 8, 0, 138)
			joinBtn.Position = UDim2.new(0, 156, 0, 138)
			muteBtn.Position = UDim2.new(0, 8, 0, 170)
			blockBtn.Position = UDim2.new(0, 84, 0, 170)
			reportBtn.Position = UDim2.new(0, 160, 0, 170)
			inviteBtn.Position = UDim2.new(0, 8, 0, 202)
			commendBtn.Position = UDim2.new(0, 84, 0, 202)
			tradeBtn.Position = UDim2.new(0, 180, 0, 202)
			socialScroll.CanvasSize = UDim2.new(0, 0, 0, 240)
		else
			wheel.Size = UDim2.new(0, 280, 0, 220)
			panel.Size = UDim2.new(0, 300, 0, 360)
			panel.Position = UDim2.new(0, 12, 0, 124)
			socialBtn.Position = UDim2.new(1, -96, 0, 124)
			wheelBtn.Position = UDim2.new(1, -96, 0, 160)
			wheel.Position = UDim2.new(0.5, -140, 1, -280)
			body.Size = UDim2.new(1, -16, 0, 180)
			body.Position = UDim2.new(0, 8, 0, 34)
			friendsBtn.Position = UDim2.new(0, 8, 0, 220)
			inspectBtn.Position = UDim2.new(0, 104, 0, 220)
			privacyBtn.Position = UDim2.new(0, 8, 0, 254)
			joinBtn.Position = UDim2.new(0, 156, 0, 254)
			muteBtn.Position = UDim2.new(0, 8, 0, 288)
			blockBtn.Position = UDim2.new(0, 84, 0, 288)
			reportBtn.Position = UDim2.new(0, 160, 0, 288)
			inviteBtn.Position = UDim2.new(0, 8, 0, 322)
			commendBtn.Position = UDim2.new(0, 84, 0, 322)
			tradeBtn.Position = UDim2.new(0, 180, 0, 322)
			socialScroll.CanvasSize = UDim2.new(0, 0, 0, 360)
		end
	end
	HudLayout.bind(life, applyLayout)

	life:Connect(socialBtn.MouseButton1Click, function()
		panel.Visible = not panel.Visible
	end)
	life:Connect(wheelBtn.MouseButton1Click, function()
		wheel.Visible = not wheel.Visible
	end)
	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.KeyCode == Enum.KeyCode.U then
			panel.Visible = not panel.Visible
		elseif input.KeyCode == Enum.KeyCode.G then
			wheel.Visible = not wheel.Visible
		end
	end)

	life:Connect(friendsBtn.MouseButton1Click, function()
		if #lastFriends > 0 then
			local index = 1
			for i, row in ipairs(lastFriends) do
				if row.userId == selectedFriendId then
					index = i
					break
				end
			end
			local nextRow = lastFriends[(index % #lastFriends) + 1]
			selectedFriendId = nextRow.userId
		end
		actionRemote:FireServer({ action = "RequestFriends" })
	end)
	life:Connect(inspectBtn.MouseButton1Click, function()
		local other = nearbyPlayer()
		if other then
			selectedUserId = other.UserId
			actionRemote:FireServer({ action = "InspectProfile", targetUserId = other.UserId })
		else
			body.Text = "No nearby player to inspect."
		end
	end)
	life:Connect(privacyBtn.MouseButton1Click, function()
		local nextVisibility = "Friends"
		if privacy == "Friends" then
			nextVisibility = "Private"
		elseif privacy == "Private" then
			nextVisibility = "Public"
		end
		privacy = nextVisibility
		privacyBtn.Text = "Profile: " .. privacy
		actionRemote:FireServer({ action = "SetPrivacy", visibility = privacy })
	end)
	life:Connect(joinBtn.MouseButton1Click, function()
		if selectedFriendId then
			actionRemote:FireServer({ action = "JoinFriend", targetUserId = selectedFriendId })
		else
			body.Text = "Open Friends and select a friend first. If location is private, join is unavailable."
		end
	end)
	life:Connect(inviteBtn.MouseButton1Click, function()
		local nearby = nearbyPlayer()
		local targetId = selectedUserId or (if nearby then nearby.UserId else nil)
		if targetId then
			partyRemote:FireServer({ action = "Invite", targetUserId = targetId })
		end
	end)
	life:Connect(tradeBtn.MouseButton1Click, function()
		local nearby = nearbyPlayer()
		local targetId = selectedUserId or (if nearby then nearby.UserId else nil)
		if targetId and deps and deps.economy and typeof(deps.economy.RequestTrade) == "function" then
			deps.economy:RequestTrade(targetId)
		else
			body.Text = "Select or stand near a player, then request a trade."
		end
	end)
	life:Connect(muteBtn.MouseButton1Click, function()
		local other = if selectedUserId then Players:GetPlayerByUserId(selectedUserId) else nearbyPlayer()
		if other == nil then
			body.Text = "Select a player, then mute. Mute uses Roblox chat: type /mute Name. It only hides chat for you."
			return
		end
		muted[other.UserId] = true
		body.Text = "Mute uses Roblox /mute for "
			.. other.DisplayName
			.. ". It only hides chat for you and does not ban or kick."
		pcall(function()
			local channels = TextChatService:FindFirstChild("TextChannels")
			local general = channels and channels:FindFirstChild("RBXGeneral")
			if general and general:IsA("TextChannel") then
				general:SendAsync("/mute " .. other.Name)
			end
		end)
	end)
	life:Connect(blockBtn.MouseButton1Click, function()
		local other = if selectedUserId then Players:GetPlayerByUserId(selectedUserId) else nearbyPlayer()
		if other == nil then
			body.Text = "Select a player to open the Roblox block prompt. Blocking is handled by Roblox."
			return
		end
		local ok = pcall(function()
			StarterGui:SetCore("PromptBlockPlayer", other)
		end)
		if not ok then
			body.Text = "Block prompt unavailable. Use the Roblox player list to block."
		end
	end)
	life:Connect(reportBtn.MouseButton1Click, function()
		body.Text =
			"Report uses Roblox reporting from chat, the player list, or a profile. This game does not collect a free-text report. Report does not ban by itself."
	end)
	life:Connect(commendBtn.MouseButton1Click, function()
		if selectedUserId and commendActivityId then
			actionRemote:FireServer({
				action = "Commend",
				targetUserId = selectedUserId,
				category = "Helpful",
				activityId = commendActivityId,
			})
		else
			body.Text = "Commend is available after a dungeon or event, for a selected participant."
		end
	end)

	pcall(function()
		local mutedEvent = StarterGui:GetCore("PlayerMutedEvent")
		if mutedEvent then
			life:Connect(mutedEvent.Event, function(mutedPlayer: Player)
				if mutedPlayer then
					muted[mutedPlayer.UserId] = true
				end
			end)
		end
		local unmutedEvent = StarterGui:GetCore("PlayerUnmutedEvent")
		if unmutedEvent then
			life:Connect(unmutedEvent.Event, function(unmutedPlayer: Player)
				if unmutedPlayer then
					muted[unmutedPlayer.UserId] = nil
				end
			end)
		end
	end)

	life:Connect(updateRemote.OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.kind == "Inspect" and typeof(payload.card) == "table" then
			local card = payload.card
			selectedUserId = card.userId
			if card.restricted then
				body.Text = tostring(card.displayName) .. "\nProfile is private."
			elseif card.unavailable then
				body.Text = "Profile unavailable: " .. tostring(card.reason)
			else
				local skills = card.skills or {}
				body.Text = string.format(
					"%s\nAdventurer Lv %s%s\nCombat %s  Mining %s\nWood %s  Fish %s  Smith %s\nTitle: %s\nAchievements: %d  Collections: %d",
					tostring(card.displayName),
					tostring(card.adventurerLevel),
					if card.newcomer then " · Newcomer" else "",
					tostring(skills.Combat or 1),
					tostring(skills.Mining or 1),
					tostring(skills.Woodcutting or 1),
					tostring(skills.Fishing or 1),
					tostring(skills.Smithing or 1),
					tostring(card.selectedTitleId or "None"),
					if card.achievements then #card.achievements else 0,
					card.collectionCount or 0
				)
			end
			panel.Visible = true
		elseif payload.kind == "Friends" and typeof(payload.data) == "table" then
			local data = payload.data
			if data.state ~= "Ready" then
				body.Text = data.message or "Friend list unavailable."
				return
			end
			local rows = data.friends or {}
			lastFriends = rows
			if selectedFriendId == nil and rows[1] then
				selectedFriendId = rows[1].userId
			else
				local found = false
				for _, row in ipairs(rows) do
					if row.userId == selectedFriendId then
						found = true
						break
					end
				end
				if not found then
					selectedFriendId = if rows[1] then rows[1].userId else nil
				end
			end
			local lines = { "Friends: tap Friends again to cycle." }
			for _, row in ipairs(rows) do
				local mark = if row.userId == selectedFriendId then "> " else ""
				table.insert(
					lines,
					mark .. tostring(row.displayName) .. " · " .. tostring(row.state) .. if row.played then " · played" else ""
				)
				if #lines >= 10 then
					break
				end
			end
			if #lines == 1 then
				table.insert(lines, "No friends returned, or the list is Unavailable / Private.")
			end
			body.Text = table.concat(lines, "\n")
		elseif payload.kind == "Signal" then
			if muted[payload.fromUserId] then
				return
			end
			signalNote.Visible = true
			signalNote.Text = "[Preset] " .. tostring(payload.fromName) .. ": " .. tostring(payload.text)
			task.delay(4, function()
				signalNote.Visible = false
			end)
		elseif payload.kind == "PlayEmote" then
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if humanoid and typeof(payload.command) == "string" then
				pcall(function()
					humanoid:PlayEmote(payload.command)
				end)
			end
		elseif payload.kind == "JoinWaypoint" then
			local other = if typeof(payload.userId) == "number" then Players:GetPlayerByUserId(payload.userId) else nil
			if other and other.Character then
				local highlight = Instance.new("Highlight")
				highlight.Name = "FF_FriendWaypoint"
				highlight.FillColor = Theme.Gold
				highlight.OutlineColor = Theme.Teal
				highlight.FillTransparency = 0.6
				highlight.Parent = other.Character
				task.delay(8, function()
					if highlight.Parent then
						highlight:Destroy()
					end
				end)
			end
			body.Text = tostring(payload.displayName or "Friend") .. " is highlighted in this server."
			panel.Visible = true
		elseif payload.kind == "CommendWindow" then
			commendActivityId = payload.activityId
			body.Text = "Commend a teammate from Social. Categories are curated; no free text."
			panel.Visible = true
		end
	end)

	return SocialController
end

return SocialController
