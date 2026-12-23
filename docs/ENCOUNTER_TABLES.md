# Encounter Tables — The Sealed Watch [PH]

**Status:** Provisional Phase 5 tables. Numbers are playtest defaults.

**Current content guide:** Encounter and dungeon roster content to add now comes from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. These tables remain Phase 5 implementation evidence.

Dungeon ID: `dungeon_sealed_watch`

| Encounter ID | Room | Objective | Solo spawns | Party extra | Cap | Notes |
|--------------|------|-----------|-------------|-------------|-----|-------|
| `enc_watch_entrance` | Entrance Chamber | Ready / safe | none | none | 0 | Safe volume; no aggro |
| `enc_watch_slimes` | Slime Nest | Defeat all | 3× `enemy_dungeon_slime` | +1 per extra member, max +3 | 6 | Readable melee blobs |
| `enc_watch_mixed` | Mixed Watch | Defeat all | 2× `enemy_dungeon_bandit` + 1× `enemy_dungeon_boar` | +1 bandit if size ≥ 3 | 5 | Bandit melee, boar charger |
| `enc_watch_boss` | Boss Arena | Defeat Bound Warden | 1× `boss_bound_warden` | HP/damage scale only | 1 | Gate locks on pull |
| `enc_watch_exit` | Reward Chamber | Open chest / exit | none | none | 0 | Completion after boss |

## Roles

- **Slime:** slow melee, large readable body, low defense
- **Bandit:** faster melee, slightly higher damage
- **Boar:** charger, short windup
- **Bound Warden:** boss, telegraphed slam/sweep, two phases

## Doors / gates

- Encounter doors stay closed until the previous stage clears
- Boss gate opens after Encounter 2
- Reward door opens after boss defeat
- Wipe or abandon resets doors and spawns

## Discovery

Optional Hall B journal `journal_sealed_watch` [PH]: first inspect grants a small one-time currency discovery if not already claimed. Not required to finish the run.
