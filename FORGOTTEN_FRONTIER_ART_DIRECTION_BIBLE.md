# Forgotten Frontier — Art Direction Bible

**Status:** Prompt 0 production lock for visual identity. Not a substitute for locked gameplay decisions.  
**Date:** 2026-12-22  
**Audience:** Any later agent producing world, character, UI, animation, VFX, or audio.  
**Authority:** Expansion Pack v3 Prompt 0. Locked decisions and Game Design Bible still outrank this file on product behaviour. Content Bible v0.1 names and quantities remain proposals until owner lock.

This document exists so separate agents can make assets without drifting. If a later asset cannot satisfy these rules, reject it or rebuild it. Do not “average” incompatible kits.

---

## 0. What this identity is

Forgotten Frontier is a stylized, readable fantasy MMO. The feeling is adventurous, handcrafted, and item-forward: a welcoming frontier town, four distinct wilderness identities, tactile gathering, and interfaces that behave like a game rather than a dashboard.

**Inspiration is principle-only.** Classic MMORPGs and polished Roblox SkyBlock experiences inform compactness, readable grids, grounded materials, and visible long-term goals. Do not copy their layouts, icons, maps, fonts-as-branding, models, names, or distinctive artwork.

**Current implementation evidence (2026-12-22 Prompt 2 start):** the development place is accepted empty terrain. Haven is an undressed south shelf with placeholder markers and a cylinder beacon. `Workspace.World.Art` region folders are empty. World AudioPlayers are 0. Prompt 2 dressing uses `docs/WORLD_ART_BIBLE.md` as the current environment package.

Working palette already in code: dark slate + gold + teal + ivory. Keep that spine. Do not replace it with purple-blue AI gradients.

---

## 1. Core visual pillars

1. **Adventurous** — every main view should show a destination: gate, ridge, tree line, ruin silhouette, or dungeon mouth.
2. **Handcrafted** — varied rooflines, repaired timber, worn stone, and clustered work props. Avoid identical prefab spam.
3. **Welcoming hub** — warm timber, pale stone, lantern gold, readable shopfronts, no hostile spawns.
4. **Readable danger** — enemies and telegraphs read by silhouette, pose, and ground mark before colour.
5. **Rewarding discovery** — landmarks, caches, and side paths are composed, not hidden by clutter.
6. **Tactile progression** — tools, ores, logs, fish, and gear look like objects a player wants to hold.
7. **Restrained fantasy magic** — teal/gold accents on beacons, seals, and special materials. Magic is a highlight, not a particle weather system.

---

## 2. Original shape language

### Architecture

| Rule | Spec |
|------|------|
| Player scale | Door height 8–10 studs; stair rise ≤ 1.2; path width 12–16 |
| Hub walls | 1-storey 12–14 studs; 2-storey 20–24; Adventurer’s Hall may reach 28 |
| Roofs | Dual-pitch 35–45°. Hub: dark slate. Outpost: weathered timber shake. No flat modern slabs on hero buildings |
| Windows | Vertical rectangles with a slight arch or timber lintel. Hub windows slightly taller than wide |
| Trim | 0.4–0.6 stud timber or stone band at floor, sill, and eave. One trim language per kit |
| Supports | Square timber posts with a simple knee brace. Mine supports: heavier, darker, iron-strapped |
| Silhouette | Hub readable as a low town around one vertical beacon. Each region needs one distant hero form |
| Edges | Slightly softened Part/mesh edges; no razor sci-fi chamfers; no candy bevels |
| Props | Crates 2–3 studs; barrels ~3; benches seat height ~2; lanterns 6–8 on posts |

### Icons

- 3/4 object view, light from upper left, 12% padding.
- Silhouette must read at 32 px.
- One family only: filled forms with a 2 px dark edge, not mixed outline clip-art and 3D screenshots.

### UI frames

- Outer frame: 2 px brass/gold on slate, 2–4 px corner cut or small crafted notch. **Not** 16 px bubbly pills.
- Inner well: darker slate. Text surfaces may use warm ivory only behind long reading copy.
- No glass blur, no neon stroke, no fake 3D chrome.

---

## 3. Material palette

Values are authoring targets for Studio materials / Color3, not locked engine IDs.

