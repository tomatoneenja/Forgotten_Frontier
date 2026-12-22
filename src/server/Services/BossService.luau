--!strict
--[[
	Telegraphed boss attacks. All damaging hits are preceded by a visible ground indicator.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Bosses = require(ReplicatedStorage.Shared.definitions.Bosses)

local BossService = {}
BossService.__index = BossService

function BossService.new(deps: {
	combatService: any,
	enemyService: any,
	dungeonUpdateRemote: RemoteEvent?,
})
	local self = setmetatable({
		_combat = deps.combatService,
		_enemies = deps.enemyService,
		_update = deps.dungeonUpdateRemote,
		_state = {} :: { [string]: any },
	}, BossService)
	return self
end

function BossService:_ensure(enemy: any)
	local state = self._state[enemy.id]
	if state == nil then
		state = {
			phase = 1,
			nextAttackAt = os.clock() + 1.5,
			busyUntil = 0,
			attackIndex = 1,
			telegraph = nil :: Part?,
		}
		self._state[enemy.id] = state
	end
	return state
end

function BossService:_clearTelegraph(state: any)
	if state.telegraph then
		state.telegraph:Destroy()
		state.telegraph = nil
	end
end

function BossService:_showTelegraph(enemy: any, attack: any, targetPos: Vector3)
	local folder = Workspace:FindFirstChild("FF_Telegraphs")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "FF_Telegraphs"
		folder.Parent = Workspace
	end
	local part = Instance.new("Part")
	part.Name = "Telegraph_PH"
	part.Anchored = true
	part.CanCollide = false
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromRGB(220, 80, 70)
	part.Transparency = 0.35
	part:SetAttribute("PLACEHOLDER", true)
	if attack.shape == "Ring" then
		part.Shape = Enum.PartType.Cylinder
		part.Size = Vector3.new(0.4, attack.radius * 2, attack.radius * 2)
		part.CFrame = CFrame.new(enemy.position + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, math.rad(90))
	elseif attack.shape == "Arc" then
		local flat = Vector3.new(targetPos.X - enemy.position.X, 0, targetPos.Z - enemy.position.Z)
		if flat.Magnitude < 0.1 then
			flat = Vector3.new(0, 0, -1)
		end
		local forward = flat.Unit
		part.Size = Vector3.new(attack.radius * 1.2, 0.4, attack.radius)
		part.CFrame = CFrame.lookAt(
			enemy.position + forward * (attack.radius * 0.5) + Vector3.new(0, 0.3, 0),
			enemy.position + forward + Vector3.new(0, 0.3, 0)
		)
	else
		part.Shape = Enum.PartType.Cylinder
		part.Size = Vector3.new(0.4, attack.radius * 2, attack.radius * 2)
		part.CFrame = CFrame.new(targetPos + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, math.rad(90))
	end
	part.Parent = folder
	return part
end

function BossService:_playersInShape(enemy: any, attack: any, origin: Vector3, forward: Vector3?): { Player }
	local hit = {}
	for _, player in ipairs(Players:GetPlayers()) do
		if enemy.allowedUserIds == nil or enemy.allowedUserIds[player.UserId] == true then
			local char = player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if root and root:IsA("BasePart") and self._combat:IsAlive(player) then
				local offset = root.Position - origin
				local dist = offset.Magnitude
				if attack.shape == "Ring" then
					-- Safe gap: inner 40% of the ring is a readable dodge pocket.
					if dist <= attack.radius and dist >= attack.radius * 0.4 then
						table.insert(hit, player)
					end
				elseif attack.shape == "Arc" then
					local face = forward or Vector3.new(0, 0, -1)
					local flat = Vector3.new(offset.X, 0, offset.Z)
					if dist <= attack.radius and flat.Magnitude > 0.05 and flat.Unit:Dot(face) >= 0.25 then
						table.insert(hit, player)
					end
				elseif dist <= attack.radius then
					table.insert(hit, player)
				end
			end
		end
	end
	return hit
end

function BossService:TickBoss(enemy: any, _dt: number): boolean
	if enemy.state == "Defeated" then
		local state = self._state[enemy.id]
		if state then
			self:_clearTelegraph(state)
			self._state[enemy.id] = nil
		end
		return true
	end

	local spec = Bosses.getByEnemyId(enemy.definitionId)
	if spec == nil then
		return false
	end
	local state = self:_ensure(enemy)
	local ratio = enemy.health / math.max(1, enemy.maxHealth)
	if state.phase == 1 and ratio <= spec.phaseTwoHealthRatio then
		state.phase = 2
		enemy.state = "Alert"
		if self._update then
			self._update:FireAllClients({
				kind = "BossPhase",
				bossId = spec.id,
				phase = 2,
				message = spec.displayName .. " shifts into a second phase.",
			})
		end
	end

	-- Keep boss near home; simple chase toward nearest allowed player.
	local nearest: Player? = nil
	local nearestDist = math.huge
	local nearestPos: Vector3? = nil
	for _, player in ipairs(Players:GetPlayers()) do
		if enemy.allowedUserIds == nil or enemy.allowedUserIds[player.UserId] == true then
			local char = player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if root and root:IsA("BasePart") and self._combat:IsAlive(player) then
				local d = (root.Position - enemy.position).Magnitude
				if d < nearestDist then
					nearestDist = d
					nearest = player
					nearestPos = root.Position
				end
			end
		end
	end
	if nearest then
		enemy.targetUserId = nearest.UserId
	end

	local now = os.clock()
	if now < state.busyUntil then
		return true
	end

	if nearestPos and nearestDist > 8 then
		local dir = nearestPos - enemy.position
		if dir.Magnitude > 0.1 then
			enemy.position += dir.Unit * enemy.moveSpeed * _dt
			if enemy.model and enemy.model.PrimaryPart then
				enemy.model.PrimaryPart.CFrame = CFrame.new(enemy.position)
			end
		end
	end

	if now < state.nextAttackAt or nearestPos == nil then
		return true
	end

	local available = {}
	for _, attack in ipairs(spec.attacks) do
		if state.phase >= attack.phaseMin then
			table.insert(available, attack)
		end
	end
	if #available == 0 then
		return true
	end
	local attack = available[((state.attackIndex - 1) % #available) + 1]
	state.attackIndex += 1

	self:_clearTelegraph(state)
	state.telegraph = self:_showTelegraph(enemy, attack, nearestPos)
	enemy.state = "Windup"
	state.busyUntil = now + attack.telegraphSeconds
	local origin = if attack.shape == "Circle" then nearestPos else enemy.position
	local face = Vector3.new(nearestPos.X - enemy.position.X, 0, nearestPos.Z - enemy.position.Z)
	if face.Magnitude < 0.1 then
		face = Vector3.new(0, 0, -1)
	else
		face = face.Unit
	end
	task.delay(attack.telegraphSeconds, function()
		local live = self._enemies:GetEnemy(enemy.id)
		if live == nil or live.state == "Defeated" then
			self:_clearTelegraph(state)
			return
		end
		live.state = "Attack"
		for _, player in ipairs(self:_playersInShape(live, attack, origin, face)) do
			self._combat:ApplyDamageToPlayer(player, math.floor(live.damage * attack.damageMult), live.id)
		end
		live.state = "Recovery"
		state.busyUntil = os.clock() + attack.recoverySeconds
		state.nextAttackAt = state.busyUntil + 0.35
		task.delay(attack.recoverySeconds, function()
			self:_clearTelegraph(state)
			local again = self._enemies:GetEnemy(enemy.id)
			if again and again.state ~= "Defeated" then
				again.state = "Chase"
			end
		end)
	end)
	return true
end

function BossService:Start()
	-- Ticker is invoked from EnemyService.
end

return BossService
