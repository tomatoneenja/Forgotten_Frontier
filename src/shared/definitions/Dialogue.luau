--!strict
--[[
	Concise NPC dialogue. Choices are bounded flavour, not campaign branches.
]]

export type DialogueChoice = {
	id: string,
	label: string,
	flag: string?,
	relationshipDelta: number?,
}

export type DialogueNode = {
	text: string,
	choices: { DialogueChoice }?,
}

local Dialogue = {}

Dialogue.Ambient = {
	ambient_town_a = "North gate's been noisy since the sealing. Stay on the marked roads.",
	ambient_town_b = "If Brann's hammer is ringing, the town still has a pulse.",
	ambient_miner = "Lower loop's meaner than it looks. Tess wasn't joking.",
	ambient_guard = "Hub is safe. Wilderness is not. Don't make me say it twice.",
	ambient_fisher = "Nel says the deep water pays if your rod can keep up.",
	ambient_woodcutter = "Softwood first. Oak waits until Ash says your axe is honest.",
	ambient_smith_apprentice = "Brann measures twice. The anvil still rings like the town has a pulse.",
	ambient_scholar = "Orin keeps the journals. The seals were locks, not jewelry.",
	ambient_outpost = "Sela watches the north road. Orrin watches the gate beyond it.",
	ambient_traveler = "Four roads, one town. Pick a skill and come back with a story.",
	ambient_child_placeholder = "The beacon is the tallest thing I know. Don't tell the wolves.",
	ambient_ridge_miner = "Tess says iron sits deeper. Bring a better pick if the vein looks mean.",
}

Dialogue.ByNpc = {
	npc_guide_mara = {
		text = "Welcome to Magical Frontier Town. I'm Mara. Walk the beacon, then we'll put a pickaxe to honest work.",
		choices = {
			{ id = "eager", label = "Show me where to start.", flag = "dialogue_mara_eager", relationshipDelta = 2 },
			{ id = "wary", label = "What's the catch?", flag = "dialogue_mara_wary", relationshipDelta = 0 },
		},
	},
	npc_smith_brann = {
		text = "Forge is hot. Ore is not a bracelet until it stops being a rock. Bring copper, leave with something useful.",
		choices = {
			{ id = "learn", label = "Teach me the first melt.", relationshipDelta = 1 },
			{ id = "later", label = "I'll come back with ore.", relationshipDelta = 0 },
		},
	},
	npc_merchant_lira = {
		text = "Lira Quill. Fair prices, unfair rumors. If you need stock, the stall is right here.",
		choices = {
			{ id = "shop", label = "I'll browse.", relationshipDelta = 1 },
			{ id = "rumor", label = "Any rumor worth buying?", relationshipDelta = 1 },
		},
	},
	npc_warden_rook = {
		text = "Warden Rook. The north gate is shut, the patrol is late, and I dislike both facts.",
		choices = {
			{ id = "quiet", label = "I'll look without raising a panic.", flag = "dialogue_rook_quiet", relationshipDelta = 2 },
			{ id = "public", label = "The town should hear the truth.", flag = "dialogue_rook_public", relationshipDelta = 1 },
		},
	},
	npc_miner_tess = {
		text = "Tess. Copper still pays. The elite in the lower loop started glowing after the gate sealed. That's new, and I hate new.",
	},
	npc_woodcutter_ash = {
		text = "Ash Rowan. Keep to the marked loop. Boars nest off the east branch and they do not take hints.",
	},
	npc_fisher_nel = {
		text = "Nel Reed. Pier's calm. Deep water waits past the reeds, same as the town's patience.",
	},
	npc_scout_sela = {
		text = "Sela. I brought the patrol's warning home. I did not bring the seals. If you find one, bring it to me.",
		choices = {
			{ id = "steady", label = "I'll bring it straight here.", flag = "dialogue_sela_steady", relationshipDelta = 2 },
			{ id = "ask", label = "What happens if the gate opens?", relationshipDelta = 1 },
		},
	},
	npc_archivist_orin = {
		text = "Orin Vale. Journals remember what people edit. The seals were locks, not decorations.",
		choices = {
			{ id = "listen", label = "Tell me what the locks held.", flag = "dialogue_orin_listen", relationshipDelta = 2 },
			{ id = "short", label = "Give me the short version.", relationshipDelta = 0 },
		},
	},
	npc_rowan_instructor = {
		text = "Rowan. Training yard is for readable swings, not showing off. Hit the dummy, then decide if the wilds deserve you.",
		choices = {
			{ id = "train", label = "I'll take the lesson.", flag = "dialogue_rowan_train", relationshipDelta = 2 },
			{ id = "later", label = "I'll come back armed.", relationshipDelta = 0 },
		},
	},
	npc_captain_orrin = {
		text = "Orrin. The outpost holds. The gate beyond does not. Bring proof, not panic, if you mean to walk the sanctum.",
		choices = {
			{ id = "ready", label = "I'll inspect the gate.", flag = "dialogue_orrin_ready", relationshipDelta = 2 },
			{ id = "wait", label = "The town should finish its mystery first.", relationshipDelta = 1 },
		},
	},
	npc_hobb_quartermaster = {
		text = "Hobb. Pack stays at twenty. Overflow lives in storage, and I do not lose other people's things.",
		choices = {
			{ id = "open", label = "Open storage.", flag = "dialogue_hobb_open", relationshipDelta = 1 },
			{ id = "rules", label = "What can't I store?", relationshipDelta = 1 },
		},
	},
	npc_kael_scout = {
		text = "Kael. I stayed with the inscriptions after the patrol broke. If you found me, the ruins already noticed you.",
		choices = {
			{ id = "pages", label = "Show me the journal pages.", flag = "dialogue_kael_pages", relationshipDelta = 2 },
			{ id = "careful", label = "I'll keep to the marked stones.", relationshipDelta = 1 },
		},
	},
} :: { [string]: DialogueNode }

