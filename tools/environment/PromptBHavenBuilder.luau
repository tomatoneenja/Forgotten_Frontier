--!strict
-- Prompt B Frontier Haven layout record.
-- The live town in Workspace.World.Art.Haven is the visual source of truth.
-- Districts were assembled in Studio from PromptBHavenKit and PromptBHavenArch,
-- then corrected in place. This module records that layout and checks that the
-- rebuilt Haven and its backup are present. It does not rebuild or delete art.

local Builder = {}

Builder.PlaceId = 105526720975275
Builder.BackupPath = "ServerStorage.FF_Phase2RebuildBackup_Haven"
Builder.ArtPath = "Workspace.World.Art.Haven"

export type District = {
	folder: string,
	landmarks: { string },
}

Builder.Districts = {
	{ folder = "Streets", landmarks = { "HavenWay", "HavenWayNorth", "ForgeLane", "MarketLane", "StoreLane", "TrainingLane", "DockLane", "CentralSquare" } },
	{ folder = "Arrival", landmarks = { "SouthGatehouse", "ArrivalStone" } },
	{ folder = "Plaza", landmarks = { "Waystone" } },
	{ folder = "Hall", landmarks = { "AdventurersHallWest", "AdventurersHallEast", "HallArcade" } },
	{ folder = "Forge", landmarks = { "Blacksmith", "CharcoalStore" } },
	{ folder = "Market", landmarks = { "MarketStorefront", "BakerFront", "ProduceStall", "GoodsStall", "CurioStall" } },
	{ folder = "Storage", landmarks = { "StorageHouse" } },
	{ folder = "Training", landmarks = { "TrainingShed", "YardFloor" } },
	{ folder = "Residences", landmarks = { "HomeWestCottage", "HomeWestTownhouse", "HomeEastLonghouse", "HomeEastPlaster", "HomeFisher" } },
	{ folder = "Dock", landmarks = { "Landing", "Pier", "FishHut" } },
	{ folder = "Gate", landmarks = { "NorthGatehouse" } },
	{ folder = "Dressing", landmarks = { "Frontages" } },
} :: { District }

function Builder.verify(): { string }
	local report = {}
	if game.PlaceId ~= Builder.PlaceId then
		table.insert(report, "unexpected place " .. tostring(game.PlaceId))
	end
	local world = workspace:FindFirstChild("World")
	local art = world and world:FindFirstChild("Art")
	local haven = art and art:FindFirstChild("Haven")
	if not haven then
		table.insert(report, "missing " .. Builder.ArtPath)
		return report
	end
	for _, district in Builder.Districts do
		local folder = haven:FindFirstChild(district.folder)
		if not folder then
			table.insert(report, "missing district " .. district.folder)
		else
			for _, landmark in district.landmarks do
				if not folder:FindFirstChild(landmark, true) then
					table.insert(report, "missing " .. district.folder .. "." .. landmark)
				end
			end
		end
	end
	local storage = game:GetService("ServerStorage")
	if not storage:FindFirstChild("FF_Phase2RebuildBackup_Haven") then
		table.insert(report, "missing " .. Builder.BackupPath)
	end
	if #report == 0 then
		table.insert(report, "Haven layout present")
	end
	return report
end

return Builder
