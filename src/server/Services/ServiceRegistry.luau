--!strict
--[[
	Explicit ordered service registration. Avoids hidden global mutable registries.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Logger = require(ReplicatedStorage.Shared.Logger)

local SCOPE = "ServiceRegistry"

export type ServiceHandle = {
	name: string,
	instance: any,
}

local ServiceRegistry = {}
ServiceRegistry.__index = ServiceRegistry

function ServiceRegistry.new()
	local self = setmetatable({
		_order = {} :: { string },
		_services = {} :: { [string]: any },
		_started = false,
	}, ServiceRegistry)
	return self
end

function ServiceRegistry:Register(name: string, instance: any)
	assert(typeof(name) == "string" and name ~= "", "Service name required")
	assert(instance ~= nil, "Service instance required")
	assert(self._services[name] == nil, "Duplicate service: " .. name)
	assert(not self._started, "Cannot register after StartAll")
	self._services[name] = instance
	table.insert(self._order, name)
	Logger.info(SCOPE, "Registered " .. name)
end

function ServiceRegistry:Get(name: string): any
	local service = self._services[name]
	assert(service ~= nil, "Unknown service: " .. name)
	return service
end

function ServiceRegistry:TryGet(name: string): any?
	return self._services[name]
end

function ServiceRegistry:StartAll()
	assert(not self._started, "StartAll already called")
	self._started = true
	for _, name in ipairs(self._order) do
		local service = self._services[name]
		if typeof(service.Start) == "function" then
			Logger.info(SCOPE, "Starting " .. name)
			service:Start()
		end
	end
end

function ServiceRegistry:GetOrder(): { string }
	local copy = table.clone(self._order)
	return copy
end

return ServiceRegistry
