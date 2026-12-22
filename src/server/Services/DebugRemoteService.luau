--!strict
--[[
	Development-only debug remotes. No admin backdoor; no reward grants.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Environment = require(ReplicatedStorage.Shared.Environment)
local FeatureFlags = require(ReplicatedStorage.Shared.FeatureFlags)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
local RemoteNames = require(ReplicatedStorage.Shared.RemoteNames)

local SCOPE = "DebugRemoteService"

local DebugRemoteService = {}
DebugRemoteService.__index = DebugRemoteService

function DebugRemoteService.new(deps: {
	remoteGate: any,
	debugEcho: RemoteFunction,
})
	local self = setmetatable({
		_gate = deps.remoteGate,
		_echo = deps.debugEcho,
		_started = false,
	}, DebugRemoteService)
	return self
end

function DebugRemoteService:Start()
	if self._started then
		return
	end
	self._started = true

	self._echo.OnServerInvoke = function(player: Player, payload: any)
		if not FeatureFlags.isEnabled("DEBUG_REMOTES") or not Environment.allowsDebugTools() then
			return Result.publicErr(Result.Codes.DISABLED)
		end

		local admitted = self._gate:Admit(player, RemoteNames.DebugEcho, payload, Validate.debugEchoPayload)
		if not admitted.ok then
			return admitted
		end

		local request = admitted.value
		Logger.info(SCOPE, string.format("echo ok user=%d", player.UserId))
		return Result.ok({
			nonce = request.nonce,
			serverTick = os.clock(),
		})
	end

	Logger.info(SCOPE, "Debug remotes bound")
end

return DebugRemoteService
