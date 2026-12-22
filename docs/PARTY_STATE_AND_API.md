# Party State Model and API Contracts — Phase 6

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275`  
**Status:** Implementation contract for Roadmap Phase 6 / Prompt 7. Working defaults remain `[PH]` until owner lock.

## Two party concepts

| Concept | Owner | Purpose |
|---------|--------|---------|
| Experience party | `PartyService` | Invites, leadership, privacy, ready check, quest share, dungeon roster |
| Roblox Party | `Player.PartyId` / `SocialService` | Players who joined together through the platform. Used only to seed or keep those players grouped. Not a substitute for invites/leadership. |

Live membership is never stored on the player profile. Instance IDs, reserved-server IDs, invite IDs, and party IDs stay in server memory / MemoryStore.

## Party record

```text
partyId, leaderUserId, privacy (Open | FriendsOnly | InviteOnly),
cap (Config.PARTY_CAP default 4 [PH]), revision, activity
(Idle | DungeonReady | InDungeon | Event | Transitioning)

members[]: userId, displayName, role (Leader | Member),
connection (Online | Disconnected), activity, ready, joinedAt
```

## Invite record

```text
inviteId (GUID), fromUserId, toUserId, partyId, expiresAt, consumed
```

Expired or consumed invites are rejected. Replay of the same `inviteId` after accept/decline/cancel/expiry fails.

## Persistence

| Key | Store | TTL |
|-----|--------|-----|
| `party:<partyId>` | `FF_Dev_Parties_v1` MemoryStore | 30 min |
| `user:<userId>` | same | 30 min |

Hub/region travel stays on the same server, so party state stays in memory. Dungeon hops snapshot the party to MemoryStore. Destination servers restore from MemoryStore only when activity is `Transitioning`, `DungeonReady`, or `InDungeon`. Idle hub parties are not restored onto a new public server from MemoryStore. TeleportData may include `ffPartyId` as a hint only.

## Disconnect / leadership

- Leader leave or disconnect: transfer to the earliest remaining member (Decision 215). Preserve the party if anyone remains.
- Disconnect: mark `Disconnected` for `PARTY_DISCONNECT_SECONDS` (90). Rejoin restores `Online` if the record is still live.
- Last remaining member leave/timeout: disband.

## Remotes

All client requests go through `RemoteGate` (rate + payload). Domain checks: profile ready, membership, leadership, cap, privacy, invite freshness.

| Remote | Direction | Actions / payload |
|--------|-----------|-------------------|
| `PartyAction` | C→S | Create, Disband, Invite, CancelInvite, Accept, Decline, Leave, Kick, TransferLeader, SetPrivacy, SetReady, RequestJoin |
| `PartyUpdate` | S→C | Member snapshot, inbound invites, activity, transition/rejoin status |
| `SocialAction` | C→S | InspectProfile, SetPrivacy, SendSignal, PlayEmote, Commend, JoinFriend, RequestFriends |
| `SocialUpdate` | S→C | Inspect result (approved fields only), friend states, signal display, commend window |
| `FeedbackToast` | S→C | Invite / accept / decline / kick / join notices |

Reject: non-leader kick/privacy/disband/transfer, self-invite, full party, friends-only when `IsFriendsWithAsync` is false or errors, stale invite, UserId spoof, signal spam, unknown preset/emote/commend ids.

## Public inspect fields

Display name, Adventurer level, skill levels, selected title, unlocked achievements, collection count, equipped appearance ids, optional newcomer badge. Never wallet, inventory contents, or account-private data.

## Privacy defaults

- Party: `InviteOnly`
- Profile: `Public` for curated fields; `Friends` / `Private` hide progression details from non-eligible viewers.

## Test matrix

| Case | Method | Honest status expected |
|------|--------|------------------------|
| Invite expiry / replay / cap / leader rules | PartyLogic unit tests | Automated |
| Create / disband / privacy / self-invite reject | Studio Play Solo probes | Solo only |
| Inspect approved fields; wallet/inventory absent | Studio inspect probe | Solo self-inspect |
| Friends list states | Studio `GetFriendsAsync` | Dev account; Studio friend APIs may differ from live |
| Signal preset + unknown id reject | Studio social probes | Solo |
| Mute / block / report discoverable | Studio UI | Solo UI; actual mute/block needs another player |
| Invite accept/decline/kick/transfer | Server & Clients 2+ | Unverified unless two clients run |
| Party dungeon ready / shared kill / AFK | Two-client | Unverified unless two clients run |
| Reserved hop party restore | Save place, reserved hop | Unverified unless hop + MemoryStore observed |
| Cross-server friend join | Live `GetPlayerPlaceInstanceAsync` | Cannot prove in Studio |
| Compact phone / controller layout | Device Simulator | Simulator only, not physical devices |
