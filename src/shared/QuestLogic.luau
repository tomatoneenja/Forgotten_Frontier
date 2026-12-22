--!strict
--[[
	Pure quest helpers. No Roblox services. Used by QuestService and unit tests.
]]

local QuestLogic = {}

QuestLogic.OBJECTIVE_TYPES = {
	kill = true,
	gather = true,
	craft = true,
	refine = true,
	deliver = true,
	discover = true,
	interact = true,
	talk = true,
	investigate = true,
	visit = true,
	complete_dungeon = true,
	contribute_event = true,
	assist_party = true,
} :: { [string]: boolean }

QuestLogic.PINNED_LIMIT = 3

function QuestLogic.isObjectiveType(value: string): boolean
	return QuestLogic.OBJECTIVE_TYPES[value] == true
end

function QuestLogic.eventMatches(objectiveType: string, eventType: string): boolean
	if objectiveType == eventType then
		return true
	end
	-- Catch/fish reports as gather so fishing content can use either type.
	if objectiveType == "gather" and eventType == "catch" then
		return true
	end
	-- Party assist can be satisfied by a validated nearby kill.
	if objectiveType == "assist_party" and eventType == "kill" then
		return true
	end
	-- Event contribution requires a live contribute_event report, not an arbitrary kill.
	-- Investigate can be satisfied by inspect/discover of the same clue id.
	if objectiveType == "investigate" and (eventType == "discover" or eventType == "interact") then
		return true
	end
	return false
end

function QuestLogic.prerequisitesMet(prereqQuests: { string }?, completed: { [string]: boolean }): boolean
	if prereqQuests == nil then
		return true
	end
	for _, questId in ipairs(prereqQuests) do
		if completed[questId] ~= true then
			return false
		end
	end
	return true
end

function QuestLogic.stageRequiredComplete(objectives: { any }, progress: { [string]: number }): boolean
	for _, obj in ipairs(objectives) do
		if obj.optional ~= true then
			local current = progress[obj.key] or 0
			if current < (obj.count or 1) then
				return false
			end
		end
	end
	return true
end

function QuestLogic.bonusComplete(objectives: { any }, progress: { [string]: number }): boolean
	local sawOptional = false
	for _, obj in ipairs(objectives) do
		if obj.optional == true then
			sawOptional = true
			local current = progress[obj.key] or 0
			if current < (obj.count or 1) then
				return false
			end
		end
	end
	return sawOptional
end

function QuestLogic.canPin(pinned: { string }, questId: string, limit: number?): boolean
	local cap = limit or QuestLogic.PINNED_LIMIT
	for _, id in ipairs(pinned) do
		if id == questId then
			return true
		end
	end
	return #pinned < cap
end

function QuestLogic.utcDayIndex(unixTime: number): number
	return math.floor(unixTime / 86400)
end

function QuestLogic.utcWeekIndex(unixTime: number): number
	-- Unix epoch was Thursday; shift so weeks start Monday.
	return math.floor((unixTime - 345600) / 604800)
end

function QuestLogic.pickRotation(pool: { string }, count: number, seed: number): { string }
	local picked = {}
	if #pool == 0 or count <= 0 then
		return picked
	end
	local used = {}
	local cursor = math.abs(math.floor(seed))
	for _ = 1, math.min(count, #pool) do
		local idx = (cursor % #pool) + 1
		local guard = 0
		while used[pool[idx]] and guard < #pool do
			idx = (idx % #pool) + 1
			guard += 1
		end
		used[pool[idx]] = true
		table.insert(picked, pool[idx])
		cursor += 3
	end
	return picked
end

function QuestLogic.participationOk(solo: boolean, sameParty: boolean, contributed: boolean): boolean
	if solo then
		return contributed
	end
	return sameParty and contributed
end

function QuestLogic.eventAdvances(objectiveType: string, eventType: string): boolean
	return QuestLogic.isObjectiveType(objectiveType) and QuestLogic.eventMatches(objectiveType, eventType)
end

return QuestLogic
