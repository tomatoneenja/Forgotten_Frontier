--!strict
--[[
	Equipment set bonuses. Numbers are proposed playtest defaults.
]]

export type SetBonus = {
	pieceCount: number,
	stats: { [string]: number },
	displayName: string,
}

export type SetDefinition = {
	id: string,
	displayName: string,
	pieceIds: { string },
	bonuses: { SetBonus },
}

local Sets = {}

local function pieces(prefixArmour: string, acc1: string, acc2: string): { string }
	return {
		prefixArmour .. "_helmet",
		prefixArmour .. "_chest",
		prefixArmour .. "_legs",
		prefixArmour .. "_boots",
		acc1,
		acc2,
	}
end

Sets.ById = {
	set_copper = {
		id = "set_copper",
		displayName = "Copper Settler's Set",
		pieceIds = {
			"armour_copper_helmet",
			"armour_copper_chest",
			"armour_copper_legs",
			"armour_copper_boots",
			"equip_copper_bracelet",
			"equip_copper_ring",
		},
		bonuses = {
			{ pieceCount = 2, stats = { defense = 2 }, displayName = "Copper Pair" },
			{ pieceCount = 4, stats = { defense = 4, maxHealth = 10 }, displayName = "Copper Bastion" },
		},
	},
	set_frontier = {
		id = "set_frontier",
		displayName = "Frontier Guard Set",
		pieceIds = pieces("armour_frontier", "equip_frontier_bracelet", "equip_frontier_ring"),
		bonuses = {
			{ pieceCount = 2, stats = { defense = 3 }, displayName = "Frontier Pair" },
			{ pieceCount = 4, stats = { defense = 6, maxHealth = 16 }, displayName = "Frontier Guard" },
		},
	},
	set_veteran = {
		id = "set_veteran",
		displayName = "Veteran Explorer Set",
		pieceIds = pieces("armour_veteran", "equip_veteran_bracelet", "equip_veteran_ring"),
		bonuses = {
			{ pieceCount = 2, stats = { defense = 4 }, displayName = "Veteran Pair" },
			{ pieceCount = 4, stats = { defense = 8, maxHealth = 22 }, displayName = "Veteran March" },
		},
	},
	set_relic = {
		id = "set_relic",
		displayName = "Relic Warden Set",
		pieceIds = {
			"armour_relic_helmet",
			"armour_relic_chest",
			"armour_relic_warden_chest",
			"armour_relic_legs",
			"armour_relic_boots",
			"equip_relic_bracelet",
			"equip_relic_ring",
			"equip_relic_explorer",
		},
		bonuses = {
			{ pieceCount = 2, stats = { defense = 5 }, displayName = "Relic Pair" },
			{ pieceCount = 4, stats = { defense = 10, maxHealth = 28 }, displayName = "Relic Warden" },
		},
	},
} :: { [string]: SetDefinition }

function Sets.get(id: string): SetDefinition?
	return Sets.ById[id]
end

function Sets.isValid(id: string): boolean
	return Sets.ById[id] ~= nil
end

--[[
	Given equipped definition IDs, return aggregated set bonus stats.
]]
function Sets.computeBonuses(equippedDefinitionIds: { string }): { [string]: number }
	local counts: { [string]: number } = {}
	for _, defId in ipairs(equippedDefinitionIds) do
		for setId, setDef in pairs(Sets.ById) do
			for _, pieceId in ipairs(setDef.pieceIds) do
				if pieceId == defId then
					counts[setId] = (counts[setId] or 0) + 1
					break
				end
			end
		end
	end

	local totals: { [string]: number } = {}
	for setId, count in pairs(counts) do
		local setDef = Sets.ById[setId]
		if setDef then
			for _, bonus in ipairs(setDef.bonuses) do
				if count >= bonus.pieceCount then
					for stat, value in pairs(bonus.stats) do
						totals[stat] = (totals[stat] or 0) + value
					end
				end
			end
		end
	end
	return totals
end

return Sets
