# Security Review — Forgotten Frontier

**Last updated:** 2026-12-22  
**Scope:** Phase 0–6 remotes, including party/social admission. Not a launch security sign-off.  
**Environment:** Development place `105526720975275` / universe `10792352391`  
**Status:** Working review — **not** a launch security sign-off

---

## Principles (locked)

- Server authoritative for gameplay outcomes, damage, XP, currency, inventory, loot, crafting, trading, quests, marketplace.
- Client payloads are untrusted: validate type, range, ownership, distance, state, cooldown, permission, rate.
- Central ProfileService APIs only for player DataStores.
- Fail-closed profile loads; never blank-overwrite inaccessible data.
- Dev stores (`FF_Dev_*`) isolated from any future production stores.
- No monetization activation without owner approval.

---

## Current surface area

| Surface | Risk | Mitigation today | Gap |
|---------|------|------------------|-----|
| `ProfileStatus` RemoteEvent (server → client) | Low (one-way status) | Server fires snapshots; client displays only | Client must ignore malformed payloads (basic check present) |
| `DebugEcho` RemoteFunction (client → server) | Low (dev-only echo) | FeatureFlags + Environment gate; Validate + RemoteGate; no rewards | Must stay disabled when `IS_PRODUCTION` |
| Profile DataStore `FF_Dev_PlayerProfiles_v1` | Medium if mis-pointed | Dev name only in `Config` | Durable path untested (KI-006); no production store configured |
| Session lock fields | Medium | Implemented in ProfileService | Not multi-server verified |
| Future gameplay remotes | High when added | `RemoteGate` + `Validate` + rate limiter present | Domain ownership/distance rules still required per feature |
| Third-party assets | High when imported | Sourcing register + inspection rules | No imports yet |
| Studio MCP / Open Cloud | High if misused | Approval gates; verify place ID | Publish permission must remain denied without owner |

---

## Findings this audit

| ID | Severity | Finding | Status |
|----|----------|---------|--------|
| SR-001 | Info | Only DebugEcho client→server remote (dev-gated); no economy remotes | Expected for Phase 0 |
| SR-006 | Info | RemoteGate rejects forbidden client-trust fields and rate-limits | Verified TE-2026-12-21-FOUNDATION-RUNTIME |
| SR-002 | Medium | Studio API Services off → ephemeral profiles | Open (KI-006); safer than writing without API, but exit gate incomplete |
| SR-003 | Medium | Concurrent MCP + Rojo script edit can corrupt Source | Mitigated by process (KI-007) |
| SR-004 | Low | Duplicate root/`docs/` documents can drift | Open (KI-002) |
| SR-005 | High (future) | Inventory/currency remotes not yet designed | Track in Phase 1+; do not trust client awards |
| SR-007 | Medium | `PartyAction` / `SocialAction` are client-callable | RemoteGate + type/key checks; leadership/privacy/invite freshness on server; inspect omits wallet/inventory | Two-client abuse cases not run; no server block-list API found |
| SR-008 | Medium | Friend join teleport uses `GetPlayerPlaceInstanceAsync` | Friends-only; save-before-teleport; dungeon roster gate | Studio cannot prove live follow; reserved follow is unsupported by the documented API |
| SR-009 | Low | Inspect/friends payloads | Friends list returned to the requesting client only; logs omit friend names and chat text | Do not dump friend lists into evidence |

---

## Required checks before any new remote

1. Named in `RemoteNames` and created only on server.  
2. Handler validates player, types, ranges, ownership, distance, cooldown, rate.  
3. Mutations go through server services (profile/inventory/currency).  
4. Idempotent transaction IDs where retries are possible.  
5. Evidence entry in `TEST_EVIDENCE.md` for abuse cases (spam, spoofed IDs, out-of-range).

---

## Explicit non-goals this phase

- No production DataStore hardening review  
- No monetization receipt audit  
- No penetration test  
- No claim of “secure for launch”
