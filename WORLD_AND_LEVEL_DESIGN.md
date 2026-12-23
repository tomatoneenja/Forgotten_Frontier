# WORLD AND LEVEL DESIGN — Working Brief

**Status:** Working brief reconstructed 2026-12-21 for roadmap Phase 3 / prompt-pack Prompt 4.  
**Not a locked lore document.** Subarea names, map dimensions, and exact landmarks remain provisional pending owner approval (Game Design Bible §7.1, Decision 117 / 140).

**Current content guide:** For locations, routes, districts and authored world content to add, follow `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. This brief remains implementation evidence for the existing graybox. Preserve stable IDs and record any name/layout mapping.

Sources: `docs/Game_Design_Bible.md`, `decision_register.csv`, `DEVELOPMENT_ROADMAP_AND_MVP_SCOPE.md`, prompt pack Part II, Studio inspection of place `105526720975275`, MVP Content Bible v0.1.

---

## 1. World structure (locked direction)

- Safe central hub: **Magical Frontier Town**, built around a distinctive magical landmark (Decision 116).
- First adventure region: **Forgotten Frontier** — medium, dense, four subareas plus hidden locations (Decisions 105, 128, 140, 141).
- Hub and outposts are safe; wilderness is PvE (Decision 144).
- Semi-open interconnected paths, loops, branches, shortcuts, moderate verticality (Decision 118).
- One small functional outpost (Decision 143).
- Physical dungeon entrance, introduced through a quest; interior instance is a later phase (Decision 146).
- Checkpoints unlock at outposts, dungeon entrances, and appropriate subarea points (Decision 150).
- Navigation: optional compass, discovered map markers, landmark guidance (Decisions 110, 131, 305).
- Day/night and weather are presentation only; essential content is never wait-gated (Decision 125).
- Bank/storage is locked in the feature set (Decision 40) but the bank economy is not implemented yet. Phase 3 places a labelled kiosk only.

---

## 2. Scale and movement baseline

Measured in Studio (2026-12-21):

| Property | Value |
|----------|-------|
| Character WalkSpeed | 16 studs/s |
| JumpHeight | 7.2 |
| Gravity | 196.2 |
| StreamingEnabled | true (Min 64 / Target 1024) |
| Hub island | 800×800 at origin; spawn `(0, 4.2, -70)` |
| Frontier land | About x −2700..2700, z −1200..3400 |

The earlier south-hub / north-line travel times were measured on the previous graybox and are **not** remeasured on this layout. Gathering districts were kept large. Hub size was later reduced from 1600 to 800; see `TE-2026-12-22-HUB-HALF`.

Paths: 12–16 studs wide. Jumpable steps ≤ 6 studs. No unmarked fall pits.

---

## 3. Provisional layout

Hub occupies the **map centre**. The Forgotten Frontier occupies the **front 180°** (north / +Z). The rear 180° is hub gardens, dock, and ocean. Names below are **provisional**.

```text
                         [Dungeon Gate]
                               |
                          [Outpost]
                     /             \
        [Softwood wood]         [Oldwatch combat]
              \                     /
               \                   /
 [Copperdeep mine] -- [Hub] -- [Lanternmere fish]
               /                   \
              /                     \
        rear gardens / dock
