--!strict
--[[
	Per-player / per-action token-bucket style rate limiter.
	Uses injected clock for deterministic tests.
]]

export type ClockFn = () -> number

export type RateLimiter = {
	Allow: (self: RateLimiter, playerKey: string, action: string) -> boolean,
	Reset: (self: RateLimiter, playerKey: string?, action: string?) -> (),
	GetRemaining: (self: RateLimiter, playerKey: string, action: string) -> number,
}

local RateLimiterModule = {}
RateLimiterModule.__index = RateLimiterModule

export type Config = {
	maxTokens: number,
	refillPerSecond: number,
	clock: ClockFn?,
}

type Bucket = {
	tokens: number,
	lastRefill: number,
}

function RateLimiterModule.new(config: Config)
	assert(config.maxTokens > 0, "maxTokens must be > 0")
	assert(config.refillPerSecond > 0, "refillPerSecond must be > 0")

	local self = setmetatable({
		_maxTokens = config.maxTokens,
		_refillPerSecond = config.refillPerSecond,
		_clock = config.clock or os.clock,
		_buckets = {} :: { [string]: Bucket },
	}, RateLimiterModule)
	return self
end

local function bucketKey(playerKey: string, action: string): string
	return playerKey .. "::" .. action
end

function RateLimiterModule:_getBucket(playerKey: string, action: string): Bucket
	local key = bucketKey(playerKey, action)
	local bucket = self._buckets[key]
	local now = self._clock()
	if bucket == nil then
		bucket = {
			tokens = self._maxTokens,
			lastRefill = now,
		}
		self._buckets[key] = bucket
		return bucket
	end

	local elapsed = now - bucket.lastRefill
	if elapsed > 0 then
		bucket.tokens = math.min(self._maxTokens, bucket.tokens + elapsed * self._refillPerSecond)
		bucket.lastRefill = now
	end
	return bucket
end

function RateLimiterModule:Allow(playerKey: string, action: string): boolean
	local bucket = self:_getBucket(playerKey, action)
	if bucket.tokens < 1 then
		return false
	end
	bucket.tokens -= 1
	return true
end

function RateLimiterModule:GetRemaining(playerKey: string, action: string): number
	local bucket = self:_getBucket(playerKey, action)
	return bucket.tokens
end

function RateLimiterModule:Reset(playerKey: string?, action: string?)
	if playerKey == nil then
		table.clear(self._buckets)
		return
	end
	if action == nil then
		local prefix = playerKey .. "::"
		for key in pairs(self._buckets) do
			if string.sub(key, 1, #prefix) == prefix then
				self._buckets[key] = nil
			end
		end
		return
	end
	self._buckets[bucketKey(playerKey, action)] = nil
end

return RateLimiterModule
