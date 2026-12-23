--!strict
--[[
	Reusable interaction admission: range, cooldown, character state, target state.
	Does not grant rewards — domain services do that after InteractComplete.
]]

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "InteractionService"
local TAG = "FF_Interactable"

export type InteractableInfo = {
	instance: Instance,
	interactId: string,
	interactType: string,
	anchor: BasePart,
	definitionId: string?,
	stationType: string?,
	radius: number,
}

local InteractionService = {}
InteractionService.__index = InteractionService

function InteractionService.new(deps: {
	profileService: any,
	remoteGate: any,
	requestRemote: RemoteEvent,
	resultRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_gate = deps.remoteGate,
		_requestRemote = deps.requestRemote,
		_resultRemote = deps.resultRemote,
		_cooldowns = {} :: { [number]: { [string]: number } },
		_busy = {} :: { [number]: string? },
		_clickDebounce = {} :: { [number]: boolean? },
		_handlers = {} :: { [string]: (Player, InteractableInfo, string) -> Result.Result<any> },
		_registry = {} :: { [string]: InteractableInfo },
		_gathering = nil :: any,
	}, InteractionService)
	return self
end

function InteractionService:SetGatheringService(gatheringService: any)
	self._gathering = gatheringService
end

function InteractionService:RegisterHandler(interactType: string, handler: (Player, InteractableInfo, string) -> Result.Result<any>)
	self._handlers[interactType] = handler
end

function InteractionService:Start()
	self:_rebuildRegistry()
	CollectionService:GetInstanceAddedSignal(TAG):Connect(function()
		self:_rebuildRegistry()
	end)
	CollectionService:GetInstanceRemovedSignal(TAG):Connect(function()
		self:_rebuildRegistry()
	end)

	self._requestRemote.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onRequest(player, payload)
	end)
end

function InteractionService:_findAnchor(instance: Instance): BasePart?
	if instance:IsA("BasePart") then
		local named = instance:FindFirstChild("InteractionAnchor")
		if named and named:IsA("BasePart") then
			return named
		end
		return instance
	end
	local anchor = instance:FindFirstChild("InteractionAnchor", true)
	if anchor and anchor:IsA("BasePart") then
		return anchor
	end
	local primary = if instance:IsA("Model") then instance.PrimaryPart else nil
	if primary then
		return primary
	end
	return instance:FindFirstChildWhichIsA("BasePart", true)
end