```

Skill assignment for this graybox: mining west of the hub, fishing east of the hub, woodcutting front-left, combat front-right. Smithing stays in the hub forge plus the Oldwatch regional forge. Paths interconnect farther north, then converge on the outpost and dungeon gate.

### Hub districts

- Centre island plaza + magical beacon landmark.
- Spawn south of the beacon so the camera is not inside the shaft.
- West: blacksmith / forge.
- East: general merchant, marketplace kiosk, bank kiosk.
- North road: quest/contract board, notice board, region gate at about z=368, four skill archways. Connector roads (`HubLink_PH`) join the smaller hub to the existing mine/fish/wood/combat paths.
- Training yard and party/social benches near the plaza.
- Rear gardens, fountain, and dock on the south shore.
- Entire hub is a safe zone.
- Graybox dressing (houses, stalls, lanterns, crowd mannequins) is labelled PLACEHOLDER.

### Subareas (provisional)

| Working name | Theme (Decision 117) | Primary skills | Landmark |
|--------------|----------------------|----------------|----------|
| Softwood Verge | Forest | Woodcutting, Combat (wildlife) | Twin oak landmark |
| Lanternmere | River / wetlands | Fishing, Combat (slimes) | Lantern pier |
| Copperdeep | Caves / mines | Mining, Combat (elites) | Crystal shaft |
| Oldwatch Ruins | Ancient ruins | Combat, Smithing (regional forge) | Broken watchtower |

Each subarea includes: main route from the hub, interconnects to neighbouring skills, loops/branches, one shortcut, one hidden location, one checkpoint, resource district, enemy space, lore landmark, journal page, collectible, return path, signs.

Approximate district centres: Copperdeep mine camp `(-1120, 20)` with underground chambers farther west, Softwood Verge T1 `(-460, 1160)` to T4 `(-760, 2260)`, Oldwatch Ruins T1 `(480, 1180)` to T4 `(760, 2260)`, Lanternmere T1 `(1120, 20)` to T4 `(2180, 170)`. Each skill band stays a large graybox plate. `TierIdentity_PH` gives each band a distinct PLACEHOLDER landmark set, with later bands looking more built-up. North routes still converge on the outpost and dungeon gate.

### Skill progression bands (graybox)

Each skill area has **four walkable bands**. Later bands sit farther from the hub, add denser graybox landmarks, and place tougher existing enemies. Mechanical skill gates still use the current definitions (no new ores, trees, fish, or enemy types this pass):

| Skill | T1 | T2 | T3 | T4 |
|-------|----|----|----|----|
| Mining (underground) | Entry chamber, copper L1 | Copper L1 + slime + hidden chest | Iron L3 + rails/cart | Rare copper L5 + elite + crystal shaft |
| Woodcutting | Softwood L1 camp | Softwood thicket + wildlife | Oak L3 yard | Twin-grove landmark + hidden chest |
| Combat | Training yard / wildlife | Broken walls + bandit | Bandit camp | Watchtower court |
| Fishing | Quiet pond L1 | Second pond / reeds | Deep lake L3 | Far lantern shore + hidden chest |

Mining is a mineshaft/cave under Copperdeep. Cave floors sit at Y=-11, above `WorldService` fall recovery (`FALL_Y = -18`). Baseplate is parked at Y=-40 so it does not fill the cave.

### Outpost

On the north converge at about `(0, 2560)`, where the four skill routes meet before the dungeon. Services this phase: safe checkpoint, limited merchant restock, contract board, return sign. No bank. No teleport that skips walking progression.

### Hidden locations

One per subarea plus one region-level secret. Discoveries grant a one-time server reward.

### Dungeon

Physical sealed entrance at the north converge, about `(0, 2900)`, after the outpost. Discovery starts stub quest `quest_dungeon_intro`. After `quest_main_resolution`, eligible players may enter The Sealed Watch `[PH]` as a reserved instance. Regional events use a public Oldwatch event ground, not the dungeon instance. See `docs/DUNGEON_DESIGN.md`.

---

## 4. Studio hierarchy

```text
Workspace.World
  Hub
  Region
    SoftwoodVerge
    Lanternmere
    Copperdeep
    OldwatchRuins
    Outpost
    DungeonEntrance
  Boundaries
  Checkpoints
  SafeZones
  ResourceNodes
  EnemySpawns
  Discoverables
  NPCs
  GrayboxDecor          -- island, paths, hub town, village/tier/mine/dungeon dressing (PLACEHOLDER)
Workspace.Development   -- leftover test fixtures / unused mesh samples
```

World geometry is Studio-authored. Gameplay scripts remain Rojo-managed under `src/`.

---

## 5. Checkpoints and shortcuts

- Hub plaza checkpoint is always unlocked.
- Other checkpoints unlock by server-validated interact within range.
- Death respawn uses the last unlocked checkpoint, else hub spawn.
- Shortcuts are physical path pieces opened by discovery, not paid skips.
- All four subareas remain reachable on foot this phase. Visual gates may hint later Decision 130 locks without hard-blocking the reach-all-areas test.

---

## 6. Enemy and resource density (TEMPORARY)

- Enemy population remains capped by `Config.ENEMY_DEFAULT_POP_CAP` (proposed 30 so each labelled wilderness spawn can populate).
- Hub and outpost volumes spawn no enemies.
- Resource nodes reuse existing definitions; instances are placed in districts, not stacked on the spawn pad.
- Node respawn times stay on definition data (`Nodes.luau` / `FishingSpots.luau`).

---

## 7. Open / provisional

- Final subarea names, lore text, currency name.
- Hard subarea unlock gates (wait for story/quest phase).
- Fast travel (Decision 109) is not implemented this phase; walking remains primary.
- Party travel verification is limited until a PartyService exists.
