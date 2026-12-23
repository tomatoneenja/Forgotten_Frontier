# NPC Catalogue — Forgotten Frontier

**Status:** Provisional Phase 4 catalogue. Display names are working labels `[PH]` pending owner approval.  
**IDs are stable.** Do not rename IDs after content ships without a migration.

**Current content guide:** NPC records to add or complete now come from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. This catalogue is Phase 4 implementation evidence. Preserve IDs and record mapping.

Voice acting is **not** assumed. Audio direction below is for a later approved pass.

Interaction range for named NPCs: **12 studs**. Prompt: **Talk**. Schedules are mostly stable (Decision 172).

Runtime presentation remains PLACEHOLDER mannequins until approved rigs exist.

---

## Named cast

### `npc_guide_mara` — Mara Venn [PH]

- **Role / service:** Hub guide, main-arc giver and turn-in
- **Personality / voice:** Warm, brisk, lightly teasing. Short sentences.
- **Silhouette:** Medium height, travel coat, satchel
- **Outfit / palette:** Slate coat, gold trim, teal scarf
- **Signature prop:** Folded town map
- **Location:** Hub plaza, near spawn/beacon `(8, 4, -8)`
- **Schedule:** Always at plaza
- **Prompt / range:** Talk / 12
- **Dialogue:** Default welcome; choices `eager` (`dialogue_mara_eager`, +2) and `wary` (`dialogue_mara_wary`, +0). Later lines react to those flags, `metMara`, resolution-active, and `arcResolved`.
- **Hooks:** Main arc onboarding and resolution
- **Memory:** `metMara`, `dialogue_mara_eager`, `dialogue_mara_wary`, `arcResolved`
- **Anims:** idle / talk / gesture / service(point)
- **VO direction if approved:** Friendly alto, unhurried

### `npc_smith_brann` — Brann Holt [PH]

- **Role / service:** Hub smith, crafting quests
- **Personality / voice:** Dry humor, forge metaphors
- **Silhouette:** Broad, apron, rolled sleeves
- **Outfit / palette:** Charcoal, copper, ember gold
- **Signature prop:** Smithing hammer
- **Location:** Hub west forge `(-210, 4, -10)`
- **Schedule:** Always at forge
- **Prompt / range:** Talk / 12
- **Dialogue:** Default forge line; choices `learn` (+1) and `later` (+0)
- **Hooks:** First craft; bracelet commission
- **Memory:** `helpedForge`
- **Anims:** idle / talk / gesture / service(hammer)
- **VO direction if approved:** Low baritone, dry

### `npc_merchant_lira` — Lira Quill [PH]

- **Role / service:** Hub merchant. Existing `merchant_frontier_01` stall remains the shop; Lira points players there.
- **Personality / voice:** Bright, practical, gossip-light
- **Silhouette:** Slim, ledger satchel
- **Outfit / palette:** Teal vest, ivory shirt, gold clasp
- **Signature prop:** Price ledger
- **Location:** Hub east stall `(210, 4, -10)`
- **Schedule:** Always at stall
- **Prompt / range:** Talk / 12
- **Dialogue:** Default shop line; choices `shop` (+1) and `rumor` (+1)
- **Hooks:** Talk + shop pointer; outpost delivery flavour
- **Memory:** none required beyond relationship score
- **Anims:** idle / talk / gesture / service(ledger)
- **VO direction if approved:** Bright mezzo, quick

### `npc_warden_rook` — Warden Rook [PH]

- **Role / service:** Gate warden, combat quests, weekly muster, contract-board flavour
- **Personality / voice:** Low, formal, occasional dry joke
- **Silhouette:** Tall, watch cloak
- **Outfit / palette:** Dark slate, muted gold badge
- **Signature prop:** Watch badge
- **Location:** Hub north boards `(0, 4, 42)`
- **Schedule:** Always at north boards
- **Prompt / range:** Talk / 12
- **Dialogue:** Default gate line; choices `quiet` (`dialogue_rook_quiet`, +2) and `public` (`dialogue_rook_public`, +1). Later lines follow the chosen approach.
- **Hooks:** Missing patrol; slime/bandit sides; weekly muster
- **Memory:** `toldPatrolTruth`, `dialogue_rook_quiet`, `dialogue_rook_public`
- **Anims:** idle / talk / gesture / service(salute)
- **VO direction if approved:** Low, clipped

### `npc_miner_tess` — Tess Copper [PH]

- **Role / service:** Copperdeep miner
- **Personality / voice:** Blunt, tired, loyal
- **Silhouette:** Stocky, dust coat, lamp strap
- **Outfit / palette:** Dust brown, copper lamp teal
- **Signature prop:** Hooded lamp
- **Location:** Copperdeep camp `(-1120, 14, 28)`
- **Schedule:** Always at Copperdeep camp
- **Prompt / range:** Talk / 12
- **Dialogue:** One default node about copper pay and the glowing elite slime. No campaign-branching choices.
- **Hooks:** Copper samples; elite slime warning
- **Memory:** none required
- **Anims:** idle / talk / gesture / service(lamp)
- **VO direction if approved:** Tired alto, blunt

