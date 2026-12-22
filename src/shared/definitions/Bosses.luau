--!strict
--[[
	Boss combat specs. Telegraphs are required; numbers are playtest defaults.
]]

export type BossAttack = {
	id: string,
	phaseMin: number,
	telegraphSeconds: number,
	recoverySeconds: number,
	radius: number,
	damageMult: number,
	shape: string, -- Circle | Arc | Ring
}

export type BossDefinition = {
	id: string,
	enemyId: string,
	displayName: string,
	phaseTwoHealthRatio: number,
	attacks: { BossAttack },
	guaranteedLootTableId: string,
	rarePityKey: string,
}

local Bosses = {}

Bosses.ById = {
	boss_bound_warden = {
		id = "boss_bound_warden",
		enemyId = "boss_bound_warden",
		displayName = "The Bound Warden [PH]",
		phaseTwoHealthRatio = 0.5,
		attacks = {
			{ id = "ward_slam", phaseMin = 1, telegraphSeconds = 1.1, recoverySeconds = 1.4, radius = 10, damageMult = 1.35, shape = "Circle" },
			{ id = "lock_sweep", phaseMin = 1, telegraphSeconds = 0.9, recoverySeconds = 1.2, radius = 12, damageMult = 1.15, shape = "Arc" },
			{ id = "chain_pulse", phaseMin = 2, telegraphSeconds = 1.3, recoverySeconds = 1.6, radius = 16, damageMult = 1.25, shape = "Ring" },
		},
		guaranteedLootTableId = "loot_boss_bound_warden",
		rarePityKey = "boss_bound_warden_rare",
	},
	boss_lock_surge = {
		id = "boss_lock_surge",
		enemyId = "boss_lock_surge",
		displayName = "Lock Surge Warden [PH]",
		phaseTwoHealthRatio = 0.5,
		attacks = {
			{ id = "ward_slam", phaseMin = 1, telegraphSeconds = 1.15, recoverySeconds = 1.35, radius = 11, damageMult = 1.3, shape = "Circle" },
			{ id = "lock_sweep", phaseMin = 1, telegraphSeconds = 0.95, recoverySeconds = 1.15, radius = 13, damageMult = 1.1, shape = "Arc" },
			{ id = "chain_pulse", phaseMin = 2, telegraphSeconds = 1.35, recoverySeconds = 1.55, radius = 18, damageMult = 1.2, shape = "Ring" },
		},
		guaranteedLootTableId = "loot_event_lock_surge",
		rarePityKey = "event_lock_surge_rare",
	},
} :: { [string]: BossDefinition }

function Bosses.get(id: string): BossDefinition?
	return Bosses.ById[id]
end

function Bosses.getByEnemyId(enemyId: string): BossDefinition?
	for _, def in pairs(Bosses.ById) do
		if def.enemyId == enemyId then
			return def
		end
	end
	return nil
end

return Bosses
