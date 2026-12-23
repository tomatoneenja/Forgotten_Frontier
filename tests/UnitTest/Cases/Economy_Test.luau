--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Shared = ReplicatedStorage:WaitForChild("Shared")
	local Config = require(Shared.Config)
	local Items = require(Shared.definitions.Items)
	local expect = t.expect

	t.test("inventory stays at twenty and storage capacity is proposed", function()
		expect.equal(Config.INVENTORY_CAPACITY, 20)
		expect.truthy(Config.BANK_CAPACITY >= 20)
	end)

	t.test("marketplace fees and listing bounds stay positive", function()
		expect.truthy(Config.MARKETPLACE_LISTING_FEE >= 0)
		expect.truthy(Config.MARKETPLACE_SALE_FEE_BPS >= 0)
		expect.truthy(Config.MARKETPLACE_DURATION_SECONDS > 0)
		expect.truthy(Config.MARKETPLACE_MAX_LISTINGS >= 1)
		expect.equal(Config.MARKETPLACE_DATASTORE_NAME, "FF_Dev_Marketplace_v1")
		local sale = 100
		local fee = math.floor(sale * Config.MARKETPLACE_SALE_FEE_BPS / 10000)
		expect.truthy(fee >= 0)
		expect.truthy(sale - fee <= sale)
	end)

	t.test("bound unique and quest items cannot be listed or traded", function()
		local charm = Items.get("unique_frontier_charm")
		local seal = Items.get("quest_watch_seal")
		local core = Items.get("mat_guardian_core")
		local copper = Items.get("ore_copper")
		expect.truthy(charm ~= nil and (charm.isUnique == true or charm.tradable == false))
		expect.truthy(seal ~= nil and (seal.category == "Quest" or seal.tradable == false))
		expect.truthy(core ~= nil and core.bindOnPickup == true and core.tradable == false)
		expect.truthy(copper ~= nil and copper.tradable == true)
	end)
end