| Family | Colour / value | Roughness read | Where it belongs | Where it does not |
|--------|----------------|----------------|------------------|-------------------|
| Warm timber | `#6B4A32`–`#8A6240` | matte, visible grain | Hub walls, docks, mine braces, carts | Ruins hero masonry |
| Dark timber | `#3E2C22` | matte | roofs undersides, mine interiors | Hub plaza floors |
| Pale hub stone | `#C8C0B0` | slightly rough | plaza, hall, well | Ashenwilds ground |
| Slate | `#3A424C` / current Theme `Panel` | matte | roofs, UI frames, dungeon floors | Foliage |
| Ironridge rock | `#5C6168` with `#7A7268` strata | rough | cliffs, mine walls | Hub houses |
| Ruin ivory | `#D5D0C2` weathered to `#A39A88` | chalky | temples, library, statues | Hub timber town |
| Copper / brass | `#B87333` / gold `#D4AF37` | metal, not chrome | tools, trim, lanterns, UI borders | Entire buildings |
| Iron | `#6E737A` | dull metal | tools T2–T3, mine straps | Magic glows |
| Starsteel | `#8A93A3` with cool edge | dull metal | Tier IV tools/gear | Hub starters |
| Cloth | `#C9B89A` / `#4E6A62` / `#6A3A32` | matte | NPC clothes, banners, awnings | Ore nodes |
| Leather | `#5A3B2A` | matte | starter Adventurer set, packs | Relic plate |
| Foliage live | `#2F6A3A`–`#4F8A45` | matte | Greenveil | Ashenwilds canopy |
| Foliage ash | `#3A3330` / `#5A4034` | dry | Ashenwilds | Hub gardens |
| Water hub/lake | `#3E7A86` at 0.35–0.5 transparency | smooth | docks, Silvermere, basin | UI panels |
| Ancient surface | ivory + moss `#4E6B4A` + muted teal inlay | mixed | ruins/dungeon | Hub market |
| Ash / ember | `#2A2422` ground, `#C46A32` crack accent | dry + selective emit | Ashenwilds, event | Greenveil |
| Magic accent | teal `#40B4AA` | restrained | beacon, seals, special nodes | Every lantern |

**Value rule:** backgrounds sit mid-dark; interactables sit one step lighter or warmer; danger telegraphs sit lighter still and use shape. Never rely on a neon fill to make a node visible.

---

## 4. Colour system

### UI tokens (extend `src/client/UI/Theme.luau`; do not invent a second theme)

| Token | RGB | Use |
|-------|-----|-----|
| Bg | 20, 24, 32 | Full-screen dim / HUD wells |
| Panel | 28, 34, 46 | Windows, slots |
| PanelRaised | 36, 44, 58 | Hover / selected well |
| Ivory | 240, 236, 224 | Primary text |
| Muted | 160, 168, 184 | Secondary text |
| Gold | 212, 175, 55 | Borders, selected, currency |
| Teal | 64, 180, 170 | Navigation, positive, discovery |
| Danger | 180, 64, 64 | Errors, hostile, low health |
| Warn | 196, 122, 64 | Requirements unmet, timers |
| Good | 64, 140, 90 | Success, complete |
| Ink | 16, 18, 22 | Icon outlines, deepest wells |

Contrast: body text on Panel or Ivory must remain readable at mobile sizes. Gold-on-slate is for labels and borders, not paragraphs.

### Region palettes

| Region | Primary | Secondary | Accent | Forbidden |
|--------|---------|-----------|--------|-----------|
| Haven | pale stone, warm timber | slate roofs | gold lanterns, teal beacon | lava orange, hot pink |
| Greenveil / Softwood mapping | deep green, warm brown | moss | river teal, soft gold | ash grey fields |
| Ironridge / Copperdeep mapping | slate, steel | muted pine | copper, lantern orange | jungle greens as dominant |
| Ruins / Oldwatch mapping | aged ivory, moss | deep shadow | muted teal, weathered gold | horror black-red wash |
| Ashenwilds | charcoal, rust | pale ash | ember orange, muted violet | constant red fog |
| Outpost | timber + slate | teal safe trim | lantern gold | hub-identical plaza |

### Rarity (locked six levels; independent of four gear brackets)

Keep existing `Rarity.Visual` colours **and** symbols:

| Rarity | Colour | Symbol | Extra non-colour cue |
|--------|--------|--------|----------------------|
| Common | 180,186,196 | ● | thin single border |
| Uncommon | 72,176,96 | ◆ | double corner ticks |
| Rare | 64,128,220 | ★ | inner star pip |
| Epic | 156,80,220 | ✦ | notched frame |
| Legendary | 230,160,40 | ◈ | heavy brass frame |
| Mythic | 230,72,120 | ✪ | unique crest + label text |

Never encode rarity, warning, or quest state by colour alone. Always pair colour with symbol, label, or frame shape.

### Colour-vision rules

- Teal vs gold vs danger red remain separable by value and icon, not hue alone.
- Do not use red/green as the only equipped / unequipped signal. Use “Equipped” text or a check pip.
- Map undiscovered areas use hatch + “Unknown”, not grey vs green alone.

---

## 5. Lighting

**Measured baseline (Edit, 2026-12-22):** ClockTime 14.5; Brightness 3; Ambient/OutdoorAmbient ~0.275 grey; FogEnd 100000; Atmosphere Density 0.30 / Haze 0; Bloom enabled Intensity 1 Size 24 Threshold 2; SunRays Intensity 0.01; DepthOfField off; StreamingEnabled true.

