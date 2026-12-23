--!strict

return function(t)
	local ServerScriptService = game:GetService("ServerScriptService")
	local ProfileDefaults = require(ServerScriptService.Server.ProfileDefaults)
	local expect = t.expect

	t.test("defaults include phase1 containers", function()
		local data = ProfileDefaults.create(123)
		expect.equal(data.schemaVersion, 1)
		expect.equal(data.progression.adventurerLevel, 1)
		expect.equal(data.progression.skills.Mining.level, 1)
		expect.truthy(data.quests.active ~= nil)
		expect.truthy(data.world.discoveries ~= nil)
		expect.truthy(data.cosmetics.owned ~= nil)
		expect.truthy(data.achievements ~= nil)
		expect.equal(#data.inventory.items, 0)
		expect.truthy(data.progression.weaponMastery.Melee ~= nil)
		expect.equal(data.progression.specializationFreeSwitchUsed, false)
		expect.truthy(data.inventory.loadouts ~= nil)
		expect.truthy(data.contracts.active ~= nil)
		expect.truthy(data.transmogUnlocks ~= nil)
		expect.truthy(data.quests.pinned ~= nil)
		expect.truthy(data.quests.abandoned ~= nil)
		expect.truthy(data.quests.rewarded ~= nil)
		expect.truthy(data.quests.dialogueFlags ~= nil)
		expect.truthy(data.quests.repeatCounts ~= nil)
		expect.truthy(data.quests.lastCompletedAt ~= nil)
		expect.truthy(data.relationships ~= nil)
		expect.equal(data.settings.showQuestMarkers, true)
		expect.equal(data.settings.profileVisibility, "Public")
		expect.equal(data.settings.partyPrivacyDefault, "InviteOnly")
		expect.truthy(data.social ~= nil)
		expect.truthy(data.inventory.bank ~= nil)
		expect.equal(#data.inventory.bank.items, 0)
		expect.equal(data.marketplace.pendingPrimary, 0)
		expect.truthy(data.progressFlags ~= nil)
	end)

	t.test("ensureShape fills missing fields", function()
		local data = ProfileDefaults.create(1)
		data.quests = nil :: any
		data.relationships = nil :: any
		data.settings.showQuestMarkers = nil :: any
		data.progression.milestones = nil :: any
		data.progression.weaponMastery = nil :: any
		data.contracts = nil :: any
		ProfileDefaults.ensureShape(data)
		expect.truthy(data.quests.active ~= nil)
		expect.truthy(data.quests.abandoned ~= nil)
		expect.truthy(data.quests.dialogueFlags ~= nil)
		expect.truthy(data.relationships ~= nil)
		expect.equal(data.settings.showQuestMarkers, true)
		expect.truthy(data.progression.milestones ~= nil)
		expect.truthy(data.progression.weaponMastery.Melee ~= nil)
		expect.truthy(data.contracts.active ~= nil)
	end)

	t.test("ensureShape hotbar pads without hanging on nils", function()
		local data = ProfileDefaults.create(1)
		data.inventory.hotbar = { "a" } :: any
		ProfileDefaults.ensureShape(data)
		expect.equal(data.inventory.hotbar[1], "a")
		expect.equal(data.inventory.hotbar[2], nil)
		expect.equal(data.inventory.activeHotbarIndex, 1)
	end)
end

