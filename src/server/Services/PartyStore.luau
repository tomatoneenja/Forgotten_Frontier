--!strict
--[[
	Temporary experience-party records. MemoryStore in live servers; memory fallback in Studio.
	Never written to player profiles.
]]

local MemoryStoreService = game:GetService("MemoryStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Environment = require(ReplicatedStorage.Shared.Environment)
local Logger = require(ReplicatedStorage.Shared.Logger)

local SCOPE = "PartyStore"
local TTL = 60 * 30

local PartyStore = {}
PartyStore.__index = PartyStore

function PartyStore.new()
	local self = setmetatable({
		_memory = {} :: { [string]: any },
		_map = nil :: MemoryStoreHashMap?,
	}, PartyStore)
	local ok, mapOrErr = pcall(function()
		return MemoryStoreService:GetHashMap(Config.PARTY_MEMORY_STORE)
	end)
	if ok then
		self._map = mapOrErr
	else
		Logger.warn(SCOPE, "MemoryStore unavailable: " .. tostring(mapOrErr))
	end
	if Environment.isStudio() and self._map == nil then
		Logger.warn(SCOPE, "Studio party store using memory fallback")
	end
	return self
end

function PartyStore:Set(key: string, value: any)
	self._memory[key] = value
	if self._map then
		pcall(function()
			self._map:SetAsync(key, value, TTL)
		end)
	end
end

function PartyStore:Get(key: string): any
	if self._memory[key] ~= nil then
		return self._memory[key]
	end
	if self._map then
		local ok, value = pcall(function()
			return self._map:GetAsync(key)
		end)
		if ok then
			self._memory[key] = value
			return value
		end
	end
	return nil
end

function PartyStore:Remove(key: string)
	self._memory[key] = nil
	if self._map then
		pcall(function()
			self._map:RemoveAsync(key)
		end)
	end
end

return PartyStore