**Art target:**

| Setting | Hub / day | Notes |
|---------|-----------|-------|
| Time of day | Late morning to mid-afternoon default | Day/night may exist as presentation only (Decision 125) |
| Brightness | 2.0–2.6 | Current 3 is flat and over-bright on graybox grass |
| Ambient | slightly cool slate, not pure grey | Keep faces readable |
| Fog | region fog 400–1,200 studs; Ashenwilds closer, never soup | Current FogEnd 100000 is a graybox default |
| Atmosphere | Density 0.25–0.40; Haze 1–2 outdoors | Use for depth, not colour grading gimmicks |
| Bloom | Intensity ≤ 0.4; Threshold ≥ 1.2 | Current bloom is too strong for production |
| Local lights | Hub lanterns warm 2700–3200K; mines warmer practicals; ruins cooler | Cap overlapping PointLights; 261 already exist on graybox |
| Interiors | darker than exterior, readable floor | No pitch-black mandatory rooms |
| Telegraphs | unlit-readable Part/mesh marks | Must survive low graphics |

Avoid over-bloom, neon shafts, and flat noon with no contact shadow. Prompt 2 must remeasure after kit placement.

---

## 6. Typography

Verified 2026-12-22 against Roblox `Enum.Font`:

- `Gotham` / `GothamMedium` / `GothamBold` are **removed** and map to Montserrat. Current `Theme.luau` still names Gotham. Prompt 3 must stop using Gotham names.
- **Body / UI:** `BuilderSans` / `BuilderSansMedium` / `BuilderSansBold`. Licensed for Roblox UGC (Builder Font License, updated 2026-12-18).
- **Display / headings:** `BuilderSansBold` at modest sizes. Optional `Fondamento` or `Merriweather` only if still available at implementation time; verify before use. Do not mix a random fantasy serif with Builder Sans on the same screen.
- **Numeric:** BuilderSansMedium, tabular alignment where possible. Currency and XP use the same numeric face everywhere.
- **Fallback:** if Builder Sans fails, `SourceSans` / `SourceSansSemibold`.
- Hierarchy: 20–22 screen title; 16 section; 14 body; 12–13 secondary. Mobile body never below 14 if it is essential.
- Casing: sentence case for body and buttons. Small caps only for tiny category labels.
- Line length: dialogue 42–68 characters per line. No giant centred paragraphs.

---

## 7. Iconography

One family for items, skills, quests, map, and UI chrome.

- Canvas 128×128 source, readable at 32 and 48.
- Background: circular or rounded-square **slate well** `#1C222E` with 1 px inner gold line for equipment; material wells may use a quiet category tint at ≤ 12% strength.
- Category motifs: ore = faceted chunk; logs = end-grain ring; fish = side silhouette; tools = diagonal 3/4; weapons = vertical 3/4; consumable = bottle/pouch.
- Light from upper left; contact shadow under the object only.
- Rarity lives on the **slot frame**, not by recolouring the whole icon.
- No emoji, no marketplace collage, no mixed outline packs.

---

## 8. Character language

| Cast | Proportion | Read |
|------|------------|------|
| Player | Standard Roblox R15 | Gear silhouettes readable over avatar; tools in hand |
| Named NPC | R15, slightly grounded | Distinct hat/prop/palette; not 12 recolours |
| Ambient NPC | Shared R15 bodies | 4–8 outfit variants, staggered idles |
| Ordinary enemy | Compact, region-coloured | Readable at 40–60 studs |
| Elite | Same family, stronger outline / trophy part | Larger recovery poses |
| Boss | One clear silhouette, not a giant cube | Telegraphs larger than the body |

Outfits layer: base cloth → leather or mail → profession prop. Hub NPCs use warm cloth + one metal accent. Ruins enemies use ivory/stone plates. Ashen enemies use charcoal hide and ember seams.

Current NPCs and enemies are Part mannequins / cubes. Replacement must keep IDs, prompts, and spawn points.

---

## 9. Environment language per region

Use bible names for art identity. Keep Studio folder names until a migration is approved (`CONTENT_MIGRATION_MAP.md`).

**Haven (hub):** timber + pale stone + slate roofs + lanterns. Hero: existing magical beacon (Decision 116), dressed so the cyan shaft becomes a crafted landmark rather than a neon column. Districts must read as neighbourhoods, not service kiosks.

**Greenveil (map onto Softwood / fishing water per migration):** layered broadleaf, moss, streams. Hero: Ancient Grove tree + stone ring. Silvermere is a lake destination, not a second hub.

**Ironridge (map onto Copperdeep):** geological strata, switchbacks, timber mines. Hero: Upper Ridge overlook / broken bridge. Ore embedded in rock, glow only on special crystals.

