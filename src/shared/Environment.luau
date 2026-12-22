--!strict
--[[
	Environment detection for development-only features.
	Never place secrets here; this module is replicated to clients.
]]

local RunService = game:GetService("RunService")

local Config = require(script.Parent.Config)

local Environment = {}

function Environment.isStudio(): boolean
	return RunService:IsStudio()
end

function Environment.isServer(): boolean
	return RunService:IsServer()
end

function Environment.isClient(): boolean
	return RunService:IsClient()
end

--[[
	Development place / non-production runtime.
	Production launches must set Config.IS_PRODUCTION = true and use a different place/store.
]]
function Environment.isDevelopment(): boolean
	if Config.IS_PRODUCTION then
		return false
	end
	if Environment.isStudio() then
		return true
	end
	local placeId = game.PlaceId
	if placeId == Config.DEV_PLACE_ID then
		return true
	end
	-- Unknown place while not marked production: treat as development to keep diagnostics available.
	return true
end

function Environment.allowsDebugTools(): boolean
	return Environment.isDevelopment() and not Config.IS_PRODUCTION
end

function Environment.profileStoreName(): string
	return Config.PROFILE_DATASTORE_NAME
end

return Environment
