--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local Skills = require(ReplicatedStorage.Shared.definitions.Skills)
local WeaponCategories = require(ReplicatedStorage.Shared.definitions.WeaponCategories)
local EquipmentSlots = require(ReplicatedStorage.Shared.definitions.EquipmentSlots)

type PlayerProfileData = Types.PlayerProfileData
type SkillProgress = Types.SkillProgress

local ProfileDefaults = {}

local function emptySkills(): { [string]: SkillProgress }
	local skills: { [string]: SkillProgress } = {}
	for _, skillId in ipairs(Skills.IDS) do
		skills[skillId] = { level = 1, xp = 0 }
	end
	return skills
end

local function emptyMastery(): { [string]: SkillProgress }
	local mastery: { [string]: SkillProgress } = {}
	for _, categoryId in ipairs(WeaponCategories.IDS) do
		mastery[categoryId] = { level = 1, xp = 0 }
	end
	return mastery
end

local function emptyLoadouts(): { Types.LoadoutSet }
	local sets = {}
	for i = 1, Config.LOADOUT_COUNT do
		table.insert(sets, {
			name = "Loadout " .. tostring(i),
			equipment = {},
		})
	end
	return sets
end

local function emptyHotbar(): { string? }
	local slots: { string? } = {}
	for i = 1, Config.HOTBAR_SIZE do
		slots[i] = nil
	end
	return slots
end


function ProfileDefaults.create(now: number): PlayerProfileData
	return {
		schemaVersion = Config.SCHEMA_VERSION,
		meta = {
			createdAt = now,
			updatedAt = now,
			lastSaveAt = 0,
		},
		identity = {
			selectedTitleId = nil,
		},
		settings = {
			uiScale = 1,
			reducedMotion = false,
			screenShakeEnabled = true,
			effectsQuality = "High",
			musicVolume = 0.8,
			sfxVolume = 0.8,
			showQuestMarkers = true,
			profileVisibility = "Public",
			partyPrivacyDefault = "InviteOnly",
		},
		wallet = {
			primary = 0,
			specialized = {},
		},
		progression = {
			adventurerLevel = 1,
			adventurerXP = 0,
			skills = emptySkills(),
			weaponMastery = emptyMastery(),
			specializationChoices = {},
			specializationFreeSwitchUsed = false,
			knownRecipes = {
				recipe_smelt_copper = true,
				recipe_copper_bracelet = true,
			},
			milestones = {},
			pityCounters = {},
		},
		inventory = {
			items = {},
			equipment = {},
			activeWeaponSlot = EquipmentSlots.Weapon1,
			loadouts = emptyLoadouts(),
			activeLoadoutIndex = 1,
			hotbar = emptyHotbar(),
			activeHotbarIndex = 1,
			favourites = {},
			lockedItems = {},
			bank = {
				items = {},
			},
		},
		marketplace = {
			pendingPrimary = 0,
			pendingItems = {},
		},
		progressFlags = {},

		quests = {
			active = {},
			completed = {},
			abandoned = {},
			pinned = {},
			rewarded = {},
			dialogueFlags = {},
			repeatCounts = {},
			lastCompletedAt = {},
		},
		relationships = {},
		contracts = {
			active = {},
			completedCounts = {},
			lastCompletedAt = {},
		},
		world = {
			discoveries = {},
			unlockedCheckpoints = {
				checkpoint_hub = true,
			},
			unlockedShortcuts = {},
			lastCheckpointId = "checkpoint_hub",
		},
		collections = {},
		transmogUnlocks = {},
		cosmetics = {
			owned = {},
			equipped = {},
		},
		achievements = {},
		social = {
			recentTeammateUserIds = {},
			commendationsReceived = {},
		},
	}
end

