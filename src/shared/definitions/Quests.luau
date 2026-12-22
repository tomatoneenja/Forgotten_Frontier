--!strict
--[[
	Data-driven MVP quest catalogue. Titles/prose provisional pending owner approval.
]]

export type QuestObjective = {
	key: string,
	type: string,
	targetId: string,
	count: number,
	optional: boolean?,
	hint: string?,
	locationId: string?,
}

export type QuestStage = {
	id: string,
	title: string,
	objectives: { QuestObjective },
}

export type QuestReward = {
	primaryCurrency: number?,
	skillId: string?,
	skillXP: number?,
	items: { { definitionId: string, quantity: number } }?,
}

export type QuestDefinition = {
	id: string,
	questType: string, -- Main | Side | Repeatable
	displayName: string,
	description: string,
	giverNpcId: string,
	turnInNpcId: string?,
	regionId: string,
	prerequisites: { quests: { string }?, minAdventurerLevel: number? }?,
	stages: { QuestStage },
	rewards: QuestReward,
	bonusRewards: QuestReward?,
	repeatable: boolean,
	cooldownSeconds: number?,
	rotation: string?, -- daily | weekly | nil
	partyShare: boolean,
	autoAccept: boolean?,
	lockedUntil: string?, -- dungeon_interior
	lore: string?,
	completeHint: string?,
	-- Legacy Phase 1 fields kept so older HUD probes still read a target.
	objectiveKey: string?,
	objectiveTarget: number?,
}

local Quests = {}

local function obj(
	key: string,
	typ: string,
	targetId: string,
	count: number,
	hint: string?,
	optional: boolean?,
	locationId: string?
): QuestObjective
	return {
		key = key,
		type = typ,
		targetId = targetId,
		count = count,
		hint = hint,
		optional = optional,
		locationId = locationId,
	}
end

