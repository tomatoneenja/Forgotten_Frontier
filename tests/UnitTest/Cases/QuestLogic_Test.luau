--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local QuestLogic = require(ReplicatedStorage.Shared.QuestLogic)
	local expect = t.expect

	-- Every authored objective type is registered.
	t.test("objective type registry includes required types", function()
		local required = {
			"kill",
			"gather",
			"craft",
			"refine",
			"deliver",
			"discover",
			"interact",
			"talk",
			"investigate",
			"visit",
			"complete_dungeon",
			"contribute_event",
			"assist_party",
		}
		for _, typ in ipairs(required) do
			expect.equal(QuestLogic.isObjectiveType(typ), true)
		end
		expect.equal(QuestLogic.isObjectiveType("explode"), false)
	end)

	-- Each registered objective type advances from its matching event.
	t.test("every objective type matches its event", function()
		local types = {
			"kill",
			"gather",
			"craft",
			"refine",
			"deliver",
			"discover",
			"interact",
			"talk",
			"investigate",
			"visit",
			"complete_dungeon",
			"contribute_event",
			"assist_party",
		}
		for _, typ in ipairs(types) do
			expect.equal(QuestLogic.eventAdvances(typ, typ), true)
		end
		expect.equal(QuestLogic.eventAdvances("complete_dungeon", "kill"), false)
		expect.equal(QuestLogic.eventAdvances("assist_party", "kill"), true)
		expect.equal(QuestLogic.eventAdvances("contribute_event", "kill"), false)
		expect.equal(QuestLogic.eventAdvances("contribute_event", "contribute_event"), true)
	end)

	-- Catch events satisfy gather fishing objectives.
	t.test("catch events match gather objectives", function()
		expect.equal(QuestLogic.eventMatches("gather", "catch"), true)
		expect.equal(QuestLogic.eventMatches("kill", "gather"), false)
	end)

	-- Prerequisites fail closed when a required quest is missing.
	t.test("prerequisites require completed quests", function()
		expect.equal(QuestLogic.prerequisitesMet({ "a" }, { a = true }), true)
		expect.equal(QuestLogic.prerequisitesMet({ "a" }, {}), false)
	end)

	-- Required objectives ignore optional bonus rows.
	t.test("stage completion ignores optional objectives", function()
		local objectives = {
			{ key = "main", count = 2, optional = false },
			{ key = "bonus", count = 1, optional = true },
		}
		expect.equal(QuestLogic.stageRequiredComplete(objectives, { main = 2, bonus = 0 }), true)
		expect.equal(QuestLogic.bonusComplete(objectives, { main = 2, bonus = 0 }), false)
		expect.equal(QuestLogic.bonusComplete(objectives, { main = 2, bonus = 1 }), true)
	end)

	-- Pin list cannot exceed the configured cap.
	t.test("pin limit blocks a fourth pin", function()
		expect.equal(QuestLogic.canPin({ "a", "b", "c" }, "d", 3), false)
		expect.equal(QuestLogic.canPin({ "a", "b" }, "c", 3), true)
		expect.equal(QuestLogic.canPin({ "a" }, "a", 3), true)
	end)

	-- Rotation picker is deterministic for a given seed.
	t.test("rotation picker is deterministic", function()
		local pool = { "a", "b", "c", "d" }
		local first = QuestLogic.pickRotation(pool, 3, 10)
		local second = QuestLogic.pickRotation(pool, 3, 10)
		expect.equal(#first, 3)
		expect.equal(first[1], second[1])
		expect.equal(first[2], second[2])
		expect.equal(first[3], second[3])
	end)

	-- Party share requires same party plus contribution.
	t.test("party participation rejects non-contributors", function()
		expect.equal(QuestLogic.participationOk(true, false, true), true)
		expect.equal(QuestLogic.participationOk(false, true, true), true)
		expect.equal(QuestLogic.participationOk(false, true, false), false)
		expect.equal(QuestLogic.participationOk(false, false, true), false)
	end)
end
