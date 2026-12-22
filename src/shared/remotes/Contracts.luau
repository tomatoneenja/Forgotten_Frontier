--!strict
--[[
	Typed remote request/response contracts.
	Server never trusts client reward/damage/currency/XP/item fields.
]]

local Types = require(script.Parent.Parent.Types)
local Result = require(script.Parent.Parent.Result)

export type ProfileClientSnapshot = Types.ProfileClientSnapshot

export type DebugEchoRequest = {
	nonce: string,
	clientTick: number?,
}

export type DebugEchoResponse = Result.Result<{
	nonce: string,
	serverTick: number,
}>

local Contracts = {}

Contracts.ProfileStatus = {
	name = "ProfileStatus",
	direction = "ServerToClient",
	description = "Authoritative profile load status snapshot for UI only.",
}

Contracts.DebugEcho = {
	name = "DebugEcho",
	direction = "ClientToServer",
	description = "Development-only RemoteFunction for validation/rate-limit tests.",
	maxKeys = 2,
	nonceMaxLen = 64,
}

Contracts.ResultCodes = Result.Codes

return Contracts
