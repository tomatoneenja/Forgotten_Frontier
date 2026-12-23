--!strict
--[[
	Optional skill contracts. No attendance punishment.
	Anti-exploit: max completions + cooldown.
]]

export type ContractReward = {
	skillXP: number?,
	primaryCurrency: number?,
	items: { { definitionId: string, quantity: number } }?,
}

export type ContractDefinition = {
	id: string,
	displayName: string,
	skillId: string,
	objectiveType: string, -- Gather | Craft | Defeat | Catch
	targetId: string, -- item/enemy/recipe/node family key
	requiredCount: number,
	tier: number,
	cooldownSeconds: number,
	maxCompletions: number, -- 0 = unlimited but still cooldown-gated
	rewards: ContractReward,
	rotation: string?, -- daily | weekly | nil = permanent
}

local Contracts = {}

Contracts.ById = {
	contract_mine_copper_10 = {
		id = "contract_mine_copper_10",
		displayName = "Copper Haul",
		skillId = "Mining",
		objectiveType = "Gather",
		targetId = "ore_copper",
		requiredCount = 10,
		tier = 1,
		cooldownSeconds = 300,
		maxCompletions = 0,
		rewards = { skillXP = 40, primaryCurrency = 15 },
	},
	contract_chop_softwood_8 = {
		id = "contract_chop_softwood_8",
		displayName = "Timber Run",
		skillId = "Woodcutting",
		objectiveType = "Gather",
		targetId = "log_softwood",
		requiredCount = 8,
		tier = 1,
		cooldownSeconds = 300,
		maxCompletions = 0,
		rewards = { skillXP = 35, primaryCurrency = 12 },
	},
	contract_catch_minnow_6 = {
		id = "contract_catch_minnow_6",
		displayName = "Pond Catch",
		skillId = "Fishing",
		objectiveType = "Catch",
		targetId = "fish_minnow",
		requiredCount = 6,
		tier = 1,
		cooldownSeconds = 300,
		maxCompletions = 0,
		rewards = { skillXP = 35, primaryCurrency = 12 },
	},
	contract_smelt_copper_5 = {
		id = "contract_smelt_copper_5",
		displayName = "Ingot Quota",
		skillId = "Smithing",
		objectiveType = "Craft",
		targetId = "recipe_smelt_copper",
		requiredCount = 5,
		tier = 1,
		cooldownSeconds = 300,
		maxCompletions = 0,
		rewards = { skillXP = 40, primaryCurrency = 18 },
	},
	contract_defeat_slime_5 = {
		id = "contract_defeat_slime_5",
		displayName = "Slime Sweep",
		skillId = "Combat",
		objectiveType = "Defeat",
		targetId = "enemy_slime_basic",
		requiredCount = 5,
		tier = 1,
		cooldownSeconds = 300,
		maxCompletions = 0,
		rewards = { skillXP = 45, primaryCurrency = 20, items = { { definitionId = "consumable_healing_salve", quantity = 2 } } },
	},
} :: { [string]: ContractDefinition }

Contracts.ById.contract_daily_iron_4 = {
	id = "contract_daily_iron_4",
	displayName = "Daily Iron Samples",
	skillId = "Mining",
	objectiveType = "Gather",
	targetId = "ore_iron",
	requiredCount = 4,
	tier = 1,
	cooldownSeconds = 0,
	maxCompletions = 0,
	rewards = { skillXP = 36, primaryCurrency = 16 },
	rotation = "daily",
}
Contracts.ById.contract_daily_oak_4 = {
	id = "contract_daily_oak_4",
	displayName = "Daily Oak Bundle",
	skillId = "Woodcutting",
	objectiveType = "Gather",
	targetId = "log_oak",
	requiredCount = 4,
	tier = 1,
	cooldownSeconds = 0,
	maxCompletions = 0,
	rewards = { skillXP = 34, primaryCurrency = 14 },
	rotation = "daily",
}
Contracts.ById.contract_daily_trout_3 = {
	id = "contract_daily_trout_3",
	displayName = "Daily Trout Catch",
	skillId = "Fishing",
	objectiveType = "Catch",
	targetId = "fish_trout",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 0,
	maxCompletions = 0,
	rewards = { skillXP = 34, primaryCurrency = 14 },
	rotation = "daily",
}
Contracts.ById.contract_daily_bandit_3 = {
	id = "contract_daily_bandit_3",
	displayName = "Daily Bandit Bounty",
	skillId = "Combat",
	objectiveType = "Defeat",
	targetId = "enemy_bandit_basic",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 0,
	maxCompletions = 0,
	rewards = { skillXP = 40, primaryCurrency = 18 },
	rotation = "daily",
}
Contracts.ById.contract_weekly_elite_1 = {
	id = "contract_weekly_elite_1",
	displayName = "Weekly Elite Hunt",
	skillId = "Combat",
	objectiveType = "Defeat",
	targetId = "enemy_slime_elite",
	requiredCount = 1,
	tier = 1,
	cooldownSeconds = 0,
	maxCompletions = 0,
	rewards = { skillXP = 70, primaryCurrency = 36, items = { { definitionId = "consumable_healing_salve", quantity = 3 } } },
	rotation = "weekly",
}

