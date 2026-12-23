--!strict
--[[
	Resource node definitions: mining veins + woodcutting trees.
	T2 maps to current unlocks (level 3). T3=5 and T4=8 are proposed.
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
	requiredToolLevel: number?,
	maxHealth: number,
	interactionRadius: number,
	respawnSeconds: number,
	skillXP: number,
	dropTable: { DropEntry },
	rareDrop: DropEntry?,
	rareChance: number?,
	discoveryId: string?,
	visualFamily: string,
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
		requiredToolLevel = 1,
		maxHealth = 3,
		interactionRadius = 10,
		respawnSeconds = 12,
		skillXP = 15,
		miningXP = 15,
		dropTable = {
			{ definitionId = "ore_copper", minQuantity = 1, maxQuantity = 2 }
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
		requiredToolLevel = 5,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 45,
		skillXP = 35,
		miningXP = 35,
		dropTable = {
			{ definitionId = "ore_copper", minQuantity = 3, maxQuantity = 5 }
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
		requiredToolLevel = 3,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 18,
		skillXP = 28,
		miningXP = 28,
		dropTable = {
			{ definitionId = "ore_iron", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_iron",
	},
	node_softwood_tree_01 = {
		id = "node_softwood_tree_01",
		displayName = "Softwood Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 1,
		requiredToolLevel = 1,
		maxHealth = 4,
		interactionRadius = 10,
		respawnSeconds = 14,
		skillXP = 14,
		dropTable = {
			{ definitionId = "log_softwood", minQuantity = 1, maxQuantity = 3 }
		},
		visualFamily = "tree_softwood",
	},
	node_oak_tree_01 = {
		id = "node_oak_tree_01",
		displayName = "Oak Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 3,
		requiredToolLevel = 3,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 20,
		skillXP = 26,
		dropTable = {
			{ definitionId = "log_oak", minQuantity = 1, maxQuantity = 3 }
		},
		visualFamily = "tree_oak",
	},
	node_stone_deposit_01 = {
		id = "node_stone_deposit_01",
		displayName = "Stone Deposit",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 1,
		requiredToolLevel = 1,
		maxHealth = 3,
		interactionRadius = 10,
		respawnSeconds = 12,
		skillXP = 12,
		miningXP = 12,
		dropTable = {
			{ definitionId = "mat_stone", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_stone",
	},
	node_coal_seam_01 = {
		id = "node_coal_seam_01",
		displayName = "Coal Seam",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 1,
		requiredToolLevel = 1,
		maxHealth = 3,
		interactionRadius = 10,
		respawnSeconds = 14,
		skillXP = 14,
		miningXP = 14,
		dropTable = {
			{ definitionId = "mat_coal", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_coal",
	},
	node_tin_vein_01 = {
		id = "node_tin_vein_01",
		displayName = "Tin Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 3,
		requiredToolLevel = 3,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 18,
		skillXP = 26,
		miningXP = 26,
		dropTable = {
			{ definitionId = "mat_tin_ore", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_tin",
	},
	node_lumen_cluster_01 = {
		id = "node_lumen_cluster_01",
		displayName = "Lumen Cluster",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 3,
		requiredToolLevel = 3,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 22,
		skillXP = 30,
		miningXP = 30,
		dropTable = {
			{ definitionId = "mat_lumen_shard", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_lumen",
	},
	node_silver_vein_01 = {
		id = "node_silver_vein_01",
		displayName = "Silver Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 22,
		skillXP = 36,
		miningXP = 36,
		dropTable = {
			{ definitionId = "mat_silver_ore", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_silver",
	},
	node_gold_vein_01 = {
		id = "node_gold_vein_01",
		displayName = "Gold Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 24,
		skillXP = 38,
		miningXP = 38,
		dropTable = {
			{ definitionId = "mat_gold_ore", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_gold",
	},
	node_azure_cluster_01 = {
		id = "node_azure_cluster_01",
		displayName = "Azure Cluster",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 26,
		skillXP = 40,
		miningXP = 40,
		dropTable = {
			{ definitionId = "mat_azure_crystal", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_azure",
	},
	node_starsteel_vein_01 = {
		id = "node_starsteel_vein_01",
		displayName = "Starsteel Vein",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 8,
		requiredToolLevel = 8,
		maxHealth = 7,
		interactionRadius = 10,
		respawnSeconds = 28,
		skillXP = 48,
		miningXP = 48,
		dropTable = {
			{ definitionId = "mat_starsteel_ore", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_starsteel",
	},
	node_emberstone_deposit_01 = {
		id = "node_emberstone_deposit_01",
		displayName = "Emberstone Deposit",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 8,
		requiredToolLevel = 8,
		maxHealth = 7,
		interactionRadius = 10,
		respawnSeconds = 28,
		skillXP = 46,
		miningXP = 46,
		dropTable = {
			{ definitionId = "mat_emberstone", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "ore_emberstone",
	},
	node_ancient_crystal_01 = {
		id = "node_ancient_crystal_01",
		displayName = "Ancient Crystal",
		skillId = "Mining",
		requiredToolType = "Pickaxe",
		requiredSkillLevel = 8,
		requiredToolLevel = 8,
		maxHealth = 7,
		interactionRadius = 10,
		respawnSeconds = 32,
		skillXP = 50,
		miningXP = 50,
		dropTable = {
			{ definitionId = "mat_ancient_crystal", minQuantity = 1, maxQuantity = 1 }
		},
		visualFamily = "ore_ancient",
	},
	node_birch_tree_01 = {
		id = "node_birch_tree_01",
		displayName = "Birch Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 3,
		requiredToolLevel = 3,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 18,
		skillXP = 24,
		dropTable = {
			{ definitionId = "log_birch", minQuantity = 1, maxQuantity = 3 }
		},
		visualFamily = "tree_birch",
	},
	node_bark_tree_01 = {
		id = "node_bark_tree_01",
		displayName = "Bark Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 3,
		requiredToolLevel = 3,
		maxHealth = 5,
		interactionRadius = 10,
		respawnSeconds = 18,
		skillXP = 22,
		dropTable = {
			{ definitionId = "mat_hardened_bark", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_bark",
	},
	node_elderwood_tree_01 = {
		id = "node_elderwood_tree_01",
		displayName = "Elderwood Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 7,
		interactionRadius = 10,
		respawnSeconds = 24,
		skillXP = 36,
		dropTable = {
			{ definitionId = "log_elderwood", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_elderwood",
	},
	node_silverwood_tree_01 = {
		id = "node_silverwood_tree_01",
		displayName = "Silverwood Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 7,
		interactionRadius = 10,
		respawnSeconds = 24,
		skillXP = 38,
		dropTable = {
			{ definitionId = "log_silverwood", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_silverwood",
	},
	node_heartwood_tree_01 = {
		id = "node_heartwood_tree_01",
		displayName = "Heartwood Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 8,
		requiredToolLevel = 8,
		maxHealth = 8,
		interactionRadius = 10,
		respawnSeconds = 28,
		skillXP = 46,
		dropTable = {
			{ definitionId = "log_heartwood", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_heartwood",
	},
	node_emberwood_tree_01 = {
		id = "node_emberwood_tree_01",
		displayName = "Emberwood Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 8,
		requiredToolLevel = 8,
		maxHealth = 8,
		interactionRadius = 10,
		respawnSeconds = 28,
		skillXP = 46,
		dropTable = {
			{ definitionId = "log_emberwood", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_emberwood",
	},
	node_ancient_tree_01 = {
		id = "node_ancient_tree_01",
		displayName = "Ancient Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 8,
		interactionRadius = 10,
		respawnSeconds = 60,
		skillXP = 42,
		dropTable = {
			{ definitionId = "log_elderwood", minQuantity = 1, maxQuantity = 2 }
		},
		rareDrop = { definitionId = "log_heartwood", minQuantity = 1, maxQuantity = 1 },
		rareChance = 0.08,
		discoveryId = "collect_greenveil_shrine",
		visualFamily = "tree_ancient",
	},
	node_hollow_tree_01 = {
		id = "node_hollow_tree_01",
		displayName = "Hollow Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 3,
		requiredToolLevel = 3,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 40,
		skillXP = 20,
		dropTable = {
			{ definitionId = "log_birch", minQuantity = 1, maxQuantity = 2 }
		},
		rareDrop = { definitionId = "mat_relic_fragment", minQuantity = 1, maxQuantity = 1 },
		rareChance = 0.04,
		discoveryId = "quest_side_hollow_tree",
		visualFamily = "tree_hollow",
	},
	node_corrupted_tree_01 = {
		id = "node_corrupted_tree_01",
		displayName = "Corrupted Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 8,
		interactionRadius = 10,
		respawnSeconds = 36,
		skillXP = 34,
		dropTable = {
			{ definitionId = "log_silverwood", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_corrupted",
	},
	node_blessed_tree_01 = {
		id = "node_blessed_tree_01",
		displayName = "Blessed Tree",
		skillId = "Woodcutting",
		requiredToolType = "Axe",
		requiredSkillLevel = 5,
		requiredToolLevel = 5,
		maxHealth = 6,
		interactionRadius = 10,
		respawnSeconds = 50,
		skillXP = 32,
		dropTable = {
			{ definitionId = "log_elderwood", minQuantity = 1, maxQuantity = 2 }
		},
		visualFamily = "tree_blessed",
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
