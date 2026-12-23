--!strict
--[[
	Server-authoritative inventory add/remove/stack/equip.
	Never trust client-supplied item grants or quantities for rewards.
]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Types = require(ReplicatedStorage.Shared.Types)
local Items = require(ReplicatedStorage.Shared.definitions.Items)
local EquipmentSlots = require(ReplicatedStorage.Shared.definitions.EquipmentSlots)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)

local TOOL_TEMPLATE_BY_DEF = {
	tool_copper_pickaxe = "CopperPickaxe_PH",
} :: { [string]: string }

type ItemInstance = Types.ItemInstance
type InventorySnapshot = Types.InventorySnapshot
type ActiveProfile = any
type HeldFocus = "Tool" | "Weapon"

local SCOPE = "InventoryService"

local InventoryService = {}
InventoryService.__index = InventoryService

local function now(): number
	return os.time()
end

function InventoryService.new(deps: {
	profileService: any,
	remoteGate: any,
	inventorySnapshotRemote: RemoteEvent,
	inventoryActionRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_gate = deps.remoteGate,
		_snapshotRemote = deps.inventorySnapshotRemote,
		_actionRemote = deps.inventoryActionRemote,
		_recentTokens = {} :: { [string]: number },
		_lootService = nil :: any,
		_combatService = nil :: any,
		_storageOverflow = nil :: any,
		_heldFocus = {} :: { [number]: HeldFocus },
	}, InventoryService)
	return self
end

function InventoryService:Start()
	self._actionRemote.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)

	local function hookPlayer(player: Player)
		player.CharacterAdded:Connect(function()
			task.defer(function()
				self:SyncHeldVisual(player)
			end)
		end)
		if player.Character then
			task.defer(function()
				self:SyncHeldVisual(player)
			end)
		end
	end

	Players.PlayerAdded:Connect(hookPlayer)
	for _, player in ipairs(Players:GetPlayers()) do
		hookPlayer(player)
	end

	self._profiles:OnProfileReady(function(player, _active)
		-- Prefer showing a weapon if one is equipped so combat gear is visible.
		if self:GetActiveWeaponDefinition(player) then
			self._heldFocus[player.UserId] = "Weapon"
		else
			self._heldFocus[player.UserId] = "Tool"
		end
		task.defer(function()
			self:SyncHeldVisual(player)
		end)
	end)

	Players.PlayerRemoving:Connect(function(player)
		self._heldFocus[player.UserId] = nil
	end)
end

function InventoryService:GetHeldFocus(player: Player): HeldFocus
	return self._heldFocus[player.UserId] or "Weapon"
end

