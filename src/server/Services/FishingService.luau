--!strict
--[[
	Cast → wait/bite → reel window → catch/fail. Server validates all timing.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local FishingSpots = require(ReplicatedStorage.Shared.definitions.FishingSpots)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local EquipmentSlots = require(ReplicatedStorage.Shared.definitions.EquipmentSlots)
local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "FishingService"

type FishSession = {
	spotId: string,
	interactId: string,
	phase: string, -- Casting | Waiting | Bite | Done
	biteAt: number,
	reelDeadline: number,
	catchEntry: any?,
}

local FishingService = {}
FishingService.__index = FishingService

function FishingService.new(deps: {
	profileService: any,
	inventoryService: any,
	progressionService: any,
	interactionService: any,
	contractService: any?,
	questService: any?,
	remoteGate: any,
	fishingActionRemote: RemoteEvent,
	feedbackRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_progression = deps.progressionService,
		_interaction = deps.interactionService,
		_contracts = deps.contractService,
		_quests = deps.questService,
		_gate = deps.remoteGate,
		_action = deps.fishingActionRemote,
		_feedback = deps.feedbackRemote,
		_sessions = {} :: { [number]: FishSession },
	}, FishingService)
	return self
end

function FishingService:SetContractService(contracts: any)
	self._contracts = contracts
end

function FishingService:SetQuestService(questService: any)
	self._quests = questService
end

function FishingService:Start()
	self._interaction:RegisterHandler("Fish", function(player, info, _action)
		return self:BeginCast(player, info)
	end)
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)
end

local function pickCatch(entries, rareBonus: number)
	local adjusted = {}
	local total = 0
	for _, e in ipairs(entries) do
		local w = e.weight
		if e.rare then
			w = w * (1 + rareBonus)
		end
		total += w
		table.insert(adjusted, { entry = e, weight = w })
	end
	local roll = math.random() * total
	local acc = 0
	for _, row in ipairs(adjusted) do
		acc += row.weight
		if roll <= acc then
			return row.entry
		end
	end
	return entries[1]
end

function FishingService:_validateRod(player: Player, spot): Result.Result<boolean>
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local fishing = active.data.progression.skills.Fishing
	if fishing == nil or fishing.level < spot.requiredSkillLevel then
		return Result.publicErr(Result.Codes.SKILL_TOO_LOW)
	end
	local toolId = self._inventory:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
	if toolId == nil then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	local toolDef = Items.get(toolId)
	if toolDef == nil or toolDef.toolType ~= spot.requiredToolType then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	local needToolLevel = spot.requiredToolLevel or spot.requiredSkillLevel
	if (toolDef.minSkillLevel or 1) < needToolLevel then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	if typeof(self._inventory.SetHeldFocus) == "function" then
		self._inventory:SetHeldFocus(player, "Tool")
	end
	if Config.MINING_REQUIRE_HELD_TOOL and not self._inventory:IsHoldingDefinition(player, toolId) then
		task.wait(0.2)
		if not self._inventory:IsHoldingDefinition(player, toolId) then
			return Result.publicErr(Result.Codes.MISSING_TOOL)
		end
	end
	return Result.ok(true)
end


function FishingService:BeginCast(player: Player, info): Result.Result<any>
	local spotId = info.definitionId or "spot_pond_01"
	local spot = FishingSpots.get(spotId)
	if spot == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local prox = self._interaction:ValidateProximity(player, info)
	if not prox.ok then
		return prox
	end
	local rod = self:_validateRod(player, spot)
	if not rod.ok then
		return rod
	end

	local active = self._profiles:GetProfile(player)
	local mods = Specializations.getModifiers(active.data.progression.specializationChoices, "Fishing")
	local waitMin = spot.waitMin or Config.FISHING_WAIT_MIN
	local waitMax = spot.waitMax or Config.FISHING_WAIT_MAX
	local wait = waitMin + math.random() * (waitMax - waitMin)
	local reelWindow = (spot.reelWindow or Config.FISHING_REEL_WINDOW) + (mods.reelWindowBonus or 0)
	reelWindow = math.max(0.8, reelWindow)

	local catchEntry = pickCatch(spot.catchTable, mods.rareChanceBonus or 0)
	local biteAt = os.clock() + wait
	self._sessions[player.UserId] = {
		spotId = spotId,
		interactId = info.interactId,
		phase = "Waiting",
		biteAt = biteAt,
		reelDeadline = biteAt + reelWindow,
		catchEntry = catchEntry,
	}

	if self._feedback then
		self._feedback:FireClient(player, { kind = "FishCast", spotId = spotId })
	end
	-- Schedule bite cue
	task.delay(wait, function()
		local session = self._sessions[player.UserId]
		if session == nil or session.phase ~= "Waiting" then
			return
		end
		session.phase = "Bite"
		if self._feedback then
			self._feedback:FireClient(player, {
				kind = "FishBite",
				reelWindow = reelWindow,
				deadline = session.reelDeadline,
			})
		end
	end)

	return Result.ok({ phase = "Waiting", wait = wait, reelWindow = reelWindow })
end

function FishingService:Reel(player: Player): Result.Result<any>
	local session = self._sessions[player.UserId]
	if session == nil then
		return Result.publicErr(Result.Codes.FISHING_STATE)
	end
	local now = os.clock()
	if session.phase == "Waiting" then
		self._sessions[player.UserId] = nil
		if self._feedback then
			self._feedback:FireClient(player, { kind = "FishFail", reason = "early" })
		end
		return Result.publicErr(Result.Codes.FISHING_STATE)
	end
	if session.phase ~= "Bite" or now > session.reelDeadline then
		self._sessions[player.UserId] = nil
		if self._feedback then
			self._feedback:FireClient(player, { kind = "FishFail", reason = "late" })
		end
		return Result.publicErr(Result.Codes.FISHING_STATE)
	end

	local entry = session.catchEntry
	self._sessions[player.UserId] = nil
	if entry == nil then
		return Result.publicErr(Result.Codes.INTERNAL)
	end

	local qty = if entry.maxQuantity > entry.minQuantity
		then math.random(entry.minQuantity, entry.maxQuantity)
		else entry.minQuantity

	if not self._inventory:CanAdd(player, entry.definitionId, qty) then
		return Result.publicErr(Result.Codes.INVENTORY_FULL)
	end
	local added = self._inventory:AddItem(player, entry.definitionId, qty)
	if not added.ok then
		return added
	end

	self._progression:AwardSkillXP(player, "Fishing", entry.xp or 12)
	local active = self._profiles:GetProfile(player)
	if active and entry.collectionId then
		active.data.collections[entry.collectionId] = true
		if entry.rare then
			active.data.world.discoveries["fish_" .. entry.definitionId] = true
		end
		self._profiles:MarkDirty(player)
	end
	if self._contracts then
		self._contracts:ReportCatch(player, entry.definitionId, qty)
	end
	if self._quests and typeof(self._quests.OnCatch) == "function" then
		self._quests:OnCatch(player, entry.definitionId, qty)
	end
	self._profiles:SaveCheckpoint(player, "FishCatch")

	if self._feedback then
		self._feedback:FireClient(player, {
			kind = "FishCatch",
			definitionId = entry.definitionId,
			quantity = qty,
			rare = entry.rare == true,
		})
	end
	Logger.info(SCOPE, string.format("Catch user=%d item=%s qty=%d", player.UserId, entry.definitionId, qty))
	return Result.ok({ definitionId = entry.definitionId, quantity = qty })
end

function FishingService:_onAction(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "FishingAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		return Validate.maxKeys(p, 4)
	end)
	if not admitted.ok then
		return
	end
	if payload.action == "Reel" then
		self:Reel(player)
	elseif payload.action == "Cancel" then
		self._sessions[player.UserId] = nil
	end
end

function FishingService:ResetPlayer(player: Player)
	self._sessions[player.UserId] = nil
end

return FishingService