function InteractionService:_ensureServerPrompt(instance: Instance, anchor: BasePart, interactType: string, radius: number)
	local existing = anchor:FindFirstChild("FF_Prompt")
	if existing and existing:IsA("ProximityPrompt") then
		existing.MaxActivationDistance = radius
		existing.RequiresLineOfSight = false
		existing.Enabled = true
		existing.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
	else
		if existing then
			existing:Destroy()
		end

		local actionText = "Interact"
		local objectText = "Target"
		if interactType == "Mine" then
			actionText = "Mine"
			objectText = "Ore Vein"
		elseif interactType == "Chop" then
			actionText = "Chop"
			objectText = "Tree"
		elseif interactType == "Fish" then
			actionText = "Fish"
			objectText = "Fishing Spot"
		elseif interactType == "Craft" then
			actionText = "Use"
			objectText = "Forge"
		elseif interactType == "Merchant" then
			actionText = "Trade"
			objectText = "Merchant"
		elseif interactType == "Talk" then
			actionText = "Talk"
			local display = instance:GetAttribute("DisplayName")
			objectText = if typeof(display) == "string" and display ~= "" then display else "Marker"
		elseif interactType == "Checkpoint" then
			actionText = "Rest"
			objectText = "Checkpoint"
		elseif interactType == "Discover" then
			actionText = "Inspect"
			objectText = "Discovery"
		elseif interactType == "Storage" then
			actionText = "Open"
			objectText = "Storage"
		elseif interactType == "Marketplace" then
			actionText = "Browse"
			objectText = "Marketplace"
		end



		local prompt = Instance.new("ProximityPrompt")
		prompt.Name = "FF_Prompt"
		prompt.ActionText = actionText
		prompt.ObjectText = objectText
		prompt.HoldDuration = 0 -- client handles hold UX; tap/press E to start
		prompt.MaxActivationDistance = radius
		prompt.RequiresLineOfSight = false
		prompt.KeyboardKeyCode = Enum.KeyCode.E
		prompt.GamepadKeyCode = Enum.KeyCode.ButtonX
		prompt.Style = Enum.ProximityPromptStyle.Default
		prompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
		prompt.UIOffset = Vector2.new(0, -40)
		prompt.Parent = anchor
	end

	-- Click fallback: Mine/Chop = full channel; Craft = open UI once (not on forge Base slab).
	local clickHost: BasePart? = nil
	if interactType == "Mine" or interactType == "Chop" or interactType == "Fish" then
		clickHost = if instance:IsA("BasePart")
			then instance
			else (instance:FindFirstChild("Body") :: BasePart?) or instance:FindFirstChildWhichIsA("BasePart", true)
	elseif interactType == "Craft" then

		local anvil = instance:FindFirstChild("Anvil")
		if anvil and anvil:IsA("BasePart") then
			clickHost = anvil
		end
	elseif interactType == "Merchant" then
		clickHost = if instance:IsA("BasePart")
			then instance
			else instance:FindFirstChildWhichIsA("BasePart", true)
	end


	if clickHost then
		-- Remove stale click detectors on other parts (e.g. forge Base).
		if instance:IsA("Model") then
			for _, d in ipairs(instance:GetDescendants()) do
				if d:IsA("ClickDetector") and d.Name == "FF_Click" and d.Parent ~= clickHost then
					d:Destroy()
				end
			end
		end

		local click = clickHost:FindFirstChild("FF_Click")
		if click == nil then
			click = Instance.new("ClickDetector")
			click.Name = "FF_Click"
			click.MaxActivationDistance = radius
			click.Parent = clickHost
			click.MouseClick:Connect(function(player: Player)
				local interactIdAttr = instance:GetAttribute("InteractId")
				if typeof(interactIdAttr) ~= "string" then
					return
				end
				local interactId = interactIdAttr :: string
				if self._clickDebounce[player.UserId] then
					return
				end
				self._clickDebounce[player.UserId] = true
				task.delay(0.4, function()
					self._clickDebounce[player.UserId] = nil
				end)

				if interactType == "Craft" or interactType == "Merchant" then
					-- Open forge/shop UI without fighting the mine channel flow.
					if self._busy[player.UserId] then
						return
					end
					local info = self._registry[interactId]
					if info == nil then
						return
					end
					local prox = self:ValidateProximity(player, info)
					if not prox.ok then
						self:_fireResult(player, prox)
						return
					end
					local handler = self._handlers[interactType]
					if handler == nil then
						return
					end
					local outcome = handler(player, info, "Complete")
					if outcome.ok then
						self:_fireResult(player, {
							ok = true,
							code = Result.Codes.OK,
							action = "Complete",
							interactId = interactId,
							interactType = interactType,
							payload = outcome.value,
						})
					else
						self:_fireResult(player, outcome)
					end
					return
				end


				-- Mine: Begin alone starts the full server channel.
				self:_onRequest(player, { action = "Begin", interactId = interactId })
			end)
		else
			(click :: ClickDetector).MaxActivationDistance = radius
		end
	end
end

function InteractionService:_rebuildRegistry()
	table.clear(self._registry)
	for _, instance in ipairs(CollectionService:GetTagged(TAG)) do
		local interactId = instance:GetAttribute("InteractId")
		local interactType = instance:GetAttribute("InteractType")
		if typeof(interactId) == "string" and interactId ~= "" and typeof(interactType) == "string" then
			local anchor = self:_findAnchor(instance)
			if anchor then
				local radiusAttr = instance:GetAttribute("InteractRadius")
				local radius = if typeof(radiusAttr) == "number" then radiusAttr else Config.INTERACTION_DEFAULT_RANGE
				self:_ensureServerPrompt(instance, anchor, interactType, radius)
				self._registry[interactId] = {
					instance = instance,
					interactId = interactId,
					interactType = interactType,
					anchor = anchor,
					definitionId = if typeof(instance:GetAttribute("DefinitionId")) == "string"
						then instance:GetAttribute("DefinitionId") :: string
						else nil,
					stationType = if typeof(instance:GetAttribute("StationType")) == "string"
						then instance:GetAttribute("StationType") :: string
						else nil,
					radius = radius,
				}
			end
		end
	end
	Logger.info(SCOPE, string.format("Registry rebuilt count=%d", self:_countRegistry()))
end

function InteractionService:_countRegistry(): number
	local n = 0
	for _ in pairs(self._registry) do
		n += 1
	end
	return n
end

function InteractionService:Get(interactId: string): InteractableInfo?
	return self._registry[interactId]
end

