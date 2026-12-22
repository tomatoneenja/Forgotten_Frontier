--!strict
--[[
	Curated social presets. No player-authored text.
	Signal phrases follow Roblox preset guidelines: gameplay intent, no terminal punctuation.
]]

local SocialCatalog = {}

SocialCatalog.SIGNALS = {
	{ id = "ready", text = "Ready" },
	{ id = "need_help", text = "Need help" },
	{ id = "follow_me", text = "Follow me" },
	{ id = "enemy_nearby", text = "Enemy nearby" },
	{ id = "wait", text = "Wait" },
	{ id = "thanks", text = "Thanks" },
	{ id = "well_played", text = "Well played" },
	{ id = "on_my_way", text = "On my way" },
} :: { { id: string, text: string } }

SocialCatalog.SIGNAL_BY_ID = {} :: { [string]: string }
for _, row in ipairs(SocialCatalog.SIGNALS) do
	SocialCatalog.SIGNAL_BY_ID[row.id] = row.text
end

SocialCatalog.EMOTES = {
	{ id = "wave", command = "wave", label = "Wave" },
	{ id = "cheer", command = "cheer", label = "Cheer" },
	{ id = "dance", command = "dance", label = "Dance" },
	{ id = "laugh", command = "laugh", label = "Laugh" },
	{ id = "point", command = "point", label = "Point" },
} :: { { id: string, command: string, label: string } }

SocialCatalog.EMOTE_BY_ID = {} :: { [string]: string }
for _, row in ipairs(SocialCatalog.EMOTES) do
	SocialCatalog.EMOTE_BY_ID[row.id] = row.command
end

SocialCatalog.COMMEND_CATEGORIES = {
	Helpful = true,
	Skilled = true,
	Kind = true,
	Leader = true,
} :: { [string]: boolean }

SocialCatalog.PROFILE_VISIBILITY = {
	Public = true,
	Friends = true,
	Private = true,
} :: { [string]: boolean }

function SocialCatalog.isSignal(id: any): boolean
	return typeof(id) == "string" and SocialCatalog.SIGNAL_BY_ID[id] ~= nil
end

function SocialCatalog.isEmote(id: any): boolean
	return typeof(id) == "string" and SocialCatalog.EMOTE_BY_ID[id] ~= nil
end

function SocialCatalog.isCommend(category: any): boolean
	return typeof(category) == "string" and SocialCatalog.COMMEND_CATEGORIES[category] == true
end

function SocialCatalog.isProfileVisibility(value: any): boolean
	return typeof(value) == "string" and SocialCatalog.PROFILE_VISIBILITY[value] == true
end

return SocialCatalog
