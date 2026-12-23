--!strict
--[[
	Cross-registry content integrity. Structural checks always run.
	Coverage gates activate as Prompt 1 catalogues grow.
]]

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Shared = ReplicatedStorage:WaitForChild("Shared")
	local Items = require(Shared.definitions.Items)
	local Recipes = require(Shared.definitions.Recipes)
	local Nodes = require(Shared.definitions.Nodes)
	local FishingSpots = require(Shared.definitions.FishingSpots)
	local Enemies = require(Shared.definitions.Enemies)
	local LootTables = require(Shared.definitions.LootTables)
	local Npcs = require(Shared.definitions.Npcs)
	local Quests = require(Shared.definitions.Quests)
	local Contracts = require(Shared.definitions.Contracts)
	local WorldCatalog = require(Shared.definitions.WorldCatalog)
	local Unlocks = require(Shared.definitions.Unlocks)
	local Milestones = require(Shared.definitions.Milestones)
	local Merchants = require(Shared.definitions.Merchants)
	local Dungeons = require(Shared.definitions.Dungeons)
	local Encounters = require(Shared.definitions.Encounters)
	local Bosses = require(Shared.definitions.Bosses)
	local Events = require(Shared.definitions.Events)
	local Sets = require(Shared.definitions.Sets)
	local Achievements = require(Shared.definitions.Achievements)
	local QuestLogic = require(Shared.QuestLogic)
	local expect = t.expect

	local function uniqueIds(ids: { string }, label: string)
		local seen: { [string]: boolean } = {}
		for _, id in ipairs(ids) do
			expect.equal(seen[id] == true, false)
			seen[id] = true
			expect.truthy(id ~= "")
		end
		expect.truthy(#ids > 0)
		return seen
	end

	t.test("item ids match keys and stay unique", function()
		uniqueIds(Items.Ids, "items")
		expect.equal(#Items.Ids, (function()
			local n = 0
			for _ in pairs(Items.ById) do
				n += 1
			end
			return n
		end)())
		for _, id in ipairs(Items.Ids) do
			local def = Items.get(id)
			expect.truthy(def ~= nil)
			expect.equal(def.id, id)
			expect.truthy(def.stackLimit >= 1)
			expect.truthy(typeof(def.iconKey) == "string" and def.iconKey ~= "")
			expect.truthy(typeof(def.category) == "string" and def.category ~= "")
		end
	end)

	t.test("recipes reference valid items and positive quantities", function()
		for _, id in ipairs(Recipes.Ids) do
			local recipe = Recipes.get(id)
			expect.truthy(recipe ~= nil)
			expect.equal(recipe.id, id)
			expect.truthy(Items.isValid(recipe.outputDefinitionId))
			expect.truthy(recipe.outputQuantity >= 1)
			expect.truthy(#recipe.ingredients >= 1)
			for _, ing in ipairs(recipe.ingredients) do
				expect.truthy(Items.isValid(ing.definitionId))
				expect.truthy(ing.quantity >= 1)
			end
		end
	end)

	t.test("nodes and fishing spots drop valid items", function()
		for id, node in pairs(Nodes.ById) do
			expect.equal(node.id, id)
			expect.truthy(#node.dropTable >= 1)
			for _, drop in ipairs(node.dropTable) do
				expect.truthy(Items.isValid(drop.definitionId))
				expect.truthy(drop.minQuantity >= 1)
				expect.truthy(drop.maxQuantity >= drop.minQuantity)
			end
			if node.rareDrop then
				expect.truthy(Items.isValid(node.rareDrop.definitionId))
			end
		end
		for id, spot in pairs(FishingSpots.ById) do
			expect.equal(spot.id, id)
			expect.truthy(#spot.catchTable >= 1)
			for _, entry in ipairs(spot.catchTable) do
				expect.truthy(Items.isValid(entry.definitionId))
				expect.truthy(entry.weight > 0)
			end
		end
	end)

	t.test("enemies and loot tables resolve", function()
		for _, id in ipairs(Enemies.Ids) do
			local def = Enemies.get(id)
			expect.truthy(def ~= nil)
			expect.equal(def.id, id)
			expect.truthy(LootTables.isValid(def.lootTableId))
		end
		for tableId, tableDef in pairs(LootTables.ById) do
			expect.equal(tableDef.id, tableId)
			local function check(entries: { any }?)
				if entries == nil then
					return
				end
				for _, entry in ipairs(entries) do
					expect.truthy(Items.isValid(entry.definitionId))
					expect.truthy(entry.minQuantity >= 1)
					expect.truthy(entry.maxQuantity >= entry.minQuantity)
				end
			end
			check(tableDef.guaranteed)
			check(tableDef.firstClearGuaranteed)
			check(tableDef.entries)
		end
	end)

	t.test("quests npcs contracts and world refs stay valid", function()
		uniqueIds(Quests.Ids, "quests")
		uniqueIds(Npcs.Ids, "npcs")
		uniqueIds(Contracts.Ids, "contracts")
		for _, questId in ipairs(Quests.Ids) do
			local def = Quests.get(questId)
			expect.truthy(def ~= nil)
			expect.truthy(Npcs.isValid(def.giverNpcId))
			if def.turnInNpcId then
				expect.truthy(Npcs.isValid(def.turnInNpcId))
			end
			if def.prerequisites and def.prerequisites.quests then
				for _, prereq in ipairs(def.prerequisites.quests) do
					expect.truthy(Quests.isValid(prereq))
				end
			end
			for _, stage in ipairs(def.stages) do
				for _, objective in ipairs(stage.objectives) do
					expect.equal(QuestLogic.isObjectiveType(objective.type), true)
					expect.truthy(objective.count >= 1)
				end
			end
			if def.rewards.items then
				for _, item in ipairs(def.rewards.items) do
					expect.truthy(Items.isValid(item.definitionId))
					expect.truthy(item.quantity >= 1)
				end
			end
		end
		for _, npcId in ipairs(Npcs.Ids) do
			local npc = Npcs.get(npcId)
			expect.truthy(npc ~= nil)
			if npc.merchantId then
				expect.truthy(Merchants.isValid(npc.merchantId))
			end
		end
		for _, contractId in ipairs(Contracts.Ids) do
			local contract = Contracts.get(contractId)
			expect.truthy(contract ~= nil)
			if contract.rewards.items then
				for _, item in ipairs(contract.rewards.items) do
					expect.truthy(Items.isValid(item.definitionId))
				end
			end
		end
		for discoveryId, discovery in pairs(WorldCatalog.Discoveries) do
			expect.equal(discovery.id, discoveryId)
		end
	end)

	t.test("unlocks milestones merchants dungeon and events resolve", function()
		for unlockId, unlock in pairs(Unlocks.ById) do
			expect.equal(unlock.id, unlockId)
			if unlock.kind == "Recipe" and unlock.targetId then
				expect.truthy(Recipes.isValid(unlock.targetId))
			elseif unlock.kind == "Node" and unlock.targetId then
				expect.truthy(Nodes.get(unlock.targetId) ~= nil)
			elseif unlock.kind == "Spot" and unlock.targetId then
				expect.truthy(FishingSpots.get(unlock.targetId) ~= nil)
			end
		end
		for _, milestoneId in ipairs(Milestones.Ids) do
			local milestone = Milestones.get(milestoneId)
			expect.truthy(milestone ~= nil)
			for _, unlockId in ipairs(milestone.unlockIds) do
				expect.truthy(Unlocks.isValid(unlockId))
			end
		end
		for merchantId, merchant in pairs(Merchants.ById) do
			expect.equal(merchant.id, merchantId)
			for _, stock in ipairs(merchant.stock) do
				expect.truthy(Items.isValid(stock.definitionId))
				expect.truthy(stock.buyPrice >= 1)
			end
		end
		local dungeon = Dungeons.get(Dungeons.DEFAULT_ID)
		expect.truthy(dungeon ~= nil)
		expect.truthy(Quests.isValid(dungeon.requiredQuestId))
		for _, item in ipairs(dungeon.completionItems) do
			expect.truthy(Items.isValid(item.definitionId))
		end
		for _, encounter in ipairs(Encounters.forDungeon(Dungeons.DEFAULT_ID)) do
			for _, spawn in ipairs(encounter.spawns) do
				expect.truthy(Enemies.isValid(spawn.definitionId))
			end
		end
		for _, boss in pairs(Bosses.ById) do
			expect.truthy(Enemies.isValid(boss.enemyId))
			expect.truthy(LootTables.isValid(boss.guaranteedLootTableId))
		end
		for _, eventId in ipairs(Events.Ids) do
			local eventDef = Events.get(eventId)
			expect.truthy(eventDef ~= nil)
			expect.truthy(LootTables.isValid(eventDef.lootTableId))
			if eventDef.bossEnemyId then
				expect.truthy(Enemies.isValid(eventDef.bossEnemyId))
			end
		end
		for _, setDef in pairs(Sets.ById) do
			for _, pieceId in ipairs(setDef.pieceIds) do
				expect.truthy(Items.isValid(pieceId))
			end
		end
	end)

	t.test("live ids from the migration map remain present", function()
		expect.truthy(Items.isValid("ore_copper"))
		expect.truthy(Items.isValid("tool_iron_pickaxe"))
		expect.truthy(Items.isValid("armour_copper_boots"))
		expect.truthy(Items.isValid("fish_golden"))
		expect.truthy(Items.isValid("unique_frontier_charm"))
		expect.truthy(Items.isValid("quest_watch_seal"))
		expect.truthy(Items.isValid("consumable_healing_salve"))
		expect.truthy(Nodes.get("node_oak_tree_01") ~= nil)
		expect.truthy(FishingSpots.get("spot_pond_01") ~= nil)
		expect.truthy(Recipes.isValid("recipe_smelt_copper"))
		expect.truthy(Enemies.isValid("enemy_slime_basic"))
		expect.truthy(Enemies.isValid("boss_bound_warden"))
		expect.truthy(Npcs.isValid("npc_guide_mara"))
		expect.truthy(Npcs.isValid("npc_warden_rook"))
		expect.truthy(Quests.isValid("quest_main_resolution"))
		expect.truthy(WorldCatalog.isDiscovery("landmark_hub_beacon"))
		expect.equal(Dungeons.DEFAULT_ID, "dungeon_sealed_watch")
	end)

	t.test("prompt 1 catalogues reach bible-scale coverage", function()
		expect.truthy(#Items.Ids >= 80)
		expect.truthy(#Recipes.Ids >= 40)
		expect.truthy(#Enemies.Ids >= 20)
		expect.truthy(#Quests.Ids >= 40)
		expect.truthy(#Npcs.Ids >= 20)
		expect.truthy(#Achievements.Ids >= 25)
		expect.truthy(Items.isValid("mat_tin_ore"))
		expect.truthy(Items.isValid("tool_steel_pickaxe"))
		expect.truthy(Items.isValid("fish_starwater"))
		expect.truthy(Recipes.isValid("recipe_refine_steel"))
		expect.truthy(Enemies.isValid("mob_ancient_champion"))
		expect.truthy(Quests.isValid("quest_mining_001"))
		expect.truthy(WorldCatalog.isDiscovery("collect_greenveil_shrine"))
		expect.truthy(WorldCatalog.isCheckpoint("checkpoint_ashenwilds"))
		expect.equal(Quests.MAIN_ORDER[#Quests.MAIN_ORDER], "quest_main_hollow_sanctum")
	end)

	t.test("achievements and later gear sets stay resolvable", function()
		uniqueIds(Achievements.Ids, "achievements")
		for _, id in ipairs(Achievements.Ids) do
			local def = Achievements.get(id)
			expect.truthy(def ~= nil)
			expect.equal(def.id, id)
			if def.kind == "item" and def.targetId then
				expect.truthy(Items.isValid(def.targetId))
			elseif def.kind == "discover" and def.targetId then
				expect.truthy(WorldCatalog.isDiscovery(def.targetId))
			end
		end
		for _, fishId in ipairs(Achievements.FishIds) do
			expect.truthy(Items.isValid(fishId))
		end
		for _, landmarkId in ipairs(Achievements.LandmarkIds) do
			expect.truthy(WorldCatalog.isDiscovery(landmarkId))
		end
	end)

	t.test("main quest chain walks from a default completed prefix", function()
		local completed: { [string]: boolean } = {}
		for index, questId in ipairs(Quests.MAIN_ORDER) do
			local def = Quests.get(questId)
			expect.truthy(def ~= nil)
			if index == 1 then
				expect.equal(questId, "quest_main_arrival")
			else
				expect.truthy(def.prerequisites ~= nil and def.prerequisites.quests ~= nil)
				expect.equal(def.prerequisites.quests[1], Quests.MAIN_ORDER[index - 1])
				expect.equal(completed[Quests.MAIN_ORDER[index - 1]], true)
			end
			completed[questId] = true
		end
		expect.equal(completed.quest_main_resolution, true)
		expect.equal(completed.quest_main_hollow_sanctum, true)
	end)

	t.test("every quest chain is reachable from a synthetic default profile", function()
		local completed: { [string]: boolean } = {}
		local function prereqsMet(def: any): boolean
			if def.prerequisites == nil or def.prerequisites.quests == nil then
				return true
			end
			for _, questId in ipairs(def.prerequisites.quests) do
				if completed[questId] ~= true then
					return false
				end
			end
			return true
		end
		local changed = true
		while changed do
			changed = false
			for _, questId in ipairs(Quests.Ids) do
				if completed[questId] ~= true then
					local def = Quests.get(questId)
					expect.truthy(def ~= nil)
					if prereqsMet(def) then
						completed[questId] = true
						changed = true
					end
				end
			end
		end
		for _, questId in ipairs(Quests.Ids) do
			expect.equal(completed[questId], true)
		end
		expect.equal(completed.quest_main_arrival, true)
		expect.equal(completed.quest_mining_004, true)
		expect.equal(completed.quest_wood_004, true)
		expect.equal(completed.quest_fish_004, true)
		expect.equal(completed.quest_smith_004, true)
		expect.equal(completed.quest_combat_004, true)
		expect.equal(completed.quest_side_colossus_warning, true)
		expect.equal(completed.quest_dungeon_forge, true)
		expect.equal(completed.quest_main_hollow_sanctum, true)
	end)

	t.test("bible fish tools landmarks and first-clear loot stay resolvable", function()
		local fishIds = {
			"fish_minnow",
			"fish_trout",
			"fish_common_carp",
			"fish_silverfin",
			"fish_golden_perch",
			"fish_bluegill",
			"fish_moonfish",
			"fish_crystal_koi",
			"fish_deepwater_eel",
			"fish_emberfin",
			"fish_ancient_sturgeon",
			"fish_starwater",
		}
		expect.equal(#fishIds, 12)
		for _, fishId in ipairs(fishIds) do
			expect.truthy(Items.isValid(fishId))
		end
		local toolIds = {
			"tool_copper_pickaxe",
			"tool_iron_pickaxe",
			"tool_steel_pickaxe",
			"tool_masterwork_pickaxe",
			"tool_copper_axe",
			"tool_iron_axe",
			"tool_steel_axe",
			"tool_masterwork_axe",
			"tool_copper_rod",
			"tool_iron_rod",
			"tool_steel_rod",
			"tool_masterwork_rod",
		}
		expect.equal(#toolIds, 12)
		for _, toolId in ipairs(toolIds) do
			expect.truthy(Items.isValid(toolId))
		end
		expect.equal(#Achievements.LandmarkIds, 12)
		for _, landmarkId in ipairs(Achievements.LandmarkIds) do
			expect.truthy(WorldCatalog.isDiscovery(landmarkId))
		end
		local grove = LootTables.get("loot_grove_guardian")
		expect.truthy(grove ~= nil and grove.firstClearGuaranteed ~= nil)
		expect.equal(grove.firstClearGuaranteed[1].definitionId, "mat_guardian_bark")
		local boss = LootTables.get("loot_boss_bound_warden")
		expect.truthy(boss ~= nil and boss.firstClearGuaranteed ~= nil)
		expect.equal(boss.firstClearGuaranteed[1].definitionId, "mat_guardian_core")
		local eventLoot = LootTables.get("loot_event_lock_surge")
		expect.truthy(eventLoot ~= nil and eventLoot.firstClearGuaranteed ~= nil)
		expect.equal(eventLoot.firstClearGuaranteed[1].definitionId, "mat_colossus_bark")
	end)
end
