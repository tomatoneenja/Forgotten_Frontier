--!strict

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local Types = require(ReplicatedStorage.Shared.Types)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

type ProfileClientSnapshot = Types.ProfileClientSnapshot
type ProgressionNotify = Types.ProgressionNotify

local HudController = {}
HudController.__index = HudController

function HudController.new(life: any)
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_HUD"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 50
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local top = Instance.new("Frame")
	top.Name = "TopBar"
	top.Size = UDim2.new(0.92, 0, 0, 72)
	top.Position = UDim2.new(0.04, 0, 0, 8)
	top.BackgroundColor3 = Theme.Panel
	top.BackgroundTransparency = 0.15
	top.BorderSizePixel = 0
	top.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = top

	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 12)
	pad.PaddingRight = UDim.new(0, 12)
	pad.PaddingTop = UDim.new(0, 8)
	pad.PaddingBottom = UDim.new(0, 8)
	pad.Parent = top

	local levelLabel = Instance.new("TextLabel")
	levelLabel.Name = "Level"
	levelLabel.Size = UDim2.new(0.35, 0, 0, 22)
	levelLabel.BackgroundTransparency = 1
	levelLabel.Font = Theme.FontTitle
	levelLabel.TextSize = 16
	levelLabel.TextXAlignment = Enum.TextXAlignment.Left
	levelLabel.TextColor3 = Theme.Ivory
	levelLabel.Text = "Lv —"
	levelLabel.Parent = top

	local currencyLabel = Instance.new("TextLabel")
	currencyLabel.Name = "Currency"
	currencyLabel.Size = UDim2.new(0.3, 0, 0, 22)
	currencyLabel.Position = UDim2.new(0.7, 0, 0, 0)
	currencyLabel.BackgroundTransparency = 1
	currencyLabel.Font = Theme.Font
	currencyLabel.TextSize = 16
	currencyLabel.TextXAlignment = Enum.TextXAlignment.Right
	currencyLabel.TextColor3 = Theme.Gold
	currencyLabel.Text = "0"
	currencyLabel.Parent = top

	local advBarBg = Instance.new("Frame")
	advBarBg.Name = "AdvXPBg"
	advBarBg.Size = UDim2.new(1, 0, 0, 8)
	advBarBg.Position = UDim2.new(0, 0, 0, 28)
	advBarBg.BackgroundColor3 = Theme.Bg
	advBarBg.BorderSizePixel = 0
	advBarBg.Parent = top
	local advCorner = Instance.new("UICorner")
	advCorner.CornerRadius = UDim.new(0, 4)
	advCorner.Parent = advBarBg
	local advFill = Instance.new("Frame")
	advFill.Name = "Fill"
	advFill.Size = UDim2.new(0, 0, 1, 0)
	advFill.BackgroundColor3 = Theme.Teal
	advFill.BorderSizePixel = 0
	advFill.Parent = advBarBg
	local advFillCorner = Instance.new("UICorner")
	advFillCorner.CornerRadius = UDim.new(0, 4)
	advFillCorner.Parent = advFill

	local mineLabel = Instance.new("TextLabel")
	mineLabel.Name = "Mining"
	mineLabel.Size = UDim2.new(1, 0, 0, 16)
	mineLabel.Position = UDim2.new(0, 0, 0, 40)
	mineLabel.BackgroundTransparency = 1
	mineLabel.Font = Theme.Font
	mineLabel.TextSize = 13
	mineLabel.TextXAlignment = Enum.TextXAlignment.Left
	mineLabel.TextColor3 = Theme.Muted
	mineLabel.Text = "Mining Lv —"
	mineLabel.Parent = top

	local mineBarBg = Instance.new("Frame")
	mineBarBg.Size = UDim2.new(1, 0, 0, 6)
	mineBarBg.Position = UDim2.new(0, 0, 0, 58)
	mineBarBg.BackgroundColor3 = Theme.Bg
	mineBarBg.BorderSizePixel = 0
	mineBarBg.Parent = top
	local mineCorner = Instance.new("UICorner")
	mineCorner.CornerRadius = UDim.new(0, 3)
	mineCorner.Parent = mineBarBg
	local mineFill = Instance.new("Frame")
	mineFill.Name = "Fill"
	mineFill.Size = UDim2.new(0, 0, 1, 0)
	mineFill.BackgroundColor3 = Theme.Gold
	mineFill.BorderSizePixel = 0
	mineFill.Parent = mineBarBg
	local mineFillCorner = Instance.new("UICorner")
	mineFillCorner.CornerRadius = UDim.new(0, 3)
	mineFillCorner.Parent = mineFill

	local objective = Instance.new("TextLabel")
	objective.Name = "Objective"
	objective.Size = UDim2.new(0.92, 0, 0, 36)
	objective.Position = UDim2.new(0.04, 0, 0, 88)
	objective.BackgroundColor3 = Theme.Bg
	objective.BackgroundTransparency = 0.25
	objective.BorderSizePixel = 0
	objective.Font = Theme.Font
	objective.TextSize = 15
	objective.TextColor3 = Theme.Ivory
	objective.TextXAlignment = Enum.TextXAlignment.Left
	objective.Text = ""
	objective.TextWrapped = true
	objective.Visible = false
	objective.Parent = gui
	local objPad = Instance.new("UIPadding")
	objPad.PaddingLeft = UDim.new(0, 12)
	objPad.Parent = objective
	local objCorner = Instance.new("UICorner")
	objCorner.CornerRadius = UDim.new(0, 8)
	objCorner.Parent = objective

	local toast = Instance.new("TextLabel")
	toast.Name = "Toast"
	toast.Size = UDim2.new(0.6, 0, 0, 40)
	toast.Position = UDim2.new(0.2, 0, 0.72, 0)
	toast.BackgroundColor3 = Theme.Panel
	toast.BackgroundTransparency = 0.1
	toast.BorderSizePixel = 0
	toast.Font = Theme.FontTitle
	toast.TextSize = 18
	toast.TextColor3 = Theme.Gold
	toast.Text = ""
	toast.Visible = false
	toast.Parent = gui
	local toastCorner = Instance.new("UICorner")
	toastCorner.CornerRadius = UDim.new(0, 8)
	toastCorner.Parent = toast

	local selfObj = setmetatable({
		_life = life,
		_gui = gui,
		_top = top,
		_levelLabel = levelLabel,
		_currencyLabel = currencyLabel,
		_advFill = advFill,
		_mineLabel = mineLabel,
		_mineFill = mineFill,
		_objective = objective,
		_toast = toast,
		_toastToken = 0,
		_hpFill = nil :: Frame?,
		_controls = nil :: TextLabel?,
		_healthBg = nil :: Frame?,
	}, HudController)

	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local self = selfObj
	life:Connect((remotes:WaitForChild(RemoteNames.ProgressionNotify) :: RemoteEvent).OnClientEvent, function(notify: ProgressionNotify)
		self:ApplyProgression(notify)
	end)
	life:Connect((remotes:WaitForChild(RemoteNames.QuestUpdate) :: RemoteEvent).OnClientEvent, function(payload: any)
		if typeof(payload) == "table" and typeof(payload.objectiveText) == "string" then
			self:SetObjective(payload.objectiveText)
		end
	end)
	life:Connect((remotes:WaitForChild(RemoteNames.FeedbackToast) :: RemoteEvent).OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		local msg = payload.message or payload.text
		if typeof(msg) == "string" then
			self:ShowToast(msg)
		elseif payload.kind == "FishBite" then
			self:ShowToast("Bite! Reel now!")
		elseif payload.kind == "FishCatch" then
			self:ShowToast("Caught something!")
		elseif payload.kind == "FishFail" then
			self:ShowToast("Got away…")
		elseif payload.kind == "FishCast" then
			self:ShowToast("Casting…")
		end
	end)

	-- Temporary controls hint (draft UI — polish later)
	local controls = Instance.new("TextLabel")
	controls.Name = "ControlsHint"
	controls.Size = UDim2.new(0, 280, 0, 110)
	controls.Position = UDim2.new(0.04, 0, 1, -210)
	controls.BackgroundColor3 = Theme.Panel
	controls.BackgroundTransparency = 0.2
	controls.BorderSizePixel = 0
	controls.Font = Theme.Font
	controls.TextSize = 12
	controls.TextColor3 = Theme.Muted
	controls.TextXAlignment = Enum.TextXAlignment.Left
	controls.TextYAlignment = Enum.TextYAlignment.Top
	controls.Text =
		"Controls (temp)\n1–6 — Hotbar (tools & sword)\nE — Mine / chop / fish / forge\nClick monster — Attack (sword selected)\nATK — Nearest foe (mobile)\nP — Skills · B — Bag"
	controls.Parent = gui
	selfObj._controls = controls
	local controlsPad = Instance.new("UIPadding")
	controlsPad.PaddingLeft = UDim.new(0, 10)
	controlsPad.PaddingTop = UDim.new(0, 8)
	controlsPad.PaddingRight = UDim.new(0, 8)
	controlsPad.Parent = controls
	local controlsCorner = Instance.new("UICorner")
	controlsCorner.CornerRadius = UDim.new(0, 8)
	controlsCorner.Parent = controls

	local heldLabel = Instance.new("TextLabel")
	heldLabel.Name = "HeldGear"
	heldLabel.Size = UDim2.new(0.4, 0, 0, 22)
	heldLabel.Position = UDim2.new(0.04, 0, 1, -100)
	heldLabel.BackgroundColor3 = Theme.Bg
	heldLabel.BackgroundTransparency = 0.25
	heldLabel.BorderSizePixel = 0
	heldLabel.Font = Theme.Font
	heldLabel.TextSize = 13
	heldLabel.TextColor3 = Theme.Gold
	heldLabel.TextXAlignment = Enum.TextXAlignment.Left
	heldLabel.Text = "Holding: —"
	heldLabel.Parent = gui
	local heldPad = Instance.new("UIPadding")
	heldPad.PaddingLeft = UDim.new(0, 8)
	heldPad.Parent = heldLabel
	local heldCorner = Instance.new("UICorner")
	heldCorner.CornerRadius = UDim.new(0, 6)
	heldCorner.Parent = heldLabel
	self._heldLabel = heldLabel

	life:Connect((remotes:WaitForChild(RemoteNames.InventorySnapshot) :: RemoteEvent).OnClientEvent, function(snapshot: any)
		if typeof(snapshot) ~= "table" then
			return
		end
		local focus = snapshot.heldFocus or "Weapon"
		local idx = snapshot.activeHotbarIndex
		local slotPrefix = if typeof(idx) == "number" then string.format("[%d] ", idx) else ""
		if focus == "Weapon" then
			self._heldLabel.Text = "Holding: " .. slotPrefix .. tostring(snapshot.activeWeaponName or "No weapon — hotbar 1–6")
		else
			self._heldLabel.Text = "Holding: " .. slotPrefix .. tostring(snapshot.activeToolName or "No tool — hotbar 1–6")
		end

	end)

	-- Health bar
	local hpBg = Instance.new("Frame")
	hpBg.Name = "HealthBg"
	hpBg.Size = UDim2.new(0.28, 0, 0, 14)
	hpBg.Position = UDim2.new(0.04, 0, 1, -28)
	hpBg.BackgroundColor3 = Theme.Bg
	hpBg.BorderSizePixel = 0
	hpBg.Parent = gui
	selfObj._healthBg = hpBg
	local hpCorner = Instance.new("UICorner")
	hpCorner.CornerRadius = UDim.new(0, 4)
	hpCorner.Parent = hpBg
	local hpFill = Instance.new("Frame")
	hpFill.Name = "Fill"
	hpFill.Size = UDim2.fromScale(1, 1)
	hpFill.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
	hpFill.BorderSizePixel = 0
	hpFill.Parent = hpBg
	self._hpFill = hpFill


	life:Connect((remotes:WaitForChild(RemoteNames.CombatFeedback) :: RemoteEvent).OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.kind == "Health" or payload.kind == "HitTaken" or payload.kind == "Respawned" then
			local h = payload.health
			local m = payload.maxHealth
			if typeof(h) == "number" and typeof(m) == "number" and m > 0 then
				self._hpFill.Size = UDim2.fromScale(math.clamp(h / m, 0, 1), 1)
			end
		elseif payload.kind == "HitDealt" and typeof(payload.damage) == "number" then
			self:ShowToast(string.format("-%d", payload.damage))
		elseif payload.kind == "Defeated" then
			self:ShowToast("Defeated…")
		end
	end)

	life:Connect((remotes:WaitForChild(RemoteNames.LootNotify) :: RemoteEvent).OnClientEvent, function(payload: any)
		if typeof(payload) ~= "table" then
			return
		end
		if payload.kind == "Valuable" then
			self:ShowToast("Rare loot! " .. tostring(payload.displayName or payload.definitionId))
		elseif payload.kind == "AutoCollect" then
			self:ShowToast("+" .. tostring(payload.quantity) .. " " .. tostring(payload.definitionId))
		end
	end)

	local function applyLayout()
		local compact = HudLayout.isCompact()
		if compact then
			top.Size = UDim2.new(0.94, 0, 0, 44)
			top.Position = UDim2.new(0.03, 0, 0, 2)
			levelLabel.TextSize = 14
			currencyLabel.TextSize = 14
			advBarBg.Position = UDim2.new(0, 0, 0, 22)
			mineLabel.Visible = false
			mineBarBg.Visible = false
			objective.Size = UDim2.new(0.94, 0, 0, 26)
			objective.Position = UDim2.new(0.03, 0, 0, 50)
			objective.TextSize = 13
			controls.Visible = false
			heldLabel.Size = UDim2.new(0.42, 0, 0, 16)
			heldLabel.Position = UDim2.new(0.03, 0, 1, -74)
			heldLabel.TextSize = 11
			hpBg.Size = UDim2.new(0.22, 0, 0, 10)
			hpBg.Position = UDim2.new(0.03, 0, 1, -18)
		else
			top.Size = UDim2.new(0.92, 0, 0, 72)
			top.Position = UDim2.new(0.04, 0, 0, 8)
			levelLabel.TextSize = 16
			currencyLabel.TextSize = 16
			advBarBg.Position = UDim2.new(0, 0, 0, 28)
			mineLabel.Visible = true
			mineBarBg.Visible = true
			objective.Size = UDim2.new(0.92, 0, 0, 36)
			objective.Position = UDim2.new(0.04, 0, 0, 88)
			objective.TextSize = 15
			controls.Visible = true
			controls.Size = UDim2.new(0, 280, 0, 110)
			controls.Position = UDim2.new(0.04, 0, 1, -210)
			controls.TextSize = 12
			controls.Text =
				"Controls (temp)\n1–6 — Hotbar (tools & sword)\nE — Mine / chop / fish / forge\nClick monster — Attack (sword selected)\nATK — Nearest foe (mobile)\nP — Skills · B — Bag"
			heldLabel.Size = UDim2.new(0.4, 0, 0, 22)
			heldLabel.Position = UDim2.new(0.04, 0, 1, -100)
			heldLabel.TextSize = 13
			hpBg.Size = UDim2.new(0.28, 0, 0, 14)
			hpBg.Position = UDim2.new(0.04, 0, 1, -28)
		end
	end
	HudLayout.bind(life, applyLayout)

	return self
