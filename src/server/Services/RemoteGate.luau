--!strict
--[[
	Central remote admission control: validation + per-player rate limiting.
	Domain services still apply ownership/distance/business rules.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FeatureFlags = require(ReplicatedStorage.Shared.FeatureFlags)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local RateLimiter = require(ReplicatedStorage.Shared.utilities.RateLimiter)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
local Config = require(ReplicatedStorage.Shared.Config)

local SCOPE = "RemoteGate"

export type ValidatorFn = (payload: any) -> Validate.ValidationResult

local RemoteGate = {}
RemoteGate.__index = RemoteGate

function RemoteGate.new()
	local self = setmetatable({
		_limiter = RateLimiter.new({
			maxTokens = Config.REMOTE_RATE_MAX_TOKENS,
			refillPerSecond = Config.REMOTE_RATE_REFILL_PER_SECOND,
		}),
	}, RemoteGate)
	return self
end

function RemoteGate:ResetPlayer(player: Player)
	self._limiter:Reset(tostring(player.UserId))
end

function RemoteGate:Admit(player: Player, action: string, payload: any, validator: ValidatorFn): Result.Result<any>
	local playerKey = tostring(player.UserId)
	if not self._limiter:Allow(playerKey, action) then
		if FeatureFlags.isEnabled("LOG_REMOTE_REJECTIONS") then
			Logger.warn(SCOPE, string.format("rate_limited action=%s user=%d", action, player.UserId))
		end
		return Result.publicErr(Result.Codes.RATE_LIMITED)
	end

	local validation = validator(payload)
	if not validation.ok then
		if FeatureFlags.isEnabled("LOG_REMOTE_REJECTIONS") then
			-- Log reason code only — never dump full payloads (may contain free text).
			Logger.warn(
				SCOPE,
				string.format("rejected action=%s user=%d reason=%s", action, player.UserId, validation.reason)
			)
		end
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end

	return Result.ok(payload)
end

return RemoteGate
