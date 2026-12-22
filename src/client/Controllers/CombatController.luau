--!strict
--[[
	Client combat intent only. Never sends damage/xp/rewards.
	Sword works like a hotbar tool: select weapon slot, then click monsters to hit.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local HudLayout = require(script.Parent.Parent.UI.HudLayout)

local CombatController = {}
CombatController.__index = CombatController

local function enemyIdFromInstance(inst: Instance?): string?
	local cur: Instance? = inst
	while cur do
		if cur:IsA("Model") then
			local id = cur:GetAttribute("FF_EnemyId")
			if typeof(id) == "string" then
				return id
			end
		end
		cur = cur.Parent
	end
	return nil
end

function CombatController.new(life: any, deps: { hotbar: any }?)
	local remotes = ReplicatedStorage:WaitForChild("Remotes")
	local action = remotes:WaitForChild(RemoteNames.CombatAction) :: RemoteEvent
	local invSnapshot = remotes:WaitForChild(RemoteNames.InventorySnapshot) :: RemoteEvent
	local enemyUpdate = remotes:WaitForChild(RemoteNames.EnemyUpdate) :: RemoteEvent
	local player = Players.LocalPlayer

	local self = setmetatable({
		_action = action,
		_last = 0,
		_heldFocus = "Weapon",
		_hotbar = if deps then deps.hotbar else nil,
		_hasWeapon = false,
	}, CombatController)

	-- Drain EnemyUpdate so the remote queue cannot fill; nameplates are server-owned.
	life:Connect(enemyUpdate.OnClientEvent, function(_payload: any) end)

	life:Connect(invSnapshot.OnClientEvent, function(snapshot: any)
		if typeof(snapshot) ~= "table" then
			return
		end
		if typeof(snapshot.heldFocus) == "string" then
			self._heldFocus = snapshot.heldFocus
		end
		self._hasWeapon = typeof(snapshot.activeWeaponName) == "string" and snapshot.activeWeaponName ~= ""
	end)

	local function weaponReady(): boolean
		local focus = self._heldFocus
		if self._hotbar and typeof(self._hotbar.GetHeldFocus) == "function" then
			focus = self._hotbar:GetHeldFocus()
		end
		return focus == "Weapon" and self._hasWeapon
	end

	local function pickTargetFromMouse(): string?
		local cam = workspace.CurrentCamera
		if cam == nil then
			return nil
		end
		local mouse = player:GetMouse()
		local origin = cam.CFrame.Position
		local dir = (mouse.Hit.Position - origin)
		if dir.Magnitude < 0.05 then
			dir = cam.CFrame.LookVector
		else
			dir = dir.Unit
		end
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		local char = player.Character
		if char then
			params.FilterDescendantsInstances = { char }
		end
		local result = workspace:Raycast(origin, dir * 120, params)
		if result then
			local id = enemyIdFromInstance(result.Instance)
			if id then
				return id
			end
		end
		-- Soft fallback: nearest enemy near mouse hit within short radius
		local hitPos = if result then result.Position else mouse.Hit.Position
		local folder = workspace:FindFirstChild("FF_Enemies")
		if folder == nil then
			return nil
		end
		local bestId: string? = nil
		local best = 6
		for _, model in ipairs(folder:GetChildren()) do
			if model:IsA("Model") then
				local id = model:GetAttribute("FF_EnemyId")
				local part = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
				if typeof(id) == "string" and part and part:IsA("BasePart") then
					local dist = (part.Position - hitPos).Magnitude
					if dist < best then
						best = dist
						bestId = id
					end
				end
			end
		end
		return bestId
	end

	local function nearestEnemy(): string?
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local folder = workspace:FindFirstChild("FF_Enemies")
		if folder == nil or root == nil or not root:IsA("BasePart") then
			return nil
		end
		local bestId: string? = nil
		local best = 45
		for _, model in ipairs(folder:GetChildren()) do
			if model:IsA("Model") then
				local id = model:GetAttribute("FF_EnemyId")
				local part = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
				if typeof(id) == "string" and part and part:IsA("BasePart") then
					local dist = (part.Position - root.Position).Magnitude
					if dist < best then
						best = dist
						bestId = id
					end
				end
			end
		end
		return bestId
	end

	local function fireAttack(targetId: string?)
		if not weaponReady() then
			return
		end
		if typeof(targetId) ~= "string" then
			return
		end
		local now = os.clock()
		if now - self._last < 0.2 then
			return
		end
		self._last = now
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local look = Vector3.new(0, 0, -1)
		if root and root:IsA("BasePart") then
			look = root.CFrame.LookVector
		end
		action:FireServer({
			action = "Attack",
			targetId = targetId,
			aimDir = { x = look.X, y = look.Y, z = look.Z },
			clientToken = HttpService:GenerateGUID(false),
		})
	end

	life:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			-- Ignore clicks on HUD / bag / hotbar
			local pos = UserInputService:GetMouseLocation()
			local over = player.PlayerGui:GetGuiObjectsAtPosition(pos.X, pos.Y)
			for _, obj in ipairs(over) do
				local screen = obj:FindFirstAncestorOfClass("ScreenGui")
				if screen and (screen.Name == "FF_Hotbar"
					or screen.Name == "FF_Inventory"
					or screen.Name == "FF_InventoryChrome"
					or screen.Name == "FF_Skills"
					or screen.Name == "FF_Crafting"
					or screen.Name == "FF_CombatPad"
					or screen.Name == "FF_HUD")
				then
					-- Allow world clicks through transparent HUD chrome except solid buttons
					if obj:IsA("GuiButton") or obj:IsA("TextBox") then
						return
					end
					if screen.Name ~= "FF_HUD" then
						return
					end
				end
			end
			fireAttack(pickTargetFromMouse())
		elseif input.KeyCode == Enum.KeyCode.ButtonR2 or input.KeyCode == Enum.KeyCode.ButtonB then
			fireAttack(nearestEnemy())
		end
	end)

	-- Mobile: bottom-right attack button (nearest foe while weapon drawn)
	local playerGui = player:WaitForChild("PlayerGui") :: PlayerGui
	local gui = Instance.new("ScreenGui")
	gui.Name = "FF_CombatPad"
	gui.ResetOnSpawn = false
	HudLayout.prepareGui(gui)
	gui.DisplayOrder = 60
	gui.Parent = playerGui
	life:GiveInstance(gui)

	local btn = Instance.new("TextButton")
	btn.Name = "Attack"
	btn.Size = UDim2.fromOffset(72, 72)
	btn.Position = UDim2.new(1, -96, 1, -120)
	btn.BackgroundColor3 = Color3.fromRGB(40, 48, 64)
	btn.TextColor3 = Color3.fromRGB(240, 240, 245)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 16
	btn.Text = "ATK"
	btn.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = btn
	life:Connect(btn.MouseButton1Click, function()
		fireAttack(nearestEnemy())
	end)

	local function applyLayout()
		if HudLayout.isCompact() then
			btn.Size = UDim2.fromOffset(52, 52)
			btn.Position = UDim2.new(1, -60, 1, -70)
			btn.TextSize = 14
		else
			btn.Size = UDim2.fromOffset(72, 72)
			btn.Position = UDim2.new(1, -96, 1, -120)
			btn.TextSize = 16
		end
	end
	HudLayout.bind(life, applyLayout)

	return self
end

return CombatController
