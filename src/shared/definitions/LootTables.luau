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
	firstClearGuaranteed: { LootEntry }?,
}

local LootTables = {}

LootTables.ById = {
	loot_slime_basic = {
		id = "loot_slime_basic",
		guaranteed = {
			{ definitionId = "mat_slime_gel", weight = 1, minQuantity = 1, maxQuantity = 2 },
		},
		entries = {
			{ definitionId = "consumable_healing_salve", weight = 12, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "ore_copper", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_slime_elite = {
		id = "loot_slime_elite",
		guaranteed = {
			{ definitionId = "mat_slime_gel", weight = 1, minQuantity = 2, maxQuantity = 3 },
		},
		entries = {
			{ definitionId = "ingot_copper", weight = 10, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "unique_frontier_charm", pityThreshold = 40, collectionId = "collect_frontier_charm" },
		},
	},
	loot_bandit_basic = {
		id = "loot_bandit_basic",
		guaranteed = {
			{ definitionId = "mat_scout_token", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_worn_supply_pouch", weight = 16, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "ingot_copper", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "weapon_copper_sword", weight = 2, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "unique_frontier_charm", pityThreshold = 40, collectionId = "collect_frontier_charm" },
		},
	},
	loot_wildlife_basic = {
		id = "loot_wildlife_basic",
		guaranteed = {
			{ definitionId = "mat_tough_hide", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_boar_tusk", weight = 20, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "log_softwood", weight = 8, minQuantity = 1, maxQuantity = 2, valuable = true },
		},
	},
	loot_thornling = {
		id = "loot_thornling",
		guaranteed = {
			{ definitionId = "mat_thorn_fiber", weight = 1, minQuantity = 1, maxQuantity = 2 },
		},
		entries = {
			{ definitionId = "mat_verdant_essence", weight = 10, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_wolf = {
		id = "loot_wolf",
		guaranteed = {
			{ definitionId = "mat_wolf_pelt", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_wolf_fang", weight = 18, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_crawler = {
		id = "loot_crawler",
		guaranteed = {
			{ definitionId = "mat_crawler_chitin", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_cave_dust", weight = 20, minQuantity = 1, maxQuantity = 2, valuable = true },
		},
	},
	loot_mountain_wolf = {
		id = "loot_mountain_wolf",
		guaranteed = {
			{ definitionId = "mat_mountain_pelt", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_wolf_fang", weight = 18, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_golem = {
		id = "loot_golem",
		guaranteed = {
			{ definitionId = "mat_golem_fragment", weight = 1, minQuantity = 1, maxQuantity = 2 },
		},
		entries = {
			{ definitionId = "mat_stone_core", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_ruin_stalker = {
		id = "loot_ruin_stalker",
		guaranteed = {
			{ definitionId = "mat_ruin_fragment", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_tarnished_token", weight = 16, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_sentinel = {
		id = "loot_sentinel",
		guaranteed = {
			{ definitionId = "mat_sentinel_plate", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_ancient_dust", weight = 16, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_corrupted_guardian = {
		id = "loot_corrupted_guardian",
		guaranteed = {
			{ definitionId = "mat_corrupted_essence", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_guardian_fragment", weight = 14, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_wraith = {
		id = "loot_wraith",
		guaranteed = {
			{ definitionId = "mat_wraith_essence", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_faded_memory", weight = 12, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_ashen_brute = {
		id = "loot_ashen_brute",
		guaranteed = {
			{ definitionId = "mat_brute_hide", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_ember_fragment", weight = 16, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_ember_wraith = {
		id = "loot_ember_wraith",
		guaranteed = {
			{ definitionId = "mat_ember_essence", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_wraith_memory", weight = 12, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_corrupted_beast = {
		id = "loot_corrupted_beast",
		guaranteed = {
			{ definitionId = "mat_corrupted_hide", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_beast_claw", weight = 16, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_champion = {
		id = "loot_champion",
		guaranteed = {
			{ definitionId = "mat_champion_mark", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_ancient_alloy_fragment", weight = 12, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_grove_guardian = {
		id = "loot_grove_guardian",
		firstClearGuaranteed = {
			{ definitionId = "mat_guardian_bark", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "log_elderwood", weight = 10, minQuantity = 1, maxQuantity = 2, valuable = true },
			{ definitionId = "mat_grove_sigil", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true, collectionId = "collect_grove_sigil" },
		},
	},
	loot_mine_warden = {
		id = "loot_mine_warden",
		firstClearGuaranteed = {
			{ definitionId = "mat_warden_core", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "ore_iron", weight = 10, minQuantity = 1, maxQuantity = 2, valuable = true },
			{ definitionId = "mat_ironridge_sigil", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true, collectionId = "collect_ironridge_sigil" },
		},
	},
	loot_ruin_keeper = {
		id = "loot_ruin_keeper",
		firstClearGuaranteed = {
			{ definitionId = "mat_keeper_sigil", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "mat_relic_fragment", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "mat_ancient_core", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true, collectionId = "collect_ancient_core" },
		},
	},
	loot_sanctum_warden = {
		id = "loot_sanctum_warden",
		guaranteed = {
			{ definitionId = "mat_sanctum_shard", weight = 1, minQuantity = 2, maxQuantity = 3 },
			{ definitionId = "mat_ancient_alloy_fragment", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "quest_recipe_fragment", weight = 10, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_boss_placeholder = {
		id = "loot_boss_placeholder",
		guaranteed = {
			{ definitionId = "ingot_iron", weight = 1, minQuantity = 2, maxQuantity = 3 },
		},
		entries = {
			{ definitionId = "unique_frontier_charm", weight = 5, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "unique_frontier_charm", pityThreshold = 8, collectionId = "collect_frontier_charm" },
			{ definitionId = "armour_copper_chest", weight = 10, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_dungeon_trash = {
		id = "loot_dungeon_trash",
		guaranteed = {
			{ definitionId = "mat_sanctum_shard", weight = 1, minQuantity = 1, maxQuantity = 1 },
		},
		entries = {
			{ definitionId = "consumable_healing_salve", weight = 12, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "mat_relic_fragment", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
	},
	loot_boss_bound_warden = {
		id = "loot_boss_bound_warden",
		guaranteed = {
			{ definitionId = "ingot_iron", weight = 1, minQuantity = 2, maxQuantity = 3, valuable = false },
			{ definitionId = "mat_sanctum_shard", weight = 1, minQuantity = 2, maxQuantity = 4, valuable = false },
		},
		firstClearGuaranteed = {
			{ definitionId = "mat_guardian_core", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
		entries = {
			{ definitionId = "quest_recipe_fragment", weight = 8, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 4, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "boss_bound_warden_rare", pityThreshold = 8, collectionId = "collect_frontier_charm" },
		},
	},
	loot_event_muster = {
		id = "loot_event_muster",
		entries = {
			{ definitionId = "consumable_healing_salve", weight = 16, minQuantity = 1, maxQuantity = 2, valuable = true },
			{ definitionId = "ingot_iron", weight = 4, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 2, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "event_muster_rare", pityThreshold = 12, collectionId = "collect_frontier_charm" },
		},
	},
	loot_event_lock_surge = {
		id = "loot_event_lock_surge",
		guaranteed = {
			{ definitionId = "ingot_iron", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = false },
		},
		firstClearGuaranteed = {
			{ definitionId = "mat_colossus_bark", weight = 1, minQuantity = 1, maxQuantity = 1, valuable = true },
		},
		entries = {
			{ definitionId = "mat_colossus_core", weight = 6, minQuantity = 1, maxQuantity = 1, valuable = true },
			{ definitionId = "unique_frontier_charm", weight = 3, minQuantity = 1, maxQuantity = 1, valuable = true, pityKey = "event_lock_surge_rare", pityThreshold = 12, collectionId = "collect_frontier_charm" },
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
