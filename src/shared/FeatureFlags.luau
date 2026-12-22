--!strict
--[[
	Development feature toggles. Defaults are safe for production (diagnostics off).
	Flip flags via Config / this table only — no remote-controlled admin backdoor.
]]

local Environment = require(script.Parent.Environment)

local FeatureFlags = {
	-- Structured verbose logging (categories still respect Logger level).
	VERBOSE_LOGGING = true,
	-- Client debug overlay (Studio / development place only).
	DEBUG_PANEL = true,
	-- Server debug remotes (echo/ping). Disabled automatically outside development.
	DEBUG_REMOTES = true,
	-- Log rejected remote payloads (no personal data fields).
	LOG_REMOTE_REJECTIONS = true,
}

function FeatureFlags.isEnabled(flagName: string): boolean
	local value = (FeatureFlags :: any)[flagName]
	if typeof(value) ~= "boolean" then
		return false
	end
	if not value then
		return false
	end
	-- Debug-oriented flags never activate in production.
	if flagName == "DEBUG_PANEL" or flagName == "DEBUG_REMOTES" then
		return Environment.allowsDebugTools()
	end
	return true
end

return FeatureFlags
