--!strict
--[[
	Prompt 2 presentation IDs. Gameplay authority stays on the server services.
	Animation assets were generated in the development universe on 2026-12-22.
]]

local WorldPresentation = {}

WorldPresentation.Animations = {
	npcIdle = "rbxassetid://82917260566739",
	npcTalk = "rbxassetid://76126120131277",
	gatherChop = "rbxassetid://88945070569858",
	meleeAttack = "rbxassetid://90443457323828",
}

WorldPresentation.NpcTemplates = {
	npc_smith_brann = "NPC_Smith",
	npc_merchant_lira = "NPC_Merchant",
	npc_warden_rook = "NPC_Guard",
	npc_hobb_quartermaster = "NPC_Guard",
	npc_fisher_nel = "NPC_Fisher",
	npc_miner_tess = "NPC_Miner",
	npc_woodcutter_ash = "NPC_Woodcutter",
	npc_scout_sela = "NPC_Scout",
	npc_kael_scout = "NPC_Scout",
	npc_captain_orrin = "NPC_Guard",
	npc_rowan_instructor = "NPC_Guard",
	ambient_guard = "NPC_Guard",
	ambient_miner = "NPC_Miner",
	ambient_ridge_miner = "NPC_Miner",
	ambient_fisher = "NPC_Fisher",
	ambient_woodcutter = "NPC_Woodcutter",
	ambient_smith_apprentice = "NPC_Smith",
}

WorldPresentation.AmbientCycle = {
	"NPC_Ambient_1",
	"NPC_Ambient_2",
	"NPC_Ambient_3",
	"NPC_Ambient_4",
	"NPC_Ambient_5",
	"NPC_Ambient_6",
}

WorldPresentation.HeldItemByRole = {
	Smith = "tool_pickaxe",
	Miner = "tool_pickaxe",
	Woodcutter = "tool_axe",
	Fisher = "tool_rod",
	Warden = "weapon_sword",
	Guard = "weapon_sword",
	Captain = "weapon_sword",
	Instructor = "weapon_sword",
}

function WorldPresentation.templateForNpc(npcId: string, ambient: boolean, index: number): string
	local named = WorldPresentation.NpcTemplates[npcId]
	if named then
		return named
	end
	if ambient then
		local cycle = WorldPresentation.AmbientCycle
		return cycle[((index - 1) % #cycle) + 1]
	end
	return "NPC_R15_Base"
end

function WorldPresentation.templateForEnemy(family: string, boss: boolean): string
	if boss or family == "Boss" then
		return "Enemy_Boss"
	end
	if family == "Slime" then
		return "Enemy_Slime"
	end
	if family == "Bandit" then
		return "Enemy_Bandit"
	end
	if family == "Wildlife" then
		return "Enemy_Wildlife"
	end
	if family == "Golem" or family == "Construct" then
		return "Enemy_Golem"
	end
	return "Enemy_Humanoid"
end

return WorldPresentation
