--!strict
--[[
	Shared payload validators. Server uses these before business logic.
	Never trust client-supplied rewards, damage, currency, XP, or item grants.
]]

local Result = require(script.Parent.Parent.Result)

export type ValidationOk = {
	ok: true,
}

export type ValidationErr = {
	ok: false,
	code: string,
	reason: string,
}

export type ValidationResult = ValidationOk | ValidationErr

local Validate = {}

local FORBIDDEN_CLIENT_TRUST_KEYS = {
	currency = true,
	primaryCurrency = true,
	xp = true,
	damage = true,
	reward = true,
	rewards = true,
	items = true,
	itemGrant = true,
	questReward = true,
	level = true,
	adventurerLevel = true,
	price = true,
	owned = true,
}

local function fail(reason: string): ValidationErr
	return {
		ok = false,
		code = Result.Codes.INVALID_PAYLOAD,
		reason = reason,
	}
end

local function ok(): ValidationOk
	return { ok = true }
end

function Validate.isTable(value: any): boolean
	return typeof(value) == "table"
end

function Validate.rejectClientTrustedFields(payload: any): ValidationResult
	if not Validate.isTable(payload) then
		return fail("payload_not_table")
	end
	for key in pairs(payload) do
		if typeof(key) == "string" and FORBIDDEN_CLIENT_TRUST_KEYS[key] then
			return fail("forbidden_field:" .. key)
		end
	end
	return ok()
end

function Validate.stringField(payload: any, key: string, minLen: number, maxLen: number): ValidationResult
	if not Validate.isTable(payload) then
		return fail("payload_not_table")
	end
	local value = payload[key]
	if typeof(value) ~= "string" then
		return fail("field_not_string:" .. key)
	end
	local len = utf8.len(value)
	if len == nil then
		return fail("field_invalid_utf8:" .. key)
	end
	if len < minLen or len > maxLen then
		return fail("field_length:" .. key)
	end
	return ok()
end

function Validate.numberField(payload: any, key: string, minValue: number, maxValue: number): ValidationResult
	if not Validate.isTable(payload) then
		return fail("payload_not_table")
	end
	local value = payload[key]
	if typeof(value) ~= "number" then
		return fail("field_not_number:" .. key)
	end
	if value ~= value then -- NaN
		return fail("field_nan:" .. key)
	end
	if value < minValue or value > maxValue then
		return fail("field_range:" .. key)
	end
	return ok()
end

function Validate.maxKeys(payload: any, maxKeyCount: number): ValidationResult
	if not Validate.isTable(payload) then
		return fail("payload_not_table")
	end
	local count = 0
	for _ in pairs(payload) do
		count += 1
		if count > maxKeyCount then
			return fail("too_many_keys")
		end
	end
	return ok()
end

function Validate.exactKeys(payload: any, allowed: { [string]: boolean }): ValidationResult
	if not Validate.isTable(payload) then
		return fail("payload_not_table")
	end
	for key in pairs(payload) do
		if typeof(key) ~= "string" or not allowed[key] then
			return fail("unexpected_key:" .. tostring(key))
		end
	end
	return ok()
end

function Validate.debugEchoPayload(payload: any): ValidationResult
	-- Forbidden client-trust fields first so rejections stay explicit in logs.
	local trust = Validate.rejectClientTrustedFields(payload)
	if not trust.ok then
		return trust
	end
	local keys = Validate.maxKeys(payload, 2)
	if not keys.ok then
		return keys
	end
	local exact = Validate.exactKeys(payload, { nonce = true, clientTick = true })
	if not exact.ok then
		return exact
	end
	local nonce = Validate.stringField(payload, "nonce", 1, 64)
	if not nonce.ok then
		return nonce
	end
	if payload.clientTick ~= nil then
		local tickCheck = Validate.numberField(payload, "clientTick", 0, 1e12)
		if not tickCheck.ok then
			return tickCheck
		end
	end
	return ok()
end


return Validate
