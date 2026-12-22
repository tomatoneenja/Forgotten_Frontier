--!strict

return function(t)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Dialogue = require(ReplicatedStorage.Shared.definitions.Dialogue)
	local expect = t.expect

	t.test("dialogue flavour follows bounded flags without changing default node", function()
		local mara = Dialogue.getNpc("npc_guide_mara")
		expect.truthy(mara ~= nil)
		expect.equal(Dialogue.resolveText("npc_guide_mara", {}, false, false), mara.text)
		expect.truthy(string.find(Dialogue.resolveText("npc_guide_mara", { dialogue_mara_eager = true }, false, false), "Beacon first", 1, true) ~= nil)
		expect.truthy(string.find(Dialogue.resolveText("npc_guide_mara", { dialogue_mara_wary = true }, false, false), "north gate", 1, true) ~= nil)
		expect.truthy(string.find(Dialogue.resolveText("npc_guide_mara", {}, true, false), "mystery is settled", 1, true) ~= nil)
		expect.truthy(string.find(Dialogue.resolveText("npc_warden_rook", { dialogue_rook_quiet = true }, false, false), "Keep it quiet", 1, true) ~= nil)
		expect.truthy(string.find(Dialogue.resolveText("npc_scout_sela", { dialogue_sela_steady = true }, false, false), "straight here", 1, true) ~= nil)
	end)
end
