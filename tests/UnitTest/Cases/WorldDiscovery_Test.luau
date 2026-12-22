--!strict

return function(t)
	local ServerScriptService = game:GetService("ServerScriptService")
	local ProfileDefaults = require(ServerScriptService.Server.ProfileDefaults)
	local expect = t.expect

	-- Additive world fields exist on fresh profiles.
	t.test("defaults include checkpoint and shortcut maps", function()
		local data = ProfileDefaults.create(1)
		expect.truthy(data.world.discoveries ~= nil)
		expect.truthy(data.world.unlockedCheckpoints ~= nil)
		expect.equal(data.world.unlockedCheckpoints.checkpoint_hub, true)
		expect.equal(data.world.lastCheckpointId, "checkpoint_hub")
		expect.truthy(data.world.unlockedShortcuts ~= nil)
	end)

	-- Older profiles gain the new maps without losing discoveries.
	t.test("ensureShape fills world checkpoint fields", function()
		local data = ProfileDefaults.create(1)
		data.world = { discoveries = { landmark_hub_beacon = true } } :: any
		ProfileDefaults.ensureShape(data)
		expect.equal(data.world.discoveries.landmark_hub_beacon, true)
		expect.equal(data.world.unlockedCheckpoints.checkpoint_hub, true)
		expect.equal(data.world.lastCheckpointId, "checkpoint_hub")
		expect.truthy(data.world.unlockedShortcuts ~= nil)
	end)

	-- Duplicate discovery flags stay boolean true (anti-duplicate claim key).
	t.test("discovery map stores boolean claims", function()
		local data = ProfileDefaults.create(1)
		data.world.discoveries.chest_softwood_hidden = true
		expect.equal(data.world.discoveries.chest_softwood_hidden, true)
		data.world.discoveries.chest_softwood_hidden = true
		expect.equal(data.world.discoveries.chest_softwood_hidden, true)
	end)
end
