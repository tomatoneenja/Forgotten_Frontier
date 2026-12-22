--!strict
--[[
	Unlock IDs referenced by milestones. Soft gates for content eligibility.
]]

export type UnlockDef = {
	id: string,
	displayName: string,
	kind: string, -- Recipe | Node | Spot | Spec | ContractTier | Discovery | Flag
	targetId: string?,
}

local Unlocks = {}

Unlocks.ById = {
	recipe_iron_pickaxe = { id = "recipe_iron_pickaxe", displayName = "Iron Pickaxe Recipe", kind = "Recipe", targetId = "recipe_iron_pickaxe" },
	recipe_smelt_iron = { id = "recipe_smelt_iron", displayName = "Smelt Iron", kind = "Recipe", targetId = "recipe_smelt_iron" },
	node_iron_vein_01 = { id = "node_iron_vein_01", displayName = "Iron Veins", kind = "Node", targetId = "node_iron_vein_01" },
	discovery_rare_copper = { id = "discovery_rare_copper", displayName = "Rare Copper Tracking", kind = "Discovery", targetId = "discovery_rare_copper_vein" },
	recipe_copper_axe = { id = "recipe_copper_axe", displayName = "Copper Axe Recipe", kind = "Recipe", targetId = "recipe_copper_axe" },
	node_oak_tree_01 = { id = "node_oak_tree_01", displayName = "Oak Trees", kind = "Node", targetId = "node_oak_tree_01" },
	recipe_copper_rod = { id = "recipe_copper_rod", displayName = "Copper Rod Recipe", kind = "Recipe", targetId = "recipe_copper_rod" },
	spot_lake_deep_01 = { id = "spot_lake_deep_01", displayName = "Deep Lake Spot", kind = "Spot", targetId = "spot_lake_deep_01" },
	recipe_copper_sword = { id = "recipe_copper_sword", displayName = "Copper Sword", kind = "Recipe", targetId = "recipe_copper_sword" },
	recipe_copper_greatsword = { id = "recipe_copper_greatsword", displayName = "Copper Greatsword", kind = "Recipe", targetId = "recipe_copper_greatsword" },
	recipe_copper_bow = { id = "recipe_copper_bow", displayName = "Copper Bow", kind = "Recipe", targetId = "recipe_copper_bow" },
	recipe_copper_staff = { id = "recipe_copper_staff", displayName = "Copper Staff", kind = "Recipe", targetId = "recipe_copper_staff" },
	recipe_copper_helmet = { id = "recipe_copper_helmet", displayName = "Copper Helmet", kind = "Recipe", targetId = "recipe_copper_helmet" },
	recipe_copper_chest = { id = "recipe_copper_chest", displayName = "Copper Chest", kind = "Recipe", targetId = "recipe_copper_chest" },
	recipe_copper_legs = { id = "recipe_copper_legs", displayName = "Copper Legs", kind = "Recipe", targetId = "recipe_copper_legs" },
	recipe_copper_boots = { id = "recipe_copper_boots", displayName = "Copper Boots", kind = "Recipe", targetId = "recipe_copper_boots" },
	spec_combat_available = { id = "spec_combat_available", displayName = "Combat Specs", kind = "Spec", targetId = "Combat" },
	contracts_tier_1 = { id = "contracts_tier_1", displayName = "Tier 1 Contracts", kind = "ContractTier", targetId = "1" },
	unlock_combat_skirmisher_badge = { id = "unlock_combat_skirmisher_badge", displayName = "Skirmisher", kind = "Flag", targetId = nil },
	unlock_combat_guardian_badge = { id = "unlock_combat_guardian_badge", displayName = "Guardian", kind = "Flag", targetId = nil },
	unlock_mining_prospector_badge = { id = "unlock_mining_prospector_badge", displayName = "Prospector", kind = "Flag", targetId = nil },
	unlock_mining_excavator_badge = { id = "unlock_mining_excavator_badge", displayName = "Excavator", kind = "Flag", targetId = nil },
	unlock_wood_forester_badge = { id = "unlock_wood_forester_badge", displayName = "Forester", kind = "Flag", targetId = nil },
	unlock_wood_lumberjack_badge = { id = "unlock_wood_lumberjack_badge", displayName = "Lumberjack", kind = "Flag", targetId = nil },
	unlock_fish_angler_badge = { id = "unlock_fish_angler_badge", displayName = "Angler", kind = "Flag", targetId = nil },
	unlock_fish_netter_badge = { id = "unlock_fish_netter_badge", displayName = "Netter", kind = "Flag", targetId = nil },
	unlock_smith_creation_badge = { id = "unlock_smith_creation_badge", displayName = "Creation", kind = "Flag", targetId = nil },
	unlock_smith_refining_badge = { id = "unlock_smith_refining_badge", displayName = "Refining", kind = "Flag", targetId = nil },
} :: { [string]: UnlockDef }

function Unlocks.get(id: string): UnlockDef?
	return Unlocks.ById[id]
end

function Unlocks.isValid(id: string): boolean
	return Unlocks.ById[id] ~= nil
end

return Unlocks
