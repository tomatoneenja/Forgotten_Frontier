--!strict
--[[
	Central runtime configuration. Keep secrets and server-only values out of Shared.
]]

local Config = {}

Config.GAME_NAME = "Forgotten Frontier"
Config.SCHEMA_VERSION = 1

-- Place identity (development). Production place IDs must be set explicitly later.
Config.DEV_PLACE_ID = 105526720975275
Config.DEV_UNIVERSE_ID = 10792352391

-- Flip only for a real production experience. Keeps debug tools and FF_Dev_* stores off.
Config.IS_PRODUCTION = false

-- Development DataStore name. Never point this at a production store.
Config.PROFILE_DATASTORE_NAME = "FF_Dev_PlayerProfiles_v1"
Config.PROFILE_KEY_PREFIX = "User_"

Config.PROFILE_LOAD_RETRIES = 3
Config.PROFILE_LOAD_RETRY_DELAY_SECONDS = 1.5
Config.PROFILE_AUTOSAVE_SECONDS = 60
Config.PROFILE_SESSION_LOCK_SECONDS = 1800
Config.PROFILE_SAVE_RETRIES = 3
Config.PROFILE_SAVE_RETRY_DELAY_SECONDS = 1.0

-- Remote admission defaults (per player per action).
Config.REMOTE_RATE_MAX_TOKENS = 8
Config.REMOTE_RATE_REFILL_PER_SECOND = 4

-- Inventory / progression prototype defaults (balance TBD).
Config.INVENTORY_CAPACITY = 20
Config.BANK_CAPACITY = 80 -- proposed personal storage slots
Config.MARKETPLACE_DATASTORE_NAME = "FF_Dev_Marketplace_v1"
Config.MARKETPLACE_LISTING_FEE = 5 -- proposed
Config.MARKETPLACE_SALE_FEE_BPS = 500 -- proposed 5%
Config.MARKETPLACE_DURATION_SECONDS = 172800 -- proposed 48h
Config.MARKETPLACE_MAX_LISTINGS = 12 -- proposed
Config.MARKETPLACE_MIN_PRICE = 1
Config.MARKETPLACE_MAX_PRICE = 1000000
Config.TRADE_TIMEOUT_SECONDS = 60
Config.TRADE_RANGE = 24
Config.MAX_LEVEL = 50
Config.ADVENTURER_XP_FROM_SKILL_RATIO = 0.25
Config.CRAFT_BATCH_MAX = 10
Config.INTERACTION_DEFAULT_RANGE = 12
Config.PINNED_QUEST_LIMIT = 3
Config.MINING_HIT_COOLDOWN_SECONDS = 0.55
Config.MINING_REQUIRE_HELD_TOOL = true

-- Phase 2 combat / progression (TEMPORARY balance).
Config.LOADOUT_COUNT = 3
Config.HOTBAR_SIZE = 6
Config.SPECIALIZATION_RESPEC_COST = 250 -- TEMPORARY primary currency

Config.PLAYER_MAX_HEALTH = 100
Config.PLAYER_RESPAWN_SECONDS = 4
Config.PLAYER_INVULN_SECONDS = 2.5
Config.COMBAT_HIT_COOLDOWN_FLOOR = 0.35
-- Player can land hits a bit farther than listed weapon range; enemies use tighter slack.
Config.COMBAT_PLAYER_RANGE_SLACK = 2.25
Config.COMBAT_ENEMY_HIT_SLACK = 0.35
Config.FISHING_WAIT_MIN = 1.5 -- TEMPORARY
Config.FISHING_WAIT_MAX = 3.5 -- TEMPORARY
Config.FISHING_REEL_WINDOW = 1.8 -- TEMPORARY
Config.ENEMY_DEFAULT_POP_CAP = 30 -- proposed; one wilderness enemy per labelled spawn marker
Config.MASTERY_XP_PER_HIT = 2
Config.MASTERY_XP_PER_KILL = 8
Config.COMBAT_XP_PER_HIT = 3
Config.COMBAT_XP_PER_KILL = 20

-- Phase 5 dungeon / event playtest defaults (not locked).
Config.DUNGEON_MEMORY_STORE = "FF_Dev_DungeonInstances_v1"
Config.DUNGEON_IDLE_SECONDS = 20
Config.EVENT_IDLE_SECONDS = 20

-- Phase 6 party / social playtest defaults (not locked).
Config.PARTY_CAP = 4 -- [PH] matches dungeon maxPartySize until owner lock
Config.PARTY_INVITE_SECONDS = 30
Config.PARTY_INVITE_COOLDOWN_SECONDS = 5
Config.PARTY_DISCONNECT_SECONDS = 90
Config.PARTY_MEMORY_STORE = "FF_Dev_Parties_v1"
Config.PARTY_SIGNAL_COOLDOWN_SECONDS = 10
Config.PARTY_SIGNAL_RANGE = 80
Config.COOP_BONUS_COMBAT_XP = 4 -- [PH] modest; requires two eligible contributors
Config.COMMEND_WINDOW_SECONDS = 60
Config.NEWCOMER_ADVENTURER_LEVEL = 5

-- Equipment enhancement (TEMPORARY balance). Always succeeds; never destroys items.
Config.ENHANCE_MAX_LEVEL = 10
Config.ENHANCE_BASE_COST = 25 -- cost = BASE * (currentLevel + 1)

-- Logger: "DEBUG" | "INFO" | "WARN" | "ERROR"
Config.LOG_LEVEL = "INFO"
Config.LOG_PREFIX = "[ForgottenFrontier]"

return Config

