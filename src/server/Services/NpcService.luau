--!strict
--[[
	Runtime named/ambient NPC placeholders and talk routing.
	Studio world geometry stays Studio-owned; these models are labelled PLACEHOLDER.
]]

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Npcs = require(ReplicatedStorage.Shared.definitions.Npcs)
local Dialogue = require(ReplicatedStorage.Shared.definitions.Dialogue)
local Quests = require(ReplicatedStorage.Shared.definitions.Quests)
local WorldPresentation = require(ReplicatedStorage.Shared.definitions.WorldPresentation)

local SCOPE = "NpcService"
local TAG = "FF_Interactable"

local NpcService = {}
NpcService.__index = NpcService

function NpcService.new(deps: {
	profileService: any,
	interactionService: any,
	questService: any,
	worldService: any,
	dialogueRemote: RemoteEvent,
	remoteGate: any?,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_interaction = deps.interactionService,
		_quests = deps.questService,
		_world = deps.worldService,
		_dialogueRemote = deps.dialogueRemote,
		_gate = deps.remoteGate,
		_folder = nil :: Folder?,
	}, NpcService)
	return self
end

local function colorFrom(rgb: { number }): Color3
	return Color3.fromRGB(rgb[1] or 80, rgb[2] or 80, rgb[3] or 80)
end

local function templatesFolder(): Folder?
	local templates = ServerStorage:FindFirstChild("Templates")
	if templates == nil then
		return nil
	end
	local chars = templates:FindFirstChild("Characters")
	if chars and chars:IsA("Folder") then
		return chars
	end
	return nil
end

local function groundY(x: number, z: number, fallback: number): number
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { Workspace.Terrain }
	local hit = Workspace:Raycast(Vector3.new(x, 250, z), Vector3.new(0, -500, 0), params)
	if hit then
		return hit.Position.Y
	end
	return fallback
end

local function attachHeldItem(model: Model, role: string)
	local itemName = WorldPresentation.HeldItemByRole[role]
	if itemName == nil then
		return
	end
	local templates = ServerStorage:FindFirstChild("Templates")
	local items = templates and templates:FindFirstChild("Items")
	local src = items and items:FindFirstChild(itemName)
	local hand = model:FindFirstChild("RightHand") or model:FindFirstChild("Right Arm")
	if src == nil or not src:IsA("Model") or hand == nil or not hand:IsA("BasePart") then
		return
	end
	local held = src:Clone()
	held.Name = "HeldItem"
	held.Parent = model
	local handle = held.PrimaryPart or held:FindFirstChild("Handle")
	if handle and handle:IsA("BasePart") then
		held:PivotTo(hand.CFrame * CFrame.new(0, -0.4, -0.2) * CFrame.Angles(math.rad(-20), 0, math.rad(80)))
		for _, part in ipairs(held:GetDescendants()) do
			if part:IsA("BasePart") then
				part.Anchored = false
				part.CanCollide = false
				part.Massless = true
				local weld = Instance.new("WeldConstraint")
				weld.Part0 = hand
				weld.Part1 = part
				weld.Parent = part
			end
		end
	end
end

local function playLoop(model: Model, animationId: string)
	local humanoid = model:FindFirstChildOfClass("Humanoid")
	if humanoid == nil then
		return
	end
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator == nil then
		animator = Instance.new("Animator")
		animator.Parent = humanoid
	end
	local animation = Instance.new("Animation")
	animation.AnimationId = animationId
	local ok, track = pcall(function()
		return animator:LoadAnimation(animation)
	end)
	if ok and track then
		track.Looped = true
		track:Play()
	end
end

