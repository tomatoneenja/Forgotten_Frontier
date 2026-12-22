# Social Safety Report — Phase 6

**Date:** 2026-12-22  
**Place:** Forgotten Frontier — Development `105526720975275`  
**Status:** Working procedure for the development experience. Not a launch moderation sign-off.

## What in-game controls do

| Control | What it does | What it does not do |
|---------|----------------|---------------------|
| Mute | Asks the player to mute via Roblox chat (`/mute`) and hides that player's signals/emote callouts locally when `PlayerMutedEvent` is available | Does not ban, kick, or mute for other players |
| Block | Opens Roblox `PromptBlockPlayer` | Does not create a custom block database or off-platform contact path |
| Report | Explains how to report through Roblox chat, player list, or profile | Does not collect free-text incident reports or chat logs in this experience |
| Party kick | Leader removes a member from the experience party | Does not kick from the Roblox server |
| Profile privacy | Hides curated progression fields | Does not hide the Roblox display name required to play together |

## Chat and text

- Player conversation stays on `TextChatService`. This phase does not read, store, or relay chat message text.
- Quick signals are a finite gameplay preset list, labelled as system presets, rate-limited to 10 seconds, filtered with `TextService:FilterStringAsync`, and kept visually distinct from chat.
- No player-authored party names, titles, or other UGC text.
- Creator Hub Quick Words are not published in this task.

## Data we log

Server logs may include UserId, action name, and result code for rejected remotes and social actions. Logs must not include chat text, friend lists, or other private account data.

## Harassment limits

- Invite, signal, emote, commend, and inspect remotes are rate-limited.
- Self-invite, invite-spam to the same target, and commend outside an eligible post-activity window are rejected.
- Commendations use curated categories only.

## Admin / moderation permission model

- No client admin remote.
- No in-game ban UI.
- `Players:BanAsync` / `Kick` are not exposed to players. Any future staff action requires an owner-approved server allowlist.
- Experience moderation of Roblox reports happens on the Creator Dashboard Safety pages, not inside this game.

## Report triage procedure

1. Direct the reporter to Roblox reporting. Do not ask for passwords, email, phone, or off-platform contact.
2. If a staff member later reviews Creator Dashboard Safety reports, record only: date, reported UserId if shown by Roblox, category, action taken, reviewer.
3. Do not store reporter free text collected in-game, because this experience does not collect it.
4. Escalate platform abuse to Roblox. Do not attempt to investigate private account data.

## Platform limitations

- No public in-experience abuse-report API was found in current Roblox docs.
- No public server-side block-list API was found; invite/signal block enforcement cannot be proven from the server.
- Friend join across servers depends on `GetPlayerPlaceInstanceAsync`, which does not work in Studio testing. The documented follow API also cannot join a reserved server.
- Native Friends/Global leaderboard tabs require a published experience; live boards are deferred.
- Trading and marketplace are out of this phase by owner scope choice.
- Mute uses the default Roblox `/mute` command. Block uses `PromptBlockPlayer`. Report only explains Roblox reporting.
