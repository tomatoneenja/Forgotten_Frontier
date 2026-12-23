--!strict
--[[
	Server-authoritative experience parties: create/disband, invites, leadership,
	privacy, ready state, disconnect restore. Live membership is never saved on profiles.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local SocialService = game:GetService("SocialService")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local PartyLogic = require(ReplicatedStorage.Shared.PartyLogic)
local Result = require(ReplicatedStorage.Shared.Result)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
local PartyStore = require(script.Parent.PartyStore)

local SCOPE = "PartyService"

export type Member = {
	userId: number,
	displayName: string,
	role: string,
	connection: string,
	activity: string,
	ready: boolean,
	joinedAt: number,
	disconnectedAt: number?,
}

export type Party = {
	partyId: string,
	leaderUserId: number,
	privacy: string,
	cap: number,
	revision: number,
	activity: string,
	members: { Member },
}

export type Invite = {
	inviteId: string,
	fromUserId: number,
	toUserId: number,
	partyId: string,
	expiresAt: number,
	consumed: boolean,
}

local PartyService = {}
PartyService.__index = PartyService

function PartyService.new(deps: {
	profileService: any,
	remoteGate: any,
	actionRemote: RemoteEvent,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_gate = deps.remoteGate,
		_action = deps.actionRemote,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
		_store = PartyStore.new(),
		_parties = {} :: { [string]: Party },
		_byUser = {} :: { [number]: string },
		_invites = {} :: { [string]: Invite },
		_inbound = {} :: { [number]: { string } },
		_inviteAt = {} :: { [number]: number },
	}, PartyService)
	return self
end

function PartyService:_toast(player: Player, message: string)
	self._feedback:FireClient(player, { message = message })
end

function PartyService:_cap(): number
	return PartyLogic.clampCap(Config.PARTY_CAP)
end

function PartyService:GetPartyId(player: Player): string?
	return self._byUser[player.UserId]
end

function PartyService:GetParty(player: Player): Party?
	local partyId = self._byUser[player.UserId]
	if partyId == nil then
		return nil
	end
	return self._parties[partyId]
end

function PartyService:AreSameParty(a: Player, b: Player): boolean
	local left = self._byUser[a.UserId]
	local right = self._byUser[b.UserId]
	return left ~= nil and left == right
end

function PartyService:GetOnlineMembers(player: Player): { Player }
	local party = self:GetParty(player)
	local list = {}
	if party == nil then
		return list
	end
	for _, member in ipairs(party.members) do
		local other = Players:GetPlayerByUserId(member.userId)
		if other and member.connection == "Online" then
			table.insert(list, other)
		end
	end
	return list
end

function PartyService:GetMemberUserIds(player: Player): { number }
	local party = self:GetParty(player)
	local ids = {}
	if party == nil then
		return ids
	end
	for _, member in ipairs(party.members) do
		table.insert(ids, member.userId)
	end
	return ids
end

function PartyService:_findMember(party: Party, userId: number): Member?
	for _, member in ipairs(party.members) do
		if member.userId == userId then
			return member
		end
	end
	return nil
end

function PartyService:_persist(party: Party)
	self._store:Set("party:" .. party.partyId, party)
	for _, member in ipairs(party.members) do
		self._store:Set("user:" .. tostring(member.userId), {
			partyId = party.partyId,
			at = os.time(),
		})
	end
end

function PartyService:_forgetUser(userId: number)
	self._byUser[userId] = nil
	self._store:Remove("user:" .. tostring(userId))
end

function PartyService:_snapshotFor(player: Player): { [string]: any }
	local party = self:GetParty(player)
	local inbound = {}
	for _, inviteId in ipairs(self._inbound[player.UserId] or {}) do
		local invite = self._invites[inviteId]
		if invite and PartyLogic.canReplayInvite(invite, os.time()) then
			local fromPlayer = Players:GetPlayerByUserId(invite.fromUserId)
			table.insert(inbound, {
				inviteId = invite.inviteId,
				fromUserId = invite.fromUserId,
				fromName = if fromPlayer then fromPlayer.DisplayName else "Player",
				expiresAt = invite.expiresAt,
			})
		end
	end
	if party == nil then
		return {
			inParty = false,
			inbound = inbound,
			cap = self:_cap(),
		}
	end
	local members = {}
	for _, member in ipairs(party.members) do
		table.insert(members, {
			userId = member.userId,
			displayName = member.displayName,
			role = member.role,
			connection = member.connection,
			activity = member.activity,
			ready = member.ready,
		})
	end
	return {
		inParty = true,
		partyId = party.partyId,
		leaderUserId = party.leaderUserId,
		privacy = party.privacy,
		cap = party.cap,
		activity = party.activity,
		revision = party.revision,
		isLeader = party.leaderUserId == player.UserId,
		members = members,
		inbound = inbound,
	}
end

function PartyService:_pushParty(party: Party)
	party.revision += 1
	self:_persist(party)
	for _, member in ipairs(party.members) do
		local player = Players:GetPlayerByUserId(member.userId)
		if player then
			self._update:FireClient(player, self:_snapshotFor(player))
		end
	end
end

function PartyService:Push(player: Player)
	self._update:FireClient(player, self:_snapshotFor(player))
end

function PartyService:_defaultPrivacy(player: Player): string
	local active = self._profiles:GetProfile(player)
	local value = active and active.data.settings and active.data.settings.partyPrivacyDefault
	if PartyLogic.isPrivacy(value) then
		return value
	end
	return PartyLogic.DEFAULT_PRIVACY
end

function PartyService:_addRecent(player: Player, otherUserId: number)
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return
	end
	if active.data.social == nil then
		active.data.social = { recentTeammateUserIds = {}, commendationsReceived = {} }
	end
	local list = active.data.social.recentTeammateUserIds
	local nextList = { otherUserId }
	for _, userId in ipairs(list) do
		if userId ~= otherUserId and #nextList < 8 then
			table.insert(nextList, userId)
		end
	end
	active.data.social.recentTeammateUserIds = nextList
	self._profiles:MarkDirty(player)
end

function PartyService:_consumeInvite(invite: Invite)
	invite.consumed = true
	local inbound = self._inbound[invite.toUserId]
	if inbound then
		local nextInbound = {}
		for _, inviteId in ipairs(inbound) do
			if inviteId ~= invite.inviteId then
				table.insert(nextInbound, inviteId)
			end
		end
		self._inbound[invite.toUserId] = nextInbound
	end
end

function PartyService:Create(player: Player): Result.Result<any>
	if not self._profiles:IsReady(player) then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	if self._byUser[player.UserId] then
		return Result.publicErr(Result.Codes.BUSY)
	end
	local activeParty = self._profiles:GetProfile(player)
	if activeParty then
		activeParty.data.progressFlags = activeParty.data.progressFlags or {}
		activeParty.data.progressFlags.party_joined = true
		self._profiles:MarkDirty(player)
	end
	local partyId = HttpService:GenerateGUID(false)
	local party: Party = {
		partyId = partyId,
		leaderUserId = player.UserId,
		privacy = self:_defaultPrivacy(player),
		cap = self:_cap(),
		revision = 0,
		activity = "Idle",
		members = {
			{
				userId = player.UserId,
				displayName = player.DisplayName,
				role = "Leader",
				connection = "Online",
				activity = "Idle",
				ready = false,
				joinedAt = os.time(),
			},
		},
	}
	self._parties[partyId] = party
	self._byUser[player.UserId] = partyId
	self:_pushParty(party)
	self:_toast(player, "Party created.")
	return Result.ok({ partyId = partyId })
end

function PartyService:_disband(party: Party, reason: string)
	for _, member in ipairs(party.members) do
		self:_forgetUser(member.userId)
		local player = Players:GetPlayerByUserId(member.userId)
		if player then
			self:_toast(player, reason)
			self._update:FireClient(player, self:_snapshotFor(player))
		end
	end
	self._store:Remove("party:" .. party.partyId)
	self._parties[party.partyId] = nil
end

function PartyService:Disband(player: Player): Result.Result<any>
	local party = self:GetParty(player)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if not PartyLogic.canControl(party.leaderUserId, player.UserId) then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	self:_disband(party, "Party disbanded.")
	return Result.ok({ disbanded = true })
end

function PartyService:_isFriend(player: Player, otherUserId: number): boolean
	local ok, result = pcall(function()
		return player:IsFriendsWithAsync(otherUserId)
	end)
	return ok and result == true
end

function PartyService:Invite(player: Player, targetUserId: number): Result.Result<any>
	if typeof(targetUserId) ~= "number" or targetUserId == player.UserId then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local party = self:GetParty(player)
	if party == nil then
		local created = self:Create(player)
		if not created.ok then
			return created
		end
		party = self:GetParty(player)
	end
	if party == nil then
		return Result.publicErr(Result.Codes.INTERNAL)
	end
	if not PartyLogic.canControl(party.leaderUserId, player.UserId) then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if PartyLogic.isFull(#party.members, party.cap) then
		return Result.publicErr(Result.Codes.PARTY_FULL)
	end
	if self:_findMember(party, targetUserId) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local now = os.clock()
	local lastInvite = self._inviteAt[player.UserId] or 0
	if now - lastInvite < Config.PARTY_INVITE_COOLDOWN_SECONDS then
		return Result.publicErr(Result.Codes.ON_COOLDOWN)
	end
	if party.privacy == "FriendsOnly" and not self:_isFriend(player, targetUserId) then
		self:_toast(player, "This party is friends-only.")
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local target = Players:GetPlayerByUserId(targetUserId)
	if target == nil or not self._profiles:IsReady(target) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if self._byUser[targetUserId] then
		self:_toast(player, "That player is already in a party.")
		return Result.publicErr(Result.Codes.BUSY)
	end
	local inviteId = HttpService:GenerateGUID(false)
	local invite: Invite = {
		inviteId = inviteId,
		fromUserId = player.UserId,
		toUserId = targetUserId,
		partyId = party.partyId,
		expiresAt = os.time() + Config.PARTY_INVITE_SECONDS,
		consumed = false,
	}
	self._inviteAt[player.UserId] = now
	self._invites[inviteId] = invite
	self._inbound[targetUserId] = self._inbound[targetUserId] or {}
	table.insert(self._inbound[targetUserId], inviteId)
	self:_toast(player, "Invite sent to " .. target.DisplayName .. ".")
	self:_toast(target, player.DisplayName .. " invited you to a party.")
	self:Push(target)
	task.delay(Config.PARTY_INVITE_SECONDS, function()
		local current = self._invites[inviteId]
		if current and current.consumed ~= true then
			self:_consumeInvite(current)
			local still = Players:GetPlayerByUserId(targetUserId)
			if still then
				self:_toast(still, "Party invite expired.")
				self:Push(still)
			end
		end
	end)
	return Result.ok({ inviteId = inviteId })
end

function PartyService:CancelInvite(player: Player, inviteId: string): Result.Result<any>
	local invite = self._invites[inviteId]
	if invite == nil or invite.fromUserId ~= player.UserId then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if not PartyLogic.canReplayInvite(invite, os.time()) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	self:_consumeInvite(invite)
	local target = Players:GetPlayerByUserId(invite.toUserId)
	if target then
		self:_toast(target, "Party invite cancelled.")
		self:Push(target)
	end
	return Result.ok({ cancelled = true })
end

function PartyService:_join(player: Player, party: Party): Result.Result<any>
	if self._byUser[player.UserId] then
		return Result.publicErr(Result.Codes.BUSY)
	end
	if PartyLogic.isFull(#party.members, party.cap) then
		return Result.publicErr(Result.Codes.PARTY_FULL)
	end
	table.insert(party.members, {
		userId = player.UserId,
		displayName = player.DisplayName,
		role = "Member",
		connection = "Online",
		activity = party.activity,
		ready = false,
		joinedAt = os.time(),
	})
	self._byUser[player.UserId] = party.partyId
	for _, member in ipairs(party.members) do
		if member.userId ~= player.UserId then
			local other = Players:GetPlayerByUserId(member.userId)
			if other then
				self:_addRecent(player, member.userId)
				self:_addRecent(other, player.UserId)
			end
		end
	end
	self:_pushParty(party)
	self:_toast(player, "Joined the party.")
	return Result.ok({ partyId = party.partyId })
end

function PartyService:Accept(player: Player, inviteId: string): Result.Result<any>
	local invite = self._invites[inviteId]
	if invite == nil or invite.toUserId ~= player.UserId then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if not PartyLogic.canReplayInvite(invite, os.time()) then
		self:_consumeInvite(invite)
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local party = self._parties[invite.partyId]
	if party == nil then
		self:_consumeInvite(invite)
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	self:_consumeInvite(invite)
	local joined = self:_join(player, party)
	if joined.ok then
		local leader = Players:GetPlayerByUserId(party.leaderUserId)
		if leader then
			self:_toast(leader, player.DisplayName .. " joined the party.")
		end
	end
	self:Push(player)
	return joined
end

function PartyService:Decline(player: Player, inviteId: string): Result.Result<any>
	local invite = self._invites[inviteId]
	if invite == nil or invite.toUserId ~= player.UserId then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if not PartyLogic.canReplayInvite(invite, os.time()) then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	self:_consumeInvite(invite)
	local fromPlayer = Players:GetPlayerByUserId(invite.fromUserId)
	if fromPlayer then
		self:_toast(fromPlayer, player.DisplayName .. " declined the party invite.")
	end
	self:Push(player)
	return Result.ok({ declined = true })
end

function PartyService:_removeMember(party: Party, userId: number, toastText: string?)
	local nextMembers = {}
	for _, member in ipairs(party.members) do
		if member.userId ~= userId then
			table.insert(nextMembers, member)
		end
	end
	party.members = nextMembers
	self:_forgetUser(userId)
	local leaving = Players:GetPlayerByUserId(userId)
	if leaving then
		if toastText then
			self:_toast(leaving, toastText)
		end
		self._update:FireClient(leaving, self:_snapshotFor(leaving))
	end
	if #party.members == 0 then
		self._store:Remove("party:" .. party.partyId)
		self._parties[party.partyId] = nil
		return
	end
	if party.leaderUserId == userId then
		local nextLeader = PartyLogic.nextLeader(party.members, userId)
		if nextLeader then
			party.leaderUserId = nextLeader
			for _, member in ipairs(party.members) do
				member.role = if member.userId == nextLeader then "Leader" else "Member"
			end
			local leaderPlayer = Players:GetPlayerByUserId(nextLeader)
			if leaderPlayer then
				self:_toast(leaderPlayer, "You are now the party leader.")
			end
		end
	end
	self:_pushParty(party)
end

function PartyService:Leave(player: Player): Result.Result<any>
	local party = self:GetParty(player)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	self:_removeMember(party, player.UserId, "You left the party.")
	return Result.ok({ left = true })
end

function PartyService:Kick(player: Player, targetUserId: number): Result.Result<any>
	local party = self:GetParty(player)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if not PartyLogic.canControl(party.leaderUserId, player.UserId) then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if targetUserId == player.UserId or self:_findMember(party, targetUserId) == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	self:_removeMember(party, targetUserId, "You were removed from the party.")
	return Result.ok({ kicked = true })
end

function PartyService:TransferLeader(player: Player, targetUserId: number): Result.Result<any>
	local party = self:GetParty(player)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if not PartyLogic.canControl(party.leaderUserId, player.UserId) then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local target = self:_findMember(party, targetUserId)
	if target == nil or targetUserId == player.UserId then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	party.leaderUserId = targetUserId
	for _, member in ipairs(party.members) do
		member.role = if member.userId == targetUserId then "Leader" else "Member"
	end
	self:_pushParty(party)
	local newLeader = Players:GetPlayerByUserId(targetUserId)
	if newLeader then
		self:_toast(newLeader, "You are now the party leader.")
	end
	return Result.ok({ leaderUserId = targetUserId })
end

function PartyService:SetPrivacy(player: Player, privacy: string): Result.Result<any>
	local party = self:GetParty(player)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if not PartyLogic.canControl(party.leaderUserId, player.UserId) then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if not PartyLogic.isPrivacy(privacy) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	party.privacy = privacy
	self:_pushParty(party)
	return Result.ok({ privacy = privacy })
end

function PartyService:SetReady(player: Player, ready: boolean): Result.Result<any>
	local party = self:GetParty(player)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local member = self:_findMember(party, player.UserId)
	if member == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	member.ready = ready == true
	self:_pushParty(party)
	return Result.ok({ ready = member.ready })
end

function PartyService:SetActivity(player: Player, activity: string)
	local party = self:GetParty(player)
	if party == nil then
		return
	end
	party.activity = activity
	for _, member in ipairs(party.members) do
		member.activity = activity
	end
	self:_pushParty(party)
end

function PartyService:RequestJoin(player: Player, leaderUserId: number): Result.Result<any>
	local target = Players:GetPlayerByUserId(leaderUserId)
	if target == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local party = self:GetParty(target)
	if party == nil then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local isFriend = self:_isFriend(player, party.leaderUserId)
	if not PartyLogic.privacyAllowsJoin(party.privacy, isFriend, false) then
		if party.privacy == "FriendsOnly" then
			self:_toast(player, "This party is friends-only.")
		else
			self:_toast(player, "This party is invite-only.")
		end
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	return self:_join(player, party)
end

function PartyService:PrepareHop(players: { Player })
	local seen = {}
	for _, player in ipairs(players) do
		local party = self:GetParty(player)
		if party and seen[party.partyId] ~= true then
			seen[party.partyId] = true
			party.activity = "Transitioning"
			self:_persist(party)
			self:_pushParty(party)
		end
	end
end

function PartyService:RestorePlayer(player: Player)
	if self._byUser[player.UserId] then
		local memberParty = self:GetParty(player)
		if memberParty then
			local member = self:_findMember(memberParty, player.UserId)
			if member then
				member.connection = "Online"
				member.disconnectedAt = nil
				member.displayName = player.DisplayName
			end
			if memberParty.activity == "Transitioning" then
				memberParty.activity = "Idle"
			end
			self:_pushParty(memberParty)
		end
		return
	end
	local pointer = self._store:Get("user:" .. tostring(player.UserId))
	if typeof(pointer) ~= "table" or typeof(pointer.partyId) ~= "string" then
		self:_trySeedRobloxParty(player)
		self:Push(player)
		return
	end
	local stored = self._store:Get("party:" .. pointer.partyId)
	if typeof(stored) ~= "table" or typeof(stored.members) ~= "table" then
		self:_forgetUser(player.UserId)
		self:Push(player)
		return
	end
	local hopRestore = stored.activity == "Transitioning"
		or stored.activity == "InDungeon"
		or stored.activity == "DungeonReady"
	if not hopRestore then
		-- Hub parties stay in this server's memory. MemoryStore is for hops/rejoins.
		self:_forgetUser(player.UserId)
		self:_trySeedRobloxParty(player)
		self:Push(player)
		return
	end
	local party = self._parties[pointer.partyId]
	if party == nil then
		party = stored :: Party
		self._parties[party.partyId] = party
	end
	local member = self:_findMember(party, player.UserId)
	if member == nil then
		self:_forgetUser(player.UserId)
		self:Push(player)
		return
	end
	if member.connection == "Disconnected" and PartyLogic.disconnectExpired(member.disconnectedAt, os.time(), Config.PARTY_DISCONNECT_SECONDS) then
		self:_removeMember(party, player.UserId, nil)
		self:Push(player)
		return
	end
	member.connection = "Online"
	member.disconnectedAt = nil
	member.displayName = player.DisplayName
	self._byUser[player.UserId] = party.partyId
	if party.activity == "Transitioning" then
		party.activity = "Idle"
	end
	self:_pushParty(party)
	self:_toast(player, "Party restored.")
end

function PartyService:_trySeedRobloxParty(player: Player)
	local robloxPartyId = player.PartyId
	if typeof(robloxPartyId) ~= "string" or robloxPartyId == "" then
		return
	end
	local others = SocialService:GetPlayersByPartyId(robloxPartyId)
	local candidate: Party? = nil
	for _, other in ipairs(others) do
		if other ~= player then
			candidate = self:GetParty(other)
			if candidate then
				break
			end
		end
	end
	if candidate and not PartyLogic.isFull(#candidate.members, candidate.cap) and self._byUser[player.UserId] == nil then
		self:_join(player, candidate)
		return
	end
	if self._byUser[player.UserId] == nil then
		self:Create(player)
		local party = self:GetParty(player)
		if party then
			for _, other in ipairs(others) do
				if other ~= player and self._byUser[other.UserId] == nil and not PartyLogic.isFull(#party.members, party.cap) then
					self:_join(other, party)
				end
			end
		end
	end
end

function PartyService:OnPlayerRemoving(player: Player)
	local party = self:GetParty(player)
	if party == nil then
		return
	end
	local member = self:_findMember(party, player.UserId)
	if member == nil then
		return
	end
	member.connection = "Disconnected"
	member.disconnectedAt = os.time()
	member.ready = false
	if party.leaderUserId == player.UserId then
		local onlineMembers = {}
		for _, row in ipairs(party.members) do
			if row.userId ~= player.UserId and row.connection == "Online" then
				table.insert(onlineMembers, row)
			end
		end
		local nextLeader = PartyLogic.nextLeader(if #onlineMembers > 0 then onlineMembers else party.members, player.UserId)
		if nextLeader then
			party.leaderUserId = nextLeader
			for _, row in ipairs(party.members) do
				row.role = if row.userId == nextLeader then "Leader" else "Member"
			end
			local leaderPlayer = Players:GetPlayerByUserId(nextLeader)
			if leaderPlayer then
				self:_toast(leaderPlayer, "You are now the party leader.")
			end
		end
	end
	self:_pushParty(party)
	task.delay(Config.PARTY_DISCONNECT_SECONDS, function()
		local current = self._parties[party.partyId]
		if current == nil then
			return
		end
		local still = self:_findMember(current, player.UserId)
		if still and still.connection == "Disconnected" and Players:GetPlayerByUserId(player.UserId) == nil then
			self:_removeMember(current, player.UserId, nil)
		end
	end)
end

local PARTY_ACTIONS = {
	Create = true,
	Disband = true,
	Invite = true,
	CancelInvite = true,
	Accept = true,
	Decline = true,
	Leave = true,
	Kick = true,
	TransferLeader = true,
	SetPrivacy = true,
	SetReady = true,
	RequestJoin = true,
}

function PartyService:_onAction(player: Player, payload: any)
	if not self._profiles:IsReady(player) then
		return
	end
	local admitted = self._gate:Admit(player, "PartyAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		local keys = Validate.maxKeys(p, 4)
		if not keys.ok then
			return keys
		end
		if typeof(p) ~= "table" or PARTY_ACTIONS[p.action] ~= true then
			return { ok = false, code = "INVALID_ACTION", reason = "invalid_action" }
		end
		return { ok = true }
	end)
	if not admitted.ok or typeof(payload) ~= "table" then
		return
	end
	local action = payload.action
	local result: Result.Result<any>
	if action == "Create" then
		result = self:Create(player)
	elseif action == "Disband" then
		result = self:Disband(player)
	elseif action == "Invite" then
		result = self:Invite(player, payload.targetUserId)
	elseif action == "CancelInvite" then
		result = self:CancelInvite(player, payload.inviteId)
	elseif action == "Accept" then
		result = self:Accept(player, payload.inviteId)
	elseif action == "Decline" then
		result = self:Decline(player, payload.inviteId)
	elseif action == "Leave" then
		result = self:Leave(player)
	elseif action == "Kick" then
		result = self:Kick(player, payload.targetUserId)
	elseif action == "TransferLeader" then
		result = self:TransferLeader(player, payload.targetUserId)
	elseif action == "SetPrivacy" then
		result = self:SetPrivacy(player, payload.privacy)
	elseif action == "SetReady" then
		result = self:SetReady(player, payload.ready == true)
	elseif action == "RequestJoin" then
		result = self:RequestJoin(player, payload.targetUserId)
	else
		return
	end
	if not result.ok then
		Logger.info(SCOPE, string.format("rejected action=%s user=%d code=%s", tostring(action), player.UserId, result.code))
		self:_toast(player, result.message or "Party action rejected.")
	end
	self:Push(player)
end

function PartyService:Start()
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)
	self._profiles:OnProfileReady(function(player, _active)
		self:RestorePlayer(player)
	end)
	Players.PlayerRemoving:Connect(function(player)
		self._inviteAt[player.UserId] = nil
		self:OnPlayerRemoving(player)
	end)
end

return PartyService