Contracts.ById.commission_wood_bundle = {
	id = "commission_wood_bundle",
	displayName = "Wood Bundle",
	skillId = "Woodcutting",
	objectiveType = "Gather",
	targetId = "log_softwood",
	requiredCount = 8,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 28, primaryCurrency = 12 },
}
Contracts.ById.commission_ore_bundle = {
	id = "commission_ore_bundle",
	displayName = "Ore Bundle",
	skillId = "Mining",
	objectiveType = "Gather",
	targetId = "ore_copper",
	requiredCount = 8,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 28, primaryCurrency = 12 },
}
Contracts.ById.commission_fish_delivery = {
	id = "commission_fish_delivery",
	displayName = "Fish Delivery",
	skillId = "Fishing",
	objectiveType = "Catch",
	targetId = "fish_trout",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 28, primaryCurrency = 12 },
}
Contracts.ById.commission_refine_bars = {
	id = "commission_refine_bars",
	displayName = "Refine Bars",
	skillId = "Smithing",
	objectiveType = "Craft",
	targetId = "recipe_smelt_copper",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 30, primaryCurrency = 14 },
}
Contracts.ById.commission_defeat_family = {
	id = "commission_defeat_family",
	displayName = "Slime Commission",
	skillId = "Combat",
	objectiveType = "Defeat",
	targetId = "enemy_slime_basic",
	requiredCount = 6,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 32, primaryCurrency = 16 },
}
Contracts.ById.commission_defeat_elite = {
	id = "commission_defeat_elite",
	displayName = "Elite Commission",
	skillId = "Combat",
	objectiveType = "Defeat",
	targetId = "enemy_slime_elite",
	requiredCount = 1,
	tier = 1,
	cooldownSeconds = 600,
	maxCompletions = 0,
	rewards = { skillXP = 50, primaryCurrency = 24 },
}
Contracts.ById.commission_discover_landmark = {
	id = "commission_discover_landmark",
	displayName = "Landmark Walk",
	skillId = "Combat",
	objectiveType = "Gather",
	targetId = "ore_copper",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 16, primaryCurrency = 10 },
}
Contracts.ById.commission_event = {
	id = "commission_event",
	displayName = "Event Muster Help",
	skillId = "Combat",
	objectiveType = "Defeat",
	targetId = "enemy_event_raider",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 600,
	maxCompletions = 0,
	rewards = { skillXP = 36, primaryCurrency = 18 },
}
Contracts.ById.commission_dungeon = {
	id = "commission_dungeon",
	displayName = "Sanctum Support",
	skillId = "Combat",
	objectiveType = "Defeat",
	targetId = "enemy_dungeon_slime",
	requiredCount = 3,
	tier = 1,
	cooldownSeconds = 600,
	maxCompletions = 0,
	rewards = { skillXP = 36, primaryCurrency = 18 },
}
Contracts.ById.commission_mixed_bundle = {
	id = "commission_mixed_bundle",
	displayName = "Mixed Material Bundle",
	skillId = "Mining",
	objectiveType = "Gather",
	targetId = "mat_stone",
	requiredCount = 6,
	tier = 1,
	cooldownSeconds = 300,
	maxCompletions = 0,
	rewards = { skillXP = 26, primaryCurrency = 12, items = { { definitionId = "consumable_healing_salve", quantity = 1 } } },
}

Contracts.PermanentIds = {
	"contract_mine_copper_10",
	"contract_chop_softwood_8",
	"contract_catch_minnow_6",
	"contract_smelt_copper_5",
	"contract_defeat_slime_5",
	"commission_wood_bundle",
	"commission_ore_bundle",
	"commission_fish_delivery",
	"commission_refine_bars",
	"commission_defeat_family",
	"commission_defeat_elite",
	"commission_discover_landmark",
	"commission_event",
	"commission_dungeon",
	"commission_mixed_bundle",
} :: { string }

Contracts.DailyPool = {
	"contract_daily_iron_4",
	"contract_daily_oak_4",
	"contract_daily_trout_3",
	"contract_daily_bandit_3",
	"contract_mine_copper_10",
} :: { string }

Contracts.WeeklyPool = {
	"contract_weekly_elite_1",
	"contract_defeat_slime_5",
} :: { string }

Contracts.Ids = {
	"contract_mine_copper_10",
	"contract_chop_softwood_8",
	"contract_catch_minnow_6",
	"contract_smelt_copper_5",
	"contract_defeat_slime_5",
	"contract_daily_iron_4",
	"contract_daily_oak_4",
	"contract_daily_trout_3",
	"contract_daily_bandit_3",
	"contract_weekly_elite_1",
	"commission_wood_bundle",
	"commission_ore_bundle",
	"commission_fish_delivery",
	"commission_refine_bars",
	"commission_defeat_family",
	"commission_defeat_elite",
	"commission_discover_landmark",
	"commission_event",
	"commission_dungeon",
	"commission_mixed_bundle",
} :: { string }

Contracts.RefreshExplanation =
	"Permanent contracts stay available. Daily board refreshes at 00:00 UTC with three optional jobs. Weekly muster refreshes Monday 00:00 UTC. Missing a day never removes permanent work or applies a streak penalty."

function Contracts.get(id: string): ContractDefinition?
	return Contracts.ById[id]
end

function Contracts.isValid(id: string): boolean
	return Contracts.ById[id] ~= nil
end

function Contracts.forSkill(skillId: string): { ContractDefinition }
	local list = {}
	for _, id in ipairs(Contracts.Ids) do
		local def = Contracts.ById[id]
		if def and def.skillId == skillId then
			table.insert(list, def)
		end
	end
	return list
end

return Contracts