function Dialogue.getNpc(npcId: string): DialogueNode?
	return Dialogue.ByNpc[npcId]
end

function Dialogue.resolveText(npcId: string, flags: { [string]: boolean }?, arcResolved: boolean?, resolutionActive: boolean?): string
	local node = Dialogue.ByNpc[npcId]
	local text = if node then node.text else "Safe travels."
	local f = flags or {}
	if npcId == "npc_guide_mara" then
		if arcResolved then
			text = "The patrol mystery is settled. The gate is not. Rest, then pick a road that still interests you."
		elseif resolutionActive then
			text = "You came back with the truth. The seals were stolen, the slime colony hid them, and the crack came from inside the gate. That last part is a larger lock than this town can open today."
		elseif f.dialogue_mara_eager then
			text = "Good. Beacon first, then copper. Honest work is the fastest way to learn this town."
		elseif f.dialogue_mara_wary then
			text = "Fair question. The catch is the north gate, and I would rather you hear it from me than from a rumor."
		elseif f.metMara then
			text = "Back already? The beacon is still lit. Copperdeep is east if you want the first honest job."
		end
	elseif npcId == "npc_scout_sela" and f.dialogue_sela_steady then
		text = "Bring the seal straight here. I will not leave another lock sitting in a slime pit."
	elseif npcId == "npc_archivist_orin" and f.dialogue_orin_listen then
		text = "The seals were pieces of a wider lock. Something inside the dungeon pushed first. The slimes only scavenged."
	elseif npcId == "npc_warden_rook" and f.dialogue_rook_quiet then
		text = "Keep it quiet. Find the patrol trail, then come back before the town invents a worse story."
	elseif npcId == "npc_warden_rook" and f.dialogue_rook_public then
		text = "If the town must hear it, they should hear facts. Bring me proof, not panic."
	end
	return text
end

function Dialogue.getAmbient(npcId: string): string?
	return Dialogue.Ambient[npcId]
end

return Dialogue
