--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local WorldCatalog = require(ReplicatedStorage.Shared.definitions.WorldCatalog)
	local expect = t.expect

	-- Hub checkpoint is always a known safe destination.
	t.test("hub checkpoint is registered and safe", function()
		local def = WorldCatalog.getCheckpoint(WorldCatalog.HUB_CHECKPOINT_ID)
		expect.truthy(def ~= nil)
		expect.equal(def.safe, true)
	end)

	-- Unknown IDs must not validate.
	t.test("rejects unknown checkpoint and discovery ids", function()
		expect.falsy(WorldCatalog.isCheckpoint("checkpoint_forged"))
		expect.falsy(WorldCatalog.isDiscovery("discover_forged"))
	end)

	-- Dungeon intro discovery is catalogued for the entrance hook.
	t.test("dungeon discovery and quest ids are stable", function()
		expect.truthy(WorldCatalog.isDiscovery(WorldCatalog.DUNGEON_DISCOVERY_ID))
		expect.equal(WorldCatalog.DUNGEON_QUEST_ID, "quest_dungeon_intro")
	end)

	-- Shortcut discoveries must name the gate they open.
	t.test("shortcut discoveries declare shortcut ids", function()
		local def = WorldCatalog.getDiscovery("shortcut_softwood")
		expect.truthy(def ~= nil)
		expect.equal(def.shortcutId, "shortcut_softwood")
	end)
end
