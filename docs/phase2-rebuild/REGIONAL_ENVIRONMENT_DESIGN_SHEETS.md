# Regional Environment Design Sheets

**Status:** Proposed Prompt A design. Terrain and gameplay anchors stay locked.  
**Sourcing default:** custom kit. Marketplace candidates are listed in `CURATED_ENVIRONMENT_ASSET_SHORTLIST.csv` and need owner approval before any paid use.

Shared camera language:

- **Distant:** 150–300 studs, reads landmark and region colour.
- **Medium:** 40–80 studs, reads activity area and path.
- **Close:** player height, reads props, materials and interaction.

---

## Greenveil Woods

**Identity:** a charming layered woodland. Soft moss, varied canopy, fern undergrowth, silver water and an ancient heart.

### 1. Outerwood

| Field | Design |
|---|---|
| Mood | Welcoming woodland edge. First forest after Haven |
| Hero | Trailhead oak and timber footbridge over the stream |
| Distant | Rolling canopy with one taller trailhead oak |
| Medium | Road, bridge, woodcutter camp |
| Close | Stumps, ferns, split logs, sign |
| Architecture | Small woodcutter lean-to and footbridge |
| Foliage | Softwood and young oak clusters. Fern and grass patches |
| Rock / props | Mossy fieldstones, log stacks, stump seats |
| Activity | Softwood nodes as real trees. Stone and coal deposits as exposed banks. Stream fishing at `(-580, 92)` |
| Story | Freshly cut logs and a marked trail blaze |
| Path edges | Low stones and ferns. 10-stud road core clear |
| Details | Trail blazes, mushrooms, wood chips |
| Material / light | Warm bark, moss green, dappled light |
| Sourcing | Custom foliage and bridge kit |
| Unobstructed | `Checkpoint_Softwood (-460, 140)`, softwood nodes, `StoneDeposit_PH (-500, 120)`, `CoalSeam_PH (-540, 160)`, `npc_woodcutter_ash (-468, 156)` |

### 2. Deepwood

| Field | Design |
|---|---|
| Mood | Older, denser, quieter forest |
| Hero | Fallen giant trunk spanning a hollow beside the trail |
| Distant | Darker layered canopy on the ridge |
| Medium | Forester shelter and winding trail |
| Close | Roots, bark, mushrooms, hanging moss |
| Architecture | Forester shelter: timber cabin with bark roof and drying rack |
| Foliage | Oak, birch, hollow oak. Dense undergrowth in patches |
| Rock / props | Moss boulders, root shelves, forester tools |
| Activity | Oak, birch, bark and hollow nodes. Combat clearings kept open |
| Story | Abandoned forester tools and a carved warning |
| Path edges | Roots and shrubs. Sightlines bend rather than close |
| Details | Bird boxes, rope marks, fungi |
| Material / light | Deeper greens, cooler fill |
| Sourcing | Custom foliage and shelter |
| Unobstructed | Deepwood nodes, `ShortcutGate_shortcut_softwood (-700, 520)`, wolf and thornling spawns |

### 3. Silvermere Lake

| Field | Design |
|---|---|
| Mood | Calm silver-green lake settlement |
| Hero | Fishing hut and jetty with a willow leaning over the water |
| Distant | Lake, shore willows, waterfall |
| Medium | Jetty, hut, reed beds |
| Close | Nets, stones, lily pads, dock planks |
| Architecture | Waterfront hut, jetty, small boathouse |
| Foliage | Willow, alder, reeds, water plants |
| Rock / props | Shore stones, nets, baskets, rowboat |
| Activity | Eight fishing spots remain readable on the water |
| Story | Old mooring post and a repaired net |
| Path edges | Shore path of packed earth and stones |
| Details | Floats, oars, shells |
| Material / light | Cool water, pale wood, soft reflections |
| Sourcing | Custom dock and willow kit |
| Unobstructed | `Checkpoint_Lanternmere (-692, -4)`, `SilvermereDock_PH (-702, -2)`, `ShortcutGate_shortcut_lanternmere (-846, -6)`, `npc_fisher_nel (-640, -12)` |

### 4. Ancient Grove