### `npc_woodcutter_ash` — Ash Rowan [PH]

- **Role / service:** Softwood woodcutter
- **Personality / voice:** Easygoing, protective of the loops
- **Silhouette:** Lean, rolled sleeves, axe at hip
- **Outfit / palette:** Forest green, bark brown
- **Signature prop:** Hand axe
- **Location:** Softwood checkpoint `(-430, 12, 1128)`
- **Schedule:** Always at Softwood Verge
- **Prompt / range:** Talk / 12
- **Dialogue:** One default node about marked loops and nesting boars. No campaign-branching choices.
- **Hooks:** Timber run; boar trouble
- **Memory:** none required
- **Anims:** idle / talk / gesture / service(axe)
- **VO direction if approved:** Warm tenor, unhurried

### `npc_fisher_nel` — Nel Reed [PH]

- **Role / service:** Lanternmere fisher
- **Personality / voice:** Soft, observant, amused
- **Silhouette:** Slight, rolled cuffs, rod over shoulder
- **Outfit / palette:** Reed gold, water teal
- **Signature prop:** Fishing rod
- **Location:** Lanternmere pier `(1080, 11, 18)`
- **Schedule:** Always at Lanternmere Pier
- **Prompt / range:** Talk / 12
- **Dialogue:** One default node about the calm pier and deeper water. No campaign-branching choices.
- **Hooks:** Pond catch side
- **Memory:** none required
- **Anims:** idle / talk / gesture / service(cast)
- **VO direction if approved:** Soft, amused

### `npc_scout_sela` — Scout Sela [PH]

- **Role / service:** Outpost scout, climax turn-in
- **Personality / voice:** Quiet, exact, tired courage
- **Silhouette:** Travel cloak, seal case at belt
- **Outfit / palette:** Travel slate, teal cloak lining
- **Signature prop:** Cracked seal case
- **Location:** Frontier Outpost `(12, 12, 2560)`
- **Schedule:** Always at the outpost
- **Prompt / range:** Talk / 12
- **Dialogue:** Default seal request; choices `steady` (`dialogue_sela_steady`, +2) and `ask` (+1). Steady later asks for the seal straight back.
- **Hooks:** Recover seals; sealed gate; outpost delivery; locked interior expedition
- **Memory:** `sealsReturned`, `dialogue_sela_steady`
- **Anims:** idle / talk / gesture / service(case)
- **VO direction if approved:** Quiet, exact

### `npc_archivist_orin` — Orin Vale [PH]

- **Role / service:** Hub archivist, lore quests
- **Personality / voice:** Curious, precise, a little eerie
- **Silhouette:** Thin, long coat, journal under arm
- **Outfit / palette:** Ink blue, ivory, gold spectacles cue
- **Signature prop:** Bound journal
- **Location:** Hub west-north `(-48, 4, 24)`
- **Schedule:** Always near the archive corner
- **Prompt / range:** Talk / 12
- **Dialogue:** Default lock line; choices `listen` (`dialogue_orin_listen`, +2) and `short` (+0). Listen later explains the seals as a wider lock.
- **Hooks:** Journal circuit; seal study; overlook offer; larger-mystery hint
- **Memory:** `heardLockHint`, `dialogue_orin_listen`
- **Anims:** idle / talk / gesture / service(journal)
- **VO direction if approved:** Soft, precise

---

## Ambient variants

Shared R15-like placeholder rig, four outfits:

| ID | Outfit | Palette | Typical place | Bark |
|----|--------|---------|---------------|------|
| `ambient_town_a` | Town tunic | Slate / gold | Hub plaza | North gate noisy since the sealing |
| `ambient_town_b` | Market wrap | Teal / ivory | Hub east | Forge still has a pulse |
| `ambient_miner` | Dust apron | Brown / copper | Copperdeep | Lower loop meaner than it looks |
| `ambient_guard` | Watch cloak | Slate / muted gold | Gate / outpost | Hub safe, wilderness not |

Range **10**. Prompt **Talk**. No unique ambient schedules.

---

## Dialogue consequence flags

Bounded flags only:

- `dialogue_mara_eager`
- `dialogue_mara_wary`
- `dialogue_rook_quiet`
- `dialogue_rook_public`
- `dialogue_sela_steady`
- `dialogue_orin_listen`

Milestone memory:

- `metMara`
- `helpedForge`
- `toldPatrolTruth`
- `sealsReturned`
- `heardLockHint`
- `arcResolved`

These change flavour, journal notes, a small relationship bump, and a small currency bonus on selected turn-ins (`missing_patrol` +3 if quiet, `recover_seals` +4 if steady, `resolution` +4 if eager). They never branch the campaign.
