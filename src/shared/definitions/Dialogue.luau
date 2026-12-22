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
			text = "Back already? The beacon is still lit. Copperdeep is west if you want the first honest job."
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
