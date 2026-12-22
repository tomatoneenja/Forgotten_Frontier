--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local EncounterLogic = require(ReplicatedStorage.Shared.EncounterLogic)
	local Encounters = require(ReplicatedStorage.Shared.definitions.Encounters)
	local Dungeons = require(ReplicatedStorage.Shared.definitions.Dungeons)
	local Bosses = require(ReplicatedStorage.Shared.definitions.Bosses)
	local Events = require(ReplicatedStorage.Shared.definitions.Events)
	local Enemies = require(ReplicatedStorage.Shared.definitions.Enemies)
	local LootTables = require(ReplicatedStorage.Shared.definitions.LootTables)
	local expect = t.expect

	t.test("solo entry requires discovery and intro resolution", function()
		local ok, reason = EncounterLogic.canEnter({
			profileReady = true,
			alive = true,
			discovered = true,
			requiredQuestComplete = true,
			alreadyInRun = false,
		})
		expect.equal(ok, true)
		expect.equal(reason, nil)
		local locked = EncounterLogic.canEnter({
			profileReady = true,
			alive = true,
			discovered = true,
			requiredQuestComplete = false,
			alreadyInRun = false,
		})
		expect.equal(locked, false)
	end)

	t.test("party scaling stays within tested bounds and keeps solo at 1x", function()
		local solo = EncounterLogic.scaleForParty(1, false)
		expect.equal(solo.hpMult, 1)
		expect.equal(solo.damageMult, 1)
		local four = EncounterLogic.scaleForParty(4, true)
		expect.equal(four.hpMult, 2.5)
		expect.equal(EncounterLogic.clampPartySize(9, 4), 4)
		expect.equal(EncounterLogic.clampPartySize(0, 4), 1)
	end)

	t.test("spawn counts respect caps", function()
		expect.equal(EncounterLogic.spawnCount(3, 1, 6, 1), 3)
		expect.equal(EncounterLogic.spawnCount(3, 1, 6, 4), 6)
		expect.equal(EncounterLogic.mixedBanditCount(1), 2)
		expect.equal(EncounterLogic.mixedBanditCount(3), 3)
	end)

	t.test("AFK idle players are not full contributors", function()
		expect.equal(EncounterLogic.isIdle(0, 21, 20), true)
		expect.equal(EncounterLogic.eventTier(50, true), "None")
		expect.equal(EncounterLogic.eventTier(10, false), "Baseline")
		expect.equal(EncounterLogic.eventTier(30, false), "Milestone")
		expect.equal(EncounterLogic.eventTier(40, false), "Full")
		expect.equal(EncounterLogic.dungeonEligible(20, false), true)
		expect.equal(EncounterLogic.dungeonEligible(20, true), false)
	end)

	t.test("reward tokens are stable and unique per player", function()
		local a = EncounterLogic.rewardToken("dungeon", "run1", 11)
		local b = EncounterLogic.rewardToken("dungeon", "run1", 11)
		local c = EncounterLogic.rewardToken("dungeon", "run1", 12)
		expect.equal(a, b)
		expect.equal(a == c, false)
	end)

	t.test("dungeon encounter graph reaches the exit", function()
		expect.truthy(Dungeons.get("dungeon_sealed_watch") ~= nil)
		local id: string? = "enc_watch_entrance"
		local seen = 0
		while id do
			seen += 1
			expect.truthy(Encounters.get(id) ~= nil)
			id = EncounterLogic.nextEncounterId(id)
			expect.equal(seen < 10, true)
		end
		expect.equal(seen, 5)
	end)

	t.test("boss and event definitions resolve loot and enemies", function()
		expect.truthy(Enemies.isValid("boss_bound_warden"))
		expect.truthy(Enemies.isValid("boss_lock_surge"))
		expect.truthy(LootTables.isValid("loot_boss_bound_warden"))
		expect.truthy(LootTables.isValid("loot_event_lock_surge"))
		expect.truthy(Bosses.get("boss_bound_warden") ~= nil)
		expect.truthy(Events.isValid("event_frontier_muster"))
		expect.truthy(Events.isValid("event_lock_surge"))
		local boss = Bosses.get("boss_bound_warden")
		expect.truthy(boss ~= nil and #boss.attacks >= 3)
		for _, attack in ipairs(boss.attacks) do
			expect.equal(attack.telegraphSeconds >= 0.8, true)
		end
		local dungeon = Dungeons.get("dungeon_sealed_watch")
		expect.truthy(dungeon ~= nil and dungeon.arrivalWaitSeconds > 0)
		local muster = Events.get("event_frontier_muster")
		expect.truthy(muster ~= nil and muster.announceSeconds > 0)
		expect.equal(muster.activityKillThreshold, 12)
		local guaranteed = LootTables.get("loot_boss_bound_warden")
		expect.truthy(guaranteed ~= nil and guaranteed.guaranteed ~= nil)
		expect.equal(guaranteed.guaranteed[1].valuable, false)
		local eventGuaranteed = LootTables.get("loot_event_lock_surge")
		expect.equal(eventGuaranteed.guaranteed[1].valuable, false)
	end)
end