| Field | Design |
|---|---|
| Mood | Sacred, old, hushed |
| Hero | The ancient tree with buttress roots and a broken crown |
| Distant | Crown above the ridge |
| Medium | Root ring, shrine, grove clearing |
| Close | Moss, carved stones, glowing lichen only at the shrine |
| Architecture | Small root shrine of old stone |
| Foliage | Ancient hero, elder oaks, fern floor |
| Rock / props | Root-bound stones, offering bowls |
| Activity | Grove nodes. Guardian arena kept open at `(-1040, 700)` |
| Story | Offerings and an old seal at the roots |
| Path edges | Root arches frame the entrance |
| Details | Lichen, fallen bark |
| Material / light | Deep green, soft gold light, tiny teal shrine inlay |
| Sourcing | Custom hero tree |
| Unobstructed | `AncientTree_PH (-1040, 680)`, grove nodes and discoveries |

---

## Ironridge Pass

**Identity:** a dramatic mountain region worked by miners. Timber, iron and slate form one industrial language.

### 5. Lower Pass

| Field | Design |
|---|---|
| Mood | Arrival into hard country |
| Hero | Mountain gate of timber and stone across the pass |
| Distant | Slate peaks |
| Medium | Gate, miner camp, river crossing |
| Close | Crates, rails, tools |
| Architecture | Pass gate, camp shed, bridge |
| Foliage | Wind-bent pines |
| Rock / props | Slate ledges, ore carts, barrels |
| Activity | Approach copper vein. River fishing at `(604, 148)` |
| Story | Miner tally board |
| Path edges | Retaining stones and rails |
| Details | Lantern hooks, rope |
| Material / light | Slate, rust, amber lanterns |
| Sourcing | Custom mine kit |
| Unobstructed | `Checkpoint_Copperdeep (460, 100)`, `CopperVein_HubApproach_PH (340, 90)`, `npc_miner_tess (472, 112)` |

### 6. Old Mines

| Field | Design |
|---|---|
| Mood | Working mine yard |
| Hero | Timber-framed mine portal with hoist |
| Distant | Spoil heap and headframe |
| Medium | Portal, rails, bins |
| Close | Supports, carts, ore |
| Architecture | Portal, headframe, ore shed |
| Foliage | Sparse pines on the slopes |
| Rock / props | Spoil, slate, carts, beams |
| Activity | Copper, tin, iron and lumen nodes set into rock faces |
| Story | Broken cart and patched supports |
| Path edges | Rails beside, not on, the walking line |
| Details | Pick marks, lanterns |
| Material / light | Dark timber, iron, warm work light |
| Sourcing | Custom mine kit |
| Unobstructed | Mine nodes, `ShortcutGate_shortcut_copperdeep (720, 200)`, `Discover_landmark_copper_shaft (700, 220)` |

### 7. Upper Ridge

| Field | Design |
|---|---|
| Mood | Exposed high ridge |
| Hero | Watch post and overlook on the crest |
| Distant | Ridge line and peaks |
| Medium | Switchback, overlook |
| Close | Cairns, ropes, wind pines |
| Architecture | Watch post, rope bridge or repaired span near `(860, 980)` |
| Foliage | Stunted pines |
| Rock / props | Ridge slabs, cairns |
| Activity | Silver, gold and rare copper veins |
| Story | Survey marker |
| Path edges | Cairns mark the drop |
| Details | Flags, rope coils |
| Material / light | Cool slate, open sky |
| Sourcing | Custom rock and watch-post kit |
| Unobstructed | Ridge nodes, mine warden spawn, overlook discovery |

### 8. Deep Veins

| Field | Design |
|---|---|
| Mood | Deep, cool, crystalline |
| Hero | Azure crystal chamber |
| Distant | Descent mouth in the slope |
| Medium | Supported tunnel |
| Close | Crystal clusters, braces, rails |
| Architecture | Tunnel sets and chamber supports |
| Foliage | None inside. Sparse moss at the mouth |
| Rock / props | Cut rock, crystals, carts |
| Activity | `AzureCluster_PH (860, 40)` |
| Story | Abandoned deeper workings |
| Path edges | Supports frame the tunnel |
| Details | Lanterns, chalk marks |
| Material / light | Cool stone, restrained azure light |
| Sourcing | Custom cave kit |
| Unobstructed | Azure node, crystal discovery, golem spawn |

