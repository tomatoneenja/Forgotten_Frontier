--!strict
--[[
	Equipment set bonuses. 2pc / 4pc for copper set (TEMPORARY numbers).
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
