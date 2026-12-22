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
		interactionRadius = 12,
		catchTable = {
			{ definitionId = "fish_minnow", weight = 70, minQuantity = 1, maxQuantity = 2, xp = 12 },
			{ definitionId = "fish_trout", weight = 25, minQuantity = 1, maxQuantity = 1, xp = 20 },
			{ definitionId = "fish_golden", weight = 5, minQuantity = 1, maxQuantity = 1, xp = 45, rare = true, collectionId = "collect_golden_fish" },
		},
		visualFamily = "fish_pond",
	},
	spot_lake_deep_01 = {
		id = "spot_lake_deep_01",
		displayName = "Deep Lake",
		requiredSkillLevel = 3,
		requiredToolType = "Rod",
		interactionRadius = 12,
		waitMin = 1.8,
		waitMax = 3.2,
		reelWindow = 1.6,
		catchTable = {
			{ definitionId = "fish_trout", weight = 55, minQuantity = 1, maxQuantity = 2, xp = 24 },
			{ definitionId = "fish_minnow", weight = 30, minQuantity = 1, maxQuantity = 2, xp = 14 },
			{ definitionId = "fish_golden", weight = 15, minQuantity = 1, maxQuantity = 1, xp = 55, rare = true, collectionId = "collect_golden_fish" },
		},
		visualFamily = "fish_lake",
	},
} :: { [string]: FishingSpotDefinition }

function FishingSpots.get(id: string): FishingSpotDefinition?
	return FishingSpots.ById[id]
end

function FishingSpots.isValid(id: string): boolean
	return FishingSpots.ById[id] ~= nil
end

return FishingSpots
