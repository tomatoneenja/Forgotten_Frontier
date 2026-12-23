--!strict
--[[
	Mining + Woodcutting node resolution. Server grants drops + XP only.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local Nodes = require(ReplicatedStorage.Shared.definitions.Nodes)
local EquipmentSlots = require(ReplicatedStorage.Shared.definitions.EquipmentSlots)
local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)

local SCOPE = "GatheringService"

local GatheringService = {}
GatheringService.__index = GatheringService

type NodeRuntime = {
	health: number,
	state: string,
	respawnAt: number?,
}

function GatheringService.new(deps: {
	profileService: any,
	inventoryService: any,
	progressionService: any,
	interactionService: any,
	questService: any?,
	contractService: any?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_progression = deps.progressionService,
		_interaction = deps.interactionService,
		_quests = deps.questService,
		_contracts = deps.contractService,
		_runtime = {} :: { [string]: NodeRuntime },
	}, GatheringService)
	return self
end

function GatheringService:SetQuestService(questService: any)
	self._quests = questService
end

function GatheringService:SetContractService(contractService: any)
	self._contracts = contractService
end

function GatheringService:Start()
	self._interaction:RegisterHandler("Mine", function(player, info, _action)
		return self:HandleGatherChannel(player, info, nil)
	end)
	self._interaction:RegisterHandler("Chop", function(player, info, _action)
		return self:HandleGatherChannel(player, info, nil)
	end)
end

function GatheringService:_runtimeFor(info): NodeRuntime
	local key = info.interactId
	local rt = self._runtime[key]
	local defId = info.definitionId or "node_copper_vein_01"
	local def = Nodes.get(defId)
	local maxHealth = if def then def.maxHealth else 3
	if rt == nil then
		rt = { health = maxHealth, state = "Active", respawnAt = nil }
		self._runtime[key] = rt
		info.instance:SetAttribute("NodeState", "Active")
		info.instance:SetAttribute("NodeHealth", maxHealth)
		info.instance:SetAttribute("NodeMaxHealth", maxHealth)
	end
	if rt.state == "Depleted" and rt.respawnAt and os.clock() >= rt.respawnAt then
		rt.health = maxHealth
		rt.state = "Active"
		rt.respawnAt = nil
		info.instance:SetAttribute("NodeState", "Active")
		info.instance:SetAttribute("NodeHealth", maxHealth)
		self:_setVisualDepleted(info.instance, false)
	end
	return rt
end

function GatheringService:_setVisualDepleted(instance: Instance, depleted: boolean)
	local transparency = if depleted then 0.55 else 0
	if instance:IsA("BasePart") then
		instance.Transparency = transparency
	end
	for _, child in ipairs(instance:GetDescendants()) do
		if child:IsA("BasePart") and child.Name ~= "InteractionAnchor" then
			child.Transparency = transparency
		end
		-- Tree stump cue
		if depleted and child:IsA("BasePart") and child.Name == "Foliage" then
			child.Transparency = 1
		end
	end
	instance:SetAttribute("NodeState", if depleted then "Depleted" else "Active")
	instance:SetAttribute("IsStump", depleted)
end

function GatheringService:_toolStatKey(toolType: string): string
	if toolType == "Pickaxe" then
		return "miningPower"
	elseif toolType == "Axe" then
		return "woodcuttingPower"
	end
	return "miningPower"
end

function GatheringService:_validateGather(player: Player, info, def): Result.Result<boolean>
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	local skill = active.data.progression.skills[def.skillId]
	if skill == nil or skill.level < def.requiredSkillLevel then
		return Result.publicErr(Result.Codes.SKILL_TOO_LOW)
	end

	local toolId = self._inventory:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
	if toolId == nil then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	local toolDef = Items.get(toolId)
	if toolDef == nil or toolDef.toolType ~= def.requiredToolType then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	local needToolLevel = def.requiredToolLevel or def.requiredSkillLevel
	if (toolDef.minSkillLevel or 1) < needToolLevel then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end

	-- Draw gather tool into hands for the channel (weapons sheath on back).
	if typeof(self._inventory.SetHeldFocus) == "function" then
		self._inventory:SetHeldFocus(player, "Tool")
	end
	if Config.MINING_REQUIRE_HELD_TOOL then
		if not self._inventory:IsHoldingDefinition(player, toolId) then
			-- Brief wait for visual equip retry
			task.wait(0.2)
			if not self._inventory:IsHoldingDefinition(player, toolId) then
				return Result.publicErr(Result.Codes.MISSING_TOOL)
			end
		end
	end

	return Result.ok(true)
end


function GatheringService:_getPower(player: Player, def): number
	local power = self._inventory:GetToolPower(player, def.requiredToolType, self:_toolStatKey(def.requiredToolType))
	local active = self._profiles:GetProfile(player)
	if active then
		local mods = Specializations.getModifiers(active.data.progression.specializationChoices, def.skillId)
		local speed = mods.speedMult or 1
		-- Higher speed => effectively more power per swing window (TEMPORARY)
		power = math.max(1, math.floor(power * speed + 0.01))
	end
	return math.max(1, power)
end

function GatheringService:_hitCooldown(player: Player, skillId: string): number
	local base = Config.MINING_HIT_COOLDOWN_SECONDS
	local active = self._profiles:GetProfile(player)
	if active then
		local mods = Specializations.getModifiers(active.data.progression.specializationChoices, skillId)
		local speed = mods.speedMult or 1
		return base / math.max(0.5, speed)
	end
	return base
end

function GatheringService:EstimateMineHits(player: Player, info): number
	local defId = info.definitionId or "node_copper_vein_01"
	local def = Nodes.get(defId)
	if def == nil then
		return 1
	end
	local power = self:_getPower(player, def)
	return math.max(1, math.ceil(def.maxHealth / power))
end

function GatheringService:EstimateMineSeconds(player: Player, info): number
	local defId = info.definitionId or "node_copper_vein_01"
	local def = Nodes.get(defId)
	local skillId = if def then def.skillId else "Mining"
	return self:EstimateMineHits(player, info) * self:_hitCooldown(player, skillId)
end

function GatheringService:HandleMineHit(player: Player, info): Result.Result<any>
	return self:HandleGatherChannel(player, info, 1)
end

function GatheringService:HandleMineChannel(player: Player, info, maxHits: number?): Result.Result<any>
	return self:HandleGatherChannel(player, info, maxHits)
end

function GatheringService:HandleGatherChannel(player: Player, info, maxHits: number?): Result.Result<any>
	local defId = info.definitionId or "node_copper_vein_01"
	local def = Nodes.get(defId)
	if def == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end

	local rt = self:_runtimeFor(info)
	if rt.state ~= "Active" or rt.health <= 0 then
		return Result.publicErr(Result.Codes.NODE_DEPLETED)
	end

	local gate = self:_validateGather(player, info, def)
	if not gate.ok then
		return gate
	end

	local power = self:_getPower(player, def)
	local hitLimit = maxHits or math.ceil(def.maxHealth / power) + 2
	local granted = {} :: { { definitionId: string, quantity: number } }
	local hitsDone = 0
	local depleted = false
	local cooldown = self:_hitCooldown(player, def.skillId)

	while hitsDone < hitLimit and rt.health > 0 and rt.state == "Active" do
		task.wait(cooldown)

		gate = self:_validateGather(player, info, def)
		if not gate.ok then
			if hitsDone == 0 then
				return gate
			end
			break
		end
		if not self._interaction:ValidateProximity(player, info).ok then
			if hitsDone == 0 then
				return Result.publicErr(Result.Codes.OUT_OF_RANGE)
			end
			break
		end

		power = self:_getPower(player, def)
		rt.health = math.max(0, rt.health - power)
		info.instance:SetAttribute("NodeHealth", rt.health)
		hitsDone += 1

		if rt.health <= 0 then
			depleted = true
			break
		end
		rt = self:_runtimeFor(info)
	end

	if depleted then
		rt.state = "Depleted"
		rt.respawnAt = os.clock() + def.respawnSeconds
		self:_setVisualDepleted(info.instance, true)

		local active = self._profiles:GetProfile(player)
		local mods = if active
			then Specializations.getModifiers(active.data.progression.specializationChoices, def.skillId)
			else {}
		local yieldMult = mods.yieldMult or 1
		local rareBonus = mods.rareChanceBonus or 0

		for _, drop in ipairs(def.dropTable) do
			local qty = math.random(drop.minQuantity, drop.maxQuantity)
			qty = math.max(1, math.floor(qty * yieldMult + 0.01))
			if self._inventory:CanAdd(player, drop.definitionId, qty) then
				local addResult = self._inventory:AddItem(player, drop.definitionId, qty)
				if addResult.ok then
					table.insert(granted, { definitionId = drop.definitionId, quantity = qty })
					if self._contracts then
						self._contracts:ReportGather(player, drop.definitionId, qty)
					end
					if self._quests and typeof(self._quests.OnGather) == "function" then
						self._quests:OnGather(player, drop.definitionId, qty)
					end
				end
			else
				Logger.warn(SCOPE, string.format("Drop failed user=%d inventory full", player.UserId))
			end
		end

		-- Rare bonus drop
		if def.rareDrop then
			local chance = (def.rareChance or 0) + rareBonus
			if math.random() < math.clamp(chance, 0, 0.5) then
				local qty = math.random(def.rareDrop.minQuantity, def.rareDrop.maxQuantity)
				if self._inventory:CanAdd(player, def.rareDrop.definitionId, qty) then
					self._inventory:AddItem(player, def.rareDrop.definitionId, qty)
					table.insert(granted, { definitionId = def.rareDrop.definitionId, quantity = qty })
				end
			end
		end

		if def.discoveryId and active then
			active.data.world.discoveries[def.discoveryId] = true
			active.data.collections[def.discoveryId] = true
		end

		local xp = Nodes.getSkillXP(def)
		self._progression:AwardSkillXP(player, def.skillId, xp)
		self._profiles:SaveCheckpoint(player, def.skillId .. "Deplete")

		-- Quest gather progress is reported per drop via OnGather.

		task.delay(def.respawnSeconds, function()
			local current = self._runtime[info.interactId]
			if current and current.state == "Depleted" and current.respawnAt and os.clock() >= current.respawnAt - 0.05 then
				current.health = def.maxHealth
				current.state = "Active"
				current.respawnAt = nil
				info.instance:SetAttribute("NodeHealth", def.maxHealth)
				self:_setVisualDepleted(info.instance, false)
			end
		end)
	end

	Logger.info(
		SCOPE,
		string.format(
			"GatherChannel user=%d node=%s skill=%s hits=%d depleted=%s",
			player.UserId,
			info.interactId,
			def.skillId,
			hitsDone,
			tostring(depleted)
		)
	)

	if hitsDone <= 0 and not depleted then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end

	return Result.ok({
		nodeHealth = rt.health,
		nodeMaxHealth = def.maxHealth,
		depleted = depleted,
		granted = granted,
		hits = hitsDone,
		skillXP = if depleted then Nodes.getSkillXP(def) else 0,
		miningXP = if depleted then Nodes.getSkillXP(def) else 0,
	})
end

return GatheringService
