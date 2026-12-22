--!strict
--[[
	Named and ambient NPC definitions. Display names are provisional [PH].
]]

export type NpcDefinition = {
	id: string,
	displayName: string,
	role: string,
	ambient: boolean,
	prompt: string,
	range: number,
	spawn: { x: number, y: number, z: number },
	palette: { body: { number }, accent: { number } },
	merchantId: string?,
	questGiver: boolean,
}

local Npcs = {}

local function rgb(r: number, g: number, b: number): { number }
	return { r, g, b }
end

Npcs.ById = {
	npc_guide_mara = {
		id = "npc_guide_mara",
		displayName = "Mara Venn [PH]",
		role = "Guide",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = 8, y = 4, z = -8 },
		palette = { body = rgb(48, 58, 74), accent = rgb(64, 180, 170) },
		questGiver = true,
	},
	npc_smith_brann = {
		id = "npc_smith_brann",
		displayName = "Brann Holt [PH]",
		role = "Smith",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = -210, y = 4, z = -10 },
		palette = { body = rgb(42, 36, 34), accent = rgb(196, 122, 64) },
		questGiver = true,
	},
	npc_merchant_lira = {
		id = "npc_merchant_lira",
		displayName = "Lira Quill [PH]",
		role = "Merchant",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = 210, y = 4, z = -10 },
		palette = { body = rgb(36, 78, 82), accent = rgb(212, 175, 55) },
		merchantId = "merchant_frontier_01",
		questGiver = true,
	},
	npc_warden_rook = {
		id = "npc_warden_rook",
		displayName = "Warden Rook [PH]",
		role = "Warden",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = 0, y = 4, z = 42 },
		palette = { body = rgb(32, 38, 50), accent = rgb(180, 160, 80) },
		questGiver = true,
	},
	npc_miner_tess = {
		id = "npc_miner_tess",
		displayName = "Tess Copper [PH]",
		role = "Miner",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = -1120, y = 14, z = 28 },
		palette = { body = rgb(78, 58, 42), accent = rgb(64, 180, 170) },
		questGiver = true,
	},
	npc_woodcutter_ash = {
		id = "npc_woodcutter_ash",
		displayName = "Ash Rowan [PH]",
		role = "Woodcutter",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = -430, y = 12, z = 1128 },
		palette = { body = rgb(46, 72, 48), accent = rgb(120, 86, 48) },
		questGiver = true,
	},
	npc_fisher_nel = {
		id = "npc_fisher_nel",
		displayName = "Nel Reed [PH]",
		role = "Fisher",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = 1080, y = 11, z = 18 },
		palette = { body = rgb(54, 86, 78), accent = rgb(212, 175, 55) },
		questGiver = true,
	},
	npc_scout_sela = {
		id = "npc_scout_sela",
		displayName = "Scout Sela [PH]",
		role = "Scout",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = 12, y = 12, z = 2560 },
		palette = { body = rgb(40, 48, 62), accent = rgb(64, 180, 170) },
		questGiver = true,
	},
	npc_archivist_orin = {
		id = "npc_archivist_orin",
		displayName = "Orin Vale [PH]",
		role = "Archivist",
		ambient = false,
		prompt = "Talk",
		range = 12,
		spawn = { x = -48, y = 4, z = 24 },
		palette = { body = rgb(38, 44, 78), accent = rgb(212, 175, 55) },
		questGiver = true,
	},
	ambient_town_a = {
		id = "ambient_town_a",
		displayName = "Townsfolk",
		role = "Ambient",
		ambient = true,
		prompt = "Talk",
		range = 10,
		spawn = { x = 18, y = 4, z = 8 },
		palette = { body = rgb(60, 64, 74), accent = rgb(212, 175, 55) },
		questGiver = false,
	},
	ambient_town_b = {
		id = "ambient_town_b",
		displayName = "Market Hand",
		role = "Ambient",
		ambient = true,
		prompt = "Talk",
		range = 10,
		spawn = { x = 196, y = 4, z = 6 },
		palette = { body = rgb(44, 84, 80), accent = rgb(240, 236, 224) },
		questGiver = false,
	},
	ambient_miner = {
		id = "ambient_miner",
		displayName = "Miner",
		role = "Ambient",
		ambient = true,
		prompt = "Talk",
		range = 10,
		spawn = { x = -1104, y = 14, z = 12 },
		palette = { body = rgb(70, 56, 44), accent = rgb(180, 120, 64) },
		questGiver = false,
	},
	ambient_guard = {
		id = "ambient_guard",
		displayName = "Gate Guard",
		role = "Ambient",
		ambient = true,
		prompt = "Talk",
		range = 10,
		spawn = { x = 10, y = 4, z = 52 },
		palette = { body = rgb(36, 42, 54), accent = rgb(160, 148, 88) },
		questGiver = false,
	},
} :: { [string]: NpcDefinition }

Npcs.Ids = {} :: { string }
for id in pairs(Npcs.ById) do
	table.insert(Npcs.Ids, id)
end
table.sort(Npcs.Ids)

function Npcs.get(id: string): NpcDefinition?
	return Npcs.ById[id]
end

function Npcs.isValid(id: string): boolean
	return Npcs.ById[id] ~= nil
end

return Npcs
