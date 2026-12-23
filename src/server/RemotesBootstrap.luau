--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)
local Logger = require(ReplicatedStorage.Shared.Logger)
local FeatureFlags = require(ReplicatedStorage.Shared.FeatureFlags)
local Environment = require(ReplicatedStorage.Shared.Environment)

local RemotesBootstrap = {}

local EVENT_NAMES = {
	RemoteNames.ProfileStatus,
	RemoteNames.InventorySnapshot,
	RemoteNames.InventoryAction,
	RemoteNames.ProgressionNotify,
	RemoteNames.InteractionRequest,
	RemoteNames.InteractionResult,
	RemoteNames.CraftRequest,
	RemoteNames.CraftResult,
	RemoteNames.QuestUpdate,
	RemoteNames.QuestAction,
	RemoteNames.DialogueAction,
	RemoteNames.FeedbackToast,
	RemoteNames.CombatAction,
	RemoteNames.CombatFeedback,
	RemoteNames.SpecializationAction,
	RemoteNames.LoadoutAction,
	RemoteNames.LootPickup,
	RemoteNames.LootNotify,
	RemoteNames.FishingAction,
	RemoteNames.ContractAction,
	RemoteNames.ContractUpdate,
	RemoteNames.EnemyUpdate,
	RemoteNames.MerchantAction,
	RemoteNames.WorldUpdate,
	RemoteNames.DungeonAction,
	RemoteNames.DungeonUpdate,
	RemoteNames.EventUpdate,
	RemoteNames.PartyAction,
	RemoteNames.PartyUpdate,
	RemoteNames.SocialAction,
	RemoteNames.SocialUpdate,
	RemoteNames.StorageAction,
	RemoteNames.StorageUpdate,
	RemoteNames.MarketplaceAction,
	RemoteNames.MarketplaceUpdate,
	RemoteNames.TradeAction,
	RemoteNames.TradeUpdate,
}


local function ensureFolder(): Folder
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	if remotes == nil then
		remotes = Instance.new("Folder")
		remotes.Name = "Remotes"
		remotes.Parent = ReplicatedStorage
	end
	assert(remotes:IsA("Folder"))
	return remotes
end

local function ensureRemoteEvent(parent: Folder, name: string): RemoteEvent
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA("RemoteEvent") then
		return existing
	end
	if existing then
		existing:Destroy()
	end
	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = parent
	return remote
end

local function ensureRemoteFunction(parent: Folder, name: string): RemoteFunction
	local existing = parent:FindFirstChild(name)
	if existing and existing:IsA("RemoteFunction") then
		return existing
	end
	if existing then
		existing:Destroy()
	end
	local remote = Instance.new("RemoteFunction")
	remote.Name = name
	remote.Parent = parent
	return remote
end

function RemotesBootstrap.ensure(): Folder
	local remotes = ensureFolder()
	for _, name in ipairs(EVENT_NAMES) do
		ensureRemoteEvent(remotes, name)
	end

	if FeatureFlags.isEnabled("DEBUG_REMOTES") and Environment.allowsDebugTools() then
		ensureRemoteFunction(remotes, RemoteNames.DebugEcho)
	else
		local existing = remotes:FindFirstChild(RemoteNames.DebugEcho)
		if existing then
			existing:Destroy()
		end
	end

	Logger.info("Remotes", "Remote registry ready")
	return remotes
end

local function getEvent(name: string): RemoteEvent
	local remotes = RemotesBootstrap.ensure()
	local remote = remotes:FindFirstChild(name)
	assert(remote and remote:IsA("RemoteEvent"), name .. " remote missing")
	return remote
end

function RemotesBootstrap.getProfileStatus(): RemoteEvent
	return getEvent(RemoteNames.ProfileStatus)
end

function RemotesBootstrap.getInventorySnapshot(): RemoteEvent
	return getEvent(RemoteNames.InventorySnapshot)
end

function RemotesBootstrap.getInventoryAction(): RemoteEvent
	return getEvent(RemoteNames.InventoryAction)
end

function RemotesBootstrap.getProgressionNotify(): RemoteEvent
	return getEvent(RemoteNames.ProgressionNotify)
end

function RemotesBootstrap.getInteractionRequest(): RemoteEvent
	return getEvent(RemoteNames.InteractionRequest)
end

function RemotesBootstrap.getInteractionResult(): RemoteEvent
	return getEvent(RemoteNames.InteractionResult)
end

