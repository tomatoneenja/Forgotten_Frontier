--!strict
--[[
	Launch skill identifiers. Expand definitions as gameplay systems land.
]]

local Skills = {
	IDS = {
		"Combat",
		"Mining",
		"Woodcutting",
		"Fishing",
		"Smithing",
	} :: { string },
}

Skills.ById = {
	Combat = true,
	Mining = true,
	Woodcutting = true,
	Fishing = true,
	Smithing = true,
} :: { [string]: boolean }

function Skills.isValid(skillId: string): boolean
	return Skills.ById[skillId] == true
end

return Skills
