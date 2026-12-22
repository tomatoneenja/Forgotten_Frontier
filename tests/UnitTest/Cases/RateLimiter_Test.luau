--!strict
--[[
	Contract tests for Shared.utilities.RateLimiter.
]]

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RateLimiter = require(ReplicatedStorage.Shared.utilities.RateLimiter)
	local expect = t.expect

	-- Allows up to maxTokens then denies until refill.
	t.test("enforces token budget", function()
		local now = 100
		local limiter = RateLimiter.new({
			maxTokens = 2,
			refillPerSecond = 1,
			clock = function()
				return now
			end,
		})
		expect.truthy(limiter:Allow("1", "DebugEcho"))
		expect.truthy(limiter:Allow("1", "DebugEcho"))
		expect.falsy(limiter:Allow("1", "DebugEcho"))
	end)

	-- Refills tokens over time.
	t.test("refills tokens over time", function()
		local now = 0
		local limiter = RateLimiter.new({
			maxTokens = 1,
			refillPerSecond = 1,
			clock = function()
				return now
			end,
		})
		expect.truthy(limiter:Allow("1", "A"))
		expect.falsy(limiter:Allow("1", "A"))
		now = 1.1
		expect.truthy(limiter:Allow("1", "A"))
	end)

	-- Isolates buckets per player and action.
	t.test("isolates player and action buckets", function()
		local limiter = RateLimiter.new({
			maxTokens = 1,
			refillPerSecond = 1,
			clock = function()
				return 0
			end,
		})
		expect.truthy(limiter:Allow("1", "A"))
		expect.truthy(limiter:Allow("2", "A"))
		expect.truthy(limiter:Allow("1", "B"))
		expect.falsy(limiter:Allow("1", "A"))
	end)
end
