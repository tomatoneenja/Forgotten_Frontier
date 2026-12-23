--!strict
--[[
	Server entry point. Keep initialization order explicit and deterministic.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local BootGuard = require(ReplicatedStorage.Shared.BootGuard)
local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Lifecycle = require(ReplicatedStorage.Shared.utilities.Lifecycle)
local RemotesBootstrap = require(script.Parent.RemotesBootstrap)
local ServiceRegistry = require(script.Parent.Services.ServiceRegistry)
local RemoteGate = require(script.Parent.Services.RemoteGate)
local ProfileServiceModule = require(script.Parent.Services.ProfileService)
local DebugRemoteService = require(script.Parent.Services.DebugRemoteService)
local InventoryService = require(script.Parent.Services.InventoryService)
local ProgressionService = require(script.Parent.Services.ProgressionService)
local InteractionService = require(script.Parent.Services.InteractionService)
local GatheringService = require(script.Parent.Services.GatheringService)
local CraftingService = require(script.Parent.Services.CraftingService)
local QuestService = require(script.Parent.Services.QuestService)
local TransactionService = require(script.Parent.Services.TransactionService)
local LootService = require(script.Parent.Services.LootService)
local CombatService = require(script.Parent.Services.CombatService)
local EnemyService = require(script.Parent.Services.EnemyService)
local FishingService = require(script.Parent.Services.FishingService)
local ContractService = require(script.Parent.Services.ContractService)
local MerchantService = require(script.Parent.Services.MerchantService)
local WorldService = require(script.Parent.Services.WorldService)
local NpcService = require(script.Parent.Services.NpcService)
local ContributionService = require(script.Parent.Services.ContributionService)
local EncounterService = require(script.Parent.Services.EncounterService)
local BossService = require(script.Parent.Services.BossService)
local DungeonService = require(script.Parent.Services.DungeonService)
local EventService = require(script.Parent.Services.EventService)
local PartyService = require(script.Parent.Services.PartyService)
local SocialPlayService = require(script.Parent.Services.SocialService)
local StorageService = require(script.Parent.Services.StorageService)
local MarketplaceService = require(script.Parent.Services.MarketplaceService)
local TradeService = require(script.Parent.Services.TradeService)
local AchievementService = require(script.Parent.Services.AchievementService)

local function start()
	if not BootGuard.claim("ServerBootstrap") then
		Logger.error("ServerBootstrap", "Refusing double bootstrap")
		return
	end

	local life = Lifecycle.new("ServerBootstrap")
	Logger.info("ServerBootstrap", "Starting")

	RemotesBootstrap.ensure()
	local profileStatus = RemotesBootstrap.getProfileStatus()
	local registry = ServiceRegistry.new()

	local remoteGate = RemoteGate.new()
	registry:Register("RemoteGate", remoteGate)

	local profileService = ProfileServiceModule.new(profileStatus)
	registry:Register("ProfileService", profileService)

	local progressionService = ProgressionService.new({
		profileService = profileService,
		notifyRemote = RemotesBootstrap.getProgressionNotify(),
		specializationRemote = RemotesBootstrap.getSpecializationAction(),
		remoteGate = remoteGate,
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("ProgressionService", progressionService)

	local inventoryService = InventoryService.new({
		profileService = profileService,
		remoteGate = remoteGate,
		inventorySnapshotRemote = RemotesBootstrap.getInventorySnapshot(),
		inventoryActionRemote = RemotesBootstrap.getInventoryAction(),
	})
	registry:Register("InventoryService", inventoryService)

	local transactionService = TransactionService.new({
		profileService = profileService,
		inventoryService = inventoryService,
	})
	registry:Register("TransactionService", transactionService)
	progressionService:SetTransactionService(transactionService)

	local lootService = LootService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		transactionService = transactionService,
		lootNotifyRemote = RemotesBootstrap.getLootNotify(),
		lootPickupRemote = RemotesBootstrap.getLootPickup(),
		remoteGate = remoteGate,
	})
	registry:Register("LootService", lootService)
	inventoryService:SetLootService(lootService)

	local interactionService = InteractionService.new({
		profileService = profileService,
		remoteGate = remoteGate,
		requestRemote = RemotesBootstrap.getInteractionRequest(),
		resultRemote = RemotesBootstrap.getInteractionResult(),
	})
	registry:Register("InteractionService", interactionService)

	local questService = QuestService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		progressionService = progressionService,
		transactionService = transactionService,
		remoteGate = remoteGate,
		questUpdateRemote = RemotesBootstrap.getQuestUpdate(),
		questActionRemote = RemotesBootstrap.getQuestAction(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("QuestService", questService)

	local contractService = ContractService.new({
		profileService = profileService,
		progressionService = progressionService,
		transactionService = transactionService,
		remoteGate = remoteGate,
		contractActionRemote = RemotesBootstrap.getContractAction(),
		contractUpdateRemote = RemotesBootstrap.getContractUpdate(),
	})
	registry:Register("ContractService", contractService)

	local gatheringService = GatheringService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		progressionService = progressionService,
		interactionService = interactionService,
		questService = questService,
		contractService = contractService,
	})
	interactionService:SetGatheringService(gatheringService)
	registry:Register("GatheringService", gatheringService)

	local craftingService = CraftingService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		progressionService = progressionService,
		interactionService = interactionService,
		remoteGate = remoteGate,
		craftRequestRemote = RemotesBootstrap.getCraftRequest(),
		craftResultRemote = RemotesBootstrap.getCraftResult(),
		contractService = contractService,
		questService = questService,
	})
	registry:Register("CraftingService", craftingService)

	local combatService = CombatService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		progressionService = progressionService,
		lootService = lootService,
		remoteGate = remoteGate,
		combatActionRemote = RemotesBootstrap.getCombatAction(),
		combatFeedbackRemote = RemotesBootstrap.getCombatFeedback(),
		loadoutActionRemote = RemotesBootstrap.getLoadoutAction(),
	})
	registry:Register("CombatService", combatService)
	inventoryService:SetCombatService(combatService)

	local achievementService = AchievementService.new({
		profileService = profileService,
		inventoryService = inventoryService,
	})
	registry:Register("AchievementService", achievementService)

	local storageService = StorageService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		interactionService = interactionService,
		remoteGate = remoteGate,
		actionRemote = RemotesBootstrap.getStorageAction(),
		updateRemote = RemotesBootstrap.getStorageUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("StorageService", storageService)
	inventoryService:SetStorageOverflow(storageService)

	local marketplaceService = MarketplaceService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		transactionService = transactionService,
		interactionService = interactionService,
		remoteGate = remoteGate,
		actionRemote = RemotesBootstrap.getMarketplaceAction(),
		updateRemote = RemotesBootstrap.getMarketplaceUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("MarketplaceService", marketplaceService)

	local tradeService = TradeService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		transactionService = transactionService,
		remoteGate = remoteGate,
		actionRemote = RemotesBootstrap.getTradeAction(),
		updateRemote = RemotesBootstrap.getTradeUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("TradeService", tradeService)

	local worldService = WorldService.new({
		profileService = profileService,
		interactionService = interactionService,
		transactionService = transactionService,
		questService = questService,
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
		worldUpdateRemote = RemotesBootstrap.getWorldUpdate(),
	})
	registry:Register("WorldService", worldService)
	combatService:SetWorldService(worldService)

	local enemyService = EnemyService.new({
		combatService = combatService,
		contractService = contractService,
		questService = questService,
		enemyUpdateRemote = RemotesBootstrap.getEnemyUpdate(),
	})
	registry:Register("EnemyService", enemyService)
	combatService:SetEnemyService(enemyService)
	enemyService:SetWorldService(worldService)

	local fishingService = FishingService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		progressionService = progressionService,
		interactionService = interactionService,
		contractService = contractService,
		questService = questService,
		remoteGate = remoteGate,
		fishingActionRemote = RemotesBootstrap.getFishingAction(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("FishingService", fishingService)

	local merchantService = MerchantService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		transactionService = transactionService,
		lootService = lootService,
		interactionService = interactionService,
		remoteGate = remoteGate,
		merchantActionRemote = RemotesBootstrap.getMerchantAction(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("MerchantService", merchantService)

	local npcService = NpcService.new({
		profileService = profileService,
		interactionService = interactionService,
		questService = questService,
		worldService = worldService,
		dialogueRemote = RemotesBootstrap.getDialogueAction(),
		remoteGate = remoteGate,
	})
	registry:Register("NpcService", npcService)

	local contributionService = ContributionService.new()
	registry:Register("ContributionService", contributionService)

	local encounterService = EncounterService.new({
		enemyService = enemyService,
	})
	registry:Register("EncounterService", encounterService)

	local bossService = BossService.new({
		combatService = combatService,
		enemyService = enemyService,
		dungeonUpdateRemote = RemotesBootstrap.getDungeonUpdate(),
	})
	registry:Register("BossService", bossService)
	enemyService:SetBossTicker(function(enemy, dt)
		return bossService:TickBoss(enemy, dt)
	end)

	local dungeonService = DungeonService.new({
		profileService = profileService,
		combatService = combatService,
		questService = questService,
		transactionService = transactionService,
		progressionService = progressionService,
		lootService = lootService,
		contributionService = contributionService,
		encounterService = encounterService,
		enemyService = enemyService,
		worldService = worldService,
		remoteGate = remoteGate,
		actionRemote = RemotesBootstrap.getDungeonAction(),
		updateRemote = RemotesBootstrap.getDungeonUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("DungeonService", dungeonService)
	worldService:SetDungeonService(dungeonService)
	combatService:SetDungeonService(dungeonService)
	combatService:SetContributionService(contributionService)

	local eventService = EventService.new({
		profileService = profileService,
		enemyService = enemyService,
		contributionService = contributionService,
		transactionService = transactionService,
		progressionService = progressionService,
		lootService = lootService,
		questService = questService,
		updateRemote = RemotesBootstrap.getEventUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("EventService", eventService)
	worldService:SetEventService(eventService)
	combatService:SetEventService(eventService)

	local partyService = PartyService.new({
		profileService = profileService,
		remoteGate = remoteGate,
		actionRemote = RemotesBootstrap.getPartyAction(),
		updateRemote = RemotesBootstrap.getPartyUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("PartyService", partyService)
	questService:SetPartyService(partyService)
	dungeonService:SetPartyService(partyService)

	local socialPlayService = SocialPlayService.new({
		profileService = profileService,
		inventoryService = inventoryService,
		partyService = partyService,
		dungeonService = dungeonService,
		remoteGate = remoteGate,
		actionRemote = RemotesBootstrap.getSocialAction(),
		updateRemote = RemotesBootstrap.getSocialUpdate(),
		feedbackRemote = RemotesBootstrap.getFeedbackToast(),
	})
	registry:Register("SocialService", socialPlayService)
	dungeonService:SetSocialService(socialPlayService)
	eventService:SetSocialService(socialPlayService)

	local debugEcho = RemotesBootstrap.getDebugEcho()
	if debugEcho then
		local debugService = DebugRemoteService.new({
			remoteGate = remoteGate,
			debugEcho = debugEcho,
		})
		registry:Register("DebugRemoteService", debugService)
	end

	registry:StartAll()
	Logger.info("ServerBootstrap", "Init order: " .. table.concat(registry:GetOrder(), " -> "))

	enemyService:SetDeathHook(function(enemy, attacker)
		if attacker then
			achievementService:NoteKill(attacker, enemy.definitionId)
		end
		if enemy.ownerKind == "dungeon" and typeof(enemy.ownerId) == "string" then
			encounterService:NotifyEnemyDied(enemy.ownerId)
		elseif enemy.ownerKind == "event" then
			eventService:OnEnemyDied(enemy, attacker)
		else
			eventService:NoteRegionalKill()
		end
	end)

	-- Studio/dev-only BindableFunction for MCP/playtest probes
	if not Config.IS_PRODUCTION then
		local existing = ServerStorage:FindFirstChild("FF_DevServiceProbe")
		if existing then
			existing:Destroy()
		end
		local probe = Instance.new("BindableFunction")
		probe.Name = "FF_DevServiceProbe"
		probe.OnInvoke = function(op: string, arg1: any?, arg2: any?, arg3: any?): any
			local player = Players:GetPlayers()[1]
			if player == nil then
				return { ok = false, code = "NO_PLAYER" }
			end
			local inventory = registry:Get("InventoryService")
			local gathering = registry:Get("GatheringService")
			local crafting = registry:Get("CraftingService")
			local interaction = registry:Get("InteractionService")
			local profiles = registry:Get("ProfileService")
			local combat = registry:Get("CombatService")
			local progression = registry:Get("ProgressionService")
			local fishing = registry:Get("FishingService")
			local contracts = registry:Get("ContractService")
			local quests = registry:Get("QuestService")
			local npcs = registry:Get("NpcService")
			local dungeon = registry:Get("DungeonService")
			local events = registry:Get("EventService")
			local party = registry:Get("PartyService")
			local social = registry:Get("SocialService")

			if op == "ping" then
				return { ok = true }
			elseif op == "teleportNear" then
				local info = interaction:Get(arg1 :: string)
				local char = player.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if info == nil or root == nil or not root:IsA("BasePart") then
					return { ok = false, code = "NO_TARGET" }
				end
				(root :: BasePart).CFrame = CFrame.new(info.anchor.Position + Vector3.new(0, 3, 0))
				return { ok = true }
			elseif op == "validateProximity" then
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				local res = interaction:ValidateProximity(player, info)
				return { ok = res.ok, code = res.code }
			elseif op == "mineHit" then
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				local res = gathering:HandleMineChannel(player, info, nil)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "unequipTool" then
				local res = inventory:Unequip(player, "Tool")
				return { ok = res.ok, code = res.code }
			elseif op == "resetNode" then
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				gathering._runtime[arg1 :: string] = { health = 3, state = "Active", respawnAt = nil }
				info.instance:SetAttribute("NodeState", "Active")
				info.instance:SetAttribute("NodeHealth", 3)
				return { ok = true }
			elseif op == "depleteNode" then
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				gathering._runtime[arg1 :: string] = { health = 0, state = "Depleted", respawnAt = os.clock() + 99 }
				info.instance:SetAttribute("NodeState", "Depleted")
				return { ok = true }
			elseif op == "craft" then
				local res = crafting:Craft(player, arg1 :: string, (arg2 :: number?) or 1, arg3 :: string?)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "addItem" then
				local res = inventory:AddItem(player, arg1 :: string, (arg2 :: number?) or 1)
				return { ok = res.ok, code = res.code }
			elseif op == "count" then
				return { ok = true, count = inventory:CountOf(player, arg1 :: string) }
			elseif op == "equipDef" then
				local active = profiles:GetProfile(player)
				if active == nil then
					return { ok = false, code = "NOT_READY" }
				end
				for _, item in ipairs(active.data.inventory.items) do
					if item.definitionId == arg1 then
						local res = inventory:Equip(player, item.instanceId)
						return { ok = res.ok, code = res.code }
					end
				end
				return { ok = false, code = "ITEM_NOT_FOUND" }
			elseif op == "equipBad" then
				local res = inventory:Equip(player, "not-a-real-instance")
				return { ok = res.ok, code = res.code }
			elseif op == "attack" then
				local res = combat:Attack(player, arg1 :: string?, nil)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "combatDefeat" then
				combat:_defeat(player)
				return { ok = true }
			elseif op == "chooseSpec" then
				local res = progression:ChooseSpecialization(player, arg1 :: string, "probe")
				return { ok = res.ok, code = res.code }
			elseif op == "acceptContract" then
				local res = contracts:Accept(player, arg1 :: string)
				return { ok = res.ok, code = res.code }
			elseif op == "grantStarterWeapons" then
				inventory:AddItem(player, "weapon_copper_sword", 1)
				inventory:AddItem(player, "tool_copper_axe", 1)
				inventory:AddItem(player, "tool_copper_rod", 1)
				return { ok = true }
			elseif op == "grantCoins" then
				local tx = registry:Get("TransactionService")
				local res = tx:GrantPrimary(player, (arg1 :: number?) or 500, "probe:coins")
				profiles:PushReadySnapshot(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "enhance" then
				local loot = registry:Get("LootService")
				local active = profiles:GetProfile(player)
				if active == nil then
					return { ok = false, code = "NOT_READY" }
				end
				local targetDef = (arg1 :: string?) or "weapon_copper_sword"
				for _, item in ipairs(active.data.inventory.items) do
					if item.definitionId == targetDef then
						local res = loot:EnhanceItem(player, item.instanceId)
						return { ok = res.ok, code = res.code, value = res.value }
					end
				end
				return { ok = false, code = "ITEM_NOT_FOUND" }
			elseif op == "merchantBuy" then
				local merchant = registry:Get("MerchantService")
				local merchantId = (arg1 :: string?) or "merchant_frontier_01"
				local interactId = if merchantId == "merchant_outpost_01"
					then "merchant_outpost_stall"
					else "merchant_frontier_blockout"
				local res = merchant:Buy(
					player,
					merchantId,
					(arg2 :: string?) or "ore_copper",
					(arg3 :: number?) or 1,
					interactId
				)
				return { ok = res.ok, code = res.code }
			elseif op == "fishCast" then
				local info = interaction:Get((arg1 :: string?) or "spot_pond_blockout")
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				inventory:Equip(player, (function()
					local active = profiles:GetProfile(player)
					if active == nil then
						return ""
					end
					for _, item in ipairs(active.data.inventory.items) do
						if item.definitionId == "tool_copper_rod" then
							return item.instanceId
						end
					end
					return ""
				end)())
				local res = fishing:BeginCast(player, info)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "fishReel" then
				local res = fishing:Reel(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "setSkill" then
				local active = profiles:GetProfile(player)
				if active == nil then
					return { ok = false, code = "NOT_READY" }
				end
				local skillId = arg1 :: string
				local level = math.floor((arg2 :: number?) or 1)
				if active.data.progression.skills[skillId] == nil then
					return { ok = false, code = "INVALID_PAYLOAD" }
				end
				active.data.progression.skills[skillId].level = level
				profiles:MarkDirty(player)
				profiles:PushReadySnapshot(player)
				return { ok = true, level = level }


			elseif op == "worldUnlock" then
				local world = registry:Get("WorldService")
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				local res = world:UnlockCheckpoint(player, info)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "worldDiscover" then
				local world = registry:Get("WorldService")
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				local res = world:ClaimDiscovery(player, info)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "worldSafe" then
				local world = registry:Get("WorldService")
				return { ok = true, safe = world:IsPlayerSafe(player) }
			elseif op == "worldTalk" then
				local world = registry:Get("WorldService")
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				local res = world:HandleTalk(player, info)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "merchantBuyNear" then
				local merchant = registry:Get("MerchantService")
				local res = merchant:Buy(
					player,
					(arg1 :: string?) or "merchant_frontier_01",
					(arg2 :: string?) or "ore_copper",
					1,
					arg3 :: string?
				)
				return { ok = res.ok, code = res.code }
			elseif op == "worldPos" then
				local char = player.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if root == nil or not root:IsA("BasePart") then
					return { ok = false, code = "NO_TARGET" }
				end
				return { ok = true, pos = { x = root.Position.X, y = root.Position.Y, z = root.Position.Z } }
			elseif op == "questDebugFresh" then
				if typeof(quests.ResetForCleanArcProbe) == "function" then
					if not quests:ResetForCleanArcProbe(player) then
						return { ok = false, code = "NOT_READY" }
					end
				else
					local active = profiles:GetProfile(player)
					if active == nil then
						return { ok = false, code = "NOT_READY" }
					end
					active.data.quests = {
						active = {},
						completed = {},
						abandoned = {},
						pinned = {},
						rewarded = {},
						dialogueFlags = {},
						repeatCounts = {},
						lastCompletedAt = {},
					}
				end
				quests:EnsureIntro(player)
				return { ok = true }
			elseif op == "questForceAccept" then
				local res = quests:ForceAcceptForProbe(player, arg1 :: string)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonEnter" then
				local res = dungeon:ProbeForceEnter(player, arg1 :: number?)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonExit" then
				local res = dungeon:ProbeExit(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonDisconnect" then
				local res = dungeon:ProbeSimulateDisconnect(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonRejoin" then
				local res = dungeon:ProbeRejoin(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonExpireDisconnect" then
				local res = dungeon:ProbeExpireDisconnect(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonFailedTeleport" then
				local res = dungeon:ProbeFailedTeleport(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonValidateArrival" then
				local res = dungeon:ProbeValidateArrival(player, arg1)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonReservedHop" then
				local res = dungeon:ProbeReservedHop(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonLeaveKeepRejoin" then
				local res = dungeon:ProbeLeaveKeepRejoin(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonReward" then
				local res = dungeon:ProbeClearAndReward(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "dungeonKillOwned" then
				local enemies = registry:Get("EnemyService")
				local runId = dungeon:GetRunIdForPlayer(player)
				if typeof(runId) ~= "string" then
					return { ok = false, code = "NO_RUN" }
				end
				local killed = 0
				for _, enemy in ipairs(enemies:GetOwnerEnemies("dungeon", runId)) do
					if enemy.state ~= "Defeated" then
						enemies:ApplyDamage(enemy.id, 9999, player)
						killed += 1
					end
				end
				return { ok = true, killed = killed }
			elseif op == "dungeonDamageBoss" then
				local enemies = registry:Get("EnemyService")
				local runId = dungeon:GetRunIdForPlayer(player)
				if typeof(runId) ~= "string" then
					return { ok = false, code = "NO_RUN" }
				end
				local amount = (arg1 :: number?) or 220
				for _, enemy in ipairs(enemies:GetOwnerEnemies("dungeon", runId)) do
					if enemy.boss and enemy.state ~= "Defeated" then
						enemies:ApplyDamage(enemy.id, amount, player)
						return { ok = true, health = enemy.health, maxHealth = enemy.maxHealth }
					end
				end
				return { ok = false, code = "NO_BOSS" }
			elseif op == "dungeonBossState" then
				local enemies = registry:Get("EnemyService")
				local runId = dungeon:GetRunIdForPlayer(player)
				local telegraphs = workspace:FindFirstChild("FF_Telegraphs")
				local boss = nil
				if typeof(runId) == "string" then
					for _, enemy in ipairs(enemies:GetOwnerEnemies("dungeon", runId)) do
						if enemy.boss then
							boss = {
								id = enemy.id,
								health = enemy.health,
								maxHealth = enemy.maxHealth,
								state = enemy.state,
								definitionId = enemy.definitionId,
							}
						end
					end
				end
				return {
					ok = true,
					boss = boss,
					telegraphCount = telegraphs and #telegraphs:GetChildren() or 0,
				}
			elseif op == "combatHurt" then
				local combat = registry:Get("CombatService")
				combat:ApplyDamageToPlayer(player, (arg1 :: number?) or 999, "probe")
				return { ok = true, alive = combat:IsAlive(player) }
			elseif op == "eventStart" then
				events:ProbeStart((arg1 :: string?) or "event_frontier_muster")
				return { ok = true }
			elseif op == "eventAnnounce" then
				events:ProbeAnnounce((arg1 :: string?) or "event_frontier_muster")
				return { ok = true }
			elseif op == "eventBossState" then
				local enemies = registry:Get("EnemyService")
				local boss = nil
				local folder = workspace:FindFirstChild("FF_Enemies")
				if folder then
					for _, model in ipairs(folder:GetChildren()) do
						if model:GetAttribute("FF_EnemyDefinitionId") == "boss_lock_surge" then
							local enemy = enemies:GetEnemy(model:GetAttribute("FF_EnemyId"))
							if enemy and enemy.state ~= "Defeated" then
								boss = { health = enemy.health, maxHealth = enemy.maxHealth, definitionId = enemy.definitionId }
							end
						end
					end
				end
				return { ok = true, boss = boss }
			elseif op == "eventResolve" then
				events:ProbeResolve((arg1 :: string?) or "Success")
				return { ok = true }
			elseif op == "lootSetPity" then
				local loot = registry:Get("LootService")
				loot:ProbeSetPity(player, arg1 :: string, (arg2 :: number?) or 0)
				return { ok = true, pity = loot:ProbeGetPity(player, arg1 :: string) }
			elseif op == "lootRoll" then
				local loot = registry:Get("LootService")
				local res = loot:RollForPlayer(player, (arg1 :: string?) or "loot_boss_bound_warden", true)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "lootPity" then
				local loot = registry:Get("LootService")
				return { ok = true, pity = loot:ProbeGetPity(player, arg1 :: string) }
			elseif op == "questDungeonComplete" then
				quests:OnDungeonComplete(player, (arg1 :: string?) or "dungeon_oldwatch_entrance")
				return { ok = true }
			elseif op == "questAccept" then
				local res = quests:Accept(player, arg1 :: string)
				return { ok = res.ok, code = res.code }
			elseif op == "questReport" then
				quests:Report(player, arg1 :: string, arg2 :: string, (arg3 :: number?) or 1)
				return { ok = true }
			elseif op == "questTalk" then
				quests:OnTalk(player, arg1 :: string)
				return { ok = true }
			elseif op == "questTurnIn" then
				local res = quests:TurnIn(player, arg1 :: string)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "questAbandon" then
				local res = quests:Abandon(player, arg1 :: string)
				return { ok = res.ok, code = res.code }
			elseif op == "questResume" then
				local res = quests:Resume(player, arg1 :: string)
				return { ok = res.ok, code = res.code }
			elseif op == "npcTalk" then
				local info = interaction:Get(arg1 :: string)
				if info == nil then
					return { ok = false, code = "NO_TARGET" }
				end
				local res = npcs:HandleTalk(player, info)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "partyCreate" then
				local res = party:Create(player)
				return { ok = res.ok, code = res.code, value = res.value, snapshot = party:_snapshotFor(player) }
			elseif op == "partyLeave" then
				local res = party:Leave(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "partyDisband" then
				local res = party:Disband(player)
				return { ok = res.ok, code = res.code }
			elseif op == "partyInvite" then
				local res = party:Invite(player, arg1 :: number)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "partyAccept" then
				local res = party:Accept(player, arg1 :: string)
				return { ok = res.ok, code = res.code }
			elseif op == "partyDecline" then
				local res = party:Decline(player, arg1 :: string)
				return { ok = res.ok, code = res.code }
			elseif op == "partyKick" then
				local res = party:Kick(player, arg1 :: number)
				return { ok = res.ok, code = res.code }
			elseif op == "partyPrivacy" then
				local res = party:SetPrivacy(player, (arg1 :: string?) or "Open")
				return { ok = res.ok, code = res.code }
			elseif op == "partySnapshot" then
				return { ok = true, snapshot = party:_snapshotFor(player) }
			elseif op == "socialInspect" then
				local res = social:Inspect(player, (arg1 :: number?) or player.UserId)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "socialFriends" then
				local res = social:RequestFriends(player)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "socialSignal" then
				local res = social:SendSignal(player, (arg1 :: string?) or "ready")
				return { ok = res.ok, code = res.code }
			elseif op == "socialPrivacy" then
				local res = social:SetPrivacy(player, (arg1 :: string?) or "Private")
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "storageDeposit" then
				local storage = registry:Get("StorageService")
				local active = profiles:GetProfile(player)
				if active == nil or active.data.inventory.items[1] == nil then
					return { ok = false, code = "ITEM_NOT_FOUND" }
				end
				local item = active.data.inventory.items[1]
				local res = storage:Deposit(player, item.instanceId, item.quantity)
				return { ok = res.ok, code = res.code }
			elseif op == "storageWithdraw" then
				local storage = registry:Get("StorageService")
				local active = profiles:GetProfile(player)
				if active == nil or active.data.inventory.bank == nil or active.data.inventory.bank.items[1] == nil then
					return { ok = false, code = "ITEM_NOT_FOUND" }
				end
				local item = active.data.inventory.bank.items[1]
				local res = storage:Withdraw(player, item.instanceId, item.quantity)
				return { ok = res.ok, code = res.code }
			elseif op == "marketList" then
				local market = registry:Get("MarketplaceService")
				local active = profiles:GetProfile(player)
				if active == nil or active.data.inventory.items[1] == nil then
					return { ok = false, code = "ITEM_NOT_FOUND" }
				end
				local item = active.data.inventory.items[1]
				local res = market:ListItem(player, item.instanceId, 1, (arg1 :: number?) or 10)
				return { ok = res.ok, code = res.code, value = res.value }
			elseif op == "marketCancelFirst" then
				local market = registry:Get("MarketplaceService")
				for listingId, listing in pairs(market._listings) do
					if listing.sellerUserId == player.UserId and listing.status == "open" then
						local res = market:Cancel(player, listingId)
						return { ok = res.ok, code = res.code }
					end
				end
				return { ok = false, code = "LISTING_NOT_FOUND" }
			elseif op == "useFirstConsumable" then
				local active = profiles:GetProfile(player)
				if active == nil then
					return { ok = false, code = "NOT_READY" }
				end
				for _, item in ipairs(active.data.inventory.items) do
					local Items = require(game:GetService("ReplicatedStorage").Shared.definitions.Items)
					local def = Items.get(item.definitionId)
					if def and def.category == "Consumable" then
						local res = inventory:UseItem(player, item.instanceId)
						return { ok = res.ok, code = res.code }
					end
				end
				return { ok = false, code = "ITEM_NOT_FOUND" }
			elseif op == "snapshot" then
				local active = profiles:GetProfile(player)
				if active == nil then
					return { ok = false, code = "NOT_READY" }
				end
				return {
					ok = true,
					miningXP = active.data.progression.skills.Mining.xp,
					combatXP = active.data.progression.skills.Combat.xp,
					woodXP = active.data.progression.skills.Woodcutting.xp,
					fishXP = active.data.progression.skills.Fishing.xp,
					smithXP = active.data.progression.skills.Smithing.xp,
					adventurerXP = active.data.progression.adventurerXP,
					specs = active.data.progression.specializationChoices,
					mastery = active.data.progression.weaponMastery,
					questDone = active.data.quests.completed.quest_intro_first_ore == true,
					questArrival = active.data.quests.completed.quest_main_arrival == true,
					questMainDone = active.data.quests.completed.quest_main_resolution == true,
					activeQuests = active.data.quests.active,
					pinned = active.data.quests.pinned,
					rewarded = active.data.quests.rewarded,
					dialogueFlags = active.data.quests.dialogueFlags,
					relationships = active.data.relationships,
					discoveries = active.data.world and active.data.world.discoveries,
					checkpoints = active.data.world and active.data.world.unlockedCheckpoints,
					ore = inventory:CountOf(player, "ore_copper"),
					fish = inventory:CountOf(player, "fish_minnow"),
					seal = inventory:CountOf(player, "quest_watch_seal"),
					ingot = inventory:CountOf(player, "ingot_copper"),
					bracelet = inventory:CountOf(player, "equip_copper_bracelet"),
					accessoryEquipped = active.data.inventory.equipment.Accessory1 ~= nil,
					stats = inventory:GetDerivedStats(player),
				}
			end
			return { ok = false, code = "UNKNOWN_OP" }
		end
		probe.Parent = ServerStorage
	end

	profileService:StartAutosave()
	profileService:BindToClose()

	local function onPlayerAdded(player: Player)
		Logger.info("ServerBootstrap", "PlayerAdded", { userId = player.UserId })
		profileService:OnPlayerAdded(player)
	end

	local function onPlayerRemoving(player: Player)
		Logger.info("ServerBootstrap", "PlayerRemoving", { userId = player.UserId })
		profileService:OnPlayerRemoving(player)
		remoteGate:ResetPlayer(player)
		interactionService:ResetPlayer(player)
		combatService:ResetPlayer(player)
		fishingService:ResetPlayer(player)
		lootService:ResetPlayer(player)
		transactionService:ResetPlayer(player)
	end

	life:Connect(Players.PlayerAdded, onPlayerAdded)
	life:Connect(Players.PlayerRemoving, onPlayerRemoving)
	for _, player in ipairs(Players:GetPlayers()) do
		life:Spawn(function()
			onPlayerAdded(player)
		end)
	end

	Logger.info("ServerBootstrap", "Ready")
end

local ok, err = pcall(start)
if not ok then
	warn("[ForgottenFrontier] [ERROR] [ServerBootstrap] Fatal: " .. tostring(err))
	error(err)
end
