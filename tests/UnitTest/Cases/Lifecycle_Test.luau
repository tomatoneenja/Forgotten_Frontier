--!strict
--[[
	Contract tests for Shared.utilities.Lifecycle cleanup.
]]

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Lifecycle = require(ReplicatedStorage.Shared.utilities.Lifecycle)
	local expect = t.expect

	-- Destroying tracked instances on Cleanup.
	t.test("destroys tracked instances", function()
		local tracker = Lifecycle.new("Test")
		local part = Instance.new("Folder")
		part.Name = "LifecycleTestFolder"
		part.Parent = game:GetService("ServerStorage")
		tracker:GiveInstance(part)
		tracker:Cleanup()
		expect.equal(part.Parent, nil)
		expect.truthy(tracker:IsCleaned())
	end)

	-- Disconnects tracked connections.
	t.test("disconnects tracked connections", function()
		local tracker = Lifecycle.new("ConnTest")
		local bindable = Instance.new("BindableEvent")
		local fired = 0
		local connection = tracker:Connect(bindable.Event, function()
			fired += 1
		end)
		expect.truthy(connection.Connected)
		tracker:Cleanup()
		expect.falsy(connection.Connected)
		bindable:Fire()
		expect.equal(fired, 0)
		bindable:Destroy()
	end)
end
