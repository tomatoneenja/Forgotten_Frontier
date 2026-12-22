# Instance Lifecycle Report — The Sealed Watch [PH]

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275` / universe `10792352391`  
**Evidence:** `TE-2026-12-22-PHASE5`, `TE-2026-12-22-PHASE5-BLOCKERS`  
**Status:** Studio reserved hop, arrival, return, and 90s rejoin verified on one client. Two-client gate-group remains open.

Names and numbers marked `[PH]` are playtest defaults, not owner-locked lore.

---

## Purpose

This report records how a dungeon expedition is created, admitted, recovered, rewarded, and cleaned up. Instance IDs, reserved-server IDs, roster membership, and contribution scores stay out of player profiles.

Reserved servers here are Roblox match instances created with `TeleportService:TeleportAsync` and `TeleportOptions.ReservedServerId`. They are not VIP/private-server products.

---

## Authority and storage

| Concern | Owner | Persistence |
|---------|--------|-------------|
| Eligibility, roster, run state | `DungeonService` | Memory / MemoryStore only |
| Instance and rejoin records | `InstanceStore` (`FF_Dev_DungeonInstances_v1`) | MemoryStore, Studio memory fallback |
| Profile save before hop | `ProfileService:PrepareForTeleport` | Durable profile, session lock released |
| Encounter stage / spawns | `EncounterService` | Run memory |
| Contribution / AFK | `ContributionService` | Run memory |
| Rewards | `TransactionService`, `LootService`, `ProgressionService` | Durable profile grants with idempotent tokens |

Failed profile load still fails closed. A hop never writes a fresh default profile over an inaccessible existing one.

---

## Public-server flow

1. Player talks to the Oldwatch gate.
2. Server checks profile ready, alive, discovery `dungeon_oldwatch_entrance`, completed `quest_main_resolution`, and not already in a run.
3. Nearby eligible players within 24 studs may confirm for 20 seconds. Solo is allowed. Working cap is 4.
4. Server writes `instance:<id>` and `rejoin:<userId>` records, then:
   - **Studio Play gate entry:** starts an in-place isolated interior with the same run lifecycle.
   - **Live / reserved hop:** saves profiles and teleports the roster with `ReservedServerId`.
5. Failed prepare or `TeleportAsync` leaves the player at the gate and clears unused instance/rejoin records.
6. A later gate talk within 90 seconds can send a disconnected roster member back to the same reserved ID.

Studio in-place entry is a Play convenience. Reserved hops and rejoin still use `TeleportAsync`.

---

## Reserved-instance flow

1. Arrival requires `TeleportData.ffDungeon == true`, a roster table containing the joining UserId, and a non-empty `instanceId`.
2. Unauthorized or malformed arrivals are rejected. On a dungeon instance they are teleported back to the public place.
3. The instance waits up to `arrivalWaitSeconds` (12) or until the full roster arrives, then starts with whoever arrived. Original roster members remain admitted for late rejoin.
4. Studio Test leaves `PrivateServerId` empty even on reserved hops. Team Test sets `PrivateServerId` on every server, including the public hub. Dungeon-instance detection therefore uses a validated arrival / active reserved run, and only uses production `PrivateServerId` outside Studio.
5. Success exit, abandon, and wipe return players with `ffReturn=checkpoint_dungeon` and place them at `checkpoint_dungeon`.
6. If every remaining roster member leaves or the 90-second disconnect window expires with nobody present, the interior, owned enemies, contribution ledger, and instance records are destroyed.

---

## Disconnect and rejoin

| Event | Behaviour |
|-------|-----------|
| Disconnect during a run | Player leaves the live roster slot; run stays up; rejoin record remains |
| Rejoin within 90s | Public gate/rejoin path teleports back to the same `ReservedServerId` if the record is still valid |
| Rejoin after 90s | Player is dropped from the roster; expired records are ignored |
| Last member gone after timeout | Run cleanup |
| Studio in-place disconnect | Same run object can be rejoined from the gate while it remains active |

---

## Rewards and profile isolation

- Journal discovery grants 8 currency once, recorded as `dialogueFlags.claimed_journal_sealed_watch`.
- Completion requires boss clear, contribution floor, and non-idle status.
- Completion token is per run and player. Duplicate claims are rejected.
- Guaranteed boss/event iron auto-grants. Rare charm/armour stay valuable pending pickup, with pity on the rare keys.
- Instance IDs and run state are not stored on the profile.

---

## Studio verification notes

- MCP Play `TeleportAsync` reserved hops worked after the development place was saved (place version 63). Unsaved Rojo edits were not present on the destination test server.
- Studio Test `PrivateServerId` and `JobId` stayed empty on the reserved destination, matching current Roblox teleport-testing docs.
- One Studio client cannot honestly complete two-client gate-group confirm or live unauthorized second-player join.
- `TeleportInitFailed` recovery is coded and the prepare/recover probe restored a ready profile at the gate. A live init-failed event was not induced.

---

## Observed Studio reserved path

1. `dungeonReservedHop` saved the profile and teleported with `ffDungeon` data.
2. Destination started instance `cf30ae2f-bd62-421b-a82c-0dd7c4375c9a` and spawned `FF_DungeonInterior`.
3. Keep-rejoin leave returned the player to `checkpoint_dungeon` `z=2788` with `ffReturn=checkpoint_dungeon`.
4. Rejoin 37 seconds later reused reserved ID `88146d88-e4f3-475a-910d-4949c6023391` and restored the same instance at dungeon spawn `z=8196`.
5. Success exit cleaned the interior and returned to the public checkpoint.
