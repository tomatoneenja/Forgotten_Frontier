# UI / UX Visual Spec — Forgotten Frontier

**Date:** 2026-12-22  
**Prompt:** 0 spec for Prompt 3  
**Art lock:** `FORGOTTEN_FRONTIER_ART_DIRECTION_BIBLE.md`  
**Current UI:** code-built `FF_*` ScreenGuis; Theme slate/gold/teal; Gotham names that now resolve to Montserrat.

This is an original MMO interface spec. Classic MMO / SkyBlock clarity is principle-only.

---

## 1. Current UI audit (Play Solo 2026-12-22)

Observed on development profile `TomatoNeenja` (returning profile, not a fresh user):

- Adventurer Lv 4, Mining Lv 2, 2150 coin, quest tracker active  
- Party / Social / Journal buttons present  
- Compass `N 0°` and quest distance  
- Hotbar with temporary glyphs; copper sword held as simple Parts  
- Health bar, attack hint, debug panel visible  
- World still graybox behind HUD  

Existing screens: `FF_LoadState`, `FF_HUD`, `FF_Hotbar`, `FF_Inventory`, `FF_Skills`, `FF_Crafting`, `FF_Merchant`, `FF_Interaction`, `FF_QuestJournal`, `FF_Dialogue`, `FF_WorldNav`, `FF_Fishing`, `FF_CombatPad`, `FF_DungeonEvent`, `FF_Party`, `FF_Social`, `FF_DebugPanel`.

Missing screens: storage, fishing journal, bestiary, collections, achievements, group finder, settings panel, trade, marketplace, dedicated equipment compare.

Compact phone layout was previously verified on Galaxy A06 simulator; physical phone still untested. Party/social lower actions still scroll on compact (KI-029).

**Keep:** information already present, compact HUD intent, CoreGui chat for safety, existing remotes.  
**Replace visually:** rounded draft chrome, temp icons, emoji journal, debug overlay in production-like Play, Gotham token names.

---

## 2. Design principles

1. Looks like a field kit, not a web dashboard.  
2. Compact persistent HUD; world centre stays clear.  
3. Different tasks get different layouts.  
4. Every action has hover/press/disabled/locked/error.  
5. Rarity and warnings never colour-only.  
6. PC, mobile, controller.  
7. Reduced motion respected.

Avoid: glassmorphism, purple-blue gradients, huge cards, neon outlines, emoji production icons, mixed fonts, decorative fake stats.

---

## 3. Tokens

Use and extend `Theme.luau`:

- Colour: art bible UI tokens  
- Font: BuilderSans family  
- Spacing: 4 / 8 / 12 / 16 / 24  
- Slot: 52 desktop, 44–48 compact  
- Radius: 2–4 px crafted, not 12–16 px pills  
- Motion: 120 ms panel, 80 ms button, no bounce  

---

## 4. Component library (extend existing controllers; no new framework)

Buttons, tabs, slots, tooltips, windows, toasts, progress bars, quantity steppers, search/filter, confirmation modal, empty/error/loading, controller focus ring.

Prompt 3 must reuse these across screens.

---

## 5. HUD mockup (original, text layout)

```text
[ HP bar ........ ]  Adventurer 4  [====xp====]          2150 coin
Mining 2 [==]   Quest: Clear the sealed pond  1/3     [Journal]
                 N  ·  Hub
                                                                 [Party]
                                                                 [Social]
                         (world centre clear)

[E] Talk — Mara                         Holding: Copper Sword
[1][2][3][4][5][6] hotbar
```

Rules:
- No debug panel in player-facing captures.  
- Area label on region entry, then fade.  
- Quest tracker collapsible.  
- Mobile: larger hit targets; combat pad remains; safe areas.

---

## 6. Signature screens

### Inventory / equipment
Slot grid + category filters + detail pane + equipment paperdoll using implemented slots including Boots and Weapon2. Tooltips with compare. Click/tap actions; drag only if robust.

### Skills
Five rows: icon, level, XP, next unlock, train hint. Detail shows tools and locations.

### Crafting
Station header, recipe list, ingredients owned/needed, output, craft. Locked reason visible.

### Journal / dialogue / map
Journal grouped Main/Skill/Side/Dungeon/Repeatable. Dialogue: speaker, 2–3 choices max visible, continue. Map: actual world geography, discovered fog, player pip, legend. Not a generic parchment substitute for a real map.

### Social / party / profile
Keep current APIs. Compact member list, privacy, inspect only approved fields, mute/block/report.

### Economy
Merchant exists. Storage, marketplace, and trade now have minimal Prompt 1 panels. Prompt 3 restyles those screens.

### Missing collection screens
Fishing journal, bestiary, landmarks, achievements: add after Prompt 1 data exists.

---

## 7. States to design for every screen

Empty, loading, error, locked, complete, inventory full, requirement unmet, tool too weak, persistence failure.

---

## 8. Device QA

- Desktop hover + keyboard  
- Mobile touch, no hover-only essential info  
- Controller focus order and Back  
- Compact A06 and a second aspect ratio  
- HUD must not cover telegraphs or nodes  

---

## 9. Reference board (lawful, principle-only)

Use as design-principle references only; do not copy:

- Compact persistent MMO HUD and item grids as interaction patterns  
- Roblox default CoreGui chat kept for safety  
- Project screenshots from this audit as the “before” board  

Original mockups for Prompt 3 should be captured from the restyled `FF_*` screens, not from cloned third-party UI.

---

## 10. Prompt 3 acceptance

Every MVP screen uses the shared tokens/components, has been screenshotted in Play at desktop and compact sizes, and no longer looks like a generic generated dashboard.
