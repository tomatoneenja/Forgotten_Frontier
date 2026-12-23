--!strict
--[[
	Server-authoritative combat: attack intent only from client.
	Validates cooldown, weapon, range/angle, state; applies damage; awards XP/mastery.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local SCOPE = "CombatService"

type PlayerCombatState = {
	health: number,
	maxHealth: number,
	dead: boolean,
	invulnUntil: number,
	lastAttackAt: number,
}

local CombatService = {}
CombatService.__index = CombatService

function CombatService.new(deps: {
	profileService: any,
	inventoryService: any,
	progressionService: any,
	enemyService: any?,
	lootService: any?,
	remoteGate: any,
	combatActionRemote: RemoteEvent,
	combatFeedbackRemote: RemoteEvent,
	loadoutActionRemote: RemoteEvent?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_progression = deps.progressionService,
		_enemies = deps.enemyService,
		_loot = deps.lootService,
		_gate = deps.remoteGate,
		_action = deps.combatActionRemote,
		_feedback = deps.combatFeedbackRemote,
		_loadoutRemote = deps.loadoutActionRemote,
		_state = {} :: { [number]: PlayerCombatState },
		_recentTokens = {} :: { [string]: number },
		_world = nil :: any,
		_dungeon = nil :: any,
		_contribution = nil :: any,
		_events = nil :: any,
	}, CombatService)
	return self
end

function CombatService:SetDungeonService(dungeonService: any)
	self._dungeon = dungeonService
end

function CombatService:SetContributionService(contribution: any)
	self._contribution = contribution
end

function CombatService:SetEventService(eventService: any)
	self._events = eventService
end

function CombatService:SetEnemyService(enemyService: any)
	self._enemies = enemyService
end

function CombatService:SetWorldService(worldService: any)
	self._world = worldService
end

function CombatService:SetLootService(lootService: any)
	self._loot = lootService
end

function CombatService:Start()
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)
	if self._loadoutRemote then
		self._loadoutRemote.OnServerEvent:Connect(function(player: Player, payload: any)
			self:_onLoadout(player, payload)
		end)
	end
	Players.PlayerRemoving:Connect(function(player)
		self._state[player.UserId] = nil
	end)
	self._profiles:OnProfileReady(function(player)
		self:EnsureState(player)
	end)
end

function CombatService:_tokenSeen(player: Player, token: string): boolean
	local key = tostring(player.UserId) .. ":" .. token
	local t = os.clock()
	if self._recentTokens[key] and (t - self._recentTokens[key]) < 20 then
		return true
	end
	self._recentTokens[key] = t
	return false
end

function CombatService:EnsureState(player: Player): PlayerCombatState
	local existing = self._state[player.UserId]
	if existing then
		return existing
	end
	local stats = self._inventory:GetDerivedStats(player)
	local maxHealth = Config.PLAYER_MAX_HEALTH + (stats.maxHealth or 0)
	local state: PlayerCombatState = {
		health = maxHealth,
		maxHealth = maxHealth,
		dead = false,
		invulnUntil = 0,
		lastAttackAt = 0,
	}
	self._state[player.UserId] = state
	self:_pushHealth(player)
	return state
end

function CombatService:_pushHealth(player: Player)
	local state = self._state[player.UserId]
	if state == nil then
		return
	end
	self._feedback:FireClient(player, {
		kind = "Health",
		health = state.health,
		maxHealth = state.maxHealth,
		dead = state.dead,
	})
end

function CombatService:Heal(player: Player, amount: number): boolean
	if typeof(amount) ~= "number" or amount <= 0 then
		return false
	end
	local state = self:EnsureState(player)
	if state.dead then
		return false
	end
	state.health = math.min(state.maxHealth, state.health + math.floor(amount))
	self:_pushHealth(player)
	return true
end

function CombatService:IsAlive(player: Player): boolean
	local state = self:EnsureState(player)
	return not state.dead and state.health > 0
end

function CombatService:ApplyDamageToPlayer(player: Player, amount: number, sourceId: string?)
	local state = self:EnsureState(player)
	if state.dead then
		return
	end
	if os.clock() < state.invulnUntil then
		return
	end
	if self._world and typeof(self._world.IsPlayerSafe) == "function" and self._world:IsPlayerSafe(player) then
		return
	end
	local stats = self._inventory:GetDerivedStats(player)
	local active = self._profiles:GetProfile(player)
	local defenseMult = 1
	if active then
		local mods = Specializations.getModifiers(active.data.progression.specializationChoices, "Combat")
		defenseMult = mods.defenseMult or 1
	end
	local defense = (stats.defense or 0) * defenseMult
	local mitigated = math.max(1, math.floor(amount - defense * 0.5))
	state.health = math.max(0, state.health - mitigated)
	self._feedback:FireClient(player, {
		kind = "HitTaken",
		damage = mitigated,
		sourceId = sourceId,
		health = state.health,
		maxHealth = state.maxHealth,
	})
	if state.health <= 0 then
		self:_defeat(player)
	else
		self:_pushHealth(player)
	end
	if self._contribution then
		if self._dungeon and typeof(self._dungeon.GetRunIdForPlayer) == "function" then
			local runId = self._dungeon:GetRunIdForPlayer(player)
			if typeof(runId) == "string" then
				self._contribution:NoteAction(runId, player.UserId)
			end
		end
		if self._events and typeof(self._events.GetActiveScopeForPlayer) == "function" then
			local scope = self._events:GetActiveScopeForPlayer(player)
			if typeof(scope) == "string" then
				self._contribution:NoteAction(scope, player.UserId)
			end
		end
	end
end

function CombatService:_defeat(player: Player)
	local state = self:EnsureState(player)
	state.dead = true
	state.health = 0
	self._feedback:FireClient(player, { kind = "Defeated" })
	if self._dungeon and typeof(self._dungeon.OnPlayerDefeated) == "function" then
		if self._dungeon:OnPlayerDefeated(player) == true then
			return
		end
	end
	task.delay(Config.PLAYER_RESPAWN_SECONDS, function()
		if player.Parent == nil then
			return
		end
		self:Respawn(player)
	end)
end

function CombatService:Respawn(player: Player)
	local stats = self._inventory:GetDerivedStats(player)
	local maxHealth = Config.PLAYER_MAX_HEALTH + (stats.maxHealth or 0)
	local state = self:EnsureState(player)
	state.dead = false
	state.maxHealth = maxHealth
	state.health = maxHealth
	state.invulnUntil = os.clock() + Config.PLAYER_INVULN_SECONDS
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		local dungeonCf = nil
		if self._dungeon and typeof(self._dungeon.GetRespawnCFrame) == "function" then
			dungeonCf = self._dungeon:GetRespawnCFrame(player)
		end
		if dungeonCf then
			(root :: BasePart).CFrame = dungeonCf
		elseif self._world and typeof(self._world.GetRespawnCFrame) == "function" then
			(root :: BasePart).CFrame = self._world:GetRespawnCFrame(player)
		else
			local spawn = workspace:FindFirstChild("SpawnLocation")
			if spawn and spawn:IsA("BasePart") then
				(root :: BasePart).CFrame = spawn.CFrame + Vector3.new(0, 4, 0)
			end
		end
	end
	self._feedback:FireClient(player, { kind = "Respawned", health = state.health, maxHealth = state.maxHealth })
	self:_pushHealth(player)
end

function CombatService:_getRoot(player: Player): BasePart?
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root
	end
	return nil
end

function CombatService:_angleOk(attackerPos: Vector3, look: Vector3, targetPos: Vector3, angleDeg: number): boolean
	local toTarget = (targetPos - attackerPos)
	if toTarget.Magnitude < 0.05 then
		return true
	end
	local flatLook = Vector3.new(look.X, 0, look.Z)
	local flatTarget = Vector3.new(toTarget.X, 0, toTarget.Z)
	if flatLook.Magnitude < 0.05 or flatTarget.Magnitude < 0.05 then
		return true
	end
	local dot = flatLook.Unit:Dot(flatTarget.Unit)
	local deg = math.deg(math.acos(math.clamp(dot, -1, 1)))
	return deg <= (angleDeg * 0.5 + 5)
end

function CombatService:Attack(player: Player, targetEnemyId: string?, aimDir: Vector3?): Result.Result<any>
	local state = self:EnsureState(player)
	if state.dead then
		return Result.publicErr(Result.Codes.DEAD)
	end
	local weapon = self._inventory:GetActiveWeaponDefinition(player)
	if weapon == nil or weapon.category ~= "Weapon" then
		return Result.publicErr(Result.Codes.NO_WEAPON)
	end
	-- Sword is hotbar-selected like a gather tool: must be the drawn focus to swing.
	if typeof(self._inventory.GetHeldFocus) == "function" and self._inventory:GetHeldFocus(player) ~= "Weapon" then
		return Result.publicErr(Result.Codes.NO_WEAPON)
	end


	local active = self._profiles:GetProfile(player)
	local mods = if active then Specializations.getModifiers(active.data.progression.specializationChoices, "Combat") else {}
	local cooldown = (weapon.attackCooldown or 0.6) / (mods.attackSpeedMult or 1)
	cooldown = math.max(Config.COMBAT_HIT_COOLDOWN_FLOOR, cooldown)
	local now = os.clock()
	if now - state.lastAttackAt < cooldown then
		return Result.publicErr(Result.Codes.ON_COOLDOWN)
	end
	state.lastAttackAt = now

	local root = self:_getRoot(player)
	if root == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if self._world and typeof(self._world.IsPlayerSafe) == "function" and self._world:IsPlayerSafe(player) then
		return Result.publicErr(Result.Codes.DISABLED)
	end

	local look = aimDir
	if typeof(look) ~= "Vector3" or look.Magnitude < 0.05 then
		look = root.CFrame.LookVector
	end

	if self._enemies == nil or typeof(targetEnemyId) ~= "string" then
		self._feedback:FireClient(player, { kind = "AttackSwing", weaponId = weapon.id })
		return Result.ok({ hit = false })
	end

	local enemy = self._enemies:GetEnemy(targetEnemyId)
	if enemy == nil or enemy.state == "Defeated" then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if enemy.allowedUserIds ~= nil and enemy.allowedUserIds[player.UserId] ~= true then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if enemy.ownerKind == "dungeon" then
		local runId = if self._dungeon and typeof(self._dungeon.GetRunIdForPlayer) == "function"
			then self._dungeon:GetRunIdForPlayer(player)
			else nil
		if runId ~= enemy.ownerId then
			return Result.publicErr(Result.Codes.INVALID_TARGET)
		end
	end

	local dist = (enemy.position - root.Position).Magnitude
	local range = (weapon.attackRange or 8) + (Config.COMBAT_PLAYER_RANGE_SLACK or 0)
	if dist > range then
		return Result.publicErr(Result.Codes.OUT_OF_RANGE)
	end

	if not self:_angleOk(root.Position, look :: Vector3, enemy.position, weapon.attackAngleDeg or 90) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end

	local stats = self._inventory:GetDerivedStats(player)
	local base = weapon.baseDamage or 5
	local attackStat = stats.attack or 0
	local damageMult = mods.damageMult or 1
	local raw = (base + attackStat) * damageMult
	local finalDamage = math.max(1, math.floor(raw - (enemy.defense or 0) * 0.4))

	local killed = self._enemies:ApplyDamage(targetEnemyId, finalDamage, player)
	if self._contribution then
		if enemy.ownerKind == "dungeon" and typeof(enemy.ownerId) == "string" then
			self._contribution:AddDamage(enemy.ownerId, player.UserId, finalDamage)
		elseif enemy.ownerKind == "event" and typeof(enemy.ownerId) == "string" then
			self._contribution:AddDamage(enemy.ownerId, player.UserId, finalDamage)
		end
	end
	self._feedback:FireClient(player, {
		kind = "HitDealt",
		targetId = targetEnemyId,
		damage = finalDamage,
		killed = killed,
		damageType = weapon.damageType,
	})

	self._progression:AwardSkillXP(player, "Combat", if killed then Config.COMBAT_XP_PER_KILL else Config.COMBAT_XP_PER_HIT)
	if weapon.weaponCategory then
		self._progression:AwardMasteryXP(
			player,
			weapon.weaponCategory,
			if killed then Config.MASTERY_XP_PER_KILL else Config.MASTERY_XP_PER_HIT
		)
	end

	if killed and self._loot then
		-- Boss and event-boss loot is granted later from contribution eligibility.
		if enemy.boss ~= true then
			self._loot:RollForPlayer(player, enemy.lootTableId, true)
			self._profiles:SaveCheckpoint(player, "CombatKill")
		end
	end

	return Result.ok({ hit = true, damage = finalDamage, killed = killed })
end

function CombatService:_onAction(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "CombatAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		return Validate.maxKeys(p, 6)
	end)
	if not admitted.ok then
		return
	end
	if not self._profiles:IsReady(player) then
		return
	end
	if typeof(payload.clientToken) == "string" and self:_tokenSeen(player, payload.clientToken) then
		return
	end
	local action = payload.action
	if action == "Attack" then
		local aim = payload.aimDir
		local aimVec: Vector3? = nil
		if typeof(aim) == "table" and typeof(aim.x) == "number" then
			aimVec = Vector3.new(aim.x, aim.y or 0, aim.z)
		elseif typeof(aim) == "Vector3" then
			aimVec = aim
		end
		self:Attack(player, payload.targetId, aimVec)
	elseif action == "SwapWeapon" then
		self._inventory:SetActiveWeaponSlot(player, payload.slot)
	end
end

function CombatService:_onLoadout(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "LoadoutAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		return Validate.maxKeys(p, 5)
	end)
	if not admitted.ok then
		return
	end
	if payload.action == "Save" then
		self._inventory:SaveLoadout(player, payload.index or 1)
	elseif payload.action == "Apply" then
		self._inventory:ApplyLoadout(player, payload.index or 1)
	elseif payload.action == "SetAppearance" then
		self._inventory:SetAppearance(player, payload.instanceId, payload.appearanceId)
	end
end

function CombatService:ResetPlayer(player: Player)
	self._state[player.UserId] = nil
end

return CombatService