function InteractionService:IsNearType(player: Player, interactType: string, npcId: string?): boolean
	for _, info in pairs(self._registry) do
		if info.interactType == interactType or (npcId ~= nil and info.instance:GetAttribute("NpcId") == npcId) then
			local prox = self:ValidateProximity(player, info)
			if prox.ok then
				return true
			end
		end
	end
	return false
end

function InteractionService:_characterRoot(player: Player): BasePart?
	local character = player.Character
	if character == nil then
		return nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid == nil or humanoid.Health <= 0 then
		return nil
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root
	end
	return nil
end

function InteractionService:ValidateProximity(player: Player, info: InteractableInfo): Result.Result<boolean>
	local root = self:_characterRoot(player)
	if root == nil then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local distance = (root.Position - info.anchor.Position).Magnitude
	if distance > info.radius then
		return Result.publicErr(Result.Codes.OUT_OF_RANGE)
	end
	return Result.ok(true)
end

function InteractionService:_onCooldown(player: Player, interactId: string): boolean
	local map = self._cooldowns[player.UserId]
	if map == nil then
		return false
	end
	local untilTime = map[interactId]
	return untilTime ~= nil and os.clock() < untilTime
end

function InteractionService:SetCooldown(player: Player, interactId: string, seconds: number)
	local map = self._cooldowns[player.UserId]
	if map == nil then
		map = {}
		self._cooldowns[player.UserId] = map
	end
	map[interactId] = os.clock() + seconds
end

function InteractionService:ClearBusy(player: Player)
	self._busy[player.UserId] = nil
end

function InteractionService:_fireResult(player: Player, payload: any)
	self._resultRemote:FireClient(player, payload)
end

