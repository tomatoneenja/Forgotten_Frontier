--!strict

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ProximityPromptService = game:GetService("ProximityPromptService")

local Theme = require(script.Parent.Theme)
local HudLayout = require(script.Parent.HudLayout)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local TAG = "FF_Interactable"

local InteractionController = {}
InteractionController.__index = InteractionController

function InteractionController.new(life: any, deps: { hud: any, crafting: any, merchant: any?, dialogue: any?, economy: any? })
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local requestRemote = remotes:WaitForChild(RemoteNames.InteractionRequest) :: RemoteEvent
	local resultRemote = remotes:WaitForChild(RemoteNames.InteractionResult) :: RemoteEvent

	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_Interaction"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 70
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local hint = Instance.new("TextLabel")
	hint.Name = "AlwaysHint"
	hint.Size = UDim2.new(0.86, 0, 0, 36)
	hint.Position = UDim2.new(0.07, 0, 0.84, 0)
	hint.BackgroundTransparency = 1
	hint.Font = Theme.Font
	hint.TextSize = 14
	hint.TextWrapped = true
	hint.TextColor3 = Theme.Muted
	hint.Text = "Follow plaza signs: mine copper, use the forge, then take the north gate. E to interact."
	hint.Parent = gui

	local promptLabel = Instance.new("TextLabel")
	promptLabel.Name = "Prompt"
	promptLabel.Size = UDim2.new(0.7, 0, 0, 28)
	promptLabel.Position = UDim2.new(0.15, 0, 0.78, 0)
	promptLabel.BackgroundTransparency = 1
	promptLabel.Font = Theme.Font
	promptLabel.TextSize = 16
	promptLabel.TextColor3 = Theme.Ivory
	promptLabel.Text = ""
	promptLabel.Visible = false
	promptLabel.Parent = gui

	local holdBg = Instance.new("Frame")
	holdBg.Name = "HoldBg"
	holdBg.Size = UDim2.new(0.4, 0, 0, 10)
	holdBg.Position = UDim2.new(0.3, 0, 0.82, 0)
	holdBg.BackgroundColor3 = Theme.Bg
	holdBg.BorderSizePixel = 0
	holdBg.Visible = false
	holdBg.Parent = gui
	local holdCorner = Instance.new("UICorner")
	holdCorner.CornerRadius = UDim.new(0, 4)
	holdCorner.Parent = holdBg
	local holdFill = Instance.new("Frame")
	holdFill.Size = UDim2.new(0, 0, 1, 0)
	holdFill.BackgroundColor3 = Theme.Teal
	holdFill.BorderSizePixel = 0
	holdFill.Parent = holdBg
	local holdFillCorner = Instance.new("UICorner")
	holdFillCorner.CornerRadius = UDim.new(0, 4)
	holdFillCorner.Parent = holdFill

	local errorLabel = Instance.new("TextLabel")
	errorLabel.Size = UDim2.new(0.7, 0, 0, 24)
	errorLabel.Position = UDim2.new(0.15, 0, 0.85, 0)
	errorLabel.BackgroundTransparency = 1
	errorLabel.Font = Theme.Font
	errorLabel.TextSize = 14
	errorLabel.TextColor3 = Theme.Danger
	errorLabel.Text = ""
	errorLabel.Visible = false
	errorLabel.Parent = gui

	local self = setmetatable({
		_requestRemote = requestRemote,
		_hud = deps.hud,
		_crafting = deps.crafting,
		_merchant = deps.merchant,
		_dialogue = deps.dialogue,
		_economy = deps.economy,
		_promptLabel = promptLabel,
		_holdBg = holdBg,
		_holdFill = holdFill,
		_errorLabel = errorLabel,
		_activeInteractId = nil :: string?,
		_holding = false,
		_serverDriven = false,
		_multiSwing = false,
		_holdEndsAt = 0,
		_holdSeconds = 0.5,
		_swingIndex = 0,
		_swingCount = 1,
		_errorToken = 0,
		_sessionToken = 0,
	}, InteractionController)

	local function resolveInteractId(prompt: ProximityPrompt): string?
		local tagged: Instance? = prompt.Parent
		while tagged and not CollectionService:HasTag(tagged, TAG) do
			tagged = tagged.Parent
		end
		if tagged == nil then
			return nil
		end
		local interactId = tagged:GetAttribute("InteractId")
		if typeof(interactId) == "string" then
			return interactId
		end
		return nil
	end

	life:Connect(ProximityPromptService.PromptTriggered, function(prompt: ProximityPrompt, triggeringPlayer: Player)
		if triggeringPlayer ~= player then
			return
		end
		local interactId = resolveInteractId(prompt)
		if interactId == nil then
			return
		end
		self:_begin(interactId)
	end)

	life:Connect(resultRemote.OnClientEvent, function(payload: any)
		self:_onResult(payload)
	end)

	life:Connect(RunService.RenderStepped, function()
		if not self._holding then
			return
		end
		local remaining = math.max(0, self._holdEndsAt - os.clock())
		local alpha = 1 - (remaining / math.max(self._holdSeconds, 0.05))
		self._holdFill.Size = UDim2.new(math.clamp(alpha, 0, 1), 0, 1, 0)
		if remaining > 0 then
			return
		end

		-- Current swing/fill finished.
		if self._multiSwing then
			if self._swingIndex < self._swingCount then
				self._swingIndex += 1
				self._holdFill.Size = UDim2.new(0, 0, 1, 0)
				self._holdEndsAt = os.clock() + self._holdSeconds
				self._promptLabel.Text = string.format("Mining… %d/%d", self._swingIndex, self._swingCount)
				return
			end
			-- All client swing bars done; wait for server Complete.
			self._holding = false
			self._holdFill.Size = UDim2.new(1, 0, 1, 0)
			self._promptLabel.Text = "Mining…"
			return
		end

		self._holding = false
		if self._serverDriven then
			self._holdFill.Size = UDim2.new(1, 0, 1, 0)
		else
			self._holdBg.Visible = false
			if self._activeInteractId then
				requestRemote:FireServer({
					action = "Complete",
					interactId = self._activeInteractId,
				})
			end
		end
	end)

	local function applyLayout()
		if HudLayout.isCompact() then
			hint.Size = UDim2.new(0.7, 0, 0, 20)
			hint.Position = UDim2.new(0.15, 0, 1, -96)
			hint.TextSize = 12
			promptLabel.Size = UDim2.new(0.7, 0, 0, 22)
			promptLabel.Position = UDim2.new(0.15, 0, 0.48, 0)
			holdBg.Size = UDim2.new(0.36, 0, 0, 8)
			holdBg.Position = UDim2.new(0.32, 0, 0.54, 0)
			errorLabel.Size = UDim2.new(0.7, 0, 0, 20)
			errorLabel.Position = UDim2.new(0.15, 0, 0.58, 0)
		else
			hint.Size = UDim2.new(0.86, 0, 0, 36)
			hint.Position = UDim2.new(0.07, 0, 0.84, 0)
			hint.TextSize = 14
			promptLabel.Size = UDim2.new(0.7, 0, 0, 28)
			promptLabel.Position = UDim2.new(0.15, 0, 0.78, 0)
			holdBg.Size = UDim2.new(0.4, 0, 0, 10)
			holdBg.Position = UDim2.new(0.3, 0, 0.82, 0)
			errorLabel.Size = UDim2.new(0.7, 0, 0, 24)
			errorLabel.Position = UDim2.new(0.15, 0, 0.85, 0)
		end
	end
	HudLayout.bind(life, applyLayout)

	return self
