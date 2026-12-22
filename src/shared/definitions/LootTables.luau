--!strict
--[[
	Server-side loot tables. Clients never roll these.
]]

export type LootEntry = {
	definitionId: string,
	weight: number,
	minQuantity: number,
	maxQuantity: number,
	rarity: string?,
	valuable: boolean?,
	collectionId: string?,
	pityKey: string?,
	pityThreshold: number?,
}

export type LootTable = {
	id: string,
	entries: { LootEntry },
	guaranteed: { LootEntry }?,
}

local LootTables = {}

LootTables.ById = {
	loot_slime_basic = {
		id = "loot_slime_basic",
		guaranteed = {
			{ definitionId = "ore_copper", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = false },
		},
		entries = {
			{ definitionId = "consumable_healing_salve", weight = 20, minQuantity = 1, maxQuantity = 1, valuable = false },
			{ definitionId = "ingot_copper", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = false },
			{ definitionId = "equip_copper_ring", weight = 2, minQuantity = 1, maxQuantity = 1, valuable = true, rarity = "Common" },
		},
	},
	loot_bandit_basic = {
		id = "loot_bandit_basic",
		guaranteed = {
			{ definitionId = "consumable_healing_salve", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "ingot_copper", weight = 15, minQuantity = 1, maxQuantity = 2, valuable = false },
			{ definitionId = "weapon_copper_sword", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "unique_frontier_charm", pityThreshold = 40, collectionId = "collect_frontier_charm" },
		},
	},
	loot_wildlife_basic = {
		id = "loot_wildlife_basic",
		entries = {
			{ definitionId = "log_softwood", weight = 20, minQuantity = 1, maxQuantity = 2 },
			{ definitionId = "fish_minnow", weight = 10, minQuantity = 1, maxQuantity = 1 },
			{ definitionId = "consumable_healing_salve", weight = 5, minQuantity = 1, maxQuantity = 1 },
		},
	},
	loot_boss_placeholder = {
		id = "loot_boss_placeholder",
		guaranteed = {
			{ definitionId = "ingot_iron", weight = 1, minQuantity = 2, maxQuantity = 3, valuable = false },
		},
		entries = {
			{ definitionId = "unique_frontier_charm", weight = 5, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "unique_frontier_charm", pityThreshold = 8, collectionId = "collect_frontier_charm" },
			{ definitionId = "armour_copper_chest", weight = 10, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_dungeon_trash = {
		id = "loot_dungeon_trash",
		entries = {
			{ definitionId = "consumable_healing_salve", weight = 18, minQuantity = 1, maxQuantity = 1 },
			{ definitionId = "ingot_copper", weight = 10, minQuantity = 1, maxQuantity = 1 },
			{ definitionId = "ingot_iron", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_boss_bound_warden = {
		id = "loot_boss_bound_warden",
		guaranteed = {
			{ definitionId = "ingot_iron", weight = 1, minQuantity = 2, maxQuantity = 3, valuable = false },
		},
		entries = {
			{ definitionId = "unique_frontier_charm", weight = 6, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "boss_bound_warden_rare", pityThreshold = 8, collectionId = "collect_frontier_charm" },
			{ definitionId = "armour_copper_chest", weight = 12, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_event_muster = {
		id = "loot_event_muster",
		entries = {
			{ definitionId = "consumable_healing_salve", weight = 16, minQuantity = 1, maxQuantity = 2 },
			{ definitionId = "ingot_iron", weight = 4, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 2, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "event_muster_rare", pityThreshold = 12, collectionId = "collect_frontier_charm" },
		},
	},
	loot_event_lock_surge = {
		id = "loot_event_lock_surge",
		guaranteed = {
			{ definitionId = "ingot_iron", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = false },
		},
		entries = {
			{ definitionId = "unique_frontier_charm", weight = 5, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "event_lock_surge_rare", pityThreshold = 12, collectionId = "collect_frontier_charm" },
			{ definitionId = "armour_copper_helmet", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
} :: { [string]: LootTable }

function LootTables.get(id: string): LootTable?
	return LootTables.ById[id]
end

function LootTables.isValid(id: string): boolean
	return LootTables.ById[id] ~= nil
end

return LootTables
