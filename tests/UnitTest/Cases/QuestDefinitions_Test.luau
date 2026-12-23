--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Shared = ReplicatedStorage:WaitForChild("Shared")
	local Quests = require(Shared.definitions.Quests)
	local Npcs = require(Shared.definitions.Npcs)
	local Items = require(Shared.definitions.Items)
	local Enemies = require(Shared.definitions.Enemies)
	local Recipes = require(Shared.definitions.Recipes)
	local WorldCatalog = require(Shared.definitions.WorldCatalog)
	local QuestLogic = require(Shared.QuestLogic)
	local Contracts = require(Shared.definitions.Contracts)
	local expect = t.expect

	local function targetExists(objective: any): boolean
		local target = objective.targetId
		if objective.type == "kill" then
			return target == "enemy_any" or Enemies.isValid(target)
		elseif objective.type == "gather" then
			return Items.isValid(target)
		elseif objective.type == "craft" or objective.type == "refine" then
			return Recipes.isValid(target)
		elseif objective.type == "deliver" then
			return Items.isValid(target)
		elseif objective.type == "discover" or objective.type == "investigate" then
			return WorldCatalog.isDiscovery(target)
				or target == "dungeon_gate"
				or target == "quest_board"
				or target == "contract_board"
				or target == "collect_oldwatch_seal"
		elseif objective.type == "talk" or objective.type == "visit" then
			return Npcs.isValid(target)
				or WorldCatalog.isCheckpoint(target)
				or target == "landmark_hub_beacon"
		elseif objective.type == "interact" then
			return target == "dungeon_gate" or Npcs.isValid(target)
		elseif objective.type == "complete_dungeon" then
			return WorldCatalog.isDiscovery(target)
		elseif objective.type == "contribute_event" then
			return target == "event_frontier_muster" or target == "event_lock_surge"
		elseif objective.type == "assist_party" then
			return target == "enemy_any" or Enemies.isValid(target)
		end
		return false
	end

	-- Catalogue IDs, givers, rewards, and objective references stay valid.
	t.test("every quest references valid npcs items and objective types", function()
		expect.truthy(#Quests.Ids > 10)
		for _, questId in ipairs(Quests.Ids) do
			local def = Quests.get(questId)
			expect.truthy(def ~= nil)
			expect.equal(def.id, questId)
			expect.truthy(Npcs.isValid(def.giverNpcId))
			if def.turnInNpcId then
				expect.truthy(Npcs.isValid(def.turnInNpcId))
			end
			expect.truthy(def.rewards ~= nil)
			expect.truthy((def.rewards.primaryCurrency or 0) > 0 or def.rewards.items ~= nil)
			for _, stage in ipairs(def.stages) do
				expect.truthy(#stage.objectives > 0)
				for _, objective in ipairs(stage.objectives) do
					expect.equal(QuestLogic.isObjectiveType(objective.type), true)
					expect.equal(targetExists(objective), true)
					if objective.locationId then
						local locOk = Npcs.isValid(objective.locationId)
							or WorldCatalog.isCheckpoint(objective.locationId)
							or WorldCatalog.isDiscovery(objective.locationId)
							or objective.locationId == "dungeon_gate"
							or objective.locationId == "landmark_hub_beacon"
						expect.equal(locOk, true)
					end
				end
			end
			if def.rewards.items then
				for _, item in ipairs(def.rewards.items) do
					expect.truthy(Items.isValid(item.definitionId))
				end
			end
		end
	end)

	-- Skill tour requires all five launch skills, not only checkpoint visits.
	t.test("skill tour includes mine craft fish combat and wood objectives", function()
		local tour = Quests.get("quest_main_skill_tour")
		expect.truthy(tour ~= nil)
		local types = {}
		for _, objective in ipairs(tour.stages[1].objectives) do
			types[objective.type .. ":" .. objective.targetId] = true
		end
		expect.equal(types["gather:fish_minnow"], true)
		expect.equal(types["kill:enemy_slime_basic"], true)
		expect.equal(types["gather:log_softwood"], true)
		local craft = Quests.get("quest_main_first_craft")
		expect.equal(craft.stages[1].objectives[2].type, "refine")
		local ore = Quests.get("quest_intro_first_ore")
		expect.equal(ore.stages[1].objectives[1].targetId, "ore_copper")
	end)

	-- Main arc is a single prerequisite chain ending in the Hollow Sanctum climax.
	t.test("main arc order is chained and ends in resolution", function()
		expect.equal(Quests.MAIN_ORDER[1], "quest_main_arrival")
		expect.equal(Quests.MAIN_ORDER[#Quests.MAIN_ORDER], "quest_main_hollow_sanctum")
		expect.truthy(Quests.isValid("quest_main_resolution"))
		for i = 2, #Quests.MAIN_ORDER do
			local def = Quests.get(Quests.MAIN_ORDER[i])
			expect.truthy(def ~= nil)
			expect.truthy(def.prerequisites ~= nil)
			expect.equal(def.prerequisites.quests[1], Quests.MAIN_ORDER[i - 1])
		end
	end)

	-- Permanent contracts remain listed independently of daily rotation.
	t.test("permanent contracts stay available beside rotation pools", function()
		expect.equal(#Contracts.PermanentIds, 15)
		expect.truthy(Contracts.RefreshExplanation ~= nil)
		expect.truthy(#Contracts.DailyPool >= 3)
		expect.truthy(#Contracts.WeeklyPool >= 1)
	end)

	-- Named cast stays small and ambient variants reuse the same registry.
	t.test("npc registry includes named cast and ambient variants", function()
		expect.truthy(Npcs.isValid("npc_guide_mara"))
		expect.truthy(Npcs.isValid("npc_rowan_instructor"))
		expect.truthy(Npcs.isValid("npc_captain_orrin"))
		expect.truthy(Npcs.isValid("npc_hobb_quartermaster"))
		expect.truthy(Npcs.isValid("npc_kael_scout"))
		expect.truthy(Npcs.get("ambient_town_a").ambient)
		expect.equal(Npcs.isValid("npc_missing"), false)
	end)
end
