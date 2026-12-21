# QA and Release Checklist

## Every task
- [ ] Read relevant docs and inspect affected code/Studio state before editing.
- [ ] Keep the change to one bounded feature or system.
- [ ] Review Git diff and Studio DataModel changes.
- [ ] Run available syntax, lint and type checks.
- [ ] Run focused tests and check logs for new errors/warnings.
- [ ] Test client/server boundaries and invalid inputs.
- [ ] Capture screenshots/video for visual or animation work.
- [ ] Record known issues and a rollback commit.

## Data and transactions
- [ ] First-time profile load.
- [ ] Returning profile load.
- [ ] Load-failure/retry path; confirm no default overwrite.
- [ ] Session-lock collision and stale-lock recovery.
- [ ] Autosave retry and shutdown-save behaviour.
- [ ] Schema migration from prior version.
- [ ] Duplicate remote requests and transaction idempotency.
- [ ] Inventory full, invalid item ID, bound item and currency-underflow cases.
- [ ] Trade cancellation and offer-change-after-confirmation.
- [ ] Marketplace settlement failure and reconciliation.
- [ ] Purchase receipt replay and duplicate delivery.

## Gameplay and multiplayer
- [ ] First activity is understandable without developer narration.
- [ ] Combat/action results are validated by the server.
- [ ] Resource interactions validate range, tool, skill, node state and timing.
- [ ] All five skills award correct XP and durable rewards.
- [ ] Party invite/join/leave/leader transfer and privacy settings.
- [ ] Shared quest progress only for eligible participants.
- [ ] Boss participation eligibility and personal reward fairness.
- [ ] Dungeon solo and party scaling.
- [ ] Disconnect/rejoin behaviour where supported.
- [ ] Client cannot grant XP, currency, item ownership or authoritative outcomes.

## Cross-platform and accessibility
- [ ] PC keyboard/mouse.
- [ ] Touch controls on an actual phone/tablet.
- [ ] Controller support where targeted.
- [ ] Safe areas, text scaling and input prompts.
- [ ] Colour-independent rarity and status cues.
- [ ] Reduced-motion and screen-shake options.
- [ ] Audio settings and sensible defaults.

## Performance
- [ ] Choose and document a representative lower-end mobile baseline device.
- [ ] Measure frame-time stability, memory, loading and network responsiveness.
- [ ] Test high-enemy/effect scenes.
- [ ] Test a crowded hub and regional event.
- [ ] Use MicroProfiler for frame spikes.
- [ ] Preserve encounter telegraphs when visual effects are reduced.

## Safety and moderation
- [ ] Roblox communication and moderation policy checked against current Creator Hub guidance.
- [ ] Mute, block, report and privacy controls verified where supported.
- [ ] Player-generated content and naming/display surfaces have appropriate safeguards.
- [ ] No dark-pattern retention or misleading purchase presentation.

## Release gate
- [ ] First-session loop can be completed without developer guidance.
- [ ] Combat and all five basic skills work.
- [ ] Inventory/equipment/XP/currency progression works and persists.
- [ ] Main region navigation and quest tracking are understandable.
- [ ] One dungeon and one repeatable regional event are playable.
- [ ] No critical data-loss, exploit, purchase or progression blocker remains.
- [ ] Mobile and PC playtests pass.
- [ ] Monetization receipts, ownership, eligibility and current price display checked against current Roblox docs.
- [ ] Backup and rollback procedure rehearsed.
- [ ] Invited players complete tests and feedback is triaged.
- [ ] Public release occurs only after explicit creator approval.
