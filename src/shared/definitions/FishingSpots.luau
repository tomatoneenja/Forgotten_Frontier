--!strict
--[[
	Fishing spot definitions and catch tables.
]]

export type CatchEntry = {
	definitionId: string,
	weight: number,
	minQuantity: number,
	maxQuantity: number,
	xp: number,
	rare: boolean?,
	collectionId: string?,
}

export type FishingSpotDefinition = {
	id: string,
	displayName: string,
	requiredSkillLevel: number,
	requiredToolType: string,
	requiredToolLevel: number?,
	interactionRadius: number,
	waitMin: number?,
	waitMax: number?,
	reelWindow: number?,
	catchTable: { CatchEntry },
	visualFamily: string,
}

local FishingSpots = {}

FishingSpots.ById = {
	spot_pond_01 = {
		id = "spot_pond_01",
		displayName = "Quiet Pond",
		requiredSkillLevel = 1,
		requiredToolType = "Rod",
		requiredToolLevel = 1,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_minnow", weight = 70, minQuantity = 1, maxQuantity = 2, xp = 12 },
			{ definitionId = "fish_trout", weight = 25, minQuantity = 1, maxQuantity = 1, xp = 20 },
			{ definitionId = "fish_golden", weight = 5, minQuantity = 1, maxQuantity = 1, xp = 45, rare = true, collectionId = "collect_fish_golden" },
		},
		visualFamily = "fish_pond",
	},
	spot_lake_deep_01 = {
		id = "spot_lake_deep_01",
		displayName = "Deep Lake",
		requiredSkillLevel = 3,
		requiredToolType = "Rod",
		requiredToolLevel = 3,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_trout", weight = 55, minQuantity = 1, maxQuantity = 2, xp = 24 },
			{ definitionId = "fish_minnow", weight = 30, minQuantity = 1, maxQuantity = 2, xp = 14 },
			{ definitionId = "fish_golden", weight = 15, minQuantity = 1, maxQuantity = 1, xp = 55, rare = true, collectionId = "collect_fish_golden" },
		},
		visualFamily = "fish_lake",
	},
	spot_haven_dock = {
		id = "spot_haven_dock",
		displayName = "Haven Dock",
		requiredSkillLevel = 1,
		requiredToolType = "Rod",
		requiredToolLevel = 1,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_minnow", weight = 55, minQuantity = 1, maxQuantity = 2, xp = 12 },
			{ definitionId = "fish_trout", weight = 25, minQuantity = 1, maxQuantity = 1, xp = 18 },
			{ definitionId = "fish_common_carp", weight = 20, minQuantity = 1, maxQuantity = 1, xp = 16 },
		},
		visualFamily = "fish_dock",
	},
	spot_greenveil_stream = {
		id = "spot_greenveil_stream",
		displayName = "Greenveil Stream",
		requiredSkillLevel = 1,
		requiredToolType = "Rod",
		requiredToolLevel = 1,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_trout", weight = 50, minQuantity = 1, maxQuantity = 1, xp = 18 },
			{ definitionId = "fish_minnow", weight = 35, minQuantity = 1, maxQuantity = 2, xp = 12 },
			{ definitionId = "fish_common_carp", weight = 15, minQuantity = 1, maxQuantity = 1, xp = 16 },
		},
		visualFamily = "fish_stream",
	},
	spot_silvermere_dock = {
		id = "spot_silvermere_dock",
		displayName = "Silvermere Dock",
		requiredSkillLevel = 1,
		requiredToolType = "Rod",
		requiredToolLevel = 1,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_common_carp", weight = 45, minQuantity = 1, maxQuantity = 1, xp = 16 },
			{ definitionId = "fish_trout", weight = 35, minQuantity = 1, maxQuantity = 1, xp = 18 },
			{ definitionId = "fish_minnow", weight = 20, minQuantity = 1, maxQuantity = 2, xp = 12 },
		},
		visualFamily = "fish_dock",
	},
	spot_reed_bank = {
		id = "spot_reed_bank",
		displayName = "Reed Bank",
		requiredSkillLevel = 3,
		requiredToolType = "Rod",
		requiredToolLevel = 3,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_silverfin", weight = 50, minQuantity = 1, maxQuantity = 1, xp = 26 },
			{ definitionId = "fish_trout", weight = 30, minQuantity = 1, maxQuantity = 1, xp = 20 },
			{ definitionId = "fish_bluegill", weight = 20, minQuantity = 1, maxQuantity = 1, xp = 24 },
		},
		visualFamily = "fish_reed",
	},
	spot_waterfall_inlet = {
		id = "spot_waterfall_inlet",
		displayName = "Waterfall Inlet",
		requiredSkillLevel = 3,
		requiredToolType = "Rod",
		requiredToolLevel = 3,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_golden_perch", weight = 40, minQuantity = 1, maxQuantity = 1, xp = 28 },
			{ definitionId = "fish_silverfin", weight = 35, minQuantity = 1, maxQuantity = 1, xp = 26 },
			{ definitionId = "fish_trout", weight = 25, minQuantity = 1, maxQuantity = 1, xp = 20 },
		},
		visualFamily = "fish_falls",
	},
	spot_ironridge_river = {
		id = "spot_ironridge_river",
		displayName = "Ironridge River",
		requiredSkillLevel = 3,
		requiredToolType = "Rod",
		requiredToolLevel = 3,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_bluegill", weight = 50, minQuantity = 1, maxQuantity = 1, xp = 24 },
			{ definitionId = "fish_silverfin", weight = 30, minQuantity = 1, maxQuantity = 1, xp = 26 },
			{ definitionId = "fish_golden_perch", weight = 20, minQuantity = 1, maxQuantity = 1, xp = 28 },
		},
		visualFamily = "fish_river",
	},
	spot_island_pool = {
		id = "spot_island_pool",
		displayName = "Island Pool",
		requiredSkillLevel = 3,
		requiredToolType = "Rod",
		requiredToolLevel = 3,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_silverfin", weight = 40, minQuantity = 1, maxQuantity = 1, xp = 26 },
			{ definitionId = "fish_golden_perch", weight = 35, minQuantity = 1, maxQuantity = 1, xp = 28 },
			{ definitionId = "fish_bluegill", weight = 25, minQuantity = 1, maxQuantity = 1, xp = 24 },
		},
		visualFamily = "fish_pool",
	},
	spot_library_pool = {
		id = "spot_library_pool",
		displayName = "Library Pool",
		requiredSkillLevel = 5,
		requiredToolType = "Rod",
		requiredToolLevel = 5,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_crystal_koi", weight = 45, minQuantity = 1, maxQuantity = 1, xp = 36 },
			{ definitionId = "fish_moonfish", weight = 35, minQuantity = 1, maxQuantity = 1, xp = 34 },
			{ definitionId = "fish_deepwater_eel", weight = 20, minQuantity = 1, maxQuantity = 1, xp = 38 },
		},
		visualFamily = "fish_library",
	},
	spot_hollow_depths = {
		id = "spot_hollow_depths",
		displayName = "Hollow Depths",
		requiredSkillLevel = 5,
		requiredToolType = "Rod",
		requiredToolLevel = 5,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_deepwater_eel", weight = 50, minQuantity = 1, maxQuantity = 1, xp = 38 },
			{ definitionId = "fish_moonfish", weight = 30, minQuantity = 1, maxQuantity = 1, xp = 34 },
			{ definitionId = "fish_crystal_koi", weight = 20, minQuantity = 1, maxQuantity = 1, xp = 36 },
		},
		visualFamily = "fish_depths",
	},
	spot_ruins_hidden = {
		id = "spot_ruins_hidden",
		displayName = "Hidden Ruins Water",
		requiredSkillLevel = 5,
		requiredToolType = "Rod",
		requiredToolLevel = 5,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_moonfish", weight = 50, minQuantity = 1, maxQuantity = 1, xp = 34 },
			{ definitionId = "fish_crystal_koi", weight = 30, minQuantity = 1, maxQuantity = 1, xp = 36 },
			{ definitionId = "fish_deepwater_eel", weight = 20, minQuantity = 1, maxQuantity = 1, xp = 38 },
		},
		visualFamily = "fish_ruins",
	},
	spot_ashen_lake = {
		id = "spot_ashen_lake",
		displayName = "Ashen Lake",
		requiredSkillLevel = 8,
		requiredToolType = "Rod",
		requiredToolLevel = 8,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_emberfin", weight = 55, minQuantity = 1, maxQuantity = 1, xp = 44 },
			{ definitionId = "fish_ancient_sturgeon", weight = 30, minQuantity = 1, maxQuantity = 1, xp = 48 },
			{ definitionId = "fish_starwater", weight = 15, minQuantity = 1, maxQuantity = 1, xp = 60, rare = true, collectionId = "collect_fish_starwater" },
		},
		visualFamily = "fish_ashen",
	},
	spot_basin_inlet = {
		id = "spot_basin_inlet",
		displayName = "Basin Inlet",
		requiredSkillLevel = 8,
		requiredToolType = "Rod",
		requiredToolLevel = 8,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_ancient_sturgeon", weight = 50, minQuantity = 1, maxQuantity = 1, xp = 48 },
			{ definitionId = "fish_emberfin", weight = 35, minQuantity = 1, maxQuantity = 1, xp = 44 },
			{ definitionId = "fish_starwater", weight = 15, minQuantity = 1, maxQuantity = 1, xp = 60, rare = true, collectionId = "collect_fish_starwater" },
		},
		visualFamily = "fish_basin",
	},
	spot_starwater_pool = {
		id = "spot_starwater_pool",
		displayName = "Starwater Pool",
		requiredSkillLevel = 8,
		requiredToolType = "Rod",
		requiredToolLevel = 8,
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_starwater", weight = 25, minQuantity = 1, maxQuantity = 1, xp = 70, rare = true, collectionId = "collect_fish_starwater" },
			{ definitionId = "fish_emberfin", weight = 40, minQuantity = 1, maxQuantity = 1, xp = 44 },
			{ definitionId = "fish_ancient_sturgeon", weight = 35, minQuantity = 1, maxQuantity = 1, xp = 48 },
		},
		visualFamily = "fish_star",
	},
} :: { [string]: FishingSpotDefinition }

function FishingSpots.get(id: string): FishingSpotDefinition?
	return FishingSpots.ById[id]
end

function FishingSpots.isValid(id: string): boolean
	return FishingSpots.ById[id] ~= nil
end

return FishingSpots