end

local function fillRatio(xp: number?, toNext: number?): number
	if typeof(xp) ~= "number" or typeof(toNext) ~= "number" or toNext <= 0 then
		return 0
	end
	return math.clamp(xp / toNext, 0, 1)
end

function HudController:ApplySnapshot(snapshot: ProfileClientSnapshot)
	if snapshot.status ~= "Ready" then
		return
	end
	self._levelLabel.Text = string.format("Adventurer Lv %s", tostring(snapshot.adventurerLevel or "?"))
	self._currencyLabel.Text = string.format("%s coin", tostring(snapshot.primaryCurrency or 0))
	self._advFill.Size = UDim2.new(fillRatio(snapshot.adventurerXP, snapshot.adventurerXPToNext), 0, 1, 0)
	local miningLevel = snapshot.miningLevel
	local miningXP = snapshot.miningXP
	local miningXPToNext = snapshot.miningXPToNext
	if snapshot.skills and snapshot.skills.Mining then
		miningLevel = snapshot.skills.Mining.level
		miningXP = snapshot.skills.Mining.xp
		miningXPToNext = snapshot.skills.Mining.xpToNext
	end
	self._mineLabel.Text = string.format("Mining Lv %s", tostring(miningLevel or "?"))
	self._mineFill.Size = UDim2.new(fillRatio(miningXP, miningXPToNext), 0, 1, 0)
	if typeof(snapshot.objectiveText) == "string" and snapshot.objectiveText ~= "" then
		self:SetObjective(snapshot.objectiveText)
	end
