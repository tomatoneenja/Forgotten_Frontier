--!strict
--[[
	Server-only TeleportAsync helper with bounded retries.
	Reserved dungeon instances use ReservedServerId, not VIP/private-server products.
]]

local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Logger = require(ReplicatedStorage.Shared.Logger)

local SCOPE = "TeleportHelper"
local ATTEMPT_LIMIT = 4
local RETRY_DELAY = 1

local TeleportHelper = {}

function TeleportHelper.newReservedId(): string
	return HttpService:GenerateGUID(false)
end

function TeleportHelper.safeTeleport(placeId: number, players: { Player }, options: TeleportOptions?): (boolean, any)
	local attempt = 0
	local success = false
	local result: any = nil
	repeat
		attempt += 1
		success, result = pcall(function()
			return TeleportService:TeleportAsync(placeId, players, options)
		end)
		if not success then
			Logger.warn(SCOPE, string.format("Teleport attempt %d failed: %s", attempt, tostring(result)))
			task.wait(RETRY_DELAY)
		end
	until success or attempt >= ATTEMPT_LIMIT
	return success, result
end

function TeleportHelper.toReserved(placeId: number, players: { Player }, reservedServerId: string, teleportData: { [string]: any }): (boolean, any)
	local options = Instance.new("TeleportOptions")
	options.ReservedServerId = reservedServerId
	options:SetTeleportData(teleportData)
	return TeleportHelper.safeTeleport(placeId, players, options)
end

function TeleportHelper.toPublic(placeId: number, players: { Player }, teleportData: { [string]: any }?): (boolean, any)
	local options = Instance.new("TeleportOptions")
	if teleportData then
		options:SetTeleportData(teleportData)
	end
	return TeleportHelper.safeTeleport(placeId, players, options)
end

function TeleportHelper.toServer(placeId: number, players: { Player }, jobId: string, teleportData: { [string]: any }?): (boolean, any)
	local options = Instance.new("TeleportOptions")
	options.ServerInstanceId = jobId
	if teleportData then
		options:SetTeleportData(teleportData)
	end
	return TeleportHelper.safeTeleport(placeId, players, options)
end

function TeleportHelper.isReservedServer(): boolean
	-- Production reserved servers have a PrivateServerId and no owner.
	-- Studio Test leaves PrivateServerId empty even after a reserved hop.
	-- Team Test sets PrivateServerId on every server, including the public hub.
	-- Callers must also treat a validated dungeon arrival as an instance.
	if game:GetService("RunService"):IsStudio() then
		return false
	end
	return game.PrivateServerId ~= "" and game.PrivateServerOwnerId == 0
end

return TeleportHelper
