--!strict
--[[
	Compact Result conventions for remotes and service APIs.
	Client-facing messages must stay presentation-safe (no stack traces / store keys).
]]

export type Ok<T> = {
	ok: true,
	value: T,
}

export type Err = {
	ok: false,
	code: string,
	message: string?,
}

export type Result<T> = Ok<T> | Err

local Result = {}

function Result.ok<T>(value: T): Ok<T>
	return {
		ok = true,
		value = value,
	}
end

function Result.err(code: string, message: string?): Err
	return {
		ok = false,
		code = code,
		message = message,
	}
end

function Result.isOk<T>(result: Result<T>): boolean
	return result.ok == true
end

function Result.isErr<T>(result: Result<T>): boolean
	return result.ok == false
end

-- Public codes clients may see. Keep list intentional.
Result.Codes = {
	OK = "OK",
	INVALID_PAYLOAD = "INVALID_PAYLOAD",
	RATE_LIMITED = "RATE_LIMITED",
	NOT_READY = "NOT_READY",
	UNAUTHORIZED = "UNAUTHORIZED",
	DISABLED = "DISABLED",
	INTERNAL = "INTERNAL",
	INVENTORY_FULL = "INVENTORY_FULL",
	ITEM_NOT_FOUND = "ITEM_NOT_FOUND",
	INVALID_ITEM = "INVALID_ITEM",
	INVALID_QUANTITY = "INVALID_QUANTITY",
	INVALID_SLOT = "INVALID_SLOT",
	MISSING_MATERIALS = "MISSING_MATERIALS",
	INVALID_RECIPE = "INVALID_RECIPE",
	WRONG_STATION = "WRONG_STATION",
	OUT_OF_RANGE = "OUT_OF_RANGE",
	ON_COOLDOWN = "ON_COOLDOWN",
	INVALID_TARGET = "INVALID_TARGET",
	NODE_DEPLETED = "NODE_DEPLETED",
	MISSING_TOOL = "MISSING_TOOL",
	SKILL_TOO_LOW = "SKILL_TOO_LOW",
	BUSY = "BUSY",
	PARTY_FULL = "PARTY_FULL",
	CANCELLED = "CANCELLED",
	INSUFFICIENT_FUNDS = "INSUFFICIENT_FUNDS",
	ALREADY_CHOSEN = "ALREADY_CHOSEN",
	INVALID_SPEC = "INVALID_SPEC",
	RECIPE_LOCKED = "RECIPE_LOCKED",
	DEAD = "DEAD",
	INVULNERABLE = "INVULNERABLE",
	NO_WEAPON = "NO_WEAPON",
	FISHING_STATE = "FISHING_STATE",
	CONTRACT_LOCKED = "CONTRACT_LOCKED",
	CONTRACT_COOLDOWN = "CONTRACT_COOLDOWN",
	STORAGE_FULL = "STORAGE_FULL",
	ITEM_BOUND = "ITEM_BOUND",
	LISTING_NOT_FOUND = "LISTING_NOT_FOUND",
	TRADE_BLOCKED = "TRADE_BLOCKED",
}

-- Safe messages for clients (never include stack/store/session details).
Result.PublicMessages = {
	INVALID_PAYLOAD = "Invalid request.",
	RATE_LIMITED = "Too many requests. Please wait.",
	NOT_READY = "Not ready yet. Please try again.",
	UNAUTHORIZED = "Not allowed.",
	DISABLED = "Feature unavailable.",
	INTERNAL = "Something went wrong. Please try again.",
	INVENTORY_FULL = "Inventory is full.",
	ITEM_NOT_FOUND = "Item not found.",
	INVALID_ITEM = "Unknown item.",
	INVALID_QUANTITY = "Invalid quantity.",
	INVALID_SLOT = "Cannot equip there.",
	MISSING_MATERIALS = "Missing materials.",
	INVALID_RECIPE = "Unknown recipe.",
	WRONG_STATION = "Use the correct workstation.",
	OUT_OF_RANGE = "Too far away.",
	ON_COOLDOWN = "Please wait.",
	INVALID_TARGET = "Cannot interact with that.",
	NODE_DEPLETED = "This node is depleted.",
	MISSING_TOOL = "Equip and hold the required tool.",
	SKILL_TOO_LOW = "Skill level too low.",
	BUSY = "Already interacting.",
	PARTY_FULL = "Party is full.",
	CANCELLED = "Interaction cancelled.",
	INSUFFICIENT_FUNDS = "Not enough currency.",
	ALREADY_CHOSEN = "Specialization already set.",
	INVALID_SPEC = "Invalid specialization.",
	RECIPE_LOCKED = "Recipe not unlocked yet.",
	DEAD = "You are defeated.",
	INVULNERABLE = "Target is invulnerable.",
	NO_WEAPON = "Equip a weapon first.",
	FISHING_STATE = "Fishing action not valid now.",
	CONTRACT_LOCKED = "Contract not available.",
	CONTRACT_COOLDOWN = "Contract on cooldown.",
	STORAGE_FULL = "Storage is full.",
	ITEM_BOUND = "That item cannot be moved.",
	LISTING_NOT_FOUND = "Listing not found.",
	TRADE_BLOCKED = "Trade is not allowed with that player.",
}

function Result.publicErr(code: string): Err
	local message = Result.PublicMessages[code] or Result.PublicMessages.INTERNAL
	return Result.err(code, message)
end

return Result
