--!strict
--[[
	NPC merchant stock and reference prices. Buy prices are authoritative server-side.
	Proposed prices pending owner lock.
]]

export type MerchantStockEntry = {
	definitionId: string,
	buyPrice: number,
}

export type MerchantDefinition = {
	id: string,
	displayName: string,
	stock: { MerchantStockEntry },
}

local Merchants = {}

Merchants.ById = {
	merchant_frontier_01 = {
		id = "merchant_frontier_01",
		displayName = "Frontier Trader",
		stock = {
			{ definitionId = "ore_copper", buyPrice = 6 },
			{ definitionId = "ingot_copper", buyPrice = 22 },
			{ definitionId = "log_softwood", buyPrice = 4 },
			{ definitionId = "log_oak", buyPrice = 8 },
			{ definitionId = "mat_stone", buyPrice = 3 },
			{ definitionId = "mat_coal", buyPrice = 5 },
			{ definitionId = "fish_minnow", buyPrice = 5 },
			{ definitionId = "fish_trout", buyPrice = 12 },
			{ definitionId = "tool_copper_pickaxe", buyPrice = 80 },
			{ definitionId = "tool_copper_axe", buyPrice = 80 },
			{ definitionId = "tool_copper_rod", buyPrice = 70 },
			{ definitionId = "consumable_healing_salve", buyPrice = 18 },
			{ definitionId = "cons_field_ration", buyPrice = 10 },
			{ definitionId = "cons_fishing_bait", buyPrice = 6 },
			{ definitionId = "weapon_copper_sword", buyPrice = 90 },
			{ definitionId = "armour_copper_helmet", buyPrice = 60 },
		},
	},
	merchant_outpost_01 = {
		id = "merchant_outpost_01",
		displayName = "Outpost Provisioner",
		stock = {
			{ definitionId = "ore_copper", buyPrice = 7 },
			{ definitionId = "ore_iron", buyPrice = 12 },
			{ definitionId = "log_softwood", buyPrice = 5 },
			{ definitionId = "fish_minnow", buyPrice = 6 },
			{ definitionId = "tool_copper_rod", buyPrice = 70 },
			{ definitionId = "consumable_healing_salve", buyPrice = 20 },
			{ definitionId = "cons_dungeon_supply", buyPrice = 28 },
			{ definitionId = "cons_field_ration", buyPrice = 12 },
			{ definitionId = "cons_fishing_bait", buyPrice = 7 },
			{ definitionId = "cons_advanced_bait", buyPrice = 22 },
		},
	},
} :: { [string]: MerchantDefinition }

function Merchants.get(id: string): MerchantDefinition?
	return Merchants.ById[id]
end

function Merchants.isValid(id: string): boolean
	return Merchants.ById[id] ~= nil
end

function Merchants.getBuyPrice(merchantId: string, definitionId: string): number?
	local merchant = Merchants.get(merchantId)
	if merchant == nil then
		return nil
	end
	for _, entry in ipairs(merchant.stock) do
		if entry.definitionId == definitionId then
			return math.max(1, math.floor(entry.buyPrice))
		end
	end
	return nil
end

return Merchants