---

## The Forgotten Ruins

**Identity:** one ancient civilisation. Ivory cut stone, stepped bases, carved sun-and-root motifs, deliberate collapse.

Civilisation rules: stepped plinths, fluted but softened columns, lintel arches, carved bands, mosaic floor borders. Collapse is a fallen span or a buried wing, never random rubble.

### 9. Broken Causeway

| Field | Design |
|---|---|
| Mood | Approach to a lost city |
| Hero | Broken causeway with one fallen span |
| Distant | Pale processional line |
| Medium | Deck, piers, scout camp |
| Close | Carved kerbs, moss |
| Architecture | Causeway piers and deck |
| Foliage | Hardy grass and moss |
| Rock / props | Fallen deck slabs placed as collapse |
| Activity | Causeway discovery and checkpoint |
| Story | Scout camp of Kael |
| Path edges | Kerbs. Deck 12 wide |
| Details | Inscriptions |
| Material / light | Ivory stone, soft light |
| Sourcing | Custom ruins kit |
| Unobstructed | `Checkpoint_Oldwatch (20, 2140)`, `npc_kael_scout (36, 2088)` |

### 10. Sunken Temple

| Field | Design |
|---|---|
| Mood | Half-buried sanctum |
| Hero | Sunken temple court with a collapsed roof edge |
| Distant | Temple crown above the basin |
| Medium | Court, stairs, statues |
| Close | Carved floor, pool |
| Architecture | Court, stair, statue plinths |
| Foliage | Moss and vines on edges |
| Rock / props | Cut stone, braziers unlit |
| Activity | Temple and seal discoveries |
| Story | Sealed inner door |
| Path edges | Stairs and court walls |
| Details | Motif bands |
| Material / light | Ivory, moss, tiny teal seal |
| Sourcing | Custom ruins kit |
| Unobstructed | `Discover_collect_ruins_temple (-240, 2340)`, `Discover_collect_oldwatch_seal (-220, 2360)` |

Site the temple at the live discovery. The old hillside art at `(0, 2359)` becomes a lesser overlook only if the owner agrees.

### 11. Forgotten Library

| Field | Design |
|---|---|
| Mood | Drowned archive |
| Hero | Archive hall with broken shelves and a reflecting pool |
| Distant | Long hall silhouette |
| Medium | Shelves, forge corner, pool |
| Close | Tablets, scrolls, stone desks |
| Architecture | Archive hall |
| Foliage | Moss |
| Rock / props | Shelves, tablets, forge |
| Activity | Oldwatch forge and library pool |
| Story | A later smith reused the archive |
| Path edges | Aisles 8 wide |
| Details | Carved indices |
| Material / light | Ivory and dark wood remnants |
| Sourcing | Custom ruins kit |
| Unobstructed | `ForgeAnvil_Oldwatch_PH (248, 2368)`, `LibraryPool_PH (222, 2360)` |

### 12. Hollow Depths

| Field | Design |
|---|---|
| Mood | Underground descent |
| Hero | Monumental stair mouth |
| Distant | Mouth in the ridge |
| Medium | Stair and hall |
| Close | Pillars, water, seals |
| Architecture | Stair, underground hall |
| Foliage | Pale moss |
| Rock / props | Cut stone and fallen lintels |
| Activity | Depths fishing, shortcut, keeper |
| Story | Watch tower above the mouth |
| Path edges | Stair rails |
| Details | Motif on lintels |
| Material / light | Dim stone, sparse teal |
| Sourcing | Custom ruins kit |
| Unobstructed | `HollowDepths_PH (0, 2620)`, `ShortcutGate_shortcut_oldwatch (0, 2580)`, `Discover_landmark_oldwatch_tower (20, 2540)` |

---

## Ashenwilds

**Identity:** restrained ash and ember. Grey dust, charred wood, fractured basalt. Ember is rare.

### 13. Ashen Trail