--[[
	Fill missing additive v1 fields on older ephemeral / stored profiles.
	Does not bump schemaVersion; keeps SCHEMA_VERSION = 1.
]]
function ProfileDefaults.ensureShape(data: PlayerProfileData): PlayerProfileData
	if data.progression.specializationChoices == nil then
		data.progression.specializationChoices = {}
	end
	if data.progression.milestones == nil then
		data.progression.milestones = {}
	end
	if data.progression.weaponMastery == nil then
		data.progression.weaponMastery = emptyMastery()
	else
		for _, categoryId in ipairs(WeaponCategories.IDS) do
			if data.progression.weaponMastery[categoryId] == nil then
				data.progression.weaponMastery[categoryId] = { level = 1, xp = 0 }
			end
		end
	end
	if data.progression.specializationFreeSwitchUsed == nil then
		data.progression.specializationFreeSwitchUsed = false
	end
	if data.progression.knownRecipes == nil then
		data.progression.knownRecipes = {
			recipe_smelt_copper = true,
			recipe_copper_bracelet = true,
		}
	end
	if data.progression.pityCounters == nil then
		data.progression.pityCounters = {}
	end
	if data.progression.skills == nil then
		data.progression.skills = emptySkills()
	else
		for _, skillId in ipairs(Skills.IDS) do
			if data.progression.skills[skillId] == nil then
				data.progression.skills[skillId] = { level = 1, xp = 0 }
			end
		end
	end
	if data.quests == nil then
		data.quests = {
			active = {},
			completed = {},
			abandoned = {},
			pinned = {},
			rewarded = {},
			dialogueFlags = {},
			repeatCounts = {},
			lastCompletedAt = {},
		}
	else
		if data.quests.active == nil then
			data.quests.active = {}
		end
		if data.quests.completed == nil then
			data.quests.completed = {}
		end
		if data.quests.abandoned == nil then
			data.quests.abandoned = {}
		end
		if data.quests.pinned == nil then
			data.quests.pinned = {}
		end
		if data.quests.rewarded == nil then
			data.quests.rewarded = {}
		end
		if data.quests.dialogueFlags == nil then
			data.quests.dialogueFlags = {}
		end
		if data.quests.repeatCounts == nil then
			data.quests.repeatCounts = {}
		end
		if data.quests.lastCompletedAt == nil then
			data.quests.lastCompletedAt = {}
		end
	end
	if data.relationships == nil then
		data.relationships = {}
	end
	if data.settings and data.settings.showQuestMarkers == nil then
		data.settings.showQuestMarkers = true
	end
	if data.settings and data.settings.profileVisibility == nil then
		data.settings.profileVisibility = "Public"
	end
	if data.settings and data.settings.partyPrivacyDefault == nil then
		data.settings.partyPrivacyDefault = "InviteOnly"
	end
	if data.social == nil then
		data.social = {
			recentTeammateUserIds = {},
			commendationsReceived = {},
		}
	else
		if data.social.recentTeammateUserIds == nil then
			data.social.recentTeammateUserIds = {}
		end
		if data.social.commendationsReceived == nil then
			data.social.commendationsReceived = {}
		end
	end
	if data.contracts == nil then
		data.contracts = { active = {}, completedCounts = {}, lastCompletedAt = {} }
	else
		if data.contracts.active == nil then
			data.contracts.active = {}
		end
		if data.contracts.completedCounts == nil then
			data.contracts.completedCounts = {}
		end
		if data.contracts.lastCompletedAt == nil then
			data.contracts.lastCompletedAt = {}
		end
	end
	if data.world == nil then
		data.world = {
			discoveries = {},
			unlockedCheckpoints = { checkpoint_hub = true },
			unlockedShortcuts = {},
			lastCheckpointId = "checkpoint_hub",
		}
	else
		if data.world.discoveries == nil then
			data.world.discoveries = {}
		end
		if data.world.unlockedCheckpoints == nil then
			data.world.unlockedCheckpoints = { checkpoint_hub = true }
		else
			data.world.unlockedCheckpoints.checkpoint_hub = true
		end
		if data.world.unlockedShortcuts == nil then
			data.world.unlockedShortcuts = {}
		end
		if typeof(data.world.lastCheckpointId) ~= "string" or data.world.lastCheckpointId == "" then
			data.world.lastCheckpointId = "checkpoint_hub"
		end
	end
	if data.collections == nil then
		data.collections = {}
	end
	if data.transmogUnlocks == nil then
		data.transmogUnlocks = {}
	end
	if data.cosmetics == nil then
		data.cosmetics = { owned = {}, equipped = {} }
	else
		if data.cosmetics.owned == nil then
			data.cosmetics.owned = {}
		end
		if data.cosmetics.equipped == nil then
			data.cosmetics.equipped = {}
		end
	end
	if data.achievements == nil then
		data.achievements = {}
	end
	if data.inventory == nil then
		data.inventory = {
			items = {},
			equipment = {},
			activeWeaponSlot = EquipmentSlots.Weapon1,
			loadouts = emptyLoadouts(),
			activeLoadoutIndex = 1,
			hotbar = emptyHotbar(),
			activeHotbarIndex = 1,
			favourites = {},
			lockedItems = {},
			bank = { items = {} },
		}
	else
		if data.inventory.items == nil then
			data.inventory.items = {}
		end
		if data.inventory.equipment == nil then
			data.inventory.equipment = {}
		end
		if data.inventory.activeWeaponSlot == nil then
			data.inventory.activeWeaponSlot = EquipmentSlots.Weapon1
		end
		if data.inventory.loadouts == nil then
			data.inventory.loadouts = emptyLoadouts()
		end
		if data.inventory.activeLoadoutIndex == nil then
			data.inventory.activeLoadoutIndex = 1
		end
		do
			-- Never pad with table.insert(nil): Luau `#` ignores nils and loops forever.
			local prev = data.inventory.hotbar
			local nextHotbar = emptyHotbar()
			if typeof(prev) == "table" then
				for i = 1, Config.HOTBAR_SIZE do
					local v = prev[i]
					if typeof(v) == "string" then
						nextHotbar[i] = v
					end
				end
			end
			data.inventory.hotbar = nextHotbar
		end
		if data.inventory.activeHotbarIndex == nil then
			data.inventory.activeHotbarIndex = 1
		else
			data.inventory.activeHotbarIndex = math.clamp(math.floor(data.inventory.activeHotbarIndex), 1, Config.HOTBAR_SIZE)
		end

		if data.inventory.favourites == nil then
			data.inventory.favourites = {}
		end
		if data.inventory.bank == nil then
			data.inventory.bank = { items = {} }
		elseif data.inventory.bank.items == nil then
			data.inventory.bank.items = {}
		end
		if data.marketplace == nil then
			data.marketplace = { pendingPrimary = 0, pendingItems = {} }
		else
			if data.marketplace.pendingPrimary == nil then
				data.marketplace.pendingPrimary = 0
			end
			if data.marketplace.pendingItems == nil then
				data.marketplace.pendingItems = {}
			end
		end
		if data.progressFlags == nil then
			data.progressFlags = {}
		end
		-- Returning dungeon clears already received guardian core from older completion grants.
		if (data.progressFlags.dungeon_clears or 0) >= 1 then
			data.progressFlags.first_clear_loot_boss_bound_warden = true
		end
		if data.inventory.lockedItems == nil then
			data.inventory.lockedItems = {}
		end
	end

	if data.inventory and data.inventory.bank == nil then
		data.inventory.bank = { items = {} }
	end
	if data.marketplace == nil then
		data.marketplace = { pendingPrimary = 0, pendingItems = {} }
	end
	if data.progressFlags == nil then
		data.progressFlags = {}
	end
	if (data.progressFlags.dungeon_clears or 0) >= 1 then
		data.progressFlags.first_clear_loot_boss_bound_warden = true
	end
	if data.wallet == nil then
		data.wallet = { primary = 0, specialized = {} }
	elseif data.wallet.specialized == nil then
		data.wallet.specialized = {}
	end
	return data
end

return ProfileDefaults
