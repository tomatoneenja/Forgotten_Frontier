--!strict

local Rarity = {
	Common = "Common",
	Uncommon = "Uncommon",
	Rare = "Rare",
	Epic = "Epic",
	Legendary = "Legendary",
	Mythic = "Mythic",
}

Rarity.Order = {
	Common = 1,
	Uncommon = 2,
	Rare = 3,
	Epic = 4,
	Legendary = 5,
	Mythic = 6,
} :: { [string]: number }

-- Accessible colour + symbol tokens (UI Theme consumes these).
Rarity.Visual = {
	Common = { color = Color3.fromRGB(180, 186, 196), symbol = "●" },
	Uncommon = { color = Color3.fromRGB(72, 176, 96), symbol = "◆" },
	Rare = { color = Color3.fromRGB(64, 128, 220), symbol = "★" },
	Epic = { color = Color3.fromRGB(156, 80, 220), symbol = "✦" },
	Legendary = { color = Color3.fromRGB(230, 160, 40), symbol = "◈" },
	Mythic = { color = Color3.fromRGB(230, 72, 120), symbol = "✪" },
}

function Rarity.isValid(id: string): boolean
	return Rarity.Order[id] ~= nil
end

return Rarity
