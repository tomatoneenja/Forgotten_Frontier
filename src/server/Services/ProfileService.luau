--!strict
--[[
	Centralized test profile load/save for the development place.
	Fail-closed: never overwrite an inaccessible existing profile with blanks.
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)
local Logger = require(ReplicatedStorage.Shared.Logger)
local Types = require(ReplicatedStorage.Shared.Types)
local ProgressionCurves = require(ReplicatedStorage.Shared.definitions.ProgressionCurves)
local Skills = require(ReplicatedStorage.Shared.definitions.Skills)
local ProfileDefaults = require(script.Parent.Parent.ProfileDefaults)

type PlayerProfileData = Types.PlayerProfileData
type ProfileEnvelope = Types.ProfileEnvelope
type ProfileClientSnapshot = Types.ProfileClientSnapshot
type SessionLockInfo = Types.SessionLockInfo
type ItemInstance = Types.ItemInstance

local SCOPE = "ProfileService"

export type ActiveProfile = {
	player: Player,
	data: PlayerProfileData,
	sessionId: string,
	dirty: boolean,
	loadFailed: boolean,
	objectiveText: string?,
}

local ProfileService = {}
ProfileService.__index = ProfileService

local function now(): number
	return os.time()
end

local function keyFor(userId: number): string
	return Config.PROFILE_KEY_PREFIX .. tostring(userId)
end

local function deepCopy<T>(value: T): T
	if typeof(value) ~= "table" then
		return value
	end
	local copy = {}
	for k, v in pairs(value :: any) do
		copy[k] = deepCopy(v)
	end
	return copy :: any
end

local function clampNumber(value: any, minValue: number, maxValue: number, fallback: number): number
	if typeof(value) ~= "number" or value ~= value then
		return fallback
	end
	return math.clamp(value, minValue, maxValue)
end

function ProfileService.new(profileStatusRemote: RemoteEvent)
	local self = setmetatable({
		_store = DataStoreService:GetDataStore(Config.PROFILE_DATASTORE_NAME),
		_profiles = {} :: { [number]: ActiveProfile },
		_statusRemote = profileStatusRemote,
		_autosaveConnection = nil :: RBXScriptConnection?,
		_readyCallbacks = {} :: { (Player, ActiveProfile) -> () },
	}, ProfileService)
	return self
end

function ProfileService:OnProfileReady(callback: (Player, ActiveProfile) -> ())
	table.insert(self._readyCallbacks, callback)
end

function ProfileService:_fireReady(player: Player, active: ActiveProfile)
	for _, callback in ipairs(self._readyCallbacks) do
		task.spawn(callback, player, active)
	end
end

function ProfileService:_validateAndClamp(data: PlayerProfileData): PlayerProfileData
	data = ProfileDefaults.ensureShape(data)

	data.wallet.primary = math.floor(clampNumber(data.wallet.primary, 0, 1_000_000_000, 0))
	for currencyId, amount in pairs(data.wallet.specialized) do
		if typeof(currencyId) ~= "string" or typeof(amount) ~= "number" then
			data.wallet.specialized[currencyId] = nil
		else
			data.wallet.specialized[currencyId] = math.floor(clampNumber(amount, 0, 1_000_000_000, 0))
		end
	end

	data.progression.adventurerLevel = ProgressionCurves.clampLevel(data.progression.adventurerLevel)
	data.progression.adventurerXP = ProgressionCurves.clampXP(data.progression.adventurerXP)

	for skillId, progress in pairs(data.progression.skills) do
		if not Skills.isValid(skillId) or typeof(progress) ~= "table" then
			data.progression.skills[skillId] = nil
		else
			progress.level = ProgressionCurves.clampLevel(progress.level)
			progress.xp = ProgressionCurves.clampXP(progress.xp)
		end
	end

	local cleanedItems: { ItemInstance } = {}
	local seenIds: { [string]: boolean } = {}
	for _, item in ipairs(data.inventory.items) do
		if typeof(item) == "table"
			and typeof(item.instanceId) == "string"
			and item.instanceId ~= ""
			and not seenIds[item.instanceId]
			and typeof(item.definitionId) == "string"
			and item.definitionId ~= ""
			and typeof(item.quantity) == "number"
			and item.quantity == item.quantity
			and item.quantity >= 1
		then
			seenIds[item.instanceId] = true
			local cleaned: ItemInstance = {
				instanceId = item.instanceId,
				definitionId = item.definitionId,
				quantity = math.floor(math.min(item.quantity, 1_000_000)),
				acquiredAt = clampNumber(item.acquiredAt, 0, 4_000_000_000, now()),
			}
			-- Preserve optional Phase 2 item fields (do not strip on save).
			if typeof(item.modifiers) == "table" then
				local mods: { [string]: number } = {}
				for k, v in pairs(item.modifiers) do
					if typeof(k) == "string" and typeof(v) == "number" and v == v then
						mods[k] = v
					end
				end
				cleaned.modifiers = mods
			end
			if typeof(item.enhancementLevel) == "number" and item.enhancementLevel == item.enhancementLevel then
				cleaned.enhancementLevel = math.floor(math.clamp(item.enhancementLevel, 0, 20))
			end
			if typeof(item.enchantmentIds) == "table" then
				local enchants: { string } = {}
				for _, eid in ipairs(item.enchantmentIds) do
					if typeof(eid) == "string" and eid ~= "" then
						table.insert(enchants, eid)
					end
				end
				cleaned.enchantmentIds = enchants
			end
			if typeof(item.boundToUserId) == "number" then
				cleaned.boundToUserId = math.floor(item.boundToUserId)
			end
			if typeof(item.appearanceId) == "string" and item.appearanceId ~= "" then
				cleaned.appearanceId = item.appearanceId
			end
			table.insert(cleanedItems, cleaned)
		end
	end
	-- Soft capacity clamp: drop overflow from end (corruption recovery).
	while #cleanedItems > Config.INVENTORY_CAPACITY do
		table.remove(cleanedItems)
	end
	data.inventory.items = cleanedItems

	local cleanedEquipment: { [string]: string? } = {}
	for slot, instanceId in pairs(data.inventory.equipment) do
		if typeof(slot) == "string" and (instanceId == nil or typeof(instanceId) == "string") then
			if instanceId == nil or instanceId == "" then
				cleanedEquipment[slot] = nil
			elseif seenIds[instanceId] then
				cleanedEquipment[slot] = instanceId
			end
		end
	end
	data.inventory.equipment = cleanedEquipment

	-- Clamp mastery
	for categoryId, progress in pairs(data.progression.weaponMastery) do
		if typeof(progress) ~= "table" then
			data.progression.weaponMastery[categoryId] = nil
		else
			progress.level = ProgressionCurves.clampLevel(progress.level)
			progress.xp = ProgressionCurves.clampXP(progress.xp)
		end
	end

	if typeof(data.progression.specializationFreeSwitchUsed) ~= "boolean" then
		data.progression.specializationFreeSwitchUsed = false
	end

	data.inventory.activeLoadoutIndex =
		math.floor(clampNumber(data.inventory.activeLoadoutIndex, 1, Config.LOADOUT_COUNT, 1))
	if data.inventory.activeWeaponSlot ~= "Weapon1" and data.inventory.activeWeaponSlot ~= "Weapon2" then
		data.inventory.activeWeaponSlot = "Weapon1"
	end

	data.settings.uiScale = clampNumber(data.settings.uiScale, 0.75, 1.5, 1)
	data.settings.musicVolume = clampNumber(data.settings.musicVolume, 0, 1, 0.8)
	data.settings.sfxVolume = clampNumber(data.settings.sfxVolume, 0, 1, 0.8)
	if typeof(data.settings.reducedMotion) ~= "boolean" then
		data.settings.reducedMotion = false
	end
	if typeof(data.settings.screenShakeEnabled) ~= "boolean" then
		data.settings.screenShakeEnabled = true
	end
	if data.settings.profileVisibility ~= "Public" and data.settings.profileVisibility ~= "Friends" and data.settings.profileVisibility ~= "Private" then
		data.settings.profileVisibility = "Public"
	end
	if data.settings.partyPrivacyDefault ~= "Open" and data.settings.partyPrivacyDefault ~= "FriendsOnly" and data.settings.partyPrivacyDefault ~= "InviteOnly" then
		data.settings.partyPrivacyDefault = "InviteOnly"
	end

	return data
end

function ProfileService:_buildSnapshot(active: ActiveProfile, status: Types.ProfileLoadStatus, message: string?): ProfileClientSnapshot
	local data = active.data
	local mining = data.progression.skills.Mining or { level = 1, xp = 0 }
	local skillsSnapshot: { [string]: { level: number, xp: number, xpToNext: number } } = {}
	for skillId, progress in pairs(data.progression.skills) do
		skillsSnapshot[skillId] = {
			level = progress.level,
			xp = progress.xp,
			xpToNext = ProgressionCurves.xpToNext(progress.level),
		}
	end
	local masterySnapshot: { [string]: { level: number, xp: number, xpToNext: number } } = {}
	for categoryId, progress in pairs(data.progression.weaponMastery) do
		masterySnapshot[categoryId] = {
			level = progress.level,
			xp = progress.xp,
			xpToNext = ProgressionCurves.xpToNext(progress.level),
		}
	end
	return {
		status = status,
		schemaVersion = data.schemaVersion,
		adventurerLevel = data.progression.adventurerLevel,
		adventurerXP = data.progression.adventurerXP,
		adventurerXPToNext = ProgressionCurves.xpToNext(data.progression.adventurerLevel),
		skills = skillsSnapshot,
		weaponMastery = masterySnapshot,
		specializationChoices = data.progression.specializationChoices,
		miningLevel = mining.level,
		miningXP = mining.xp,
		miningXPToNext = ProgressionCurves.xpToNext(mining.level),
		primaryCurrency = data.wallet.primary,
		activeWeaponSlot = data.inventory.activeWeaponSlot,
		objectiveText = active.objectiveText,
		message = message,
	}
end


function ProfileService:_pushStatus(player: Player, snapshot: ProfileClientSnapshot)
	self._statusRemote:FireClient(player, snapshot)
end

function ProfileService:PushReadySnapshot(player: Player, message: string?)
	local active = self._profiles[player.UserId]
	if active == nil or active.loadFailed then
		return
	end
	self:_pushStatus(player, self:_buildSnapshot(active, "Ready", message or "Profile ready"))
end

function ProfileService:SetObjectiveText(player: Player, text: string?)
	local active = self._profiles[player.UserId]
	if active == nil then
		return
	end
	active.objectiveText = text
	if not active.loadFailed then
		self:PushReadySnapshot(player, nil)
	end
end

function ProfileService:_migrate(data: PlayerProfileData): PlayerProfileData
	if data.schemaVersion == nil then
		error("Profile missing schemaVersion")
	end
	if data.schemaVersion > Config.SCHEMA_VERSION then
		error(
			string.format(
				"Profile schemaVersion %d is newer than supported %d",
				data.schemaVersion,
				Config.SCHEMA_VERSION
			)
		)
	end
	-- Additive v1 shape fill (no version bump). Future breaking migrations bump SCHEMA_VERSION.
	data = ProfileDefaults.ensureShape(data)
	data = self:_validateAndClamp(data)
	data.schemaVersion = Config.SCHEMA_VERSION
	return data
end

function ProfileService:_validateEnvelope(raw: any): ProfileEnvelope?
	if typeof(raw) ~= "table" then
		return nil
	end
	local data = raw.data
	if typeof(data) ~= "table" or typeof(data.schemaVersion) ~= "number" then
		if typeof(raw.schemaVersion) == "number" then
			return {
				data = raw :: PlayerProfileData,
				sessionLock = raw.sessionLock,
			}
		end
		return nil
	end
	return raw :: ProfileEnvelope
end

function ProfileService:_acquire(player: Player): (ActiveProfile?, string?)
	local userId = player.UserId
	local sessionId = string.format("%d-%d-%s", userId, now(), tostring(math.random(100000, 999999)))
	local key = keyFor(userId)
	local lastError: string? = nil

	for attempt = 1, Config.PROFILE_LOAD_RETRIES do
		lastError = nil
		local started = os.clock()
		local ok, resultOrErr = pcall(function()
			return self._store:UpdateAsync(key, function(previous: any, _keyInfo: DataStoreKeyInfo?): (any, { number }?, any?)
				local envelope = self:_validateEnvelope(previous)
				local lock = if envelope then envelope.sessionLock else nil
				local lockedByOther = lock
					and lock.sessionId ~= nil
					and lock.sessionId ~= ""
					and (now() - (lock.lockedAt or 0)) < Config.PROFILE_SESSION_LOCK_SECONDS
					and lock.jobId ~= game.JobId

				if lockedByOther then
					lastError = "SessionLocked"
					return nil
				end

				local data: PlayerProfileData
				if envelope == nil then
					if previous ~= nil then
						lastError = "CorruptProfile"
						return nil
					end
					data = self:_validateAndClamp(ProfileDefaults.create(now()))
				else
					local migratedOk, migratedOrErr = pcall(function()
						return self:_migrate(deepCopy(envelope.data))
					end)
					if not migratedOk then
						lastError = "MigrationFailed:" .. tostring(migratedOrErr)
						return nil
					end
					data = migratedOrErr
				end

				data.meta.updatedAt = now()
				local newLock: SessionLockInfo = {
					sessionId = sessionId,
					lockedAt = now(),
					placeId = game.PlaceId,
					jobId = game.JobId,
				}
				local newEnvelope: ProfileEnvelope = {
					data = data,
					sessionLock = newLock,
				}
				return newEnvelope, { userId }, nil
			end)
		end)
		local elapsedMs = math.floor((os.clock() - started) * 1000)

		if lastError == "SessionLocked" or lastError == "CorruptProfile" or (lastError and string.find(lastError, "MigrationFailed", 1, true) == 1) then
			Logger.warn(SCOPE, string.format("Load abort user=%d code=%s latencyMs=%d", userId, tostring(lastError), elapsedMs))
			return nil, lastError
		end

		if ok and resultOrErr ~= nil then
			local envelope = self:_validateEnvelope(resultOrErr)
			if envelope then
				Logger.info(SCOPE, string.format("Load ok user=%d attempt=%d latencyMs=%d", userId, attempt, elapsedMs))
				local active: ActiveProfile = {
					player = player,
					data = envelope.data,
					sessionId = sessionId,
					dirty = false,
					loadFailed = false,
					objectiveText = nil,
				}
				return active, nil
			end
			lastError = "UnexpectedStoreShape"
		else
			lastError = if ok then "EmptyUpdate" else tostring(resultOrErr)
			Logger.warn(SCOPE, string.format("Load fail user=%d attempt=%d latencyMs=%d err=%s", userId, attempt, elapsedMs, tostring(lastError)))
			task.wait(Config.PROFILE_LOAD_RETRY_DELAY_SECONDS * attempt)
		end
	end

	return nil, lastError or "LoadFailed"
end

function ProfileService:_releaseLock(player: Player, active: ActiveProfile)
	local key = keyFor(player.UserId)
	local ok, err = pcall(function()
		self._store:UpdateAsync(key, function(previous: any): (any, { number }?, any?)
			local envelope = self:_validateEnvelope(previous)
			if envelope == nil then
				return previous, { player.UserId }, nil
			end
			if envelope.sessionLock and envelope.sessionLock.sessionId ~= active.sessionId then
				return previous, { player.UserId }, nil
			end
			active.data.meta.updatedAt = now()
			active.data.meta.lastSaveAt = now()
			local released: ProfileEnvelope = {
				data = active.data,
				sessionLock = nil,
			}
			return released, { player.UserId }, nil
		end)
	end)
	if not ok then
		Logger.error(SCOPE, "Failed to release lock for " .. tostring(player.UserId) .. ": " .. tostring(err))
	end
end

function ProfileService:GetProfile(player: Player): ActiveProfile?
	return self._profiles[player.UserId]
end

function ProfileService:IsReady(player: Player): boolean
	local active = self._profiles[player.UserId]
	return active ~= nil and not active.loadFailed
end

function ProfileService:MarkDirty(player: Player)
	local active = self._profiles[player.UserId]
	if active and not active.loadFailed then
		active.dirty = true
		active.data.meta.updatedAt = now()
	end
end

function ProfileService:_saveOnce(player: Player, active: ActiveProfile, reason: string): boolean
	local key = keyFor(player.UserId)
	local started = os.clock()
	local ok, err = pcall(function()
		self._store:UpdateAsync(key, function(previous: any): (any, { number }?, any?)
			local envelope = self:_validateEnvelope(previous)
			if envelope == nil then
				error("Refusing to save over missing/corrupt envelope")
			end
			if envelope.sessionLock and envelope.sessionLock.sessionId ~= active.sessionId then
				error("Session lock mismatch on save")
			end
			active.data = self:_validateAndClamp(active.data)
			active.data.meta.updatedAt = now()
			active.data.meta.lastSaveAt = now()
			local nextEnvelope: ProfileEnvelope = {
				data = active.data,
				sessionLock = envelope.sessionLock,
			}
			return nextEnvelope, { player.UserId }, nil
		end)
	end)
	local elapsedMs = math.floor((os.clock() - started) * 1000)
	if not ok then
		Logger.error(SCOPE, string.format("Save fail reason=%s user=%d latencyMs=%d err=%s", reason, player.UserId, elapsedMs, tostring(err)))
		return false
	end
	active.dirty = false
	Logger.info(SCOPE, string.format("Save ok reason=%s user=%d latencyMs=%d", reason, player.UserId, elapsedMs))
	return true
end

function ProfileService:Save(player: Player, reason: string): boolean
	local active = self._profiles[player.UserId]
	if active == nil or active.loadFailed then
		return false
	end
	if active.sessionId == "studio-ephemeral" then
		-- Ephemeral Studio profiles stay in memory only.
		active.dirty = false
		return true
	end

	for attempt = 1, Config.PROFILE_SAVE_RETRIES do
		if self:_saveOnce(player, active, reason) then
			return true
		end
		task.wait(Config.PROFILE_SAVE_RETRY_DELAY_SECONDS * attempt)
	end
	return false
end

function ProfileService:SaveCheckpoint(player: Player, reason: string): boolean
	self:MarkDirty(player)
	return self:Save(player, "Checkpoint:" .. reason)
end

-- Save durable state and release the session lock before a reserved-server teleport.
function ProfileService:PrepareForTeleport(player: Player): boolean
	local active = self._profiles[player.UserId]
	if active == nil or active.loadFailed then
		return false
	end
	if active.sessionId == "studio-ephemeral" then
		return true
	end
	local saved = self:Save(player, "PreTeleport")
	if not saved then
		return false
	end
	self:_releaseLock(player, active)
	return true
end

-- Re-acquire the session lock if a reserved teleport failed after PrepareForTeleport.
function ProfileService:RecoverAfterFailedTeleport(player: Player): boolean
	if player.Parent == nil then
		return false
	end
	local active = self._profiles[player.UserId]
	if active and not active.loadFailed and active.sessionId == "studio-ephemeral" then
		return true
	end
	if active and not active.loadFailed then
		-- Lock was released; drop the stale in-memory handle and reload from the store.
		self._profiles[player.UserId] = nil
	end
	self:OnPlayerAdded(player)
	return self:IsReady(player)
end

function ProfileService:OnPlayerAdded(player: Player)
	self:_pushStatus(player, {
		status = "Loading",
		message = "Loading profile…",
	})

	if RunService:IsStudio() then
		local studioOk, studioErr = pcall(function()
			self._store:GetAsync(keyFor(player.UserId))
		end)
		if not studioOk then
			Logger.warn(SCOPE, "DataStore unavailable in Studio; using ephemeral test profile: " .. tostring(studioErr))
			local data = self:_validateAndClamp(ProfileDefaults.create(now()))
			local active: ActiveProfile = {
				player = player,
				data = data,
				sessionId = "studio-ephemeral",
				dirty = false,
				loadFailed = false,
				objectiveText = nil,
			}
			self._profiles[player.UserId] = active
			self:_pushStatus(player, self:_buildSnapshot(active, "Ready", "Studio ephemeral profile (DataStore offline)"))
			self:_fireReady(player, active)
			return
		end
	end

	local active, err = self:_acquire(player)
	if active == nil then
		Logger.error(SCOPE, string.format("Profile load failed for %d: %s", player.UserId, tostring(err)))
		self._profiles[player.UserId] = {
			player = player,
			data = ProfileDefaults.create(now()),
			sessionId = "",
			dirty = false,
			loadFailed = true,
			objectiveText = nil,
		}
		self:_pushStatus(player, {
			status = "Failed",
			message = "Could not load your data safely. Please rejoin. Progress was not overwritten.",
		})
		return
	end

	self._profiles[player.UserId] = active
	self:_pushStatus(player, self:_buildSnapshot(active, "Ready", "Profile ready"))
	Logger.info(SCOPE, "Profile ready for " .. tostring(player.UserId))
	self:_fireReady(player, active)
end

function ProfileService:OnPlayerRemoving(player: Player)
	local active = self._profiles[player.UserId]
	if active == nil then
		return
	end
	if not active.loadFailed and active.sessionId ~= "studio-ephemeral" then
		self:Save(player, "PlayerRemoving")
		self:_releaseLock(player, active)
	end
	self._profiles[player.UserId] = nil
end

function ProfileService:StartAutosave()
	task.spawn(function()
		while true do
			task.wait(Config.PROFILE_AUTOSAVE_SECONDS)
			for _, player in ipairs(Players:GetPlayers()) do
				local active = self._profiles[player.UserId]
				if active and active.dirty and not active.loadFailed and active.sessionId ~= "studio-ephemeral" then
					self:Save(player, "Autosave")
				end
			end
		end
	end)
end

function ProfileService:BindToClose()
	game:BindToClose(function()
		for _, player in ipairs(Players:GetPlayers()) do
			local active = self._profiles[player.UserId]
			if active and not active.loadFailed and active.sessionId ~= "studio-ephemeral" then
				self:Save(player, "BindToClose")
				self:_releaseLock(player, active)
			end
		end
	end)
end

return ProfileService
