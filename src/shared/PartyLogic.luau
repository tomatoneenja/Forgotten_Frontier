--!strict
--[[
	Pure party rules. No Roblox services. Used by PartyService and unit tests.
]]

local PartyLogic = {}

PartyLogic.PRIVACY = {
	Open = true,
	FriendsOnly = true,
	InviteOnly = true,
} :: { [string]: boolean }

PartyLogic.DEFAULT_PRIVACY = "InviteOnly"
PartyLogic.DEFAULT_CAP = 4
PartyLogic.INVITE_SECONDS = 30
PartyLogic.DISCONNECT_SECONDS = 90

function PartyLogic.isPrivacy(value: any): boolean
	return typeof(value) == "string" and PartyLogic.PRIVACY[value] == true
end

function PartyLogic.clampCap(cap: number?): number
	if typeof(cap) ~= "number" or cap ~= cap then
		return PartyLogic.DEFAULT_CAP
	end
	return math.clamp(math.floor(cap), 1, 8)
end

function PartyLogic.isFull(memberCount: number, cap: number?): boolean
	return memberCount >= PartyLogic.clampCap(cap)
end

function PartyLogic.inviteExpired(expiresAt: number, now: number): boolean
	if typeof(expiresAt) ~= "number" or typeof(now) ~= "number" then
		return true
	end
	return now >= expiresAt
end

function PartyLogic.canReplayInvite(invite: { consumed: boolean?, expiresAt: number }?, now: number): boolean
	if invite == nil then
		return false
	end
	if invite.consumed == true then
		return false
	end
	return not PartyLogic.inviteExpired(invite.expiresAt, now)
end

function PartyLogic.isLeader(leaderUserId: number, actorUserId: number): boolean
	return leaderUserId == actorUserId
end

function PartyLogic.canControl(leaderUserId: number, actorUserId: number): boolean
	return PartyLogic.isLeader(leaderUserId, actorUserId)
end

export type MemberOrder = {
	userId: number,
	joinedAt: number,
	connection: string?,
}

function PartyLogic.nextLeader(members: { MemberOrder }, leavingUserId: number): number?
	local best: MemberOrder? = nil
	for _, member in ipairs(members) do
		if member.userId ~= leavingUserId then
			if best == nil then
				best = member
			elseif (member.joinedAt or 0) < (best.joinedAt or 0) then
				best = member
			elseif (member.joinedAt or 0) == (best.joinedAt or 0) and member.userId < best.userId then
				best = member
			end
		end
	end
	if best == nil then
		return nil
	end
	return best.userId
end

function PartyLogic.privacyAllowsJoin(privacy: string, isFriend: boolean, hasInvite: boolean): boolean
	if privacy == "Open" then
		return true
	end
	if privacy == "FriendsOnly" then
		return isFriend == true
	end
	return hasInvite == true
end

function PartyLogic.disconnectExpired(disconnectedAt: number?, now: number, windowSeconds: number?): boolean
	if typeof(disconnectedAt) ~= "number" then
		return false
	end
	local window = windowSeconds or PartyLogic.DISCONNECT_SECONDS
	return (now - disconnectedAt) > window
end

return PartyLogic
