# Boss Spec — The Bound Warden [PH] and Lock Surge Warden [PH]

**Status:** Provisional Phase 5. Names and patterns are playtest defaults, not locked lore.

**Current content guide:** Boss and regional-event content to add now comes from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. Keep this spec as Phase 5 implementation evidence. Preserve IDs and record mapping.

---

## Dungeon boss — The Bound Warden [PH]

| Field | Value |
|-------|--------|
| ID | `boss_bound_warden` |
| Role | Dungeon boss of The Sealed Watch |
| Silhouette | Large lock-fused humanoid, ~2.2× regular enemy height, gold/teal ward plates |
| Solo HP | 420 (playtest) |
| Phases | 2 (phase 2 at 50% HP) |
| Targeting | Nearest living eligible player in arena; retarget on death/leave |

### Attacks (all telegraphed)

| Attack | Phase | Telegraph | Window | Recovery | Notes |
|--------|-------|-----------|--------|----------|-------|
| Ward Slam | 1–2 | Ground circle under target, 1.1s | Dodge out of circle | 1.4s | Cone/circle hit |
| Lock Sweep | 1–2 | Frontal arc decal, 0.9s | Sidestep / back off | 1.2s | Frontal melee |
| Chain Pulse | 2 only | Expanding ring from boss, 1.3s | Leave ring or stand in marked safe gap | 1.6s | Not unavoidable |

No untelegraphed unavoidable attacks. Reduced-effects mode still shows the ground indicator.

### Participation and rewards

- Eligible if contribution score ≥ floor and not idle at reward time
- Guaranteed: iron ingots + Combat XP
- Rare: `unique_frontier_charm` chance with pity key `boss_bound_warden_rare`
- Last hit is not required

---

## Regional event boss — Lock Surge Warden [PH]

| Field | Value |
|-------|--------|
| ID | `boss_lock_surge` |
| Role | Regional event boss, separate from the dungeon boss (Decision 149) |
| Location | Public Oldwatch event ground, not a reserved dungeon |
| Solo HP | 520 (playtest; drop-in scaling by participant count) |
| Phases | 2, same telegraph language as Bound Warden with a surge pulse |

Eligibility uses event contribution (damage + presence with activity). AFK bystanders do not qualify as full contributors.
