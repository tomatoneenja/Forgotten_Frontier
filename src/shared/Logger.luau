--!strict

local Config = require(script.Parent.Config)
local FeatureFlags = require(script.Parent.FeatureFlags)

local Logger = {}

local LEVEL_RANK = {
	DEBUG = 10,
	INFO = 20,
	WARN = 30,
	ERROR = 40,
}

local function currentMinRank(): number
	local configured = Config.LOG_LEVEL
	return LEVEL_RANK[configured] or LEVEL_RANK.INFO
end

local function shouldLog(level: string): boolean
	local rank = LEVEL_RANK[level]
	if rank == nil then
		return true
	end
	if level == "DEBUG" and not FeatureFlags.isEnabled("VERBOSE_LOGGING") then
		return false
	end
	return rank >= currentMinRank()
end

local function formatContext(context: { [string]: any }?): string
	if context == nil then
		return ""
	end
	local parts = {}
	for key, value in pairs(context) do
		-- Avoid logging free-text blobs; keep scalar context only.
		local valueType = typeof(value)
		if valueType == "string" or valueType == "number" or valueType == "boolean" then
			table.insert(parts, string.format("%s=%s", tostring(key), tostring(value)))
		end
	end
	if #parts == 0 then
		return ""
	end
	table.sort(parts)
	return " {" .. table.concat(parts, " ") .. "}"
end

local function formatMessage(level: string, scope: string, message: string, context: { [string]: any }?): string
	return string.format("%s [%s] [%s] %s%s", Config.LOG_PREFIX, level, scope, message, formatContext(context))
end

function Logger.debug(scope: string, message: string, context: { [string]: any }?)
	if shouldLog("DEBUG") then
		print(formatMessage("DEBUG", scope, message, context))
	end
end

function Logger.info(scope: string, message: string, context: { [string]: any }?)
	if shouldLog("INFO") then
		print(formatMessage("INFO", scope, message, context))
	end
end

function Logger.warn(scope: string, message: string, context: { [string]: any }?)
	if shouldLog("WARN") then
		warn(formatMessage("WARN", scope, message, context))
	end
end

function Logger.error(scope: string, message: string, context: { [string]: any }?)
	if shouldLog("ERROR") then
		warn(formatMessage("ERROR", scope, message, context))
	end
end

return Logger
