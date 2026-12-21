# Early Decision Reconstruction Notes

## Purpose

The prior 415-row decision register had 29 vague entries in decisions 1–31 and one vague label at decision 35. The original exact prompts/options are not available in the recovered record. The opening design summary did retain a handful of useful signals, so this note explains what was genuinely recovered and what was selected as a recommended working default.

## What was recovered from the earlier design exchange

- One early foundation prompt was answered with **B + D**. The question and option labels are not preserved.
- Another early prompt used a **combine all four** selection. The exact four source options are not preserved.
- A foundational experience-structure choice was **hybrid**.
- One early question was deferred to the assistant’s **recommended option**.
- The player’s desired emotional outcome was explicit: the game should feel extremely fun, rewarding and compelling to return to, with the long-term appeal associated with SkyBlock-like progression, while retaining an original identity.
- The recorded onboarding selections are **Decision 3 = B**, **Decision 4 = B**, and **Decision 5 = A**. The option letters survive; the exact option wording does not.

## How the missing decisions were handled

Decisions 1–2, 6–31 have been rewritten as recommended operational choices consistent with the recovered vision and the later confirmed decisions. They are tagged in the register as **Locked - reconstructed with recommended choice**. The user explicitly asked for recommended options to be auto-picked, so these are now the working defaults for development.

These rows should not be described as exact historical prompts or original option letters. The `Historical selection`, `Evidence basis`, `Confidence` and `Reconstruction note` columns distinguish recorded facts from inferred operational choices.

Decision 35 preserves a recorded **Option C**, but the exact question subject and wording are missing. The row keeps that historical selection and uses the established equipment system as its operational baseline without fabricating a precise question.

## Conflicts resolved by later explicit decisions

| Earlier record | Later authoritative decision | Current rule |
|---|---|---|
| #217 — earlier private-server support | #257 — no private servers in current planned feature set | Do not plan private servers unless deliberately reopened. |
| #266 — earlier wording included gameplay boosts | #272 and #274 — cosmetics/cosmetic consumables only | No paid gameplay boosts or progression advantages. |

## Development implication

The reconstructed early choices are sufficient to begin implementation. Do not reopen them by default. Only revise a foundational choice after a playtest reveals a real problem or the user deliberately changes the direction. When a change is accepted, add a new superseding decision instead of silently editing history.
