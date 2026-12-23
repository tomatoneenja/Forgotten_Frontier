# Regional Event Specs [PH]

**Status:** Provisional Phase 5. Timing is a playtest default, not a locked calendar.  
Events are public, drop-in, and contribution-based. Missing a window never removes other content.

**Current content guide:** Event content to add now comes from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. This file remains Phase 5 implementation evidence.

---

## Templates

### `event_frontier_muster` — Frontier Muster [PH]

- Type: wave clear
- Location: Oldwatch event ground
- Objective: defeat spawned frontier enemies during the window
- Activation: recurring schedule **and** optional activity trigger after regional combat, with cooldown
- Drop-in: yes
- Success: wave quota met before timeout
- Failure: timeout with quota unmet
- Rewards: guaranteed baseline if eligible; milestone if contribution ≥ milestone floor; rare chance

### `event_lock_surge` — Lock Surge [PH]

- Type: regional event boss
- Location: same Oldwatch event ground, alternate window
- Objective: defeat `boss_lock_surge`
- Activation: recurring, offset from muster so both are not always simultaneous
- Boss lifecycle: announce → spawn → fight → defeat or timeout → rewards → cooldown
- Rewards: guaranteed participation + rare opportunity for eligible contributors

---

## Playtest timing defaults

| Setting | Default | Notes |
|---------|---------|--------|
| Recurring interval | 25 min | Per event type, staggered |
| Window duration | 8 min | Timeout resolves the event |
| Post-event cooldown | 15 min | Prevents overlap spam |
| Activity trigger | 12 regional combat kills | Only if no event active and cooldown elapsed |
| Activity cooldown | 20 min | Avoids attendance pressure |
| Announce lead | 20 s | Toast + compass/map marker |

These numbers are **not locked**.

---

## Contribution and AFK

Playtest defaults:

- Idle if no move / attack / objective action for 20 seconds
- Baseline eligibility: contribution ≥ 8 and not idle
- Milestone: contribution ≥ 24
- Full contributor: contribution ≥ 40
- Damage, objective credit, and active presence all count (Decision 205)
- Passive AFK alone grants nothing

Weekly quest `quest_repeat_frontier_muster` advances only from live `contribute_event` credit, not from arbitrary overworld kills.

---

## Announcements

- Start, milestone, success, failure, timeout toasts
- Compass/map marker while active
- Marker cleared on resolve
