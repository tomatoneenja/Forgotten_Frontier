--!strict
--[[
	Resource node definitions: mining veins + woodcutting trees.
]]

export type DropEntry = {
	definitionId: string,
	minQuantity: number,
	maxQuantity: number,
	weight: number?,
}

export type NodeDefinition = {
	id: string,
	displayName: string,
	skillId: string,
	requiredToolType: string,
	requiredSkillLevel: number,
	maxHealth: number,
	interactionRadius: number,
	respawnSeconds: number,
	skillXP: number,
	dropTable: { DropEntry },
	rareDrop: DropEntry?,
	rareChance: number?,
	discoveryId: string?,
	visualFamily: string,
	-- Legacy alias used by Phase 1 mining code paths
	miningXP: number?,
}

local Nodes = {}

Nodes.ById = {
	node_copper_vein_01 = {
		id = "node_copper_vein_01",
		displayName = "Copper Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 1,
		maxHealth = 3,
		interactionRadius = 10,
		respawnSeconds = 12,
		skillXP = 15,
		miningXP = 15,
		dropTable = {
			{ definitionId = "ore_copper", minQuantity = 1, maxQuantity = 2 },
		},
		rareDrop = { definitionId = "ore_copper", minQuantity = 2, maxQuantity = 3 },
		rareChance = 0.05,
		visualFamily = "ore_copper",
	},
	node_copper_vein_rare = {
		id = "node_copper_vein_rare",
		displayName = "Rich Copper Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 5,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 45,
		skillXP = 35,
		miningXP = 35,
		dropTable = {
			{ definitionId = "ore_copper", minQuantity = 3, maxQuantity = 5 },
		},
		discoveryId = "discovery_rare_copper_vein",
		visualFamily = "ore_copper_rare",
	},
	node_iron_vein_01 = {
		id = "node_iron_vein_01",
		displayName = "Iron Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 3,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 18,
		skillXP = 28,
		miningXP = 28,
		dropTable = {
			{ definitionId = "ore_iron", minQuantity = 1, maxQuantity = 2 },
		},
		visualFamily = "ore_iron",
	},
	node_softwood_tree_01 = {
		id = "node_softwood_tree_01",
		displayName = "Softwood Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 1,
		maxHealth = 4,
		interactionRadius = 10,
		respawnSeconds = 14,
		skillXP = 14,
		dropTable = {
			{ definitionId = "log_softwood", minQuantity = 1, maxQuantity = 3 },
		},
		visualFamily = "tree_softwood",
	},
	node_oak_tree_01 = {
		id = "node_oak_tree_01",
		displayName = "Oak Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 3,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 20,
		skillXP = 26,
		dropTable = {
			{ definitionId = "log_oak", minQuantity = 1, maxQuantity = 3 },
		},
		visualFamily = "tree_oak",
	},
} :: { [string]: NodeDefinition }

function Nodes.get(nodeDefId: string): NodeDefinition?
	return Nodes.ById[nodeDefId]
end

function Nodes.isValid(nodeDefId: string): boolean
	return Nodes.ById[nodeDefId] ~= nil
end

function Nodes.getSkillXP(def: NodeDefinition): number
	return def.skillXP or def.miningXP or 0
end

return Nodes