end

function HudController:ApplyProgression(notify: ProgressionNotify)
	if typeof(notify) ~= "table" then
		return
	end
	self._levelLabel.Text = string.format("Adventurer Lv %s", tostring(notify.adventurerLevel))
	self._advFill.Size = UDim2.new(fillRatio(notify.adventurerXP, notify.adventurerXPToNext), 0, 1, 0)
	if notify.skillId == "Mining" then
		self._mineLabel.Text = string.format("Mining Lv %s", tostring(notify.skillLevel))
		self._mineFill.Size = UDim2.new(fillRatio(notify.skillXP, notify.skillXPToNext), 0, 1, 0)
	end
	if notify.leveledUpSkill or notify.leveledUpAdventurer then
		self:ShowToast("Level up!")
	elseif notify.milestoneId then
		self:ShowToast("Milestone!")
	elseif typeof(notify.xpGained) == "number" and notify.xpGained > 0 then
		local skill = notify.skillId or notify.masteryCategory or "Skill"
		self:ShowToast(string.format("+%d %s XP", notify.xpGained, skill))
	end
end


function HudController:SetObjective(text: string)
	self._objective.Text = text
	self._objective.Visible = text ~= ""
end

function HudController:ShowToast(message: string)
	self._toastToken += 1
	local token = self._toastToken
	self._toast.Text = message
	self._toast.Visible = true
	task.delay(2.2, function()
		if self._toastToken == token then
			self._toast.Visible = false
		end
	end)
end

return HudController
