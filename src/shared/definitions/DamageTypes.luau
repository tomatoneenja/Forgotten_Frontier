--!strict

local DamageTypes = {
	Physical = "Physical",
	Magic = "Magic",
}

DamageTypes.IDS = { "Physical", "Magic" } :: { string }

function DamageTypes.isValid(id: string): boolean
	return id == DamageTypes.Physical or id == DamageTypes.Magic
end

return DamageTypes