function RemotesBootstrap.getCraftRequest(): RemoteEvent
	return getEvent(RemoteNames.CraftRequest)
end

function RemotesBootstrap.getCraftResult(): RemoteEvent
	return getEvent(RemoteNames.CraftResult)
end

function RemotesBootstrap.getQuestUpdate(): RemoteEvent
	return getEvent(RemoteNames.QuestUpdate)
end

function RemotesBootstrap.getQuestAction(): RemoteEvent
	return getEvent(RemoteNames.QuestAction)
end

function RemotesBootstrap.getDialogueAction(): RemoteEvent
	return getEvent(RemoteNames.DialogueAction)
end

function RemotesBootstrap.getFeedbackToast(): RemoteEvent
	return getEvent(RemoteNames.FeedbackToast)
end

function RemotesBootstrap.getCombatAction(): RemoteEvent
	return getEvent(RemoteNames.CombatAction)
end

function RemotesBootstrap.getCombatFeedback(): RemoteEvent
	return getEvent(RemoteNames.CombatFeedback)
end

function RemotesBootstrap.getSpecializationAction(): RemoteEvent
	return getEvent(RemoteNames.SpecializationAction)
end

function RemotesBootstrap.getLoadoutAction(): RemoteEvent
	return getEvent(RemoteNames.LoadoutAction)
end

function RemotesBootstrap.getLootPickup(): RemoteEvent
	return getEvent(RemoteNames.LootPickup)
end

function RemotesBootstrap.getLootNotify(): RemoteEvent
	return getEvent(RemoteNames.LootNotify)
end

function RemotesBootstrap.getFishingAction(): RemoteEvent
	return getEvent(RemoteNames.FishingAction)
end

function RemotesBootstrap.getContractAction(): RemoteEvent
	return getEvent(RemoteNames.ContractAction)
end

function RemotesBootstrap.getContractUpdate(): RemoteEvent
	return getEvent(RemoteNames.ContractUpdate)
end

function RemotesBootstrap.getEnemyUpdate(): RemoteEvent
	return getEvent(RemoteNames.EnemyUpdate)
end

function RemotesBootstrap.getMerchantAction(): RemoteEvent
	return getEvent(RemoteNames.MerchantAction)
end

function RemotesBootstrap.getWorldUpdate(): RemoteEvent
	return getEvent(RemoteNames.WorldUpdate)
end

function RemotesBootstrap.getDungeonAction(): RemoteEvent
	return getEvent(RemoteNames.DungeonAction)
end

function RemotesBootstrap.getDungeonUpdate(): RemoteEvent
	return getEvent(RemoteNames.DungeonUpdate)
end

function RemotesBootstrap.getEventUpdate(): RemoteEvent
	return getEvent(RemoteNames.EventUpdate)
end

function RemotesBootstrap.getPartyAction(): RemoteEvent
	return getEvent(RemoteNames.PartyAction)
end

function RemotesBootstrap.getPartyUpdate(): RemoteEvent
	return getEvent(RemoteNames.PartyUpdate)
end

function RemotesBootstrap.getSocialAction(): RemoteEvent
	return getEvent(RemoteNames.SocialAction)
end

function RemotesBootstrap.getSocialUpdate(): RemoteEvent
	return getEvent(RemoteNames.SocialUpdate)
end

function RemotesBootstrap.getStorageAction(): RemoteEvent
	return getEvent(RemoteNames.StorageAction)
end

function RemotesBootstrap.getStorageUpdate(): RemoteEvent
	return getEvent(RemoteNames.StorageUpdate)
end

function RemotesBootstrap.getMarketplaceAction(): RemoteEvent
	return getEvent(RemoteNames.MarketplaceAction)
end

function RemotesBootstrap.getMarketplaceUpdate(): RemoteEvent
	return getEvent(RemoteNames.MarketplaceUpdate)
end

function RemotesBootstrap.getTradeAction(): RemoteEvent
	return getEvent(RemoteNames.TradeAction)
end

function RemotesBootstrap.getTradeUpdate(): RemoteEvent
	return getEvent(RemoteNames.TradeUpdate)
end

function RemotesBootstrap.getDebugEcho(): RemoteFunction?
	local remotes = RemotesBootstrap.ensure()
	local remote = remotes:FindFirstChild(RemoteNames.DebugEcho)
	if remote and remote:IsA("RemoteFunction") then
		return remote
	end
	return nil
end

return RemotesBootstrap
