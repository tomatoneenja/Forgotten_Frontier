--!strict
--[[
	Equipment slot identifiers.
	Gathering uses a single active Tool slot (swap pickaxe/axe/rod).
]]

local EquipmentSlots = {
	Tool = "Tool",
	Accessory1 = "Accessory1",
	Accessory2 = "Accessory2",
	Weapon1 = "Weapon1",
	Weapon2 = "Weapon2",
	Helmet = "Helmet",
	Chest = "Chest",
	Legs = "Legs",
	Boots = "Boots",
}

EquipmentSlots.Phase1Active = {
	Tool = true,
	Accessory1 = true,
} :: { [string]: boolean }

EquipmentSlots.All = {
	"Tool",
	"Accessory1",
	"Accessory2",
	"Weapon1",
	"Weapon2",
	"Helmet",
	"Chest",
	"Legs",
	"Boots",
} :: { string }

EquipmentSlots.Armour = {
	"Helmet",
	"Chest",
	"Legs",
	"Boots",
} :: { string }

EquipmentSlots.Weapons = {
	"Weapon1",
	"Weapon2",
} :: { string }

function EquipmentSlots.isValid(slot: string): boolean
	for _, id in ipairs(EquipmentSlots.All) do
		if id == slot then
			return true
		end
	end
	return false
end

return EquipmentSlots