function NpcService:_makeModel(def: any): Model
	local spawnIndex = 1
	for i, id in ipairs(Npcs.Ids) do
		if id == def.id then
			spawnIndex = i
			break
		end
	end

	local chars = templatesFolder()
	local templateName = WorldPresentation.templateForNpc(def.id, def.ambient == true, spawnIndex)
	local template = chars and chars:FindFirstChild(templateName)
	local model: Model
	if template and template:IsA("Model") then
		model = template:Clone()
		model.Name = "NPC_" .. def.id
		for _, inst in ipairs(model:GetDescendants()) do
			if inst:IsA("BaseScript") then
				inst:Destroy()
			elseif inst:IsA("BasePart") then
				inst.Anchored = true
				inst.CanCollide = false
			end
		end
		local root = model:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			model.PrimaryPart = root
		end
		local y = groundY(def.spawn.x, def.spawn.z, def.spawn.y)
		model:PivotTo(CFrame.new(def.spawn.x, y + 3, def.spawn.z))
		attachHeldItem(model, def.role)
		playLoop(model, WorldPresentation.Animations.npcIdle)
	else
		model = Instance.new("Model")
		model.Name = "NPC_" .. def.id .. "_PH"
		local root = Instance.new("Part")
		root.Name = "HumanoidRootPart"
		root.Size = Vector3.new(2, 2, 1)
		root.Anchored = true
		root.CanCollide = false
		root.Transparency = 1
		root.Parent = model
		local torso = Instance.new("Part")
		torso.Name = "Torso"
		torso.Size = if def.ambient then Vector3.new(1.8, 2, 1) else Vector3.new(2.1, 2.2, 1.1)
		torso.Anchored = true
		torso.Color = colorFrom(def.palette.body)
		torso.Material = Enum.Material.SmoothPlastic
		torso.Parent = model
		local head = Instance.new("Part")
		head.Name = "Head"
		head.Shape = Enum.PartType.Ball
		head.Size = Vector3.new(1.2, 1.2, 1.2)
		head.Anchored = true
		head.Color = Color3.fromRGB(232, 206, 176)
		head.Parent = model
		model.PrimaryPart = root
		local pos = Vector3.new(def.spawn.x, def.spawn.y, def.spawn.z)
		root.CFrame = CFrame.new(pos + Vector3.new(0, 2, 0))
		torso.CFrame = root.CFrame
		head.CFrame = root.CFrame + Vector3.new(0, 1.6, 0)
	end

	local headPart = model:FindFirstChild("Head")
	local billboardParent: Instance = if headPart then headPart else (model.PrimaryPart :: Instance)
	local billboard = Instance.new("BillboardGui")
	billboard.Name = "Nameplate"
	billboard.Size = UDim2.new(0, 140, 0, 28)
	billboard.StudsOffset = Vector3.new(0, 2.4, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = billboardParent
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.TextColor3 = Color3.fromRGB(240, 236, 224)
	label.TextStrokeTransparency = 0.4
	label.Text = if string.find(def.displayName, "%[PH%]", 1, false) then def.displayName else (def.displayName .. " [PH]")
	label.Parent = billboard

	model:SetAttribute("NpcId", def.id)
	model:SetAttribute("InteractId", "npc_" .. def.id)
	model:SetAttribute("InteractType", "Talk")
	model:SetAttribute("InteractRadius", def.range)
	model:SetAttribute("DisplayName", def.displayName)
	model:SetAttribute("PLACEHOLDER", template == nil)
	CollectionService:AddTag(model, TAG)
	return model
end

function NpcService:_spawnAll()
	local world = Workspace:FindFirstChild("World")
	if world == nil then
		world = Instance.new("Folder")
		world.Name = "World"
		world.Parent = Workspace
	end
	local folder = world:FindFirstChild("NPCs")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "NPCs"
		folder.Parent = world
	end
	self._folder = folder :: Folder
	local runtime = folder:FindFirstChild("RuntimeNPCs_PH")
	if runtime then
		runtime:Destroy()
	end
	runtime = Instance.new("Folder")
	runtime.Name = "RuntimeNPCs_PH"
	runtime.Parent = folder

	-- Re-label the existing guide marker as Mara so the old talk point still works.
	local marker = folder:FindFirstChild("InteractionMarker")
	if marker then
		marker:SetAttribute("NpcId", "npc_guide_mara")
		marker:SetAttribute("DisplayName", "Mara Venn [PH]")
		marker:SetAttribute("TalkId", "npc_guide_mara")
	end

	for _, npcId in ipairs(Npcs.Ids) do
		local def = Npcs.get(npcId)
		if def then
			local model = self:_makeModel(def)
			if def.hiddenUntilQuest then
				model:SetAttribute("HiddenUntilQuest", def.hiddenUntilQuest)
			end
			model.Parent = runtime
		end
	end
	Logger.info(SCOPE, "Spawned NPCs: " .. tostring(#Npcs.Ids))
end

function NpcService:_questActions(player: Player, npcId: string): { any }
	local actions = {}
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return actions
	end
	for _, questId in ipairs(Quests.Ids) do
		local def = Quests.get(questId)
		if def and (def.giverNpcId == npcId or def.turnInNpcId == npcId) then
			if active.data.quests.active[questId] then
				local progress = active.data.quests.active[questId]
				if progress.status == "ReadyToTurnIn" then
					table.insert(actions, { kind = "TurnIn", questId = questId, label = "Turn in: " .. def.displayName })
				end
			elseif active.data.quests.abandoned[questId] then
				table.insert(actions, { kind = "Resume", questId = questId, label = "Resume: " .. def.displayName })
			elseif active.data.quests.completed[questId] ~= true then
				local locked = def.lockedUntil == "dungeon_interior"
				if not locked then
					local prereqOk = true
					if def.prerequisites and def.prerequisites.quests then
						for _, need in ipairs(def.prerequisites.quests) do
							if active.data.quests.completed[need] ~= true then
								prereqOk = false
							end
						end
					end
					if prereqOk and def.questType ~= "Main" then
						table.insert(actions, { kind = "Accept", questId = questId, label = "Accept: " .. def.displayName })
					end
				end
			end
		end
	end
	return actions
end

function NpcService:HandleTalk(player: Player, info: any): Result.Result<any>
	local npcId = info.instance:GetAttribute("NpcId")
	if typeof(npcId) ~= "string" then
		local talkId = info.instance:GetAttribute("TalkId")
		if talkId == "quest_board" or talkId == "contract_board" then
			self._quests:OnInvestigate(player, talkId)
			local text = if talkId == "quest_board"
				then "Quest board: accept posted side work here, or press J for the journal. Daily contracts never punish a missed day."
				else "Contract board: open Skills (P) for permanent contracts. Daily/weekly rows rotate at 00:00 UTC and do not expire attendance."
			local actions = {}
			if talkId == "quest_board" and typeof(self._quests.ListBoardActions) == "function" then
				actions = self._quests:ListBoardActions(player)
			end
			return Result.ok({
				message = text,
				dialogue = {
					npcId = talkId,
					displayName = if talkId == "quest_board" then "Quest Board" else "Contract Board",
					text = text,
					portraitKey = "PLACEHOLDER_portrait_board",
					choices = {},
					actions = actions,
				},
			})
		end
		if self._world and typeof(self._world.HandleTalk) == "function" then
			return self._world:HandleTalk(player, info)
		end
		return Result.ok({ message = "Safe travels on the frontier." })
	end

	local def = Npcs.get(npcId)
	if def and def.hiddenUntilQuest then
		local activeGate = self._profiles:GetProfile(player)
		if activeGate == nil or activeGate.data.quests.completed[def.hiddenUntilQuest] ~= true then
			return Result.ok({ message = "No one is waiting here yet." })
		end
	end
	self._quests:OnTalk(player, npcId)
	self._quests:OnVisit(player, npcId)

	local text = "Safe travels."
	local choices = {}
	local active = self._profiles:GetProfile(player)
	if def and def.ambient then
		text = Dialogue.getAmbient(npcId) or text
	else
		local node = Dialogue.getNpc(npcId)
		if node then
			text = node.text
			if node.choices then
				for _, choice in ipairs(node.choices) do
					table.insert(choices, {
						id = choice.id,
						label = choice.label,
					})
				end
			end
		end
		if active then
			local flags = active.data.quests and active.data.quests.dialogueFlags or {}
			text = Dialogue.resolveText(
				npcId,
				flags,
				active.data.quests.completed.quest_main_resolution == true,
				active.data.quests.active.quest_main_resolution ~= nil
			)
		end
	end

	return Result.ok({
		message = text,
		openStorage = def ~= nil and def.storageNpc == true,
		dialogue = {
			npcId = npcId,
			displayName = if def then def.displayName else npcId,
			text = text,
			portraitKey = "PLACEHOLDER_portrait_" .. npcId,
			choices = choices,
			actions = self:_questActions(player, npcId),
		},
	})
end

function NpcService:Choose(player: Player, npcId: string, choiceId: string): Result.Result<any>
	local node = Dialogue.getNpc(npcId)
	if node == nil or node.choices == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	for _, choice in ipairs(node.choices) do
		if choice.id == choiceId then
			self._quests:ApplyDialogueChoice(player, npcId, choiceId, choice.flag, choice.relationshipDelta)
			return Result.ok({ npcId = npcId, choiceId = choiceId, flag = choice.flag })
		end
	end
	return Result.publicErr(Result.Codes.INVALID_TARGET)
end

function NpcService:Start()
	self:_spawnAll()
	self._interaction:RegisterHandler("Talk", function(player, info, _action)
		return self:HandleTalk(player, info)
	end)
	if self._dialogueRemote then
		self._dialogueRemote.OnServerEvent:Connect(function(player: Player, payload: any)
			if typeof(payload) ~= "table" then
				return
			end
			if self._gate then
				local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
				local admitted = self._gate:Admit(player, "DialogueAction", payload, function(p)
					return Validate.maxKeys(p, 5)
				end)
				if not admitted.ok then
					return
				end
			end
			if payload.action == "Choice" and typeof(payload.npcId) == "string" and typeof(payload.choiceId) == "string" then
				self:Choose(player, payload.npcId, payload.choiceId)
			elseif payload.action == "Quest" and typeof(payload.questId) == "string" and typeof(payload.kind) == "string" then
				if payload.kind == "Accept" then
					self._quests:Accept(player, payload.questId)
				elseif payload.kind == "TurnIn" then
					self._quests:TurnIn(player, payload.questId)
				elseif payload.kind == "Resume" then
					self._quests:Resume(player, payload.questId)
				end
			end
		end)
	end
end

return NpcService
