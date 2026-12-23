--!strict
--[[
	Data-driven enemy runtime: spawn caps, AI states, cleanup, multiplayer targeting.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Enemies = require(ReplicatedStorage.Shared.definitions.Enemies)
local WorldPresentation = require(ReplicatedStorage.Shared.definitions.WorldPresentation)

local SCOPE = "EnemyService"

export type EnemyRuntime = {
	id: string,
	definitionId: string,
	displayName: string,
	family: string,
	elite: boolean,
	state: string,
	health: number,
	maxHealth: number,
	defense: number,
	damage: number,
	position: Vector3,
	home: Vector3,
	targetUserId: number?,
	lootTableId: string,
	aggroRadius: number,
	leashRadius: number,
	attackRange: number,
	attackWindup: number,
	attackRecovery: number,
	attackCooldown: number,
	moveSpeed: number,
	combatXP: number,
	lastAttackAt: number,
	stateUntil: number,
	respawnAt: number?,
	respawnSeconds: number,
	stuckTimer: number,
	lastPos: Vector3,
	model: Model?,
	noRespawn: boolean,
	boss: boolean,
	ownerKind: string?,
	ownerId: string?,
	allowedUserIds: { [number]: boolean }?,
}

local EnemyService = {}
EnemyService.__index = EnemyService

function EnemyService.new(deps: {
	combatService: any?,
	contractService: any?,
	questService: any?,
	enemyUpdateRemote: RemoteEvent,
	populationCap: number?,
})
	local self = setmetatable({
		_combat = deps.combatService,
		_contracts = deps.contractService,
		_quests = deps.questService,
		_updateRemote = deps.enemyUpdateRemote,
		_cap = deps.populationCap or Config.ENEMY_DEFAULT_POP_CAP,
		_enemies = {} :: { [string]: EnemyRuntime },
		_spawnPoints = {} :: { { definitionId: string, position: Vector3 } },
		_heartbeat = nil :: RBXScriptConnection?,
		_folder = nil :: Folder?,
		_world = nil :: any,
		_onDamaged = nil :: ((EnemyRuntime, number, Player) -> ())?,
		_onDied = nil :: ((EnemyRuntime, Player) -> ())?,
		_bossTicker = nil :: ((EnemyRuntime, number) -> boolean)?,
	}, EnemyService)
	return self
end

function EnemyService:SetDamageHook(hook: (EnemyRuntime, number, Player) -> ())
	self._onDamaged = hook
end

function EnemyService:SetDeathHook(hook: (EnemyRuntime, Player) -> ())
	self._onDied = hook
end

function EnemyService:SetBossTicker(hook: (EnemyRuntime, number) -> boolean)
	self._bossTicker = hook
end

function EnemyService:SetWorldService(worldService: any)
	self._world = worldService
end

function EnemyService:SetCombatService(combat: any)
	self._combat = combat
end

function EnemyService:SetContractService(contracts: any)
	self._contracts = contracts
end

function EnemyService:SetQuestService(questService: any)
	self._quests = questService
end

function EnemyService:Start()
	local folder = Workspace:FindFirstChild("FF_Enemies")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "FF_Enemies"
		folder.Parent = Workspace
	end
	self._folder = folder :: Folder

	self:_discoverSpawnPoints()
	self:_ensurePopulation()

	self._heartbeat = RunService.Heartbeat:Connect(function(dt)
		self:_tick(dt)
	end)

	Players.PlayerRemoving:Connect(function(player)
		for _, enemy in pairs(self._enemies) do
			if enemy.targetUserId == player.UserId then
				enemy.targetUserId = nil
				enemy.state = "Return"
			end
		end
	end)

	Logger.info(SCOPE, string.format("Started with %d spawn points", #self._spawnPoints))
end

function EnemyService:_discoverSpawnPoints()
	self._spawnPoints = {}
	local world = Workspace:FindFirstChild("World")
	local container = if world then world:FindFirstChild("EnemySpawns") else nil
	if container == nil then
		local blockout = Workspace:FindFirstChild("Development")
		local root = if blockout then blockout:FindFirstChild("Blockout") else nil
		container = if root then root:FindFirstChild("EnemySpawns") else nil
	end
	if container then
		for _, child in ipairs(container:GetDescendants()) do
			if child:IsA("BasePart") then
				local defId = child:GetAttribute("EnemyDefinitionId")
				if typeof(defId) == "string" and Enemies.isValid(defId) then
					local inSafe = self._world
						and typeof(self._world.IsPositionSafe) == "function"
						and self._world:IsPositionSafe(child.Position)
					if not inSafe then
						table.insert(self._spawnPoints, { definitionId = defId, position = child.Position })
					end
				end
			end
		end
	end
	-- No hub-adjacent fallback: missing spawn parts means no wilderness population.
	if #self._spawnPoints == 0 then
		Logger.warn(SCOPE, "No EnemySpawns found; wilderness population stays empty")
	end
end

function EnemyService:_countAlive(): number
	local n = 0
	for _, e in pairs(self._enemies) do
		if e.state ~= "Defeated" then
			n += 1
		end
	end
	return n
end

function EnemyService:_createModel(enemy: EnemyRuntime): Model
	local templates = ServerStorage:FindFirstChild("Templates")
	local enemies = templates and templates:FindFirstChild("Enemies")
	local templateName = WorldPresentation.templateForEnemy(enemy.family, enemy.boss)
	local template = enemies and enemies:FindFirstChild(templateName)

	local model: Model
	local part: BasePart
	if template and template:IsA("Model") then
		model = template:Clone()
		model.Name = enemy.displayName
		for _, inst in ipairs(model:GetDescendants()) do
			if inst:IsA("BaseScript") then
				inst:Destroy()
			elseif inst:IsA("BasePart") then
				inst.Anchored = true
			end
		end
		local root = model:FindFirstChild("Root") or model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
		if root == nil or not root:IsA("BasePart") then
			root = Instance.new("Part")
			root.Name = "Root"
			root.Size = Vector3.new(2, 2, 1)
			root.Transparency = 1
			root.Anchored = true
			root.Parent = model
		end
		part = root
		model.PrimaryPart = part
		if enemy.elite then
			pcall(function()
				model:ScaleTo(1.2)
			end)
		elseif enemy.boss then
			pcall(function()
				model:ScaleTo(1.15)
			end)
		end
		model:PivotTo(CFrame.new(enemy.position))
		model:SetAttribute("PLACEHOLDER", false)
	else
		model = Instance.new("Model")
		model.Name = enemy.displayName
		part = Instance.new("Part")
		part.Name = "Root"
		part.Anchored = true
		part.CanCollide = true
		part.Size = if enemy.boss then Vector3.new(8, 11, 8) elseif enemy.elite then Vector3.new(5, 5, 5) else Vector3.new(3.5, 3.5, 3.5)
		part.Color = if enemy.boss
			then Color3.fromRGB(196, 160, 64)
			elseif enemy.family == "Slime" then Color3.fromRGB(90, 200, 120)
			elseif enemy.family == "Bandit" then Color3.fromRGB(160, 90, 70)
			else Color3.fromRGB(140, 110, 80)
		part.Material = Enum.Material.SmoothPlastic
		part.CFrame = CFrame.new(enemy.position)
		part.Parent = model
		model.PrimaryPart = part
		model:SetAttribute("PLACEHOLDER", true)
	end

	model:SetAttribute("FF_EnemyId", enemy.id)
	model:SetAttribute("FF_EnemyDefinitionId", enemy.definitionId)
	model:SetAttribute("FF_Elite", enemy.elite)
	model:SetAttribute("FF_Boss", enemy.boss)

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "Nameplate"
	billboard.Size = UDim2.fromOffset(140, 40)
	billboard.StudsOffset = Vector3.new(0, part.Size.Y * 0.5 + 1.5, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = part

	local label = Instance.new("TextLabel")
	label.Name = "Title"
	label.Size = UDim2.fromScale(1, 0.55)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.TextColor3 = if enemy.elite then Color3.fromRGB(255, 200, 80) else Color3.fromRGB(240, 240, 245)
	label.Text = if enemy.boss then ("◆ " .. enemy.displayName) elseif enemy.elite then ("★ " .. enemy.displayName) else enemy.displayName
	label.Parent = billboard

	local barBg = Instance.new("Frame")
	barBg.Name = "HealthBg"
	barBg.Size = UDim2.new(1, 0, 0.35, 0)
	barBg.Position = UDim2.new(0, 0, 0.6, 0)
	barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
	barBg.BorderSizePixel = 0
	barBg.Parent = billboard

	local bar = Instance.new("Frame")
	bar.Name = "HealthFill"
	bar.Size = UDim2.fromScale(1, 1)
	bar.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
	bar.BorderSizePixel = 0
	bar.Parent = barBg

	model.PrimaryPart = part
	model.Parent = self._folder
	return model
end

function EnemyService:_countWildernessAlive(): number
	local n = 0
	for _, e in pairs(self._enemies) do
		if e.state ~= "Defeated" and e.ownerKind == nil then
			n += 1
		end
	end
	return n
end

function EnemyService:_spawnOne(definitionId: string, position: Vector3, opts: { ownerKind: string?, ownerId: string?, allowedUserIds: { [number]: boolean }?, hpMult: number?, damageMult: number? }?): EnemyRuntime?
	local owned = opts ~= nil and opts.ownerKind ~= nil
	if not owned and self:_countWildernessAlive() >= self._cap then
		return nil
	end
	local def = Enemies.get(definitionId)
	if def == nil then
		return nil
	end
	local hpMult = if opts and opts.hpMult then opts.hpMult else 1
	local damageMult = if opts and opts.damageMult then opts.damageMult else 1
	local id = HttpService:GenerateGUID(false)
	local enemy: EnemyRuntime = {
		id = id,
		definitionId = definitionId,
		displayName = def.displayName,
		family = def.family,
		elite = def.elite == true,
		state = "Idle",
		health = math.max(1, math.floor(def.maxHealth * hpMult)),
		maxHealth = math.max(1, math.floor(def.maxHealth * hpMult)),
		defense = def.defense,
		damage = math.max(1, math.floor(def.damage * damageMult)),
		position = position,
		home = position,
		targetUserId = nil,
		lootTableId = def.lootTableId,
		aggroRadius = def.aggroRadius,
		leashRadius = def.leashRadius,
		attackRange = def.attackRange,
		attackWindup = def.attackWindup,
		attackRecovery = def.attackRecovery,
		attackCooldown = def.attackCooldown,
		moveSpeed = def.moveSpeed,
		combatXP = def.combatXP,
		lastAttackAt = 0,
		stateUntil = 0,
		respawnAt = nil,
		respawnSeconds = def.respawnSeconds,
		stuckTimer = 0,
		lastPos = position,
		model = nil,
		noRespawn = def.noRespawn == true or owned,
		boss = def.boss == true,
		ownerKind = if opts then opts.ownerKind else nil,
		ownerId = if opts then opts.ownerId else nil,
		allowedUserIds = if opts then opts.allowedUserIds else nil,
	}
	enemy.model = self:_createModel(enemy)
	self._enemies[id] = enemy
	self:_replicate(enemy)
	return enemy
end

function EnemyService:_ensurePopulation()
	for _, sp in ipairs(self._spawnPoints) do
		if self:_countWildernessAlive() >= self._cap then
			break
		end
		self:_spawnOne(sp.definitionId, sp.position)
	end
end

function EnemyService:_updateNameplate(enemy: EnemyRuntime)
	local model = enemy.model
	if model == nil then
		return
	end
	local root = model.PrimaryPart
	if root == nil then
		return
	end
	local billboard = root:FindFirstChild("Nameplate")
	if billboard == nil then
		return
	end
	local bg = billboard:FindFirstChild("HealthBg")
	local fill = bg and bg:FindFirstChild("HealthFill")
	if fill and fill:IsA("Frame") then
		fill.Size = UDim2.fromScale(math.clamp(enemy.health / math.max(1, enemy.maxHealth), 0, 1), 1)
	end
end

function EnemyService:_replicate(enemy: EnemyRuntime)
	self:_updateNameplate(enemy)
	self._updateRemote:FireAllClients({
		id = enemy.id,
		definitionId = enemy.definitionId,
		displayName = enemy.displayName,
		elite = enemy.elite,
		state = enemy.state,
		health = enemy.health,
		maxHealth = enemy.maxHealth,
		position = { x = enemy.position.X, y = enemy.position.Y, z = enemy.position.Z },
	})
end

function EnemyService:_nearestPlayer(enemy: EnemyRuntime): (Player?, number)
	local best: Player? = nil
	local bestDist = math.huge
	for _, player in ipairs(Players:GetPlayers()) do
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			local allowed = enemy.allowedUserIds == nil or enemy.allowedUserIds[player.UserId] == true
			local safe = self._world
				and typeof(self._world.IsPositionSafe) == "function"
				and self._world:IsPositionSafe(root.Position)
			if allowed and not safe then
				local d = (root.Position - enemy.position).Magnitude
				if d < bestDist then
					bestDist = d
					best = player
				end
			end
		end
	end
	return best, bestDist
end

function EnemyService:_playerPosition(userId: number): Vector3?
	local player = Players:GetPlayerByUserId(userId)
	if player == nil then
		return nil
	end
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then
		return root.Position
	end
	return nil
end

function EnemyService:_setModelPosition(enemy: EnemyRuntime)
	if enemy.model then
		enemy.model:PivotTo(CFrame.new(enemy.position))
	end
end

function EnemyService:_tick(dt: number)
	local now = os.clock()
	for id, enemy in pairs(self._enemies) do
		if enemy.state == "Defeated" then
			if enemy.respawnAt and now >= enemy.respawnAt then
				if enemy.model then
					enemy.model:Destroy()
					enemy.model = nil
				end
				self._enemies[id] = nil
				if not enemy.noRespawn and self:_countWildernessAlive() < self._cap then
					self:_spawnOne(enemy.definitionId, enemy.home)
				end
			end
		elseif enemy.boss and self._bossTicker then
			self._bossTicker(enemy, dt)
			self:_setModelPosition(enemy)
			self:_replicate(enemy)
		else
		-- Stuck detection
		if (enemy.position - enemy.lastPos).Magnitude < 0.05 and (enemy.state == "Chase" or enemy.state == "Return") then

			enemy.stuckTimer += dt
			if enemy.stuckTimer > 2.5 then
				-- Pathfinding fallback: snap toward destination
				local dest = enemy.home
				if enemy.targetUserId then
					dest = self:_playerPosition(enemy.targetUserId) or enemy.home
				end
				local dir = (dest - enemy.position)
				if dir.Magnitude > 1 then
					enemy.position = enemy.position + dir.Unit * math.min(6, dir.Magnitude)
					self:_setModelPosition(enemy)
				end
				enemy.stuckTimer = 0
			end
		else
			enemy.stuckTimer = 0
		end
		enemy.lastPos = enemy.position

		if enemy.state == "Idle" or enemy.state == "Patrol" then
			local player, dist = self:_nearestPlayer(enemy)
			if player and dist <= enemy.aggroRadius then
				enemy.state = "Alert"
				enemy.stateUntil = now + 0.4
				enemy.targetUserId = player.UserId
				self:_replicate(enemy)
			elseif enemy.state == "Idle" and math.random() < 0.002 then
				enemy.state = "Patrol"
			elseif enemy.state == "Patrol" then
				local wander = enemy.home + Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
				local dir = wander - enemy.position
				if dir.Magnitude > 0.5 then
					enemy.position += dir.Unit * enemy.moveSpeed * 0.35 * dt
					self:_setModelPosition(enemy)
				end
			end
		elseif enemy.state == "Alert" then
			if now >= enemy.stateUntil then
				enemy.state = "Chase"
				self:_replicate(enemy)
			end
		elseif enemy.state == "Chase" then
			local pos = if enemy.targetUserId then self:_playerPosition(enemy.targetUserId) else nil
			if pos == nil then
				enemy.state = "Return"
				enemy.targetUserId = nil
			else
				local homeDist = (enemy.position - enemy.home).Magnitude
				if homeDist > enemy.leashRadius then
					enemy.state = "Return"
					enemy.targetUserId = nil
				else
					local dist = (pos - enemy.position).Magnitude
					if dist <= enemy.attackRange then
						enemy.state = "Windup"
						enemy.stateUntil = now + enemy.attackWindup
						self:_replicate(enemy)
					else
						local dir = pos - enemy.position
						enemy.position += dir.Unit * enemy.moveSpeed * dt
						self:_setModelPosition(enemy)
					end
				end
			end
		elseif enemy.state == "Windup" then
			-- Telegraph visible via state replicate
			if now >= enemy.stateUntil then
				enemy.state = "Attack"
				enemy.stateUntil = now + 0.1
				self:_replicate(enemy)
			end
		elseif enemy.state == "Attack" then
			if now - enemy.lastAttackAt >= enemy.attackCooldown then
				enemy.lastAttackAt = now
				if enemy.targetUserId and self._combat then
					local targetPlayer = Players:GetPlayerByUserId(enemy.targetUserId)
					local pos = self:_playerPosition(enemy.targetUserId)
					local hitSlack = Config.COMBAT_ENEMY_HIT_SLACK or 0.35
					if targetPlayer and pos and (pos - enemy.position).Magnitude <= enemy.attackRange + hitSlack then
						self._combat:ApplyDamageToPlayer(targetPlayer, enemy.damage, enemy.id)
					end

				end
				enemy.state = "Recovery"
				enemy.stateUntil = now + enemy.attackRecovery
				self:_replicate(enemy)
			else
				enemy.state = "Chase"
			end
		elseif enemy.state == "Recovery" then
			if now >= enemy.stateUntil then
				enemy.state = "Chase"
			end
		elseif enemy.state == "Return" then
			local dir = enemy.home - enemy.position
			if dir.Magnitude < 1.5 then
				enemy.position = enemy.home
				enemy.state = "Idle"
				self:_setModelPosition(enemy)
				self:_replicate(enemy)
			else
				enemy.position += dir.Unit * enemy.moveSpeed * dt
				self:_setModelPosition(enemy)
			end
		end
		end -- not Defeated
	end
end


function EnemyService:GetEnemy(id: string): EnemyRuntime?
	return self._enemies[id]
end

function EnemyService:SpawnOwned(
	definitionId: string,
	position: Vector3,
	opts: { ownerKind: string, ownerId: string, allowedUserIds: { [number]: boolean }?, hpMult: number?, damageMult: number? }
): EnemyRuntime?
	return self:_spawnOne(definitionId, position, opts)
end

function EnemyService:DespawnOwner(ownerKind: string, ownerId: string)
	for id, enemy in pairs(self._enemies) do
		if enemy.ownerKind == ownerKind and enemy.ownerId == ownerId then
			if enemy.model then
				enemy.model:Destroy()
			end
			self._enemies[id] = nil
		end
	end
end

function EnemyService:CountOwnerAlive(ownerKind: string, ownerId: string): number
	local n = 0
	for _, enemy in pairs(self._enemies) do
		if enemy.ownerKind == ownerKind and enemy.ownerId == ownerId and enemy.state ~= "Defeated" then
			n += 1
		end
	end
	return n
end

function EnemyService:GetOwnerEnemies(ownerKind: string, ownerId: string): { EnemyRuntime }
	local list = {}
	for _, enemy in pairs(self._enemies) do
		if enemy.ownerKind == ownerKind and enemy.ownerId == ownerId then
			table.insert(list, enemy)
		end
	end
	return list
end

function EnemyService:ApplyDamage(enemyId: string, amount: number, attacker: Player): boolean
	local enemy = self._enemies[enemyId]
	if enemy == nil or enemy.state == "Defeated" then
		return false
	end
	enemy.health = math.max(0, enemy.health - amount)
	enemy.targetUserId = attacker.UserId
	if self._onDamaged then
		self._onDamaged(enemy, amount, attacker)
	end
	if enemy.state == "Idle" or enemy.state == "Patrol" or enemy.state == "Return" then
		enemy.state = "Chase"
	end
	self:_replicate(enemy)
	if enemy.health <= 0 then
		enemy.state = "Defeated"
		enemy.respawnAt = os.clock() + enemy.respawnSeconds
		if enemy.model then
			for _, d in ipairs(enemy.model:GetDescendants()) do
				if d:IsA("BasePart") then
					d.Transparency = 0.7
					d.CanCollide = false
				end
			end
		end
		self:_replicate(enemy)
		if self._contracts then
			self._contracts:ReportDefeat(attacker, enemy.definitionId)
		end
		if self._quests and typeof(self._quests.OnKill) == "function" then
			self._quests:OnKill(attacker, enemy.definitionId)
		end
		if self._onDied then
			self._onDied(enemy, attacker)
		end
		-- Cleanup model later on respawn
		task.delay(3, function()
			local e = self._enemies[enemyId]
			if e and e.state == "Defeated" and e.model then
				e.model:Destroy()
				e.model = nil
			end
		end)
		return true
	end
	return false
end

return EnemyService
