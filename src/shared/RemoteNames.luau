--!strict
--[[
	Stable remote instance names. Server creates; client waits.
]]

local RemoteNames = {
	ProfileStatus = "ProfileStatus",
	InventorySnapshot = "InventorySnapshot",
	InventoryAction = "InventoryAction",
	ProgressionNotify = "ProgressionNotify",
	InteractionRequest = "InteractionRequest",
	InteractionResult = "InteractionResult",
	CraftRequest = "CraftRequest",
	CraftResult = "CraftResult",
	QuestUpdate = "QuestUpdate",
	QuestAction = "QuestAction",
	DialogueAction = "DialogueAction",
	FeedbackToast = "FeedbackToast",
	-- Phase 2
	CombatAction = "CombatAction",
	CombatFeedback = "CombatFeedback",
	SpecializationAction = "SpecializationAction",
	LoadoutAction = "LoadoutAction",
	LootPickup = "LootPickup",
	LootNotify = "LootNotify",
	FishingAction = "FishingAction",
	ContractAction = "ContractAction",
	ContractUpdate = "ContractUpdate",
	EnemyUpdate = "EnemyUpdate",
	MerchantAction = "MerchantAction",
	WorldUpdate = "WorldUpdate",
	DungeonAction = "DungeonAction",
	DungeonUpdate = "DungeonUpdate",
	EventUpdate = "EventUpdate",
	-- Phase 6
	PartyAction = "PartyAction",
	PartyUpdate = "PartyUpdate",
	SocialAction = "SocialAction",
	SocialUpdate = "SocialUpdate",
	StorageAction = "StorageAction",
	StorageUpdate = "StorageUpdate",
	MarketplaceAction = "MarketplaceAction",
	MarketplaceUpdate = "MarketplaceUpdate",
	TradeAction = "TradeAction",
	TradeUpdate = "TradeUpdate",
	-- Development-only validation probe (RemoteFunction).
	DebugEcho = "DebugEcho",
}


return RemoteNames

