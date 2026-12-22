--!strict
--[[
	Two compact paths per skill. Horizontal balance: equal power budgets.
	TEMPORARY modifier magnitudes — retune after playtests.
]]

export type SpecModifiers = {
	-- Combat
	damageMult: number?,
	defenseMult: number?,
	attackSpeedMult: number?,
	maxHealthBonus: number?,
	-- Gathering
	yieldMult: number?,
	speedMult: number?,
	rareChanceBonus: number?,
	-- Fishing
	reelWindowBonus: number?,
	-- Smithing
	craftSpeedMult: number?,
	refineYieldBonus: number?,
	recipeDiscount: number?, -- chance to refund 1 ingredient (0-1)
}

export type SpecPath = {
	id: string,
	skillId: string,
	displayName: string,
	description: string,
	modifiers: SpecModifiers,
	milestoneRewardIds: { string },
}

local Specializations = {}

Specializations.ById = {
	combat_skirmisher = {
		id = "combat_skirmisher",
		skillId = "Combat",
		displayName = "Skirmisher",
		description = "Faster strikes and slightly higher damage; less defense.",
		modifiers = { damageMult = 1.08, attackSpeedMult = 1.1, defenseMult = 0.92 },
		milestoneRewardIds = { "unlock_combat_skirmisher_badge" },
	},
	combat_guardian = {
		id = "combat_guardian",
		skillId = "Combat",
		displayName = "Guardian",
		description = "Tougher and harder to kill; slightly slower offense.",
		modifiers = { defenseMult = 1.12, maxHealthBonus = 15, damageMult = 0.94, attackSpeedMult = 0.95 },
		milestoneRewardIds = { "unlock_combat_guardian_badge" },
	},
	mining_prospector = {
		id = "mining_prospector",
		skillId = "Mining",
		displayName = "Prospector",
		description = "Better rare-find chance; slightly slower swings.",
		modifiers = { rareChanceBonus = 0.08, speedMult = 0.94, yieldMult = 1.0 },
		milestoneRewardIds = { "unlock_mining_prospector_badge" },
	},
	mining_excavator = {
		id = "mining_excavator",
		skillId = "Mining",
		displayName = "Excavator",
		description = "Faster mining; slightly lower rare-find chance.",
		modifiers = { speedMult = 1.12, rareChanceBonus = -0.04, yieldMult = 1.0 },
		milestoneRewardIds = { "unlock_mining_excavator_badge" },
	},
	woodcutting_forester = {
		id = "woodcutting_forester",
		skillId = "Woodcutting",
		displayName = "Forester",
		description = "Higher wood yield; slightly slower chops.",
		modifiers = { yieldMult = 1.12, speedMult = 0.94 },
		milestoneRewardIds = { "unlock_wood_forester_badge" },
	},
	woodcutting_lumberjack = {
		id = "woodcutting_lumberjack",
		skillId = "Woodcutting",
		displayName = "Lumberjack",
		description = "Faster chops; base yield.",
		modifiers = { speedMult = 1.12, yieldMult = 1.0 },
		milestoneRewardIds = { "unlock_wood_lumberjack_badge" },
	},
	fishing_angler = {
		id = "fishing_angler",
		skillId = "Fishing",
		displayName = "Angler",
		description = "Better rare catches; slightly tighter reel window.",
		modifiers = { rareChanceBonus = 0.1, reelWindowBonus = -0.15 },
		milestoneRewardIds = { "unlock_fish_angler_badge" },
	},
	fishing_netter = {
		id = "fishing_netter",
		skillId = "Fishing",
		displayName = "Netter",
		description = "More forgiving reel window; base rare chance.",
		modifiers = { reelWindowBonus = 0.35, rareChanceBonus = 0.0 },
		milestoneRewardIds = { "unlock_fish_netter_badge" },
	},
	smithing_creation = {
		id = "smithing_creation",
		skillId = "Smithing",
		displayName = "Equipment Creation",
		description = "Faster equipment crafts; standard refining.",
		modifiers = { craftSpeedMult = 1.12, refineYieldBonus = 0.0 },
		milestoneRewardIds = { "unlock_smith_creation_badge" },
	},
	smithing_refining = {
		id = "smithing_refining",
		skillId = "Smithing",
		displayName = "Refining & Efficiency",
		description = "Better refining yield; standard craft speed.",
		modifiers = { refineYieldBonus = 0.15, craftSpeedMult = 1.0, recipeDiscount = 0.05 },
		milestoneRewardIds = { "unlock_smith_refining_badge" },
	},
} :: { [string]: SpecPath }

Specializations.BySkill = {
	Combat = { "combat_skirmisher", "combat_guardian" },
	Mining = { "mining_prospector", "mining_excavator" },
	Woodcutting = { "woodcutting_forester", "woodcutting_lumberjack" },
	Fishing = { "fishing_angler", "fishing_netter" },
	Smithing = { "smithing_creation", "smithing_refining" },
} :: { [string]: { string } }

function Specializations.get(id: string): SpecPath?
	return Specializations.ById[id]
end

function Specializations.isValid(id: string): boolean
	return Specializations.ById[id] ~= nil
end

function Specializations.forSkill(skillId: string): { SpecPath }
	local ids = Specializations.BySkill[skillId]
	local list = {}
	if ids == nil then
		return list
	end
	for _, id in ipairs(ids) do
		local path = Specializations.ById[id]
		if path then
			table.insert(list, path)
		end
	end
	return list
end

function Specializations.getChosen(choices: { [string]: string }, skillId: string): SpecPath?
	local id = choices[skillId]
	if id == nil then
		return nil
	end
	return Specializations.ById[id]
end

function Specializations.getModifiers(choices: { [string]: string }, skillId: string): SpecModifiers
	local path = Specializations.getChosen(choices, skillId)
	if path == nil then
		return {}
	end
	return path.modifiers
end

return Specializations
