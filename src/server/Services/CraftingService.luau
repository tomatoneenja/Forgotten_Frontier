--!strict
--[[
	Atomic recipe consume/grant at craft stations.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Recipes = require(ReplicatedStorage.Shared.definitions.Recipes)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "CraftingService"

local CraftingService = {}
CraftingService.__index = CraftingService

function CraftingService.new(deps: {
	profileService: any,
	inventoryService: any,
	progressionService: any,
	interactionService: any,
	remoteGate: any,
	craftRequestRemote: RemoteEvent,
	craftResultRemote: RemoteEvent,
	contractService: any?,
	questService: any?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_progression = deps.progressionService,
		_interaction = deps.interactionService,
		_gate = deps.remoteGate,
		_requestRemote = deps.craftRequestRemote,
		_resultRemote = deps.craftResultRemote,
		_contracts = deps.contractService,
		_quests = deps.questService,
		_recentTokens = {} :: { [string]: number },
	}, CraftingService)
	return self
end

function CraftingService:SetContractService(contractService: any)
	self._contracts = contractService
end

function CraftingService:SetQuestService(questService: any)
	self._quests = questService
end

function CraftingService:_recipeUnlocked(player: Player, recipe): boolean
	if recipe.requiresUnlock == false or recipe.requiresUnlock == nil then
		-- Starter recipes always known; still mark knownRecipes
		return true
	end
	return self._progression:KnowsRecipe(player, recipe.id)
end

function CraftingService:Start()
	self._interaction:RegisterHandler("Craft", function(player, info, _action)
		local stationType = info.stationType or "Forge"
		local list = {}
		for _, recipe in ipairs(Recipes.forStation(stationType)) do
			local unlocked = self:_recipeUnlocked(player, recipe)
			table.insert(list, {
				id = recipe.id,
				displayName = recipe.displayName,
				ingredients = recipe.ingredients,
				outputDefinitionId = recipe.outputDefinitionId,
				outputQuantity = recipe.outputQuantity,
				unlocked = unlocked,
				canCraft = unlocked and self:_canCraftOnce(player, recipe),
			})
		end
		return Result.ok({ stationType = stationType, recipes = list })
	end)

	self._requestRemote.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onCraft(player, payload)
	end)
end

function CraftingService:_tokenSeen(player: Player, token: string): boolean
	local key = tostring(player.UserId) .. ":" .. token
	local t = os.clock()
	local seen = self._recentTokens[key]
	if seen and (t - seen) < 30 then
		return true
	end
	self._recentTokens[key] = t
	return false
end

function CraftingService:_canCraftOnce(player: Player, recipe): boolean
	for _, ing in ipairs(recipe.ingredients) do
		if self._inventory:CountOf(player, ing.definitionId) < ing.quantity then
			return false
		end
	end
	return self._inventory:CanAdd(player, recipe.outputDefinitionId, recipe.outputQuantity)
end

function CraftingService:Craft(player: Player, recipeId: string, quantity: number, stationInteractId: string?): Result.Result<any>
	if typeof(recipeId) ~= "string" or not Recipes.isValid(recipeId) then
		return Result.publicErr(Result.Codes.INVALID_RECIPE)
	end
	if typeof(quantity) ~= "number" or quantity ~= quantity or quantity < 1 or quantity ~= math.floor(quantity) then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	quantity = math.floor(math.clamp(quantity, 1, Config.CRAFT_BATCH_MAX))

	local recipe = Recipes.get(recipeId)
	assert(recipe ~= nil)

	if not self._profiles:IsReady(player) then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	if not self:_recipeUnlocked(player, recipe) then
		return Result.publicErr(Result.Codes.RECIPE_LOCKED)
	end

	local active = self._profiles:GetProfile(player)
	local skill = active.data.progression.skills[recipe.skillId]
	if skill == nil or skill.level < recipe.requiredSkillLevel then
		return Result.publicErr(Result.Codes.SKILL_TOO_LOW)
	end


	-- Station proximity is required for station recipes (anti-anywhere craft).
	if typeof(stationInteractId) ~= "string" or stationInteractId == "" then
		return Result.publicErr(Result.Codes.WRONG_STATION)
	end
	local info = self._interaction:Get(stationInteractId)
	if info == nil or info.interactType ~= "Craft" then
		return Result.publicErr(Result.Codes.WRONG_STATION)
	end
	local stationType = info.stationType or "Forge"
	if stationType ~= recipe.stationType then
		return Result.publicErr(Result.Codes.WRONG_STATION)
	end
	local prox = self._interaction:ValidateProximity(player, info)
	if not prox.ok then
		return prox
	end

	-- Validate full batch ingredients + capacity
	for _, ing in ipairs(recipe.ingredients) do
		local need = ing.quantity * quantity
		if self._inventory:CountOf(player, ing.definitionId) < need then
			return Result.publicErr(Result.Codes.MISSING_MATERIALS)
		end
	end
	local outQty = recipe.outputQuantity * quantity
	if not self._inventory:CanAdd(player, recipe.outputDefinitionId, outQty) then
		return Result.publicErr(Result.Codes.INVENTORY_FULL)
	end

	-- Atomic consume then grant
	for _, ing in ipairs(recipe.ingredients) do
		local need = ing.quantity * quantity
		local removed = self._inventory:RemoveByDefinition(player, ing.definitionId, need)
		if not removed.ok then
			Logger.error(SCOPE, "Ingredient remove failed mid-craft — unexpected")
			return removed
		end
	end

	-- Refining yield bonus (TEMPORARY): chance for +1 output on refining recipes
	local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)
	local mods = Specializations.getModifiers(active.data.progression.specializationChoices, "Smithing")
	local bonusOut = 0
	if recipe.isRefining and (mods.refineYieldBonus or 0) > 0 then
		for _ = 1, quantity do
			if math.random() < mods.refineYieldBonus then
				bonusOut += 1
			end
		end
	end
	local finalOut = outQty + bonusOut
	if bonusOut > 0 and not self._inventory:CanAdd(player, recipe.outputDefinitionId, finalOut) then
		finalOut = outQty
		bonusOut = 0
	end

	local granted = self._inventory:AddItem(player, recipe.outputDefinitionId, finalOut)
	if not granted.ok then
		for _, ing in ipairs(recipe.ingredients) do
			self._inventory:AddItem(player, ing.definitionId, ing.quantity * quantity)
		end
		return granted
	end

	self._progression:AwardSkillXP(player, recipe.skillId, (recipe.xp or 8) * quantity)
	if self._contracts then
		self._contracts:ReportCraft(player, recipeId, quantity)
	end
	if self._quests and typeof(self._quests.OnCraft) == "function" then
		self._quests:OnCraft(player, recipeId, quantity, recipe.isRefining == true)
	end
	self._profiles:SaveCheckpoint(player, "Craft:" .. recipeId)
	Logger.info(SCOPE, string.format("Craft ok user=%d recipe=%s qty=%d", player.UserId, recipeId, quantity))

	return Result.ok({
		recipeId = recipeId,
		quantity = quantity,
		outputDefinitionId = recipe.outputDefinitionId,
		outputQuantity = finalOut,
	})
end


function CraftingService:_onCraft(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "CraftRequest", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		local keys = Validate.maxKeys(p, 5)
		if not keys.ok then
			return keys
		end
		local recipe = Validate.stringField(p, "recipeId", 1, 64)
		if not recipe.ok then
			return recipe
		end
		local token = Validate.stringField(p, "clientToken", 1, 64)
		if not token.ok then
			return token
		end
		if p.quantity ~= nil then
			local q = Validate.numberField(p, "quantity", 1, Config.CRAFT_BATCH_MAX)
			if not q.ok then
				return q
			end
		end
		return { ok = true }
	end)
	if not admitted.ok then
		self._resultRemote:FireClient(player, admitted)
		return
	end
	if self:_tokenSeen(player, payload.clientToken) then
		return
	end

	local qty = if typeof(payload.quantity) == "number" then payload.quantity else 1
	local outcome = self:Craft(player, payload.recipeId, qty, payload.interactId)
	self._resultRemote:FireClient(player, outcome)
end

return CraftingService