Quests.ById = {
	quest_main_arrival = {
		id = "quest_main_arrival",
		questType = "Main",
		displayName = "A Town That Remembers",
		description = "Meet Mara in the plaza and look at the town beacon.",
		giverNpcId = "npc_guide_mara",
		turnInNpcId = "npc_guide_mara",
		regionId = "hub",
		prerequisites = {},
		stages = {
			{
				id = "meet",
				title = "Meet the guide",
				objectives = {
					obj("talk_mara", "talk", "npc_guide_mara", 1, "Talk to Mara near the plaza spawn.", false, "npc_guide_mara"),
					obj("visit_beacon", "visit", "landmark_hub_beacon", 1, "Walk to the town beacon.", false, "landmark_hub_beacon"),
				},
			},
		},
		rewards = { primaryCurrency = 12, skillId = "Combat", skillXP = 10 },
		repeatable = false,
		partyShare = false,
		autoAccept = true,
		lore = "Magical Frontier Town keeps its beacon lit even when the north gate is shut.",
		completeHint = "Ask Mara about honest work. Copper still pays.",
		objectiveKey = "talk_mara",
		objectiveTarget = 1,
	},
	quest_intro_first_ore = {
		id = "quest_intro_first_ore",
		questType = "Main",
		displayName = "First Strike",
		description = "Mine copper from a Copperdeep vein.",
		giverNpcId = "npc_guide_mara",
		turnInNpcId = "npc_guide_mara",
		regionId = "copperdeep",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "mine",
				title = "Mine copper",
				objectives = {
					obj("mine_copper", "gather", "ore_copper", 1, "West road to Copperdeep. Equip the pickaxe and mine a vein.", false, "checkpoint_copperdeep"),
				},
			},
		},
		rewards = { primaryCurrency = 15, skillId = "Mining", skillXP = 20 },
		repeatable = false,
		partyShare = false,
		lore = "The town still trusts copper more than rumors.",
		completeHint = "Take the ore to Brann at the west forge.",
		objectiveKey = "mine_copper",
		objectiveTarget = 1,
	},
	quest_main_first_craft = {
		id = "quest_main_first_craft",
		questType = "Main",
		displayName = "Heat and Hammer",
		description = "Meet Brann and smelt a copper ingot.",
		giverNpcId = "npc_smith_brann",
		turnInNpcId = "npc_smith_brann",
		regionId = "hub",
		prerequisites = { quests = { "quest_intro_first_ore" } },
		stages = {
			{
				id = "forge",
				title = "Use the forge",
				objectives = {
					obj("talk_brann", "talk", "npc_smith_brann", 1, "Talk to Brann at the west forge.", false, "npc_smith_brann"),
					obj("smelt_copper", "refine", "recipe_smelt_copper", 1, "Smelt copper ore into an ingot.", false, "npc_smith_brann"),
					obj("craft_bracelet", "craft", "recipe_copper_bracelet", 1, "Optional: forge a copper bracelet.", true, "npc_smith_brann"),
				},
			},
		},
		rewards = { primaryCurrency = 20, skillId = "Smithing", skillXP = 20 },
		bonusRewards = { primaryCurrency = 8 },
		repeatable = false,
		partyShare = false,
		lore = "Brann says a town that cannot mend its tools cannot mend its nerve.",
		completeHint = "Mara wants you to see the four frontier roads.",
	},
	quest_main_skill_tour = {
		id = "quest_main_skill_tour",
		questType = "Main",
		displayName = "Four Roads Out",
		description = "Visit the Softwood, Lanternmere, and Oldwatch roads, catch a minnow, and defeat a slime.",
		giverNpcId = "npc_guide_mara",
		turnInNpcId = "npc_guide_mara",
		regionId = "region",
		prerequisites = { quests = { "quest_main_first_craft" } },
		stages = {
			{
				id = "tour",
				title = "Walk the skill roads",
				objectives = {
					obj("visit_softwood", "visit", "checkpoint_softwood", 1, "Rest at Softwood Verge.", false, "checkpoint_softwood"),
					obj("visit_lantern", "visit", "checkpoint_lanternmere", 1, "Rest at Lanternmere Pier.", false, "checkpoint_lanternmere"),
					obj("visit_oldwatch", "visit", "checkpoint_oldwatch", 1, "Rest at Oldwatch Gate.", false, "checkpoint_oldwatch"),
					obj("try_fish", "gather", "fish_minnow", 1, "Catch one minnow at Lanternmere.", false, "checkpoint_lanternmere"),
					obj("try_combat", "kill", "enemy_slime_basic", 1, "Defeat one slime near Oldwatch.", false, "checkpoint_oldwatch"),
					obj("try_chop", "gather", "log_softwood", 1, "Optional: chop one softwood log.", true, "checkpoint_softwood"),
				},
			},
		},
		rewards = { primaryCurrency = 25, skillId = "Woodcutting", skillXP = 12 },
		bonusRewards = { primaryCurrency = 6 },
		repeatable = false,
		partyShare = false,
		lore = "Each road teaches a skill the town still needs.",
		completeHint = "Warden Rook is waiting by the north boards.",
	},
	quest_main_missing_patrol = {
		id = "quest_main_missing_patrol",
		questType = "Main",
		displayName = "The Missing Patrol",
		description = "Learn why Oldwatch went quiet and recover a Watch Seal clue.",
		giverNpcId = "npc_warden_rook",
		turnInNpcId = "npc_warden_rook",
		regionId = "oldwatch",
		prerequisites = { quests = { "quest_main_skill_tour" } },
		stages = {
			{
				id = "clues",
				title = "Follow the patrol",
				objectives = {
					obj("talk_rook", "talk", "npc_warden_rook", 1, "Talk to Warden Rook by the boards.", false, "npc_warden_rook"),
					obj("journal_oldwatch", "investigate", "journal_oldwatch_1", 1, "Read the Oldwatch journal page.", false, "journal_oldwatch_1"),
					obj("seal_clue", "discover", "collect_oldwatch_seal", 1, "Find the Watch Seal collectible in Oldwatch.", false, "collect_oldwatch_seal"),
				},
			},
		},
		rewards = { primaryCurrency = 30, skillId = "Combat", skillXP = 16 },
		repeatable = false,
		partyShare = false,
		lore = "The watch failed. Something sealed the northern gate after the last patrol.",
		completeHint = "Scout Sela at the outpost asked for any recovered seal.",
	},
	quest_main_recover_seals = {
		id = "quest_main_recover_seals",
		questType = "Main",
		displayName = "Seals in the Deep",
		description = "Defeat the Copperdeep elite slime and deliver a Watch Seal to Sela.",
		giverNpcId = "npc_scout_sela",
		turnInNpcId = "npc_scout_sela",
		regionId = "copperdeep",
		prerequisites = { quests = { "quest_main_missing_patrol" } },
		stages = {
			{
				id = "recover",
				title = "Recover a seal",
				objectives = {
					obj("kill_elite", "kill", "enemy_slime_elite", 1, "The elite slime keeps the lower Copperdeep loop.", false, "checkpoint_copperdeep"),
					obj("deliver_seal", "deliver", "quest_watch_seal", 1, "Deliver the Watch Seal to Scout Sela.", false, "npc_scout_sela"),
				},
			},
		},
		rewards = {
			primaryCurrency = 40,
			skillId = "Combat",
			skillXP = 30,
			items = { { definitionId = "consumable_healing_salve", quantity = 2 } },
		},
		repeatable = false,
		partyShare = true,
		lore = "The colony absorbed ward-salt and the missing seals.",
		completeHint = "Inspect the sealed dungeon gate with Sela's warning in mind.",
	},
	quest_main_sealed_gate = {
		id = "quest_main_sealed_gate",
		questType = "Main",
		displayName = "The Cracked Ward",
		description = "Reach the outpost, inspect the sealed dungeon gate, and report to Sela.",
		giverNpcId = "npc_scout_sela",
		turnInNpcId = "npc_scout_sela",
		regionId = "dungeon",
		prerequisites = { quests = { "quest_main_recover_seals" } },
		stages = {
			{
				id = "gate",
				title = "Read the sealed gate",
				objectives = {
					obj("visit_outpost", "visit", "checkpoint_outpost", 1, "Rest at the Frontier Outpost.", false, "checkpoint_outpost"),
					obj("inspect_gate", "investigate", "dungeon_gate", 1, "Inspect the sealed dungeon entrance.", false, "dungeon_oldwatch_entrance"),
					obj("use_gate_prompt", "interact", "dungeon_gate", 1, "Use the gate marker to record the ward.", false, "dungeon_gate"),
					obj("talk_sela", "talk", "npc_scout_sela", 1, "Tell Sela what the gate showed.", false, "npc_scout_sela"),
				},
			},
		},
		rewards = { primaryCurrency = 35, skillId = "Combat", skillXP = 18 },
		repeatable = false,
		partyShare = false,
		lore = "The gate remains sealed. The crack did not come from the slimes.",
		completeHint = "Return to Mara in town. She asked for the ending, not a rumor.",
	},
	quest_main_resolution = {
		id = "quest_main_resolution",
		questType = "Main",
		displayName = "What the Gate Remembers",
		description = "Report the local mystery to Mara and hear what remains unsolved.",
		giverNpcId = "npc_guide_mara",
		turnInNpcId = "npc_guide_mara",
		regionId = "hub",
		prerequisites = { quests = { "quest_main_sealed_gate" } },
		stages = {
			{
				id = "report",
				title = "Close the local mystery",
				objectives = {
					obj("talk_mara_end", "talk", "npc_guide_mara", 1, "Talk to Mara in the plaza.", false, "npc_guide_mara"),
				},
			},
		},
		rewards = {
			primaryCurrency = 50,
			skillId = "Combat",
			skillXP = 24,
			items = { { definitionId = "unique_frontier_charm", quantity = 1 } },
		},
		repeatable = false,
		partyShare = false,
		lore = "The patrol's fate is known. The dungeon still holds a larger lock.",
		completeHint = "Side roads, contracts, and the sealed gate remain open.",
	},
	quest_dungeon_intro = {
		id = "quest_dungeon_intro",
		questType = "Side",
		displayName = "The Sealed Gate",
		description = "Inspect the sealed dungeon entrance beyond Oldwatch.",
		giverNpcId = "npc_scout_sela",
		turnInNpcId = "npc_scout_sela",
		regionId = "dungeon",
		prerequisites = {},
		stages = {
			{
				id = "inspect",
				title = "Inspect the gate",
				objectives = {
					obj("inspect_dungeon_gate", "investigate", "dungeon_gate", 1, "Inspect the sealed dungeon entrance.", false, "dungeon_gate"),
				},
			},
		},
		rewards = { primaryCurrency = 10 },
		repeatable = false,
		partyShare = false,
		autoAccept = false,
		lore = "A sealed stone gate waits beyond Oldwatch. The interior is not yet open.",
		completeHint = "The dungeon interior opens in a later expedition.",
		objectiveKey = "inspect_dungeon_gate",
		objectiveTarget = 1,
	},
	quest_side_slime_sweep = {
		id = "quest_side_slime_sweep",
		questType = "Side",
		displayName = "Plaza Nuisance",
		description = "Thin the slime packs on the frontier roads.",
		giverNpcId = "npc_warden_rook",
		regionId = "oldwatch",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "hunt",
				title = "Defeat slimes",
				objectives = {
					obj("kill_slime", "kill", "enemy_slime_basic", 4, "Slimes gather off the east and mine roads.", false, "checkpoint_oldwatch"),
					obj("kill_slime_bonus", "kill", "enemy_slime_basic", 6, "Optional: defeat two extra slimes.", true),
				},
			},
		},
		rewards = { primaryCurrency = 20, skillId = "Combat", skillXP = 24 },
		bonusRewards = { primaryCurrency = 6 },
		repeatable = false,
		partyShare = true,
	},
	quest_side_boar_trouble = {
		id = "quest_side_boar_trouble",
		questType = "Side",
		displayName = "East Branch Boars",
		description = "Drive wild boars off Softwood's east branch.",
		giverNpcId = "npc_woodcutter_ash",
		regionId = "softwood",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "boars",
				title = "Clear the branch",
				objectives = {
					obj("kill_boar", "kill", "enemy_wildlife_basic", 3, "Boars nest off Softwood's east branch.", false, "checkpoint_softwood"),
				},
			},
		},
		rewards = { primaryCurrency = 18, skillId = "Combat", skillXP = 20 },
		repeatable = false,
		partyShare = true,
	},
	quest_side_bandit_watch = {
		id = "quest_side_bandit_watch",
		questType = "Side",
		displayName = "Broken Wall Bandits",
		description = "Push bandits back from the Oldwatch walls.",
		giverNpcId = "npc_warden_rook",
		regionId = "oldwatch",
		prerequisites = { quests = { "quest_main_skill_tour" } },
		stages = {
			{
				id = "bandits",
				title = "Defeat bandits",
				objectives = {
					obj("kill_bandit", "kill", "enemy_bandit_basic", 3, "Bandits hold the broken walls.", false, "checkpoint_oldwatch"),
				},
			},
		},
		rewards = { primaryCurrency = 22, skillId = "Combat", skillXP = 24 },
		repeatable = false,
		partyShare = true,
	},
	quest_side_copper_samples = {
		id = "quest_side_copper_samples",
		questType = "Side",
		displayName = "Camp Samples",
		description = "Bring Tess a handful of copper samples.",
		giverNpcId = "npc_miner_tess",
		regionId = "copperdeep",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "samples",
				title = "Gather copper",
				objectives = {
					obj("gather_copper", "gather", "ore_copper", 5, "Mine copper in the entry chambers.", false, "checkpoint_copperdeep"),
					obj("gather_copper_bonus", "gather", "ore_copper", 8, "Optional: gather three extra ore.", true),
				},
			},
		},
		rewards = { primaryCurrency = 16, skillId = "Mining", skillXP = 24 },
		bonusRewards = { primaryCurrency = 5 },
		repeatable = false,
		partyShare = false,
	},
	quest_side_softwood_timber = {
		id = "quest_side_softwood_timber",
		questType = "Side",
		displayName = "Marked Loop Timber",
		description = "Cut softwood for Ash without leaving the marked loop.",
		giverNpcId = "npc_woodcutter_ash",
		regionId = "softwood",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "timber",
				title = "Gather softwood",
				objectives = {
					obj("gather_softwood", "gather", "log_softwood", 5, "Chop softwood near the Softwood checkpoint.", false, "checkpoint_softwood"),
				},
			},
		},
		rewards = { primaryCurrency = 16, skillId = "Woodcutting", skillXP = 22 },
		repeatable = false,
		partyShare = false,
	},
	quest_side_lantern_catch = {
		id = "quest_side_lantern_catch",
		questType = "Side",
		displayName = "Pier Catch",
		description = "Catch minnows for Nel at Lanternmere.",
		giverNpcId = "npc_fisher_nel",
		regionId = "lanternmere",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "catch",
				title = "Catch minnows",
				objectives = {
					obj("catch_minnow", "gather", "fish_minnow", 3, "Fish the quiet pond by the pier.", false, "checkpoint_lanternmere"),
				},
			},
		},
		rewards = { primaryCurrency = 16, skillId = "Fishing", skillXP = 22 },
		repeatable = false,
		partyShare = false,
	},
	quest_side_bracelet_commission = {
		id = "quest_side_bracelet_commission",
		questType = "Side",
		displayName = "A Useful Circle",
		description = "Forge a copper bracelet for Brann's stall order.",
		giverNpcId = "npc_smith_brann",
		regionId = "hub",
		prerequisites = { quests = { "quest_main_first_craft" } },
		stages = {
			{
				id = "bracelet",
				title = "Craft the bracelet",
				objectives = {
					obj("craft_bracelet", "craft", "recipe_copper_bracelet", 1, "Use the hub forge.", false, "npc_smith_brann"),
				},
			},
		},
		rewards = { primaryCurrency = 24, skillId = "Smithing", skillXP = 24 },
		repeatable = false,
		partyShare = false,
	},
	quest_side_overlook = {
		id = "quest_side_overlook",
		questType = "Side",
		displayName = "Four Trails at Once",
		description = "Find the Frontier Overlook.",
		giverNpcId = "npc_archivist_orin",
		regionId = "region",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "find",
				title = "Discover the overlook",
				objectives = {
					obj("discover_overlook", "discover", "secret_region_overlook", 1, "Search the high ground between the north roads.", false, "secret_region_overlook"),
				},
			},
		},
		rewards = { primaryCurrency = 18 },
		repeatable = false,
		partyShare = false,
		lore = "From the overlook the four trails of the Forgotten Frontier are readable at once.",
	},
	quest_side_journal_circuit = {
		id = "quest_side_journal_circuit",
		questType = "Side",
		displayName = "Pages the Town Misplaced",
		description = "Recover the four subarea journal pages.",
		giverNpcId = "npc_archivist_orin",
		regionId = "region",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "pages",
				title = "Find the journals",
				objectives = {
					obj("j_soft", "discover", "journal_softwood_1", 1, "Softwood journal page.", false, "journal_softwood_1"),
					obj("j_lant", "discover", "journal_lanternmere_1", 1, "Lanternmere journal page.", false, "journal_lanternmere_1"),
					obj("j_copp", "discover", "journal_copperdeep_1", 1, "Copperdeep journal page.", false, "journal_copperdeep_1"),
					obj("j_old", "discover", "journal_oldwatch_1", 1, "Oldwatch journal page.", false, "journal_oldwatch_1"),
				},
			},
		},
		rewards = { primaryCurrency = 22 },
		repeatable = false,
		partyShare = false,
	},
	quest_side_orin_lore = {
		id = "quest_side_orin_lore",
		questType = "Side",
		displayName = "Locks, Not Decorations",
		description = "Help Orin read a Watch Seal clue.",
		giverNpcId = "npc_archivist_orin",
		regionId = "hub",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "study",
				title = "Study the seal",
				objectives = {
					obj("talk_orin", "talk", "npc_archivist_orin", 1, "Talk to Orin in town.", false, "npc_archivist_orin"),
					obj("seal_again", "investigate", "collect_oldwatch_seal", 1, "Inspect the Oldwatch Watch Seal.", false, "collect_oldwatch_seal"),
				},
			},
		},
		rewards = { primaryCurrency = 18 },
		repeatable = false,
		partyShare = false,
		lore = "The seals belong to a wider lock network.",
	},
	quest_side_outpost_delivery = {
		id = "quest_side_outpost_delivery",
		questType = "Side",
		displayName = "Ingot for the Outpost",
		description = "Deliver a copper ingot to Scout Sela.",
		giverNpcId = "npc_merchant_lira",
		turnInNpcId = "npc_scout_sela",
		regionId = "outpost",
		prerequisites = { quests = { "quest_main_first_craft" } },
		stages = {
			{
				id = "deliver",
				title = "Carry the ingot",
				objectives = {
					obj("deliver_ingot", "deliver", "ingot_copper", 1, "Bring one copper ingot to Sela at the outpost.", false, "npc_scout_sela"),
				},
			},
		},
		rewards = { primaryCurrency = 20, skillId = "Smithing", skillXP = 10 },
		repeatable = false,
		partyShare = false,
	},
	quest_side_stand_together = {
		id = "quest_side_stand_together",
		questType = "Side",
		displayName = "Stand Together",
		description = "Help clear frontier foes. Party members share progress if they participate.",
		giverNpcId = "npc_warden_rook",
		regionId = "region",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "assist",
				title = "Assist the watch",
				objectives = {
					obj("assist_kills", "assist_party", "enemy_any", 3, "Defeat three enemies. Nearby party members who fight also progress.", false, "checkpoint_oldwatch"),
				},
			},
		},
		rewards = { primaryCurrency = 20, skillId = "Combat", skillXP = 18 },
		repeatable = false,
		partyShare = true,
	},
	quest_side_dungeon_interior = {
		id = "quest_side_dungeon_interior",
		questType = "Side",
		displayName = "Beyond the Seal",
		description = "Enter The Sealed Watch [PH] and complete the interior expedition.",
		giverNpcId = "npc_scout_sela",
		regionId = "dungeon",
		prerequisites = { quests = { "quest_main_resolution" } },
		stages = {
			{
				id = "dungeon",
				title = "Complete the dungeon",
				objectives = {
					obj("complete_dungeon", "complete_dungeon", "dungeon_oldwatch_entrance", 1, "Clear The Sealed Watch [PH] and return.", false, "dungeon_oldwatch_entrance"),
				},
			},
		},
		rewards = { primaryCurrency = 40, skillId = "Combat", skillXP = 40 },
		repeatable = false,
		partyShare = true,
		lore = "The local mystery is closed. The dungeon interior is open for a repeatable expedition.",
	},
	quest_repeat_frontier_muster = {
		id = "quest_repeat_frontier_muster",
		questType = "Repeatable",
		displayName = "Frontier Muster",
		description = "Weekly muster: contribute to a live frontier event.",
		giverNpcId = "npc_warden_rook",
		turnInNpcId = "npc_warden_rook",
		regionId = "region",
		prerequisites = { quests = { "quest_main_arrival" } },
		stages = {
			{
				id = "muster",
				title = "Contribute to the muster",
				objectives = {
					obj("muster_contrib", "contribute_event", "event_frontier_muster", 5, "Contribute to a live Frontier Muster [PH] event.", false, "npc_warden_rook"),
				},
			},
		},
		rewards = { primaryCurrency = 28, skillId = "Combat", skillXP = 30 },
		repeatable = true,
		cooldownSeconds = 0,
		rotation = "weekly",
		partyShare = true,
		lore = "The muster is optional. Missing a week does not lock later musters.",
	},
} :: { [string]: QuestDefinition }

Quests.Ids = {} :: { string }
for id in pairs(Quests.ById) do
	table.insert(Quests.Ids, id)
end
table.sort(Quests.Ids)

Quests.MAIN_ORDER = {
	"quest_main_arrival",
	"quest_intro_first_ore",
	"quest_main_first_craft",
	"quest_main_skill_tour",
	"quest_main_missing_patrol",
	"quest_main_recover_seals",
	"quest_main_sealed_gate",
	"quest_main_resolution",
} :: { string }

function Quests.get(questId: string): QuestDefinition?
	return Quests.ById[questId]
end

function Quests.isValid(questId: string): boolean
	return Quests.ById[questId] ~= nil
end

function Quests.currentStage(def: QuestDefinition, stageIndex: number): QuestStage?
	return def.stages[stageIndex]
end

return Quests
