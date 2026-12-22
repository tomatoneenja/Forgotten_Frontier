--!strict
--[[
	Contract tests for Shared.utilities.Validate.
]]

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
	local expect = t.expect

	-- Accepts a well-formed debug echo payload.
	t.test("accepts valid debug echo payload", function()
		local result = Validate.debugEchoPayload({ nonce = "abc123", clientTick = 1 })
		expect.truthy(result.ok)
	end)

	-- Rejects oversized nonce strings.
	t.test("rejects oversized nonce", function()
		local result = Validate.debugEchoPayload({ nonce = string.rep("x", 65) })
		expect.falsy(result.ok)
	end)

	-- Rejects client-trusted reward fields even on debug payloads.
	t.test("rejects client-trusted currency field", function()
		local result = Validate.debugEchoPayload({ nonce = "ok", currency = 999 })
		expect.falsy(result.ok)
	end)

	-- Rejects unexpected keys.
	t.test("rejects unexpected keys", function()
		local result = Validate.debugEchoPayload({ nonce = "ok", damage = 5 })
		expect.falsy(result.ok)
	end)

	-- Rejects non-table payloads.
	t.test("rejects non-table payload", function()
		local result = Validate.debugEchoPayload("nope")
		expect.falsy(result.ok)
	end)
end
