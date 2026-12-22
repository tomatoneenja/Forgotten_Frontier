--!strict
--[[
	Contract tests for Shared.Result.
]]

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Result = require(ReplicatedStorage.Shared.Result)
	local expect = t.expect

	-- ok() wraps values without leaking codes.
	t.test("ok wraps value", function()
		local result = Result.ok({ nonce = "n1" })
		expect.truthy(result.ok)
		expect.equal(result.value.nonce, "n1")
	end)

	-- publicErr never exposes internal details.
	t.test("publicErr uses safe message", function()
		local result = Result.publicErr(Result.Codes.INVALID_PAYLOAD)
		expect.falsy(result.ok)
		expect.equal(result.code, Result.Codes.INVALID_PAYLOAD)
		expect.equal(result.message, Result.PublicMessages.INVALID_PAYLOAD)
	end)

	-- Unknown codes fall back to INTERNAL message.
	t.test("unknown code falls back to INTERNAL message", function()
		local result = Result.publicErr("SOMETHING_WEIRD")
		expect.falsy(result.ok)
		expect.equal(result.message, Result.PublicMessages.INTERNAL)
	end)
end
