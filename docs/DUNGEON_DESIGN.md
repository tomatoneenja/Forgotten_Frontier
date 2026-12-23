# Dungeon Design — The Sealed Watch [PH]

**Status:** Provisional Phase 5 working design. Names, layout, duration, party cap, and numbers are **playtest defaults**, not locked lore.  
**Stable IDs:** `dungeon_sealed_watch` (run), entrance discovery remains `dungeon_oldwatch_entrance`.  
**Do not treat `[PH]` labels as owner-approved.**

**Current content guide:** Authored dungeon content to add now comes from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md` (Hollow Sanctum and related records). This file remains Phase 5 implementation evidence. Preserve existing dungeon IDs and record mapping.

---

## Theme and narrative reason

The sealed northern gate hid **The Sealed Watch** [PH], the interior of the cracked Oldwatch lock. Something inside pushed the ward the night the last patrol vanished. The introductory mystery ends at the gate; this expedition is the first repeatable interior clear after that arc.

Tone: readable frontier ruin, lock-stone, teal ward light. No unique unmaintainable mechanics.

---

## Entrance requirements and quest unlock

A player may start a run when all of the following are true:

- Profile loaded and not failed
- Alive
- Discovered `dungeon_oldwatch_entrance`
- Completed `quest_main_resolution`
- Not already in a dungeon run
- Gate-group size within the working cap

`quest_side_dungeon_interior` unlocks when the interior exists. Completing a validated clear reports `complete_dungeon` for `dungeon_oldwatch_entrance`. Access is repeatable afterward (Decision 146).

---

## Gate-group (Phase 5 party stand-in)

Full PartyService remains Phase 6. This phase uses a lightweight entrance group:

- Initiator interacts with the dungeon gate
- Solo is always allowed
- Nearby eligible players within ~24 studs may confirm within 20 seconds
- Working max size **4** (playtest default; not a locked party cap)
- Ready check is optional confirmation, not a trinity requirement

---

## Layout

Reusable rooms, linear with one optional discovery:

```text
[Entrance Chamber] -- Hall A -- [Encounter 1: Slime Nest]
        |                              |
        |                         Hall B + lore journal
        |                              |
        +---------------------- [Encounter 2: Mixed Watch]
                                       |
                                 Boss Gate
                                       |
                              [Boss Arena: Bound Warden]
                                       |
                              [Reward / Exit Chamber]
```

Interior origin is isolated from the overworld (`DungeonInterior` runtime folder). Overworld wilderness enemies stay capped separately.

Interior respawn: Entrance Chamber only. No mid-run durable checkpoint.

---

## Encounter order and pacing

| Stage | Space | Goal | Solo pacing target |
|-------|--------|------|--------------------|
| 0 | Entrance Chamber | Ready, safe | 30–60s |
| 1 | Hall A | Traverse | 20s |
| 2 | Encounter 1 | Clear slime nest | 2–3 min |
| 3 | Hall B | Optional journal discovery | 30–90s |
| 4 | Encounter 2 | Clear mixed watch | 3–4 min |
| 5 | Boss Gate | Commit to arena | 20s |
| 6 | Boss Arena | Defeat Bound Warden | 4–6 min |
| 7 | Reward / Exit | Claim, return | 30–60s |

**Expected duration target (to be playtested):** 12–18 minutes solo.

---

## Difficulty and scaling

Working bounds (playtest defaults):

| Party size | Enemy HP mult | Enemy damage mult | Boss HP mult |
|------------|---------------|-------------------|--------------|
| 1 | 1.00 | 1.00 | 1.00 |
| 2 | 1.45 | 1.10 | 1.55 |
| 3 | 1.85 | 1.18 | 2.05 |
| 4 | 2.20 | 1.25 | 2.50 |

Solo remains viable. Scaling changes difficulty, not personal guaranteed loot.

---

## Solo route and party route

- Solo: same rooms, lower spawn counts, full personal rewards if the clearer contributed.
- Party: extra adds, shared encounter progress, individual eligibility and rewards.
- AFK / non-contributing members do not receive full completion rewards.

---

## Return, exit, and failure

- **Success:** reward chamber → return teleport / in-place return to `checkpoint_dungeon`.
- **Wipe:** all rostered living members defeated → run fails, return to `checkpoint_dungeon`, instance reset.
- **Abandon:** remaining members leave or disconnect past the rejoin window → cleanup.
- **Failed teleport:** retry; failed members stay at the gate. Arrived members are not stranded: wait briefly, then start with arrived roster or return everyone if nobody arrived.
- No durable death penalty beyond returning to the dungeon checkpoint.

---

## Disconnect / rejoin

Rejoin where the run is still active and the reserved ID / in-place session is valid (Decision 216). Playtest window: **90 seconds**. After timeout, the disconnected player is removed from the roster.

---

## Rewards

Personal, idempotent, server-granted:

- Guaranteed completion currency + Combat XP + iron materials
- Boss guaranteed drop plus selected rare chance with pity
- Quest `complete_dungeon` only after a validated clear
- Duplicate completion tokens rejected

Instance IDs, run state, and contribution scores are session/temporary. They are not written to the player profile.
