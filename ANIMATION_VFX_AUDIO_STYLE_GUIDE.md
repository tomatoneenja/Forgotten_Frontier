# Animation, VFX, and Audio Style Guide — Forgotten Frontier

**Date:** 2026-12-22  
**Prompt:** 0 guide for Prompts 2–3  
**Art lock:** `FORGOTTEN_FRONTIER_ART_DIRECTION_BIBLE.md`

Current evidence: player uses default Roblox locomotion; gather/combat animations are missing or fallback; enemies are procedural Parts with `PLACEHOLDER_anim_*` refs; Workspace has 0 Sounds; telegraphs are neon/red Parts.

---

## 1. Animation principles

- Weight over flourish.  
- Anticipation → contact → follow-through → recover.  
- Server combat remains authoritative; animation is presentation.  
- R15 player and NPC. Enemies may use custom rigs if scale and animation pipeline are registered.  
- No unowned animation IDs.  
- Reduced motion: keep telegraphs, shorten flourishes.

### Timing targets

| Action | Target |
|--------|--------|
| UI open/close | 120 ms |
| Button press | 80 ms |
| Melee swing | match current ~0.55 s cooldown |
| Heavy swing | ~0.9 s |
| Mine strike | 0.55 s hit cooldown already in Config |
| Chop | similar to mine, wood contact aligned |
| Fish cast | ≤ 0.8 s then wait |
| Boss telegraph | use existing 0.9–1.35 s windows unless retuned |

---

## 2. Required catalogues

### Player
Idle variations, walk, run, jump/land, four weapon attacks, hit/defeat, mine, chop, fish cast/wait/bite/reel, smith, pickup, interact.

### NPC
Idle, turn, walk, talk, short gesture, profession loops. Stagger ambient starts.

### Enemy
Idle, move, alert, wind-up, attack, recover, hit, defeat. Elites add a special tell. Bosses add phase change.

### World
Banners, water, subtle foliage. No expensive per-tree scripts.

---

## 3. VFX language

One restrained family:

| Event | Treatment |
|-------|-----------|
| Gather hit | small material chip + node shake |
| Deplete/respawn | brief state change |
| Loot | pip + rarity frame; no rainbow explosion |
| XP / level | small number + bar fill |
| Hit | short flash + sound |
| Telegraph | ground shape + outline + timer; visible on Low |
| Discovery | small marker pulse |
| Boss phase | arena cue, not full-screen |

Particle budgets: Low disables non-telegraph particles. Pool/cleanup required. Current `Telegraph_PH` Parts are acceptable gameplay until authored VFX exist, but they must stay readable.

---

## 4. Audio language

Independent music / SFX / ambience volumes already exist in profile settings.

| Bus | Content |
|-----|---------|
| UI | click, confirm, error, open/close, equip, coin, quest |
| Gather | stone, wood, splash, bite, reel, anvil |
| Combat | swing, impact, alert, defeat |
| World | hub, four regions, dungeon, event |
| Music | original/licensed only; no abrupt seams |

No ripped MMO audio. No constant loud fire loops in Ashenwilds.

---

## 5. Acceptance

An animation/VFX/audio item is done when it is registered, rights-checked, played in context, readable on Low, and not a silent stub. Until then it stays on `POLISH_BACKLOG.md` / `POLISH_UPDATE.md`.
