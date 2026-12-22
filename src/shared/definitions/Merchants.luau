--!strict
--[[
	NPC merchant stock and reference prices. Buy prices are authoritative server-side.
]]

export type MerchantStockEntry = {
	definitionId: string,
	buyPrice: number,
	-- Optional display cap hint only; stock is unlimited for MVP framework.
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
			{ definitionId = "fish_minnow", buyPrice = 5 },
			{ definitionId = "tool_copper_pickaxe", buyPrice = 80 },
		},
	},
	merchant_outpost_01 = {
		id = "merchant_outpost_01",
		displayName = "Outpost Provisioner",
		stock = {
			{ definitionId = "ore_copper", buyPrice = 7 },
			{ definitionId = "log_softwood", buyPrice = 5 },
			{ definitionId = "fish_minnow", buyPrice = 6 },
			{ definitionId = "tool_copper_rod", buyPrice = 70 },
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
