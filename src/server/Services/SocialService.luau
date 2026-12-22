--!strict
--[[
	Friends, curated inspect, privacy, signals, emotes, commendations, join-friend.
	Never returns wallet, inventory contents, or private account data.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local TeleportService = game:GetService("TeleportService")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Result = require(ReplicatedStorage.Shared.Result)
local SocialCatalog = require(ReplicatedStorage.Shared.definitions.SocialCatalog)
local Skills = require(ReplicatedStorage.Shared.definitions.Skills)
local Validate = require(ReplicatedStorage.Shared.utilities.Validate)
local TeleportHelper = require(script.Parent.TeleportHelper)

local SCOPE = "SocialService"

local SocialService = {}
SocialService.__index = SocialService

function SocialService.new(deps: {
	profileService: any,
	inventoryService: any,
	partyService: any,
	dungeonService: any?,
	remoteGate: any,
	actionRemote: RemoteEvent,
	updateRemote: RemoteEvent,
	feedbackRemote: RemoteEvent,
})
	local self = setmetatable({
		_profiles = deps.profileService,
		_inventory = deps.inventoryService,
		_party = deps.partyService,
		_dungeon = deps.dungeonService,
		_gate = deps.remoteGate,
		_action = deps.actionRemote,
		_update = deps.updateRemote,
		_feedback = deps.feedbackRemote,
		_signalAt = {} :: { [number]: number },
		_commendWindows = {} :: { [string]: { expiresAt: number, participants: { [number]: boolean } } },
		_commended = {} :: { [string]: boolean },
	}, SocialService)
	return self
end

function SocialService:SetDungeonService(dungeon: any)
	self._dungeon = dungeon
end

function SocialService:_toast(player: Player, message: string)
	self._feedback:FireClient(player, { message = message })
end

function SocialService:_isFriend(viewer: Player, otherUserId: number): boolean
	if viewer.UserId == otherUserId then
		return true
	end
	local ok, result = pcall(function()
		return viewer:IsFriendsWithAsync(otherUserId)
	end)
	return ok and result == true
end

function SocialService:_canViewProfile(viewer: Player, target: Player): boolean
	if viewer.UserId == target.UserId then
		return true
	end
	local active = self._profiles:GetProfile(target)
	local visibility = active and active.data.settings and active.data.settings.profileVisibility or "Public"
	if visibility == "Private" then
		return false
	end
	if visibility == "Friends" then
		return self:_isFriend(viewer, target.UserId)
	end
	return true
end

function SocialService:_publicCard(target: Player): { [string]: any }
	local active = self._profiles:GetProfile(target)
	if active == nil then
		return {
			userId = target.UserId,
			displayName = target.DisplayName,
			unavailable = true,
			reason = "ProfileUnavailable",
		}
	end
	local data = active.data
	local skills = {}
	for _, skillId in ipairs(Skills.IDS) do
		local row = data.progression.skills[skillId]
		skills[skillId] = if row then row.level else 1
	end
	local achievements = {}
	for id, unlocked in pairs(data.achievements or {}) do
		if unlocked == true then
			table.insert(achievements, id)
		end
	end
	table.sort(achievements)
	local collectionCount = 0
	for _, owned in pairs(data.collections or {}) do
		if owned == true then
			collectionCount += 1
		end
	end
	local appearance = {}
	if data.cosmetics and data.cosmetics.equipped then
		for slot, appearanceId in pairs(data.cosmetics.equipped) do
			if typeof(appearanceId) == "string" then
				appearance[slot] = appearanceId
			end
		end
	end
	if data.inventory and data.inventory.equipment then
		for slot, instanceId in pairs(data.inventory.equipment) do
			if typeof(instanceId) == "string" then
				appearance[slot] = instanceId
			end
		end
	end
	return {
		userId = target.UserId,
		displayName = target.DisplayName,
		adventurerLevel = data.progression.adventurerLevel,
		skills = skills,
		selectedTitleId = data.identity.selectedTitleId,
		achievements = achievements,
		collectionCount = collectionCount,
		appearance = appearance,
		newcomer = data.progression.adventurerLevel <= Config.NEWCOMER_ADVENTURER_LEVEL,
		commendationsReceived = if data.social then data.social.commendationsReceived else {},
	}
end

function SocialService:Inspect(viewer: Player, targetUserId: number): Result.Result<any>
	local target = Players:GetPlayerByUserId(targetUserId)
	if target == nil then
		return Result.ok({
			userId = targetUserId,
			unavailable = true,
			reason = "NotInServer",
		})
	end
	if not self:_canViewProfile(viewer, target) then
		return Result.ok({
			userId = target.UserId,
			displayName = target.DisplayName,
			restricted = true,
			reason = "Privacy",
		})
	end
	return Result.ok(self:_publicCard(target))
end

function SocialService:SetPrivacy(player: Player, visibility: string): Result.Result<any>
	if not SocialCatalog.isProfileVisibility(visibility) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local active = self._profiles:GetProfile(player)
	if active == nil then
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	active.data.settings.profileVisibility = visibility
	self._profiles:MarkDirty(player)
	return Result.ok({ profileVisibility = visibility })
end

function SocialService:RequestFriends(player: Player): Result.Result<any>
	local rows = {}
	local played = {}
	local playedOk, playedList = pcall(function()
		return player:GetFriendsWhoPlayedAsync()
	end)
	if playedOk and typeof(playedList) == "table" then
		for _, userId in ipairs(playedList) do
			played[userId] = true
		end
	end
	local ok, pages = pcall(function()
		return Players:GetFriendsAsync(player.UserId)
	end)
	if not ok or pages == nil then
		return Result.ok({
			state = "Unavailable",
			friends = {},
			message = "Friend list is unavailable right now.",
		})
	end
	local guard = 0
	while guard < 4 do
		guard += 1
		local pageOk, page = pcall(function()
			return pages:GetCurrentPage()
		end)
		if not pageOk or typeof(page) ~= "table" then
			break
		end
		for _, entry in ipairs(page) do
			local userId = entry.Id or entry.UserId
			if typeof(userId) == "number" then
				local inServer = Players:GetPlayerByUserId(userId) ~= nil
				table.insert(rows, {
					userId = userId,
					displayName = entry.DisplayName or entry.Username or "Friend",
					username = entry.Username,
					inServer = inServer,
					played = played[userId] == true,
					state = if inServer then "InServer" else "NotInExperience",
				})
			end
			if #rows >= 40 then
				break
			end
		end
		if pages.IsFinished or #rows >= 40 then
			break
		end
		local advanceOk = pcall(function()
			pages:AdvanceToNextPageAsync()
		end)
		if not advanceOk then
			break
		end
	end
	return Result.ok({
		state = "Ready",
		friends = rows,
	})
end

function SocialService:JoinFriend(player: Player, targetUserId: number): Result.Result<any>
	if typeof(targetUserId) ~= "number" or targetUserId == player.UserId then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if not self:_isFriend(player, targetUserId) then
		self:_toast(player, "You can only join Roblox friends.")
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	local target = Players:GetPlayerByUserId(targetUserId)
	if target then
		if self._dungeon and typeof(self._dungeon.CanAdmitFriendJoin) == "function" then
			if self._dungeon:CanAdmitFriendJoin(player, targetUserId) ~= true then
				self:_toast(player, "Reserved dungeon join is limited to the expedition roster.")
				return Result.ok({ unavailable = true, reason = "DungeonRoster" })
			end
		end
		self:_toast(player, target.DisplayName .. " is already in this server.")
		self._update:FireClient(player, {
			kind = "JoinWaypoint",
			userId = targetUserId,
			displayName = target.DisplayName,
		})
		return Result.ok({ sameServer = true, userId = targetUserId })
	end
	local lookupOk, currentInstance, _err, placeId, jobId = pcall(function()
		return TeleportService:GetPlayerPlaceInstanceAsync(targetUserId)
	end)
	if lookupOk and currentInstance == true then
		self:_toast(player, "That friend is already in this server.")
		return Result.ok({ sameServer = true, userId = targetUserId })
	end
	if not lookupOk or typeof(placeId) ~= "number" or typeof(jobId) ~= "string" or jobId == "" then
		self:_toast(player, "Friend location is unavailable or private.")
		return Result.ok({ unavailable = true, reason = "PrivateOrUnavailable" })
	end
	if placeId ~= game.PlaceId then
		self:_toast(player, "That friend is in a different place.")
		return Result.ok({ unavailable = true, reason = "OtherPlace" })
	end
	if self._dungeon and typeof(self._dungeon.CanAdmitFriendJoin) == "function" then
		if self._dungeon:CanAdmitFriendJoin(player, targetUserId) ~= true then
			self:_toast(player, "Reserved dungeon join is limited to the expedition roster.")
			return Result.ok({ unavailable = true, reason = "DungeonRoster" })
		end
	end
	if not self._profiles:PrepareForTeleport(player) then
		self:_toast(player, "Could not save before joining your friend.")
		return Result.publicErr(Result.Codes.NOT_READY)
	end
	local teleported = TeleportHelper.toServer(game.PlaceId, { player }, jobId, {
		ffJoinFriend = true,
	})
	if not teleported then
		self._profiles:RecoverAfterFailedTeleport(player)
		self:_toast(player, "Could not join that friend's server.")
		return Result.ok({ teleported = false })
	end
	return Result.ok({ teleported = true })
end

function SocialService:_filterPreset(player: Player, text: string): string?
	local ok, filtered = pcall(function()
		local result = TextService:FilterStringAsync(text, player.UserId)
		return result:GetNonChatStringForBroadcastAsync()
	end)
	if not ok or typeof(filtered) ~= "string" or filtered == "" then
		return nil
	end
	return filtered
end

function SocialService:SendSignal(player: Player, signalId: string): Result.Result<any>
	if not SocialCatalog.isSignal(signalId) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local now = os.clock()
	local last = self._signalAt[player.UserId] or 0
	if now - last < Config.PARTY_SIGNAL_COOLDOWN_SECONDS then
		return Result.publicErr(Result.Codes.ON_COOLDOWN)
	end
	local phrase = SocialCatalog.SIGNAL_BY_ID[signalId]
	local filtered = self:_filterPreset(player, phrase)
	if filtered == nil then
		return Result.publicErr(Result.Codes.INTERNAL)
	end
	self._signalAt[player.UserId] = now
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local payload = {
		kind = "Signal",
		fromUserId = player.UserId,
		fromName = player.DisplayName,
		signalId = signalId,
		text = filtered,
		preset = true,
	}
	for _, other in ipairs(Players:GetPlayers()) do
		local show = other == player
		if not show and root and root:IsA("BasePart") then
			local otherRoot = other.Character and other.Character:FindFirstChild("HumanoidRootPart")
			if otherRoot and otherRoot:IsA("BasePart") then
				show = (otherRoot.Position - root.Position).Magnitude <= Config.PARTY_SIGNAL_RANGE
			end
		end
		if show or (self._party and self._party:AreSameParty(player, other)) then
			self._update:FireClient(other, payload)
		end
	end
	return Result.ok({ sent = true })
end

function SocialService:PlayEmote(player: Player, emoteId: string): Result.Result<any>
	if not SocialCatalog.isEmote(emoteId) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local command = SocialCatalog.EMOTE_BY_ID[emoteId]
	self._update:FireClient(player, {
		kind = "PlayEmote",
		emoteId = emoteId,
		command = command,
	})
	return Result.ok({ emoteId = emoteId })
end

function SocialService:OpenCommendWindow(activityId: string, participants: { Player })
	local set = {}
	for _, player in ipairs(participants) do
		set[player.UserId] = true
	end
	self._commendWindows[activityId] = {
		expiresAt = os.clock() + Config.COMMEND_WINDOW_SECONDS,
		participants = set,
	}
	for _, player in ipairs(participants) do
		self._update:FireClient(player, {
			kind = "CommendWindow",
			activityId = activityId,
			seconds = Config.COMMEND_WINDOW_SECONDS,
		})
	end
end

function SocialService:Commend(player: Player, targetUserId: number, category: string, activityId: string): Result.Result<any>
	if not SocialCatalog.isCommend(category) then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	if typeof(activityId) ~= "string" or activityId == "" then
		return Result.publicErr(Result.Codes.INVALID_PAYLOAD)
	end
	local window = self._commendWindows[activityId]
	if window == nil or os.clock() > window.expiresAt then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	if window.participants[player.UserId] ~= true or window.participants[targetUserId] ~= true then
		return Result.publicErr(Result.Codes.UNAUTHORIZED)
	end
	if targetUserId == player.UserId then
		return Result.publicErr(Result.Codes.INVALID_TARGET)
	end
	local token = activityId .. ":" .. tostring(player.UserId) .. ":" .. tostring(targetUserId)
	if self._commended[token] then
		return Result.publicErr(Result.Codes.BUSY)
	end
	self._commended[token] = true
	local target = Players:GetPlayerByUserId(targetUserId)
	if target then
		local active = self._profiles:GetProfile(target)
		if active then
			if active.data.social == nil then
				active.data.social = { recentTeammateUserIds = {}, commendationsReceived = {} }
			end
			local counts = active.data.social.commendationsReceived
			counts[category] = (counts[category] or 0) + 1
			self._profiles:MarkDirty(target)
		end
		self:_toast(target, player.DisplayName .. " commended you: " .. category)
	end
	self:_toast(player, "Commendation sent.")
	return Result.ok({ commended = true })
end

local SOCIAL_ACTIONS = {
	InspectProfile = true,
	SetPrivacy = true,
	SendSignal = true,
	PlayEmote = true,
	Commend = true,
	JoinFriend = true,
	RequestFriends = true,
}

function SocialService:_onAction(player: Player, payload: any)
	if not self._profiles:IsReady(player) then
		return
	end
	local admitted = self._gate:Admit(player, "SocialAction", payload, function(p)
		local trust = Validate.rejectClientTrustedFields(p)
		if not trust.ok then
			return trust
		end
		local keys = Validate.maxKeys(p, 5)
		if not keys.ok then
			return keys
		end
		if typeof(p) ~= "table" or SOCIAL_ACTIONS[p.action] ~= true then
			return { ok = false, code = "INVALID_ACTION", reason = "invalid_action" }
		end
		return { ok = true }
	end)
	if not admitted.ok or typeof(payload) ~= "table" then
		return
	end
	local action = payload.action
	local result: Result.Result<any>
	if action == "InspectProfile" then
		result = self:Inspect(player, payload.targetUserId)
		if result.ok then
			self._update:FireClient(player, { kind = "Inspect", card = result.value })
		end
	elseif action == "SetPrivacy" then
		result = self:SetPrivacy(player, payload.visibility)
	elseif action == "SendSignal" then
		result = self:SendSignal(player, payload.signalId)
	elseif action == "PlayEmote" then
		result = self:PlayEmote(player, payload.emoteId)
	elseif action == "Commend" then
		result = self:Commend(player, payload.targetUserId, payload.category, payload.activityId)
	elseif action == "JoinFriend" then
		result = self:JoinFriend(player, payload.targetUserId)
	elseif action == "RequestFriends" then
		result = self:RequestFriends(player)
		if result.ok then
			self._update:FireClient(player, { kind = "Friends", data = result.value })
		end
	else
		return
	end
	if not result.ok then
		Logger.info(SCOPE, string.format("rejected action=%s user=%d code=%s", tostring(action), player.UserId, result.code))
		self:_toast(player, result.message or "Social action rejected.")
	end
end

function SocialService:Start()
	self._action.OnServerEvent:Connect(function(player: Player, payload: any)
		self:_onAction(player, payload)
	end)
	Players.PlayerRemoving:Connect(function(player)
		self._signalAt[player.UserId] = nil
	end)
end

return SocialService