**Forgotten Ruins (map onto Oldwatch):** one civilisation — ivory stone, carved bands, roots. Hero: causeway statue + library mass. Mysterious, not horror.

**Ashenwilds (missing as a dressed region):** charcoal, rust, ember cracks, expedition wreckage. Hero: Shattered Basin monument and dungeon silhouette. No constant particle fire.

**Wayfarer’s Rest (outpost):** small refuge, fire, notice board, route signs.

**Hollow Sanctum:** dungeon kit shares ruin civilisation language, darker and more intact.

Every prop must serve function, story, navigation, atmosphere, or composition. No floating crystals as filler.

---

## 10. UI language

The interface is an adventurer’s field kit: compact, information-rich, tactile.

- HUD preserves world centre. Top bar is thin. Quest tracker is one objective, not a novel.
- Inventory is a slot grid. Crafting is recipe / inputs / output. Dialogue is a speaker interaction. Map is geographic. Do not make every screen the same card grid.
- Buttons: primary brass fill, secondary slate, destructive danger outline. All have hover, pressed, disabled, locked.
- Slots: 48–56 px desktop, ≥ 44 px touch. Count badge bottom-right. Lock/quest pip top-left.
- Tooltips: name, rarity label+symbol, type, requirements, stats, source. Comparison when gear.
- Notifications: bottom or top-edge toasts, 2–3 seconds, never covering telegraphs.
- Current HUD (Play Solo 2026-12-22) is functional and readable enough to play, but uses rounded draft panels, temp hotbar glyphs, emoji journal button, and a debug overlay. That is the polish baseline, not the target.

Full component rules live in `UI_UX_VISUAL_SPEC.md`.

---

## 11. Animation language

- Timing: UI 80–160 ms; gather contact ~0.45–0.7 s; melee 0.55 s to match current copper sword cooldown unless combat data changes.
- Weight: anticipation, contact, follow-through, recover. No sliding loops.
- Combat readability beats flourish. Animation never authorises damage.
- Reduced motion: snap UI, keep telegraph visibility, shorten celebrations.
- Details: `ANIMATION_VFX_AUDIO_STYLE_GUIDE.md`.

---

## 12. Effects and audio

- VFX communicate material, hit, rarity, discovery, or danger. One template family.
- Telegraphs are shapes on the ground with a timing pulse, not particle clouds.
- Audio is material-true: stone, wood, water, metal, cloth. Region beds stay quiet under combat.
- No copyrighted rips. No constant loud loops.
- Current place has **zero** Workspace Sounds. Silence is the present state.

---

## 13. Technical budgets

These are **working budgets pending device measurement**. Prompt 0 did not run MicroProfiler or a physical phone. SceneAnalysisService was not executed because it requires a longer Play session; Prompt 2/4 must measure.

| Budget | Working target | Evidence / caveat |
|--------|----------------|-------------------|
| Mid mobile outdoor | ≥ 30 FPS | Not measured this audit |
| Desktop | 60 FPS aspirational | Not measured this audit |
| Graybox part count | 3,548 BaseParts observed | High for graybox; kits must not multiply this blindly |
| MeshParts | Prefer meshes over Part stacks for foliage/heroes | Currently 0 MeshParts |
| Local lights | Prefer baked-looking emissive + few real lights | 261 lights already |
| Particles | Hub ≤ 20 live; combat telegraphs uncapped only if cheap | Mobile fallback required |
| Textures | 256–512 typical; 1024 only for heroes | No 2K spam |
| Audio | Region beds + short SFX; no per-prop loops | 0 current Sounds |
| UI | No per-frame layout thrash | Existing HudLayout already compact-aware |
| Streaming | Keep StreamingEnabled | Confirmed true |

Mobile tiers: High / Medium / Low already hooked as `settings.effectsQuality`. Low disables non-telegraph particles and extra local lights.

---

## 14. Rejection checklist

Reject an asset if any of these are true:

- It looks like a different game’s kit next to the Haven timber/slate language.
- It uses neon, crystal spam, or default free-model plastic.
- Scale is dollhouse or giant relative to the R15 avatar.
- It contains unreviewed scripts.
- Rights are unclear or paid without owner approval.
- It hides nodes, NPCs, telegraphs, or paths.
- It copies RuneScape, Hypixel, or another game’s distinctive art.

---

## 15. Related documents

- `WORLD_ART_AND_ASSET_PLAN.md`
- `UI_UX_VISUAL_SPEC.md`
- `ANIMATION_VFX_AUDIO_STYLE_GUIDE.md`
- `CONTENT_ASSET_DELTA_REGISTER.csv`
- `POLISH_BACKLOG.md` and living tracker `POLISH_UPDATE.md`
- Existing working brief `ART_AND_ASSET_BIBLE.md` remains historical; this file is the Prompt 0 art lock.
