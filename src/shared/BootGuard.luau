--!strict
--[[
	Process-local bootstrap guards (separate on server vs client VMs).
]]

local flags: { [string]: boolean } = {}

local BootGuard = {}

function BootGuard.claim(key: string): boolean
	if flags[key] then
		return false
	end
	flags[key] = true
	return true
end

function BootGuard.isClaimed(key: string): boolean
	return flags[key] == true
end

return BootGuard