function InventoryService:SetHeldFocus(player: Player, focus: HeldFocus): Result.Result<boolean>
	if focus ~= "Tool" and focus ~= "Weapon" then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	if focus == "Weapon" and self:GetActiveWeaponDefinition(player) == nil then
		return Result.publicErr(Result.Codes.NO_WEAPON)
	end
	if focus == "Tool" and self:GetEquippedDefinitionId(player, EquipmentSlots.Tool) == nil then
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	self._heldFocus[player.UserId] = focus
	-- Keep hotbar highlight aligned with whatever is drawn.
	local active, data = self:_getData(player)
	if active and data then
		local wantId: string? = nil
		if focus == "Weapon" then
			wantId = data.inventory.equipment[data.inventory.activeWeaponSlot or EquipmentSlots.Weapon1]
		else
			wantId = data.inventory.equipment[EquipmentSlots.Tool]
		end
		if typeof(wantId) == "string" then
			local hotbar = self:_ensureHotbar(data)
			for i = 1, Config.HOTBAR_SIZE do
				if hotbar[i] == wantId then
					data.inventory.activeHotbarIndex = i
					break
				end
			end
		end
	end
	self:SyncHeldVisual(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end


function InventoryService:ToggleHeldFocus(player: Player): Result.Result<boolean>
	local current = self:GetHeldFocus(player)
	if current == "Weapon" then
		if self:GetEquippedDefinitionId(player, EquipmentSlots.Tool) then
			return self:SetHeldFocus(player, "Tool")
		end
		return Result.publicErr(Result.Codes.MISSING_TOOL)
	end
	if self:GetActiveWeaponDefinition(player) then
		return self:SetHeldFocus(player, "Weapon")
	end
	return Result.publicErr(Result.Codes.NO_WEAPON)
end

function InventoryService:_ensureHotbar(data): { string? }
	if data.inventory.hotbar == nil then
		data.inventory.hotbar = {}
	end
	for i = 1, Config.HOTBAR_SIZE do
		if data.inventory.hotbar[i] == nil then
			-- keep explicit nils
		end
	end
	return data.inventory.hotbar
end

function InventoryService:_scrubHotbar(player: Player)
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return
	end
	local hotbar = self:_ensureHotbar(data)
	for i = 1, Config.HOTBAR_SIZE do
		local id = hotbar[i]
		if typeof(id) == "string" and self:FindByInstanceId(player, id) == nil then
			hotbar[i] = nil
		end
	end
end

function InventoryService:AssignHotbar(player: Player, slotIndex: number, instanceId: string?): Result.Result<boolean>
	slotIndex = math.floor(slotIndex)
	if slotIndex < 1 or slotIndex > Config.HOTBAR_SIZE then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local hotbar = self:_ensureHotbar(data)
	if instanceId == nil or instanceId == "" then
		hotbar[slotIndex] = nil
	else
		local item = self:FindByInstanceId(player, instanceId)
		if item == nil then
			return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
		end
		local def = Items.get(item.definitionId)
		if def == nil or def.equipSlot == nil then
			return Result.publicErr(Result.Codes.INVALID_SLOT)
		end
		-- One instance only once on the bar
		for i = 1, Config.HOTBAR_SIZE do
			if hotbar[i] == instanceId then
				hotbar[i] = nil
			end
		end
		hotbar[slotIndex] = instanceId
	end
	self._profiles:MarkDirty(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end

function InventoryService:AssignHotbarNextEmpty(player: Player, instanceId: string): Result.Result<number>
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local hotbar = self:_ensureHotbar(data)
	for i = 1, Config.HOTBAR_SIZE do
		if hotbar[i] == instanceId then
			return Result.ok(i)
		end
	end
	for i = 1, Config.HOTBAR_SIZE do
		if hotbar[i] == nil then
			local res = self:AssignHotbar(player, i, instanceId)
			if res.ok then
				return Result.ok(i)
			end
			return res :: any
		end
	end
	-- Full: replace active slot
	local idx = data.inventory.activeHotbarIndex or 1
	local res = self:AssignHotbar(player, idx, instanceId)
	if res.ok then
		return Result.ok(idx)
	end
	return res :: any
end

function InventoryService:ActivateHotbar(player: Player, slotIndex: number): Result.Result<boolean>
	slotIndex = math.floor(slotIndex)
	if slotIndex < 1 or slotIndex > Config.HOTBAR_SIZE then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	self:_scrubHotbar(player)
	local hotbar = self:_ensureHotbar(data)
	local instanceId = hotbar[slotIndex]
	if typeof(instanceId) ~= "string" then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local item = self:FindByInstanceId(player, instanceId)
	if item == nil then
		hotbar[slotIndex] = nil
		self._profiles:MarkDirty(player)
		self:PushSnapshot(player)
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or def.equipSlot == nil then
		return Result.publicErr(Result.Codes.INVALID_SLOT)
	end

	data.inventory.activeHotbarIndex = slotIndex
	local preferred = if def.category == "Weapon" then EquipmentSlots.Weapon1 else nil
	local equipped = self:Equip(player, instanceId, preferred)
	if not equipped.ok then
		return equipped
	end
	-- Equip already syncs visuals / focus; keep active index.
	data.inventory.activeHotbarIndex = slotIndex
	self._profiles:MarkDirty(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end


function InventoryService:_clearEquippedVisuals(player: Player)
	local function clearContainer(container: Instance?)
		if container == nil then
			return
		end
		for _, child in ipairs(container:GetChildren()) do
			if child:IsA("Tool") and child:GetAttribute("FF_EquippedTool") == true then
				child:Destroy()
			elseif child:GetAttribute("FF_SheathedWeapon") == true then
				child:Destroy()
			end
		end
	end
	clearContainer(player:FindFirstChildOfClass("Backpack"))
	clearContainer(player.Character)
end

local function defaultGrip(): CFrame
	return CFrame.new(0, -1.0, 0) * CFrame.Angles(math.rad(20), 0, 0)
end

local function swordGrip(): CFrame
	return CFrame.new(0, -0.9, -0.15) * CFrame.Angles(math.rad(-10), 0, 0)
end

local function weldToHandle(handle: BasePart, part: BasePart, c0: CFrame)
	part.Massless = true
	part.CanCollide = false
	part.Anchored = false
	local weld = Instance.new("Weld")
	weld.Part0 = handle
	weld.Part1 = part
	weld.C0 = c0
	weld.Parent = handle
end

local function makeHandle(tool: Tool, size: Vector3, color: Color3, material: Enum.Material): Part
	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.Size = size
	handle.Color = color
	handle.Material = material
	handle.Massless = true
	handle.CanCollide = false
	handle.Parent = tool
	return handle
end

function InventoryService:_buildFallbackPickaxe(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackPickaxe"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = defaultGrip()
	local handle = makeHandle(tool, Vector3.new(0.26, 2.4, 0.26), Color3.fromRGB(90, 55, 28), Enum.Material.Wood)
	local head = Instance.new("Part")
	head.Name = "Head"
	head.Size = Vector3.new(0.42, 0.38, 3.2)
	head.Color = Color3.fromRGB(210, 140, 55)
	head.Material = Enum.Material.Metal
	head.Parent = tool
	weldToHandle(handle, head, CFrame.new(0, 1.15, 0))
	local tip = Instance.new("WedgePart")
	tip.Name = "Tip"
	tip.Size = Vector3.new(0.38, 0.38, 1.05)
	tip.Color = Color3.fromRGB(230, 160, 70)
	tip.Material = Enum.Material.Metal
	tip.Parent = tool
	weldToHandle(handle, tip, CFrame.new(0, 1.15, -1.85) * CFrame.Angles(math.rad(-90), 0, 0))
	local face = Instance.new("Part")
	face.Name = "Face"
	face.Size = Vector3.new(0.55, 0.6, 0.6)
	face.Color = Color3.fromRGB(200, 125, 45)
	face.Material = Enum.Material.Metal
	face.Parent = tool
	weldToHandle(handle, face, CFrame.new(0, 1.15, 1.7))
	return tool
end

function InventoryService:_buildFallbackAxe(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackAxe"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = defaultGrip()
	local handle = makeHandle(tool, Vector3.new(0.24, 2.2, 0.24), Color3.fromRGB(90, 55, 28), Enum.Material.Wood)
	local blade = Instance.new("WedgePart")
	blade.Name = "Blade"
	blade.Size = Vector3.new(0.2, 1.1, 1.4)
	blade.Color = Color3.fromRGB(180, 185, 195)
	blade.Material = Enum.Material.Metal
	blade.Parent = tool
	weldToHandle(handle, blade, CFrame.new(0.35, 1.0, 0) * CFrame.Angles(0, 0, math.rad(90)))
	return tool
end

function InventoryService:_buildFallbackRod(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackRod"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = CFrame.new(0, -1.4, 0) * CFrame.Angles(math.rad(35), 0, 0)
	makeHandle(tool, Vector3.new(0.18, 3.4, 0.18), Color3.fromRGB(110, 75, 40), Enum.Material.Wood)
	return tool
end

function InventoryService:_buildFallbackSword(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackSword"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = swordGrip()
	local handle = makeHandle(tool, Vector3.new(0.22, 1.0, 0.22), Color3.fromRGB(70, 45, 25), Enum.Material.Wood)
	local guard = Instance.new("Part")
	guard.Name = "Guard"
	guard.Size = Vector3.new(0.9, 0.18, 0.28)
	guard.Color = Color3.fromRGB(200, 150, 60)
	guard.Material = Enum.Material.Metal
	guard.Parent = tool
	weldToHandle(handle, guard, CFrame.new(0, 0.55, 0))
	local blade = Instance.new("Part")
	blade.Name = "Blade"
	blade.Size = Vector3.new(0.18, 2.4, 0.45)
	blade.Color = Color3.fromRGB(200, 210, 225)
	blade.Material = Enum.Material.Metal
	blade.Parent = tool
	weldToHandle(handle, blade, CFrame.new(0, 1.85, 0))
	return tool
end

function InventoryService:_buildFallbackGreatsword(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackGreatsword"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = swordGrip()
	local handle = makeHandle(tool, Vector3.new(0.28, 1.2, 0.28), Color3.fromRGB(70, 45, 25), Enum.Material.Wood)
	local blade = Instance.new("Part")
	blade.Name = "Blade"
	blade.Size = Vector3.new(0.25, 3.4, 0.7)
	blade.Color = Color3.fromRGB(190, 200, 215)
	blade.Material = Enum.Material.Metal
	blade.Parent = tool
	weldToHandle(handle, blade, CFrame.new(0, 2.4, 0))
	return tool
end

function InventoryService:_buildFallbackBow(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackBow"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = CFrame.new(0, -0.2, -0.2) * CFrame.Angles(0, math.rad(90), math.rad(10))
	local handle = makeHandle(tool, Vector3.new(0.2, 0.6, 0.2), Color3.fromRGB(90, 55, 28), Enum.Material.Wood)
	local limb = Instance.new("Part")
	limb.Name = "Limb"
	limb.Size = Vector3.new(0.18, 2.6, 0.35)
	limb.Color = Color3.fromRGB(110, 70, 35)
	limb.Material = Enum.Material.Wood
	limb.Parent = tool
	weldToHandle(handle, limb, CFrame.new(0, 0, 0))
	return tool
end

function InventoryService:_buildFallbackStaff(): Tool
	local tool = Instance.new("Tool")
	tool.Name = "FF_FallbackStaff"
	tool.RequiresHandle = true
	tool.CanBeDropped = false
	tool.Grip = CFrame.new(0, -1.5, 0) * CFrame.Angles(math.rad(15), 0, 0)
	local handle = makeHandle(tool, Vector3.new(0.22, 3.6, 0.22), Color3.fromRGB(80, 55, 120), Enum.Material.Wood)
	local orb = Instance.new("Part")
	orb.Name = "Orb"
	orb.Shape = Enum.PartType.Ball
	orb.Size = Vector3.new(0.7, 0.7, 0.7)
	orb.Color = Color3.fromRGB(120, 200, 255)
	orb.Material = Enum.Material.Neon
	orb.Parent = tool
	weldToHandle(handle, orb, CFrame.new(0, 1.9, 0))
	return tool
end

function InventoryService:_buildVisualTool(definitionId: string): Tool
	local def = Items.get(definitionId)
	local tool: Tool
	local templateName = TOOL_TEMPLATE_BY_DEF[definitionId]
	local templates = ServerStorage:FindFirstChild("Templates")
	local template = templates and templateName and templates:FindFirstChild(templateName)
	if template and template:IsA("Tool") then
		tool = template:Clone()
		for _, part in ipairs(tool:GetDescendants()) do
			if part:IsA("BasePart") then
				part.Massless = true
				part.CanCollide = false
			end
		end
	elseif def and def.toolType == "Axe" then
		tool = self:_buildFallbackAxe()
	elseif def and def.toolType == "Rod" then
		tool = self:_buildFallbackRod()
	elseif def and def.weaponCategory == "Heavy" then
		tool = self:_buildFallbackGreatsword()
	elseif def and def.weaponCategory == "Ranged" then
		tool = self:_buildFallbackBow()
	elseif def and def.weaponCategory == "Mage" then
		tool = self:_buildFallbackStaff()
	elseif def and def.category == "Weapon" then
		tool = self:_buildFallbackSword()
	else
		tool = self:_buildFallbackPickaxe()
	end

	tool.Name = "FF_" .. definitionId
	tool:SetAttribute("FF_EquippedTool", true)
	tool:SetAttribute("FF_DefinitionId", definitionId)
	tool:SetAttribute("PLACEHOLDER", true)
	tool.CanBeDropped = false
	tool.RequiresHandle = true
	if tool.Grip == CFrame.new() then
		tool.Grip = defaultGrip()
	end
	return tool
end

function InventoryService:_attachSheathedWeapon(player: Player, definitionId: string)
	local character = player.Character
	if character == nil then
		return
	end
	local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	if torso == nil or not torso:IsA("BasePart") then
		return
	end
	local sheath = Instance.new("Model")
	sheath.Name = "FF_SheathedWeapon"
	sheath:SetAttribute("FF_SheathedWeapon", true)
	sheath:SetAttribute("FF_DefinitionId", definitionId)
	sheath:SetAttribute("PLACEHOLDER", true)

	local blade = Instance.new("Part")
	blade.Name = "SheathBlade"
	blade.Size = Vector3.new(0.2, 2.2, 0.4)
	blade.Color = Color3.fromRGB(200, 210, 225)
	blade.Material = Enum.Material.Metal
	blade.Massless = true
	blade.CanCollide = false
	blade.Anchored = false
	blade.CFrame = torso.CFrame * CFrame.new(0.7, 0.4, 0.55) * CFrame.Angles(math.rad(25), 0, math.rad(20))
	blade.Parent = sheath
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = torso
	weld.Part1 = blade
	weld.Parent = blade
	sheath.Parent = character
end

function InventoryService:IsHoldingDefinition(player: Player, definitionId: string): boolean
	local character = player.Character
	if character == nil then
		return false
	end
	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Tool") and child:GetAttribute("FF_DefinitionId") == definitionId then
			return true
		end
	end
	return false
end

-- Back-compat alias used by older call sites / probes.
function InventoryService:SyncEquippedToolVisual(player: Player)
	self:SyncHeldVisual(player)
end

function InventoryService:SyncHeldVisual(player: Player)
	self:_clearEquippedVisuals(player)

	local focus = self:GetHeldFocus(player)
	local handDefId: string? = nil
	local weaponDef = self:GetActiveWeaponDefinition(player)

	if focus == "Tool" then
		handDefId = self:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
		-- Keep weapon visible on the back so it isn't "missing".
		if weaponDef then
			self:_attachSheathedWeapon(player, weaponDef.id)
		end
	else
		if weaponDef then
			handDefId = weaponDef.id
		else
			handDefId = self:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
			self._heldFocus[player.UserId] = "Tool"
		end
	end

	if handDefId == nil then
		self:PushSnapshot(player)
		return
	end

	local character = player.Character
	if character == nil then
		return
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rightHand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
	if humanoid == nil then
		return
	end

	local tool = self:_buildVisualTool(handDefId)
	local backpack = player:FindFirstChildOfClass("Backpack")
	tool.Parent = if backpack then backpack else character

	task.spawn(function()
		for _ = 1, 8 do
			if tool.Parent == nil or humanoid.Parent == nil then
				return
			end
			pcall(function()
				humanoid:EquipTool(tool)
			end)
			if tool.Parent == character then
				break
			end
			task.wait(0.15)
		end
		if tool.Parent ~= character and rightHand and rightHand:IsA("BasePart") then
			local handle = tool:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") then
				tool.Parent = character
				handle.CFrame = rightHand.CFrame
				local weld = Instance.new("WeldConstraint")
				weld.Part0 = rightHand
				weld.Part1 = handle
				weld.Parent = handle
			end
		end
		Logger.info(
			SCOPE,
			string.format(
				"Held visual user=%d focus=%s def=%s parent=%s",
				player.UserId,
				self:GetHeldFocus(player),
				handDefId,
				tostring(tool.Parent and tool.Parent.Name)
			)
		)
	end)
end

function InventoryService:_tokenSeen(player: Player, token: string): boolean
	local key = tostring(player.UserId) .. ":" .. token
	local seenAt = self._recentTokens[key]
	local t = os.clock()
	if seenAt and (t - seenAt) < 30 then
		return true
	end
	self._recentTokens[key] = t
	-- Opportunistic cleanup
	if math.random() < 0.02 then
		for k, stamp in pairs(self._recentTokens) do
			if t - stamp > 60 then
				self._recentTokens[k] = nil
			end
		end
	end
	return false
end

function InventoryService:_getData(player: Player): (ActiveProfile?, any?)
	local active = self._profiles:GetProfile(player)
	if active == nil or active.loadFailed then
		return nil, nil
	end
	return active, active.data
end

function InventoryService:CountSlotsUsed(player: Player): number
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return 0
	end
	return #data.inventory.items
end

function InventoryService:CountOf(player: Player, definitionId: string): number
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return 0
	end
	local total = 0
	for _, item in ipairs(data.inventory.items) do
		if item.definitionId == definitionId then
			total += item.quantity
		end
	end
	return total
end

function InventoryService:FindByInstanceId(player: Player, instanceId: string): ItemInstance?
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return nil
	end
	for _, item in ipairs(data.inventory.items) do
		if item.instanceId == instanceId then
			return item
		end
	end
	return nil
end

function InventoryService:HasDefinition(player: Player, definitionId: string): boolean
	return self:CountOf(player, definitionId) > 0
end

function InventoryService:GetDerivedStats(player: Player): { [string]: number }
	local Sets = require(ReplicatedStorage.Shared.definitions.Sets)
	local Specializations = require(ReplicatedStorage.Shared.definitions.Specializations)
	local active, data = self:_getData(player)
	local stats: { [string]: number } = {}
	if active == nil or data == nil then
		return stats
	end
	local equippedDefs: { string } = {}
	for _slot, instanceId in pairs(data.inventory.equipment) do
		if typeof(instanceId) == "string" then
			local item = self:FindByInstanceId(player, instanceId)
			if item then
				table.insert(equippedDefs, item.definitionId)
				local def = Items.get(item.definitionId)
				if def and def.stats then
					for statName, value in pairs(def.stats) do
						stats[statName] = (stats[statName] or 0) + value
					end
				end
				if item.modifiers then
					for statName, value in pairs(item.modifiers) do
						stats[statName] = (stats[statName] or 0) + value
					end
				end
				if typeof(item.enhancementLevel) == "number" and item.enhancementLevel > 0 then
					stats.attack = (stats.attack or 0) + item.enhancementLevel
					stats.defense = (stats.defense or 0) + math.floor(item.enhancementLevel / 2)
				end
			end
		end
	end
	local setBonuses = Sets.computeBonuses(equippedDefs)
	for statName, value in pairs(setBonuses) do
		stats[statName] = (stats[statName] or 0) + value
	end
	local combatMods = Specializations.getModifiers(data.progression.specializationChoices, "Combat")
	if combatMods.maxHealthBonus then
		stats.maxHealth = (stats.maxHealth or 0) + combatMods.maxHealthBonus
	end
	return stats
end

function InventoryService:BuildSnapshot(player: Player): InventorySnapshot?
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return nil
	end
	self:_scrubHotbar(player)
	local weaponDef = self:GetActiveWeaponDefinition(player)
	local toolId = self:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
	local toolDef = if toolId then Items.get(toolId) else nil
	local hotbar = self:_ensureHotbar(data)
	local labels: { string? } = {}
	for i = 1, Config.HOTBAR_SIZE do
		local iid = hotbar[i]
		if typeof(iid) == "string" then
			local item = self:FindByInstanceId(player, iid)
			local def = item and Items.get(item.definitionId)
			labels[i] = if def then def.displayName else "?"
		else
			labels[i] = nil
		end
	end
	return {
		items = data.inventory.items,
		equipment = data.inventory.equipment,
		capacity = Config.INVENTORY_CAPACITY,
		derivedStats = self:GetDerivedStats(player),
		activeWeaponSlot = data.inventory.activeWeaponSlot,
		transmogUnlocks = data.transmogUnlocks,
		heldFocus = self:GetHeldFocus(player),
		activeWeaponName = if weaponDef then weaponDef.displayName else nil,
		activeToolName = if toolDef then toolDef.displayName else nil,
		hotbar = hotbar,
		activeHotbarIndex = data.inventory.activeHotbarIndex or 1,
		hotbarLabels = labels,
	}
end




function InventoryService:PushSnapshot(player: Player)
	local snapshot = self:BuildSnapshot(player)
	if snapshot then
		self._snapshotRemote:FireClient(player, snapshot)
	end
end

function InventoryService:AddItem(player: Player, definitionId: string, quantity: number): Result.Result<ItemInstance>
	if typeof(definitionId) ~= "string" or not Items.isValid(definitionId) then
		return Result.publicErr(Result.Codes.INVALID_ITEM)
	end
	if typeof(quantity) ~= "number" or quantity ~= quantity or quantity < 1 or quantity ~= math.floor(quantity) then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	quantity = math.floor(quantity)
	local def = Items.get(definitionId)
	assert(def ~= nil)

	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end

	local remaining = quantity
	if def.stackLimit > 1 then
		for _, item in ipairs(data.inventory.items) do
			if item.definitionId == definitionId and item.quantity < def.stackLimit then
				local space = def.stackLimit - item.quantity
				local add = math.min(space, remaining)
				item.quantity += add
				remaining -= add
				if remaining <= 0 then
					break
				end
			end
		end
	end

	while remaining > 0 do
		if #data.inventory.items >= Config.INVENTORY_CAPACITY then
			if self._storageOverflow and typeof(self._storageOverflow.TryAdd) == "function" then
				local overflow = self._storageOverflow:TryAdd(player, definitionId, remaining)
				if overflow.ok then
					remaining = 0
					break
				end
			end
			self._profiles:MarkDirty(player)
			self:PushSnapshot(player)
			return Result.publicErr(Result.Codes.INVENTORY_FULL)
		end
		local stack = math.min(remaining, def.stackLimit)
		local instance: ItemInstance = {
			instanceId = HttpService:GenerateGUID(false),
			definitionId = definitionId,
			quantity = stack,
			acquiredAt = now(),
			boundToUserId = if def.bindOnPickup then player.UserId else nil,
		}
		table.insert(data.inventory.items, instance)
		remaining -= stack
	end

	-- Transmog unlock on obtain
	if def.transmogEligible and def.appearanceId then
		data.transmogUnlocks[def.appearanceId] = true
	end
	data.collections["item_" .. definitionId] = true

	self._profiles:MarkDirty(player)
	self:PushSnapshot(player)
	Logger.info(SCOPE, string.format("AddItem user=%d def=%s qty=%d", player.UserId, definitionId, quantity))
	return Result.ok(data.inventory.items[#data.inventory.items])
end

function InventoryService:RemoveByInstanceId(player: Player, instanceId: string, quantity: number): Result.Result<boolean>
	if typeof(instanceId) ~= "string" or instanceId == "" then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	quantity = math.floor(quantity)
	if quantity < 1 then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	for i, item in ipairs(data.inventory.items) do
		if item.instanceId == instanceId then
			if item.quantity < quantity then
				return Result.publicErr(Result.Codes.MISSING_MATERIALS)
			end
			for slot, equippedId in pairs(data.inventory.equipment) do
				if equippedId == instanceId then
					data.inventory.equipment[slot] = nil
				end
			end
			item.quantity -= quantity
			if item.quantity <= 0 then
				table.remove(data.inventory.items, i)
			end
			self._profiles:MarkDirty(player)
			self:PushSnapshot(player)
			return Result.ok(true)
		end
	end
	return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
end

function InventoryService:RemoveByDefinition(player: Player, definitionId: string, quantity: number): Result.Result<boolean>
	if typeof(definitionId) ~= "string" or not Items.isValid(definitionId) then
		return Result.publicErr(Result.Codes.INVALID_ITEM)
	end
	if typeof(quantity) ~= "number" or quantity ~= quantity or quantity < 1 or quantity ~= math.floor(quantity) then
		return Result.publicErr(Result.Codes.INVALID_QUANTITY)
	end
	quantity = math.floor(quantity)

	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if self:CountOf(player, definitionId) < quantity then
		return Result.publicErr(Result.Codes.MISSING_MATERIALS)
	end

	local remaining = quantity
	local i = #data.inventory.items
	while i >= 1 and remaining > 0 do
		local item = data.inventory.items[i]
		if item.definitionId == definitionId then
			-- Unequip if this stack is equipped
			for slot, equippedId in pairs(data.inventory.equipment) do
				if equippedId == item.instanceId then
					data.inventory.equipment[slot] = nil
				end
			end
			local take = math.min(item.quantity, remaining)
			item.quantity -= take
			remaining -= take
			if item.quantity <= 0 then
				table.remove(data.inventory.items, i)
			end
		end
		i -= 1
	end

	self._profiles:MarkDirty(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end

function InventoryService:CanAdd(player: Player, definitionId: string, quantity: number): boolean
	local def = Items.get(definitionId)
	if def == nil or quantity < 1 then
		return false
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return false
	end
	local remaining = quantity
	local freeSlots = Config.INVENTORY_CAPACITY - #data.inventory.items
	if def.stackLimit > 1 then
		for _, item in ipairs(data.inventory.items) do
			if item.definitionId == definitionId then
				remaining -= (def.stackLimit - item.quantity)
				if remaining <= 0 then
					return true
				end
			end
		end
	end
	local stacksNeeded = math.ceil(remaining / def.stackLimit)
	return stacksNeeded <= freeSlots
end

function InventoryService:Equip(player: Player, instanceId: string, preferredSlot: string?): Result.Result<boolean>
	if typeof(instanceId) ~= "string" or instanceId == "" then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local item = self:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or def.equipSlot == nil then
		return Result.publicErr(Result.Codes.INVALID_SLOT)
	end
	local slot = def.equipSlot
	-- Weapons may go into Weapon1 or Weapon2.
	if def.category == "Weapon" then
		if typeof(preferredSlot) == "string" and (preferredSlot == EquipmentSlots.Weapon1 or preferredSlot == EquipmentSlots.Weapon2) then
			slot = preferredSlot
		elseif data.inventory.equipment[EquipmentSlots.Weapon1] == nil then
			slot = EquipmentSlots.Weapon1
		elseif data.inventory.equipment[EquipmentSlots.Weapon2] == nil then
			slot = EquipmentSlots.Weapon2
		else
			slot = data.inventory.activeWeaponSlot or EquipmentSlots.Weapon1
		end
	elseif not EquipmentSlots.isValid(slot) then
		return Result.publicErr(Result.Codes.INVALID_SLOT)
	end
	-- Clear duplicate instance from other slots
	for s, equippedId in pairs(data.inventory.equipment) do
		if equippedId == instanceId then
			data.inventory.equipment[s] = nil
		end
	end
	data.inventory.equipment[slot] = instanceId
	if slot == EquipmentSlots.Weapon1 or slot == EquipmentSlots.Weapon2 then
		data.inventory.activeWeaponSlot = slot
		self._heldFocus[player.UserId] = "Weapon"
	elseif slot == EquipmentSlots.Tool then
		self._heldFocus[player.UserId] = "Tool"
	end
	-- Keep hotbar in sync with equipped hand items (no nested push)
	local hotbar = self:_ensureHotbar(data)
	local already = false
	for i = 1, Config.HOTBAR_SIZE do
		if hotbar[i] == instanceId then
			already = true
			break
		end
	end
	if not already then
		local placed = false
		for i = 1, Config.HOTBAR_SIZE do
			if hotbar[i] == nil then
				hotbar[i] = instanceId
				placed = true
				break
			end
		end
		if not placed then
			local idx = data.inventory.activeHotbarIndex or 1
			hotbar[idx] = instanceId
		end
	end
	self._profiles:MarkDirty(player)
	self:SyncHeldVisual(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end



function InventoryService:SetActiveWeaponSlot(player: Player, slot: string): Result.Result<boolean>
	if slot ~= EquipmentSlots.Weapon1 and slot ~= EquipmentSlots.Weapon2 then
		return Result.publicErr(Result.Codes.INVALID_SLOT)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	data.inventory.activeWeaponSlot = slot
	self._heldFocus[player.UserId] = "Weapon"
	self._profiles:MarkDirty(player)
	self:SyncHeldVisual(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end


function InventoryService:GetActiveWeaponDefinition(player: Player)
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return nil
	end
	local slot = data.inventory.activeWeaponSlot or EquipmentSlots.Weapon1
	local defId = self:GetEquippedDefinitionId(player, slot)
	if defId == nil then
		-- Fallback other weapon slot
		local other = if slot == EquipmentSlots.Weapon1 then EquipmentSlots.Weapon2 else EquipmentSlots.Weapon1
		defId = self:GetEquippedDefinitionId(player, other)
	end
	if defId == nil then
		return nil
	end
	return Items.get(defId)
end

function InventoryService:SaveLoadout(player: Player, index: number): Result.Result<boolean>
	index = math.floor(index)
	if index < 1 or index > Config.LOADOUT_COUNT then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local copy: { [string]: string? } = {}
	for slot, instanceId in pairs(data.inventory.equipment) do
		copy[slot] = instanceId
	end
	data.inventory.loadouts[index] = {
		name = data.inventory.loadouts[index] and data.inventory.loadouts[index].name or ("Loadout " .. tostring(index)),
		equipment = copy,
	}
	data.inventory.activeLoadoutIndex = index
	self._profiles:MarkDirty(player)
	return Result.ok(true)
end

function InventoryService:ApplyLoadout(player: Player, index: number): Result.Result<boolean>
	index = math.floor(index)
	if index < 1 or index > Config.LOADOUT_COUNT then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local loadout = data.inventory.loadouts[index]
	if loadout == nil then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local nextEquip: { [string]: string? } = {}
	for slot, instanceId in pairs(loadout.equipment) do
		if typeof(instanceId) == "string" and self:FindByInstanceId(player, instanceId) ~= nil then
			nextEquip[slot] = instanceId
		end
	end
	data.inventory.equipment = nextEquip
	data.inventory.activeLoadoutIndex = index
	self._profiles:MarkDirty(player)
	self:PushSnapshot(player)
	self:SyncHeldVisual(player)
	return Result.ok(true)
end

function InventoryService:SetAppearance(player: Player, instanceId: string, appearanceId: string): Result.Result<boolean>
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if not data.transmogUnlocks[appearanceId] then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local item = self:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	item.appearanceId = appearanceId
	self._profiles:MarkDirty(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end


function InventoryService:Unequip(player: Player, slot: string): Result.Result<boolean>
	if typeof(slot) ~= "string" or not EquipmentSlots.isValid(slot) then
		return Result.publicErr(Result.Codes.INVALID_SLOT)
	end
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	data.inventory.equipment[slot] = nil
	self._profiles:MarkDirty(player)
	-- If we unequipped the held category, flip focus to whatever remains.
	if slot == EquipmentSlots.Tool and self:GetHeldFocus(player) == "Tool" then
		self._heldFocus[player.UserId] = if self:GetActiveWeaponDefinition(player) then "Weapon" else "Tool"
	elseif (slot == EquipmentSlots.Weapon1 or slot == EquipmentSlots.Weapon2) and self:GetHeldFocus(player) == "Weapon" then
		if self:GetActiveWeaponDefinition(player) == nil then
			self._heldFocus[player.UserId] = "Tool"
		end
	end
	self:SyncHeldVisual(player)
	self:PushSnapshot(player)
	return Result.ok(true)
end

function InventoryService:FindEquipmentSlot(player: Player, instanceId: string): string?
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return nil
	end
	for slot, equippedId in pairs(data.inventory.equipment) do
		if equippedId == instanceId then
			return slot
		end
	end
	return nil
end


function InventoryService:GetEquippedDefinitionId(player: Player, slot: string): string?
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return nil
	end
	local instanceId = data.inventory.equipment[slot]
	if typeof(instanceId) ~= "string" then
		return nil
	end
	local item = self:FindByInstanceId(player, instanceId)
	return if item then item.definitionId else nil
end

function InventoryService:GetMiningPower(player: Player): number
	local stats = self:GetDerivedStats(player)
	local power = stats.miningPower or 0
	local toolId = self:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
	if toolId then
		local def = Items.get(toolId)
		if def and def.toolType == "Pickaxe" then
			return math.max(1, power)
		end
	end
	return 0
end

function InventoryService:GetToolPower(player: Player, toolType: string, statKey: string): number
	local stats = self:GetDerivedStats(player)
	local power = stats[statKey] or 0
	local toolId = self:GetEquippedDefinitionId(player, EquipmentSlots.Tool)
	if toolId then
		local def = Items.get(toolId)
		if def and def.toolType == toolType then
			return math.max(1, power)
		end
	end
	return 0
end

function InventoryService:_onAction(player: Player, payload: any)
	local admitted = self._gate:Admit(player, "InventoryAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		local keys = Validate.maxKeys(p, 6)
		if not keys.ok then
			return keys
		end
		local action = Validate.stringField(p, "action", 1, 32)
		if not action.ok then
			return action
		end
		local token = Validate.stringField(p, "clientToken", 1, 64)
		if not token.ok then
			return token
		end
		return { ok = true }
	end)
	if not admitted.ok then
		return
	end
	if not self._profiles:IsReady(player) then
		return
	end
	if self:_tokenSeen(player, payload.clientToken) then
		return
	end

	local action = payload.action
	local result: Result.Result<boolean>
	if action == "Equip" then
		result = self:Equip(player, payload.instanceId, payload.slot)
	elseif action == "Unequip" then
		local slot = payload.slot
		if typeof(payload.instanceId) == "string" then
			local found = self:FindEquipmentSlot(player, payload.instanceId)
			if found then
				slot = found
			end
		end
		result = self:Unequip(player, slot)
	elseif action == "SetActiveWeapon" then
		result = self:SetActiveWeaponSlot(player, payload.slot)
	elseif action == "ToggleHeld" then
		result = self:ToggleHeldFocus(player)
	elseif action == "SetHeldFocus" then
		result = self:SetHeldFocus(player, payload.focus)
	elseif action == "AssignHotbar" then
		result = self:AssignHotbar(player, payload.slotIndex or 0, payload.instanceId)
	elseif action == "ActivateHotbar" then
		result = self:ActivateHotbar(player, payload.slotIndex or 0)
	elseif action == "HotbarAddSelected" then
		if typeof(payload.instanceId) == "string" then
			local assigned = self:AssignHotbarNextEmpty(player, payload.instanceId)
			result = if assigned.ok then Result.ok(true) else assigned
		else
			result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		end


	elseif action == "Favourite" then
		local active, data = self:_getData(player)
		if active and data and typeof(payload.instanceId) == "string" then
			data.inventory.favourites[payload.instanceId] = true
			self._profiles:MarkDirty(player)
			result = Result.ok(true)
		else
			result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		end
	elseif action == "Lock" then
		local active, data = self:_getData(player)
		if active and data and typeof(payload.instanceId) == "string" then
			data.inventory.lockedItems[payload.instanceId] = true
			self._profiles:MarkDirty(player)
			result = Result.ok(true)
		else
			result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		end
	elseif action == "Sell" then
		if self._lootService then
			local sellRes = self._lootService:SellItem(player, payload.instanceId)
			result = if sellRes.ok then Result.ok(true) else sellRes
		else
			result = Result.publicErr(Result.Codes.DISABLED)
		end
	elseif action == "Dismantle" then
		if self._lootService then
			result = self._lootService:DismantleItem(player, payload.instanceId)
		else
			result = Result.publicErr(Result.Codes.DISABLED)
		end
	elseif action == "Use" then
		result = self:UseItem(player, payload.instanceId)
	elseif action == "Enhance" then
		if self._lootService and typeof(self._lootService.EnhanceItem) == "function" then
			local enh = self._lootService:EnhanceItem(player, payload.instanceId)
			result = if enh.ok then Result.ok(true) else enh
		else
			result = Result.publicErr(Result.Codes.DISABLED)
		end
	else
		result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end


	-- Hotbar / draw swaps are frequent; rely on autosave + MarkDirty instead of DS checkpoints.
	local skipCheckpoint = action == "ActivateHotbar"
		or action == "ToggleHeld"
		or action == "SetHeldFocus"
		or action == "AssignHotbar"
		or action == "HotbarAddSelected"
	if result.ok and not skipCheckpoint then
		self._profiles:SaveCheckpoint(player, "InventoryAction:" .. action)
	end
end


function InventoryService:SetLootService(lootService: any)
	self._lootService = lootService
end

function InventoryService:SetCombatService(combatService: any)
	self._combatService = combatService
end

function InventoryService:SetStorageOverflow(storageService: any)
	self._storageOverflow = storageService
end

function InventoryService:IsEquipped(player: Player, instanceId: string): boolean
	local active, data = self:_getData(player)
	if active == nil or data == nil then
		return false
	end
	for _, equippedId in pairs(data.inventory.equipment) do
		if equippedId == instanceId then
			return true
		end
	end
	return false
end

function InventoryService:UseItem(player: Player, instanceId: any): Result.Result<boolean>
	if typeof(instanceId) ~= "string" then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local item = self:FindByInstanceId(player, instanceId)
	if item == nil then
		return Result.publicErr(Result.Codes.ITEM_NOT_FOUND)
	end
	local def = Items.get(item.definitionId)
	if def == nil or def.category ~= "Consumable" then
		return Result.publicErr(Result.Codes.INVALID_ITEM)
	end
	local effect = def.useEffect or (if def.stats and def.stats.heal then "heal" else nil)
	if effect == "heal" then
		local heal = (def.stats and def.stats.heal) or 0
		if self._combatService == nil or not self._combatService:Heal(player, heal) then
			return Result.publicErr(Result.Codes.INVALID_TARGET)
		end
	elseif effect == "gather" or effect == "bait" then
		local active = self._profiles:GetProfile(player)
		if active then
			active.data.progressFlags = active.data.progressFlags or {}
			active.data.progressFlags["buff_" .. effect] = true
			self._profiles:MarkDirty(player)
		end
	else
		return Result.publicErr(Result.Codes.INVALID_ITEM)
	end
	return self:RemoveByInstanceId(player, instanceId, 1)
end

return InventoryService