end

function InteractionController:_showError(message: string)
	self._errorToken += 1
	local token = self._errorToken
	self._errorLabel.Text = message
	self._errorLabel.Visible = true
	task.delay(2, function()
		if self._errorToken == token then
			self._errorLabel.Visible = false
		end
	end)
end

function InteractionController:_clearProgress()
	self._holding = false
	self._multiSwing = false
	self._serverDriven = false
	self._holdBg.Visible = false
	self._holdFill.Size = UDim2.new(0, 0, 1, 0)
	self._promptLabel.Visible = false
	self._promptLabel.Text = ""
end

function InteractionController:_begin(interactId: string)
	self._activeInteractId = interactId
	self._promptLabel.Text = "Interacting…"
	self._promptLabel.Visible = true
	self._requestRemote:FireServer({
		action = "Begin",
		interactId = interactId,
	})
end

function InteractionController:_onResult(payload: any)
	if typeof(payload) ~= "table" then
		return
	end
	if payload.ok ~= true then
		self:_clearProgress()
		self:_showError(tostring(payload.message or "Cannot interact"))
		if self._activeInteractId then
			self._requestRemote:FireServer({
				action = "Cancel",
				interactId = self._activeInteractId,
			})
		end
		self._activeInteractId = nil
		return
	end

	if payload.action == "Begin" then
		self._sessionToken += 1
		self._serverDriven = payload.serverDriven == true
		self._holdBg.Visible = true
		self._holdFill.Size = UDim2.new(0, 0, 1, 0)
		self._promptLabel.Visible = true

		if payload.interactType == "Mine" then
			local hits = math.max(1, math.floor(tonumber(payload.hitCount) or 3))
			local perHit = tonumber(payload.secondsPerHit) or 0.55
			self._multiSwing = true
			self._swingCount = hits
			self._swingIndex = 1
			self._holdSeconds = perHit
			self._holdEndsAt = os.clock() + perHit
			self._holding = true
			self._promptLabel.Text = string.format("Mining… 1/%d", hits)
		else
			self._multiSwing = false
			self._holdSeconds = tonumber(payload.holdSeconds) or 0.5
			self._holdEndsAt = os.clock() + self._holdSeconds
			self._holding = true
			self._promptLabel.Text = string.format("%s…", tostring(payload.interactType or "Interact"))
		end
		return
	end

	if payload.action == "Complete" then
		self:_clearProgress()
		self._activeInteractId = nil

		if payload.interactType == "Mine" and typeof(payload.payload) == "table" then
			local minePayload = payload.payload
			if minePayload.depleted then
				if self._hud then
					self._hud:ShowToast("Ore gathered!")
				end
			elseif self._hud then
				self._hud:ShowToast("Mining interrupted")
			end
		elseif payload.interactType == "Craft" and typeof(payload.payload) == "table" then
			if self._crafting then
				self._crafting:Open(payload.payload, payload.interactId)
			end
		elseif payload.interactType == "Merchant" and typeof(payload.payload) == "table" then
			if self._merchant and typeof(self._merchant.Open) == "function" then
				self._merchant:Open(payload.payload, payload.interactId)
			end
		elseif payload.interactType == "Storage" then
			if self._economy and typeof(self._economy.OpenStorage) == "function" then
				self._economy:OpenStorage()
			end
		elseif payload.interactType == "Marketplace" then
			if self._economy and typeof(self._economy.OpenMarketplace) == "function" then
				self._economy:OpenMarketplace()
			end
		elseif
			payload.interactType == "Talk"
			or payload.interactType == "Checkpoint"
			or payload.interactType == "Discover"
		then
			local talkPayload = payload.payload
			if payload.interactType == "Talk" and typeof(talkPayload) == "table" and talkPayload.openStorage == true and self._economy then
				self._economy:OpenStorage()
			end
			if payload.interactType == "Talk" and typeof(talkPayload) == "table" and typeof(talkPayload.dialogue) == "table" and self._dialogue then
				self._dialogue:Open(talkPayload.dialogue)
			elseif self._hud then
				local msg = payload.message
				if typeof(talkPayload) == "table" and typeof(talkPayload.message) == "string" then
					msg = talkPayload.message
				end
				self._hud:ShowToast(tostring(msg or "Noted."))
			end
		end
	end
end

return InteractionController
