# Player Data Schema — Version 1 Proposal

This is an implementation proposal, not production code. Confirm final field names and types in Luau before the first persistent save. Keep schemas versioned, compact and migration-tested. Store durable progress only; derive temporary and calculated state.

```lua
--!strict

type CurrencyWallet = {
    primary: number,
    specialized: {[string]: number},
}

type SkillProgress = {
    level: number,
    xp: number,
}

type ItemInstance = {
    instanceId: string,
    definitionId: string,
    quantity: number,
    modifiers: {[string]: number}?,
    enchantmentIds: {string}?,
    enhancementLevel: number?,
    boundToUserId: number?,
    acquiredAt: number,
}

type QuestProgress = {
    status: string,
    currentStage: number,
    objectives: {[string]: number},
    acceptedAt: number,
}

type PlayerProfile = {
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
        profileVisibility: string?, -- Public | Friends | Private
        partyPrivacyDefault: string?, -- Open | FriendsOnly | InviteOnly
    },
    social: {
        recentTeammateUserIds: {number},
        commendationsReceived: {[string]: number},
    },
    wallet: CurrencyWallet,
    progression: {
        adventurerLevel: number,
        adventurerXP: number,
        skills: {[string]: SkillProgress},
        weaponMastery: {[string]: SkillProgress},
        attributes: {[string]: number},
        specializationChoices: {[string]: string},
        specializationPoints: {[string]: number},
        milestones: {[string]: boolean},
    },
    inventory: {
        items: {ItemInstance},
        bank: {ItemInstance},
        equipment: {[string]: string?}, -- slot -> item instance ID
        favourites: {[string]: boolean},
        lockedItems: {[string]: boolean},
    },
    quests: {
        active: {[string]: QuestProgress},
        completed: {[string]: boolean},
        abandoned: {[string]: QuestProgress}?,
        pinned: {string}?,
        rewarded: {[string]: boolean}?,
        dialogueFlags: {[string]: boolean}?,
        repeatCounts: {[string]: number}?,
        lastCompletedAt: {[string]: number}?,
    },
    world: {
        discoveries: {[string]: boolean},
        unlockedTravelPoints: {[string]: boolean},
        permanentMilestones: {[string]: boolean},
        regionalReputation: {[string]: number},
    },
    collections: {[string]: boolean},
    cosmetics: {
        owned: {[string]: boolean},
        equipped: {[string]: string?},
    },
    relationships: {[string]: number},
}
```

## Data boundaries

**Persist:** durable levels/XP, owned item instances, currency balances, permanent unlocks, quest progress/completion, discoveries, cosmetics, settings, reputation and approved relationship values.

**Derive:** current stats from base values + equipment + temporary effects; item descriptions from registries; computed thresholds; current cooldowns; resource availability; temporary combat state; UI state and displayed summaries.

**Do not store:** client-provided values, live character transforms every frame, arbitrary Instance references, duplicated full item definitions, particles/animations, huge unbounded logs or ephemeral interaction state.

## Profile ownership and access

- One centralized `ProfileService` owns load/default/validation/migration/session lock/save/release.
- Other services use controlled profile APIs; no unrelated service talks directly to DataStores.
- Durable writes are validated and preferably go through a transaction or domain service.
- Client-visible profile snapshots contain only fields the client is allowed to see.

## Persistence requirements

- Use a schema version and tested migrations.
- Acquire a server-side session lock before granting persistent gameplay access.
- Use autosaves, important checkpoints, departure/shutdown saves and retry/backoff.
- Prevent overlapping writes and release locks on clean departure.
- If a profile cannot load after bounded retries, fail safely. Never create fresh defaults that could overwrite an existing inaccessible profile.
- Use separate development and production experiences/data stores.
- Keep idempotency/receipt data bounded; use dedicated durable state for transactions that require long-lived replay protection.

## Implementation order

Start with `schemaVersion`, metadata, identity/settings, wallet, core progression, simple inventory and equipment. Add quests/world/collections/cosmetics as their systems are implemented. Do not build a massive schema before there is working gameplay.

## Phase 1 implementation notes (2026-12-21)

- Runtime `SCHEMA_VERSION` remains **1** with additive field fill via `ProfileDefaults.ensureShape` / ProfileService migrate validate.
- Durable containers present in code: `quests`, `world.discoveries`, `collections`, `cosmetics`, `achievements`, `progression.specializationChoices`, `progression.milestones`.
- Phase 2 additive fields now in code: `weaponMastery`, `specializationFreeSwitchUsed`, `knownRecipes`, `pityCounters`, `inventory.loadouts` / `activeWeaponSlot` / `favourites` / `lockedItems`, `contracts`, `transmogUnlocks`, optional `ItemInstance` enhancement/enchant/modifier fields.
- Bank / attributes / inventory expansion still deferred.
- Inventory capacity is **Config.INVENTORY_CAPACITY** (20), not a per-profile field yet.
- Adventurer XP prototype rule: **25%** of skill XP awarded (`Config.ADVENTURER_XP_FROM_SKILL_RATIO`).
- Dev store: `FF_Dev_PlayerProfiles_v1` keys `User_{userId}`. Durable DataStore path is enabled on the development universe.
- Phase 3 additive world fields (`SCHEMA_VERSION` still 1): `world.unlockedCheckpoints`, `world.lastCheckpointId`, `world.unlockedShortcuts`. Discoveries remain `world.discoveries` plus `collections`.
