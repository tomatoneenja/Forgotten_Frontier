# Narrative Content Bible — Forgotten Frontier

**Status:** Working Phase 4 bible. All names, mystery specifics, and quest prose are **provisional** pending owner approval.  
**Locked direction:** Decision 17–18 (reconstructed), Game Design Bible §8, Decisions 153–187.  
**Do not treat provisional names as locked lore.**

**Current content guide:** Authored MVP story, NPC, quest and lore content to add now comes from `docs/production/Forgotten_Frontier_MVP_Content_Bible_v0.1.md`. Keep this file as Phase 4 implementation evidence. Preserve stable IDs and record mapping when names or beats differ.

---

## 1. Premise (locked frame)

The player is a customizable adventurer arriving in **Magical Frontier Town** [PH hub name]. The first region, the **Forgotten Frontier** [PH], holds a local mystery that can be solved now, and a larger mystery that remains open after the introductory arc.

Tone: adventurous fantasy, mystery, and light humor. Dialogue stays short. Environmental lore carries extra texture.

Player role: a newly arrived adventurer with starter tools. NPCs already have jobs; the player is useful, not chosen-one royalty.

---

## 2. Local mystery (provisional)

**Working title:** The Missing Watch Seals.

Oldwatch’s last patrol never reported back. The northern dungeon gate sealed itself the same night. Townsfolk argue about slimes, bandits, or a curse. The truth, revealed across the main arc:

1. The patrol recovered cracked **Watch Seals** [PH] from the gate ward.
2. Copperdeep’s elite slime colony absorbed those seals while feeding on ward-salt.
3. The surviving scout sealed the gate and fell back to the Frontier Outpost.
4. The gate stays sealed because the ward is cracked, even after the seals are recovered.

Local stakes: keep the town supplied, keep the north road from collapsing into panic, and recover the seals so the ward can be studied safely.

Resolution: the seals are returned, the elite colony is driven back, the town learns the patrol’s fate, and the gate remains a visible unfinished problem.

---

## 3. Larger mystery hook (provisional)

The crack in the ward was **not** caused by slimes. Something inside the sealed dungeon pushed against the lock. The Watch Seals are fragments of a wider frontier lock network. The region was “forgotten” on purpose.

The introductory arc ends with this hook spoken and journaled. The local story still feels complete. The first interior expedition, The Sealed Watch `[PH]`, and its boss The Bound Warden `[PH]` are Phase 5 working labels pending owner approval. Later regions remain later phases.

---

## 4. Introductory arc

| Beat | Player experience | Main quest |
|------|-------------------|------------|
| Beginning | Arrive, meet the guide, see the beacon and north gate | `quest_main_arrival` |
| First task | Mine copper; first meaningful reward | `quest_intro_first_ore` |
| Escalation | Smithing, then a short tour of the four skill roads | `quest_main_first_craft`, `quest_main_skill_tour` |
| Discovery | Missing patrol, Oldwatch journal, Watch Seal clue | `quest_main_missing_patrol` |
| Climax | Recover a seal from the elite slime and return it at the outpost, then inspect the sealed gate | `quest_main_recover_seals`, `quest_main_sealed_gate` |
| Resolution | Report to the guide; local mystery closes; larger hook opens | `quest_main_resolution` |

The climax is playable with current Combat, discovery, and talk systems. Dungeon interior completion is a later expedition, not a hidden requirement.

---

## 5. Cast roles (provisional names)

| ID | Display name | Role | Motivation |
|----|--------------|------|------------|
| `npc_guide_mara` | Mara Venn [PH] | Hub guide / main quest giver | Keep newcomers alive and the town calm |
| `npc_smith_brann` | Brann Holt [PH] | Hub smith | Prove the forge still matters |
| `npc_merchant_lira` | Lira Quill [PH] | Hub merchant | Fair prices, useful gossip |
| `npc_warden_rook` | Warden Rook [PH] | Gate warden / combat quests | Find the missing patrol without starting a panic |
| `npc_miner_tess` | Tess Copper [PH] | Copperdeep miner | Keep the lower loop from being overrun |
| `npc_woodcutter_ash` | Ash Rowan [PH] | Softwood woodcutter | Protect the marked loops |
| `npc_fisher_nel` | Nel Reed [PH] | Lanternmere fisher | Keep the pier safe and the catch honest |
| `npc_scout_sela` | Scout Sela [PH] | Outpost scout | Get the seals home; hates unfinished wards |
| `npc_archivist_orin` | Orin Vale [PH] | Hub archivist | Record what the town would rather forget |

Ambient NPCs reuse shared rigs and outfits. They do not have unique schedules.

Relationships: Mara trusts Brann and Lira; Rook and Sela share the patrol secret; Orin suspects the dungeon stirred first; Tess saw the elite slime grow after the sealing night.

---

## 6. Player agency (bounded)

Dialogue choices change:

- Relationship score with that NPC
- Journal flavour / lore lines
- Optional bonus hint text
- A small bonus reward on selected turn-ins

Dialogue choices do **not**:

- Split the main campaign
- Lock the player out of the resolution
- Create unique world states that need separate maps

Most quests do not permanently fail. Abandoned quests resume with progress.

---

## 7. Quest dependency map

```text
quest_main_arrival
  └─ quest_intro_first_ore
       └─ quest_main_first_craft
            └─ quest_main_skill_tour
                 └─ quest_main_missing_patrol
                      └─ quest_main_recover_seals
                           └─ quest_main_sealed_gate
                                └─ quest_main_resolution

Side quests unlock after arrival, independently of the climax:
  combat: slime / boar / bandit
  gathering: copper / timber / catch
  smithing: bracelet commission
  exploration: overlook
  lore: journal circuit + Orin
  delivery: outpost ingot
  party: stand together
  dungeon: sealed-gate inspect (existing stub id) + interior expedition `quest_side_dungeon_interior`

Repeatables (contracts / daily / weekly) stay optional and never gate the main arc.
```

---

## 8. Content pacing

| Session window | Content |
|----------------|---------|
| 0–5 min | Arrival, Mara, beacon, first copper |
| 5–15 min | Forge, first craft, skill tour start |
| 15–30 min | Subarea visits, first side quests, mystery reveal |
| 30–50 min | Elite slime, seal recovery, gate inspection, resolution |
| After | Side quests, contracts, daily/weekly board, dungeon hook |

Permanent core quests remain available after completion of the arc. Daily/weekly rotations add optional work and never punish a missed day.

---

## 9. Owner approval needed before locking

- All NPC display names
- Local mystery title and Watch Seal terminology
- Larger-mystery wording
- Currency display name (still unlocked globally)
- Subarea names (already provisional in world design)
- Final quest prose

Until approval, UI and catalogues mark names with `[PH]` where they are player-facing working labels.

---

## 10. Remaining content gaps

- Final NPC rigs, outfits, props, animations, and portraits
- Quest giver/available/turn-in icons, authored journal/dialogue art, quest VFX/SFX
- Authored lore props to replace cyan discovery markers
- Optional short intro camera staging
- Two-client verification of party objective sharing
- Dungeon / boss / event names remain `[PH]` pending owner approval
- Owner lock of all provisional names and mystery wording
- Compact/controller journal and dialogue were layout-coded; physical devices remain optional follow-up