| Field | Design |
|---|---|
| Mood | Quiet burned road |
| Hero | Expedition remnant camp beside a split dead tree |
| Distant | Grey deadwood on slopes |
| Medium | Trail and camp |
| Close | Ash drifts, char |
| Architecture | Broken expedition shelter |
| Foliage | Varied deadwood |
| Rock / props | Basalt, packs, crates |
| Activity | Emberwood node |
| Story | Abandoned expedition |
| Path edges | Ash stones |
| Details | Burnt rope |
| Material / light | Ash grey, muted light |
| Sourcing | Custom ash kit |
| Unobstructed | `Checkpoint_Ashenwilds (20, 2920)`, `EmberwoodTree_PH (-40, 3000)` |

### 14. Ember Caves

| Field | Design |
|---|---|
| Mood | Warm under the ash |
| Hero | Fractured cave mouth with one ember vent |
| Distant | Dark mouth |
| Medium | Mouth and tunnel |
| Close | Basalt, crystals |
| Architecture | Expedition braces |
| Foliage | None inside |
| Rock / props | Basalt, emberstone |
| Activity | Starsteel, emberstone, ancient crystal |
| Story | Miners who followed the heat |
| Path edges | Clear tunnel floor |
| Details | Soot marks |
| Material / light | Char and sparse ember |
| Sourcing | Custom ash kit |
| Unobstructed | Ember nodes and wraith spawn |

### 15. Cindered Grove

| Field | Design |
|---|---|
| Mood | Memorial woodland |
| Hero | Cindered hero tree with one living ember heart |
| Distant | Ring of deadwood |
| Medium | Grove clearing |
| Close | Ash, roots |
| Architecture | Stone memorial ring |
| Foliage | Deadwood family |
| Rock / props | Basalt ring |
| Activity | Heartwood node |
| Story | The grove that still holds a heart |
| Path edges | Open clearing |
| Details | Charred leaves |
| Material / light | Grey, one ember accent |
| Sourcing | Custom hero |
| Unobstructed | `HeartwoodTree_PH (240, 3220)` |

### 16. Shattered Basin

| Field | Design |
|---|---|
| Mood | Open arena in a broken basin |
| Hero | Shattered stone ring around a clear arena |
| Distant | Basin rim |
| Medium | Arena edge and lake |
| Close | Fractured slabs |
| Architecture | Broken arena kerb |
| Foliage | Sparse deadwood on the rim |
| Rock / props | Basalt slabs |
| Activity | Event arena and basin fishing |
| Story | A shattered gathering place |
| Path edges | Kerb outside the arena |
| Details | Scorch |
| Material / light | Basalt, low ember |
| Sourcing | Custom ash kit |
| Unobstructed | Event marker `(40, 3600)`, basin fishing spots, champion spawn. Arena floor stays clear |

---

## Wayfarer's Rest

| Field | Design |
|---|---|
| Mood | Compact wilderness refuge at a crossroads |
| Hero | Timber longhouse shelter and crossroads sign |
| Distant | Roof and smoke on the saddle |
| Medium | Shelter, yard, merchant stall |
| Close | Fire, packs, benches |
| Architecture | Longhouse, stable lean-to, merchant stall |
| Foliage | Edge pines and shrubs |
| Rock / props | Fire ring, crates, hitch rail |
| Activity | Merchant and checkpoint |
| Story | Old outpost stone |
| Path edges | Four route signs |
| Details | Lanterns, bedrolls |
| Material / light | Weathered timber, canvas, amber light |
| Sourcing | Custom outpost kit |
| Unobstructed | `Checkpoint_Outpost (60, 1680)`, `MerchantStall_Outpost_PH (78, 1692)`, `npc_scout_sela (48, 1688)`, `npc_captain_orrin (72, 1696)` |

## Sanctum approach

| Field | Design |
|---|---|
| Mood | Threshold into the dungeon |
| Hero | Sanctum gate in the ruins civilisation language |
| Distant | Gate on the ash road |
| Medium | Forecourt |
| Close | Carved seal |
| Architecture | Gate, forecourt walls |
| Foliage | Deadwood at the edges |
| Rock / props | Braziers with contained ember |
| Activity | Dungeon entrance |
| Story | The old seal still holds |
| Path edges | Forecourt 16 wide |
| Details | Motif |
| Material / light | Ivory stone darkened by ash |
| Sourcing | Custom ruins kit |
| Unobstructed | `DungeonGateTalk_PH (20, 3720)`, `Checkpoint_Dungeon`, entrance discovery |
