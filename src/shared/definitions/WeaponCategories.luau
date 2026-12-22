--!strict
--[[
	Locked weapon mastery categories (owner 2026-12-21):
	Melee, Heavy, Ranged, Mage.
]]

local WeaponCategories = {
	Melee = "Melee",
	Heavy = "Heavy",
	Ranged = "Ranged",
	Mage = "Mage",
}

WeaponCategories.IDS = {
	"Melee",
	"Heavy",
	"Ranged",
	"Mage",
} :: { string }

WeaponCategories.ById = {
	Melee = {
		id = "Melee",
		displayName = "Melee",
		damageType = "Physical",
		defaultRange = 8,
		defaultAngleDeg = 90,
		defaultCooldown = 0.55,
	},
	Heavy = {
		id = "Heavy",
		displayName = "Heavy",
		damageType = "Physical",
		defaultRange = 10,
		defaultAngleDeg = 110,
		defaultCooldown = 0.9,
	},
	Ranged = {
		id = "Ranged",
		displayName = "Ranged",
		damageType = "Physical",
		defaultRange = 40,
		defaultAngleDeg = 20,
		defaultCooldown = 0.7,
	},
	Mage = {
		id = "Mage",
		displayName = "Mage",
		damageType = "Magic",
		defaultRange = 32,
		defaultAngleDeg = 25,
		defaultCooldown = 0.75,
	},
}

function WeaponCategories.isValid(id: string): boolean
	return WeaponCategories.ById[id] ~= nil
end

function WeaponCategories.get(id: string)
	return WeaponCategories.ById[id]
end

return WeaponCategories
