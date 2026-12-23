--!strict
--[[
	Shared type aliases for Phase 2 core RPG systems.
	Aligned with docs/PLAYER_DATA_SCHEMA.md (durable subset + additive v1 fields).
]]

export type CurrencyWallet = {
	primary: number,
	specialized: { [string]: number },
}

export type SkillProgress = {
	level: number,
	xp: number,
}

export type ItemInstance = {
	instanceId: string,
	definitionId: string,
	quantity: number,
	acquiredAt: number,
	modifiers: { [string]: number }?,
	enhancementLevel: number?,
	enchantmentIds: { string }?,
	boundToUserId: number?,
	appearanceId: string?,
}

export type LoadoutSlotMap = { [string]: string? }

export type LoadoutSet = {
	name: string,
	equipment: LoadoutSlotMap,
}

export type QuestProgress = {
	status: string,
	currentStage: number,
	objectives: { [string]: number },
	acceptedAt: number,
}

export type PlayerProfileData = {
	schemaVersion: number,
	meta: {
		createdAt: number,
		updatedAt: number,
		lastSaveAt: number,
	},
	identity: {
		selectedTitleId: string?,
	},
	settings: {
		uiScale: number,
		reducedMotion: boolean,
		screenShakeEnabled: boolean,
		effectsQuality: string,
		musicVolume: number,
		sfxVolume: number,
		showQuestMarkers: boolean?,
		profileVisibility: string?,
		partyPrivacyDefault: string?,
	},
	wallet: CurrencyWallet,
	progression: {
		adventurerLevel: number,
		adventurerXP: number,
		skills: { [string]: SkillProgress },
		weaponMastery: { [string]: SkillProgress },
		specializationChoices: { [string]: string },
		specializationFreeSwitchUsed: boolean,
		knownRecipes: { [string]: boolean },
		milestones: { [string]: boolean },
		pityCounters: { [string]: number },
	},
	inventory: {
		items: { ItemInstance },
		equipment: { [string]: string? },
		activeWeaponSlot: string,
		loadouts: { LoadoutSet },
		activeLoadoutIndex: number,
		hotbar: { string? },
		activeHotbarIndex: number,
		favourites: { [string]: boolean },
		lockedItems: { [string]: boolean },
		bank: {
			items: { ItemInstance },
		}?,
	},
	marketplace: {
		pendingPrimary: number,
		pendingItems: { ItemInstance },
	}?,
	progressFlags: { [string]: any }?,

	quests: {
		active: { [string]: QuestProgress },
		completed: { [string]: boolean },
		abandoned: { [string]: QuestProgress }?,
		pinned: { string }?,
		rewarded: { [string]: boolean }?,
		dialogueFlags: { [string]: boolean }?,
		repeatCounts: { [string]: number }?,
		lastCompletedAt: { [string]: number }?,
	},
	relationships: { [string]: number }?,
	contracts: {
		active: { [string]: { progress: number, acceptedAt: number } },
		completedCounts: { [string]: number },
		lastCompletedAt: { [string]: number },
	},
	world: {
		discoveries: { [string]: boolean },
		unlockedCheckpoints: { [string]: boolean },
		unlockedShortcuts: { [string]: boolean },
		lastCheckpointId: string,
	},
	collections: { [string]: boolean },
	transmogUnlocks: { [string]: boolean },
	cosmetics: {
		owned: { [string]: boolean },
		equipped: { [string]: string? },
	},
	achievements: { [string]: boolean },
	social: {
		recentTeammateUserIds: { number },
		commendationsReceived: { [string]: number },
	}?,
}

export type ProfileLoadStatus = "Loading" | "Ready" | "Failed"

export type ProfileClientSnapshot = {
	status: ProfileLoadStatus,
	schemaVersion: number?,
	adventurerLevel: number?,
	adventurerXP: number?,
	adventurerXPToNext: number?,
	skills: { [string]: { level: number, xp: number, xpToNext: number } }?,
	weaponMastery: { [string]: { level: number, xp: number, xpToNext: number } }?,
	specializationChoices: { [string]: string }?,
	primaryCurrency: number?,
	activeWeaponSlot: string?,
	objectiveText: string?,
	message: string?,
	-- Legacy Phase 1 fields kept for HUD compatibility during transition.
	miningLevel: number?,
	miningXP: number?,
	miningXPToNext: number?,
}

export type SessionLockInfo = {
	sessionId: string,
	lockedAt: number,
	placeId: number,
	jobId: string,
}

export type ProfileEnvelope = {
	data: PlayerProfileData,
	sessionLock: SessionLockInfo?,
}

export type InventorySnapshot = {
	items: { ItemInstance },
	equipment: { [string]: string? },
	capacity: number,
	derivedStats: { [string]: number },
	activeWeaponSlot: string?,
	transmogUnlocks: { [string]: boolean }?,
	heldFocus: string?,
	activeWeaponName: string?,
	activeToolName: string?,
	hotbar: { string? }?,
	activeHotbarIndex: number?,
	hotbarLabels: { string? }?,
}

export type ProgressionNotify = {
	skillId: string?,
	skillLevel: number?,
	skillXP: number?,
	skillXPToNext: number?,
	adventurerLevel: number,
	adventurerXP: number,
	adventurerXPToNext: number,
	leveledUpSkill: boolean?,
	leveledUpAdventurer: boolean?,
	xpGained: number?,
	masteryCategory: string?,
	masteryLevel: number?,
	masteryXP: number?,
	milestoneId: string?,
	unlockIds: { string }?,
}

return {}