function InteractionService:_onRequest(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "InteractionRequest", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		local keys = Validate.maxKeys(p, 4)
		if not keys.ok then
			return keys
		end
		local action = Validate.stringField(p, "action", 1, 24)
		if not action.ok then
			return action
		end
		local idCheck = Validate.stringField(p, "interactId", 1, 64)
		if not idCheck.ok then
			return idCheck
		end
		return { ok = true }
	end)
	if not admitted.ok then
		self:_fireResult(player, { ok = false, code = admitted.code, message = admitted.message })
		return
	end
	if not self._profiles:IsReady(player) then
		self:_fireResult(player, Result.publicErr(Result.Codes.NOT_READY))
		return
	end

	local action = payload.action :: string
	local interactId = payload.interactId :: string

	if action == "Cancel" then
		if self._busy[player.UserId] == interactId then
			self._busy[player.UserId] = nil
		end
		self:_fireResult(player, { ok = true, code = Result.Codes.CANCELLED, interactId = interactId, action = "Cancel" })
		return
	end

	local info = self._registry[interactId]
	if info == nil then
		self:_fireResult(player, Result.publicErr(Result.Codes.INVALID_TARGET))
		return
	end

	if action == "Begin" then
		if self._busy[player.UserId] then
			self:_fireResult(player, Result.publicErr(Result.Codes.BUSY))
			return
		end
		if self:_onCooldown(player, interactId) then
			self:_fireResult(player, Result.publicErr(Result.Codes.ON_COOLDOWN))
			return
		end
		local prox = self:ValidateProximity(player, info)
		if not prox.ok then
			self:_fireResult(player, prox)
			return
		end
		-- Depleted / inactive targets
		local state = info.instance:GetAttribute("NodeState")
		if state == "Depleted" and (info.interactType == "Mine" or info.interactType == "Chop") then
			self:_fireResult(player, Result.publicErr(Result.Codes.NODE_DEPLETED))
			return
		end

		local holdSeconds = 0.45
		local hitCount = 1
		local secondsPerHit = Config.MINING_HIT_COOLDOWN_SECONDS
		local isGatherChannel = info.interactType == "Mine" or info.interactType == "Chop"
		if isGatherChannel then
			if self._gathering and typeof(self._gathering.EstimateMineHits) == "function" then
				hitCount = self._gathering:EstimateMineHits(player, info)
			else
				hitCount = 3
			end
			holdSeconds = hitCount * secondsPerHit
		elseif info.interactType == "Fish" then
			holdSeconds = 0.35
			hitCount = 1
		end


		-- Craft / Merchant open instantly. Never leave sticky busy from a hold.
		if
			info.interactType == "Craft"
			or info.interactType == "Merchant"
			or info.interactType == "Talk"
			or info.interactType == "Checkpoint"
			or info.interactType == "Discover"
			or info.interactType == "Storage"
			or info.interactType == "Marketplace"
		then
			if self._busy[player.UserId] then
				self:_fireResult(player, Result.publicErr(Result.Codes.BUSY))
				return
			end
			local handler = self._handlers[info.interactType]
			if handler == nil then
				self:_fireResult(player, Result.publicErr(Result.Codes.INVALID_TARGET))
				return
			end
			local outcome = handler(player, info, "Complete")
			self:SetCooldown(player, interactId, 0.35)
			if outcome.ok then
				self:_fireResult(player, {
					ok = true,
					code = Result.Codes.OK,
					action = "Complete",
					interactId = interactId,
					interactType = info.interactType,
					payload = outcome.value,
				})
			else
				self:_fireResult(player, outcome)
			end
			return
		end


		self._busy[player.UserId] = interactId
		-- Safety: never leave a player stuck BUSY if client drops Complete.
		local busyToken = interactId
		task.delay(math.max(holdSeconds + 2, 4), function()
			if self._busy[player.UserId] == busyToken then
				self._busy[player.UserId] = nil
			end
		end)

		self:_fireResult(player, {
			ok = true,
			code = Result.Codes.OK,
			action = "Begin",
			interactId = interactId,
			interactType = info.interactType,
			holdSeconds = holdSeconds,
			hitCount = hitCount,
			secondsPerHit = secondsPerHit,
			serverDriven = isGatherChannel or info.interactType == "Fish",
		})

		-- Gathering / fishing channels run on the server from Begin.
		if isGatherChannel or info.interactType == "Fish" then
			local channelType = info.interactType
			task.spawn(function()
				local handler = self._handlers[channelType]
				local outcome = if handler
					then handler(player, info, "Complete")
					else Result.publicErr(Result.Codes.INVALID_TARGET)
				if self._busy[player.UserId] == interactId then
					self._busy[player.UserId] = nil
				end
				self:SetCooldown(player, interactId, 1.0)
				if outcome.ok then
					self:_fireResult(player, {
						ok = true,
						code = Result.Codes.OK,
						action = "Complete",
						interactId = interactId,
						interactType = channelType,
						payload = outcome.value,
					})
				else
					self:_fireResult(player, outcome)
				end
			end)
		end
		return
	end

	if action == "Complete" then
		-- Gather/Fish/Craft completion is server-driven from Begin; ignore client Complete spam.
		if
			info.interactType == "Mine"
			or info.interactType == "Chop"
			or info.interactType == "Fish"
			or info.interactType == "Craft"
			or info.interactType == "Merchant"
			or info.interactType == "Talk"
			or info.interactType == "Checkpoint"
			or info.interactType == "Discover"
			or info.interactType == "Storage"
			or info.interactType == "Marketplace"
		then
			return
		end

		if self._busy[player.UserId] ~= interactId then
			-- Stale Complete after timeout/cancel — ignore quietly (don't flash BUSY).
			return
		end
		if self:_onCooldown(player, interactId) then
			self._busy[player.UserId] = nil
			self:_fireResult(player, Result.publicErr(Result.Codes.ON_COOLDOWN))
			return
		end
		local prox = self:ValidateProximity(player, info)
		if not prox.ok then
			self._busy[player.UserId] = nil
			self:_fireResult(player, prox)
			return
		end

		local handler = self._handlers[info.interactType]
		if handler == nil then
			self._busy[player.UserId] = nil
			if info.interactType == "Talk" then
				self:SetCooldown(player, interactId, 1)
				self:_fireResult(player, {
					ok = true,
					code = Result.Codes.OK,
					action = "Complete",
					interactId = interactId,
					interactType = "Talk",
					message = "Interaction marker ready.",
				})
				return
			end
			self:_fireResult(player, Result.publicErr(Result.Codes.INVALID_TARGET))
			return
		end

		local outcome = handler(player, info, action)
		self._busy[player.UserId] = nil
		local cd = if info.interactType == "Mine" then 1.0 else 0.5
		self:SetCooldown(player, interactId, cd)
		if outcome.ok then
			local value = outcome.value
			self:_fireResult(player, {
				ok = true,
				code = Result.Codes.OK,
				action = "Complete",
				interactId = interactId,
				interactType = info.interactType,
				payload = value,
			})
		else
			self:_fireResult(player, outcome)
		end
		return
	end

	self:_fireResult(player, Result.publicErr(Result.Codes.INVALID_PAYLOAD))
end

function InteractionService:ResetPlayer(player: Player)
	self._cooldowns[player.UserId] = nil
	self._busy[player.UserId] = nil
	self._clickDebounce[player.UserId] = nil
end

return InteractionService
