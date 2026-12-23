# Forgotten Frontier Environment Art Bible

**Status:** Proposed production standard from Prompt A. Not yet approved.  
**Supersedes for the rebuild:** `docs/WORLD_ART_BIBLE.md`. Its palette and scale rules are retained and tightened here.  
**Inspiration:** readable classic MMO towns and content-rich stylised hubs. No copied maps, UI, assets or branding.

## 1. Visual identity

Forgotten Frontier is a **hand-built frontier world on the edge of an older civilisation**. The living world is warm, useful and slightly uneven. The ancient world is precise, carved and partly lost. The ash lands are quiet and scorched, not a red filter.

The look is **polished stylised fantasy**:

- Forms are chunky and readable, with shaped profiles rather than cubes.
- Surfaces are matte and hand-painted, with broad colour variation.
- Edges are softened by bevels and worn corners.
- Detail is concentrated where the player stands and looks.
- Silhouettes carry identity from a distance.

It is not blocky low-poly, not voxel, not faceted crystal, and not semi-realistic PBR.

## 2. Geometry language

| Rule | Standard |
|---|---|
| Primary masses | 3–5 large masses per building or hero prop |
| Secondary forms | Roof overhangs, posts, braces, plinths, ledges |
| Tertiary detail | Only on the lower 12 studs and on hero faces |
| Bevel | 0.15–0.35 stud on hard edges; 0.4–0.8 on stone corners |
| Faceting | No visible triangulated low-poly facets on architecture. Rocks may use large soft planes |
| Asymmetry | Controlled. One offset wing, one lean, one repair patch |
| Primitive Parts | Allowed only as hidden collision or as clearly labelled temporary placeholders |

## 3. Silhouette standards

| Family | Positive silhouette | Rejected silhouette |
|---|---|---|
| Building | Roof, wall and foundation read as three layers. Chimney, porch or tower breaks the roof | Cube with a wedge roof |
| Tree | Trunk, fork and canopy masses are distinct. Species differ in outline | Ball on a stick; repeated broccoli |
| Rock | Broad base, one dominant plane, smaller companion stones | Round potato; identical cluster |
| Prop | Function is obvious at 20 studs | Unlabelled crate pile |
| Character / NPC | Clear head, torso and tool outline against the ground | NPC hidden behind props |

## 4. Palette

### Global

| Role | Hex | Use |
|---|---|---|
| Deep shadow | `#2C3540` | Iron, deep recesses |
| Warm timber | `#6B4A32` | Structural wood |
| Weathered timber | `#8A6A4A` | Planks, docks |
| Plaster | `#E6D7BE` | Haven walls |
| Pale stone | `#C9BBA3` | Foundations, civic stone |
| Slate roof | `#4E5660` | Haven roofs |
| Thatch | `#B89A5A` | Cottages, sheds |
| Foliage | `#2F5A38` | Mid canopy |
| Leaf light | `#6E8F45` | Sunlit canopy |
| Gold accent | `#C6A15B` | Trim, guild signs |
| Magical teal | `#3E8C8A` | Inlay only |
| Cloth red | `#8C3B32` | Market cloth, banners |
| Cloth blue | `#3F5F7A` | Guild cloth |

### Regional

| Region | Dominant | Secondary | Accent | Mood |
|---|---|---|---|---|
| Frontier Haven | Plaster, timber, slate | Pale stone, garden green | Gold trim, one teal landmark seam | Warm, busy, safe |
| Greenveil | Moss `#3F6B3A`, fern `#5C8A3C` | Bark `#5A4030`, lake `#2F6F73` | Soft gold lichen | Layered woodland |
| Ironridge | Slate `#585956`, rust `#7A4A32` | Pine `#2E4A3C`, ore copper `#A86A3A` | Lantern amber | Industrial mountain |
| Forgotten Ruins | Old ivory `#D8CBB0`, weathered grey `#8E877A` | Moss `#4F6A48`, pool `#3D6E78` | Teal inscription | Lost, ordered, solemn |
| Ashenwilds | Ash `#6F6A66`, char `#2E2A28` | Basalt `#4B4A4A`, dust `#8C8478` | Sparse ember `#C4652E` | Quiet, scorched |
| Wayfarer's Rest | Weathered timber, canvas `#C8B48A` | Stone footing, trail green | Amber lanterns | Compact refuge |

## 5. Materials

| Surface | Roblox material | Treatment |
|---|---|---|
| Timber | Wood / WoodPlanks | Grain follows the member. End grain darker. No glossy wood |
| Stone | Cobblestone / Limestone / Slate | Large blocks, mortar gaps, chipped corners |
| Plaster | Plaster | Slight warmth variation. Cracks and patches only on older walls |
| Roofing | Slate or Fabric for thatch | Overhang 1.5–2.5 studs. Ridge cap visible |
| Metal | Metal | Dark iron. Low reflectance. Rust on Ironridge |
| Cloth | Fabric | Thick enough to read. Sagging awnings |
| Ground | Terrain stays locked | Art cover: path edges, gravel, moss cards, ash scatter |
| Water | Terrain water | Keep locked. Dress banks and docks |
| Magic | SmoothPlastic or restrained Neon | Neon only on small inlays, never whole meshes |

## 6. Texture and texel density

- Shared trim sheets: 1024 for props and foliage, 2048 for hero architecture.
- Target density: about 32–64 pixels per stud on hero surfaces, 16–32 on distant foliage.
- One texture family per kit. Do not mix painted, photographic and flat-colour maps.
- Albedo only for most assets. Normal maps are subtle. Roughness stays high.
- No baked harsh shadows that fight the game lighting.

## 7. Architecture rules

| Element | Rule |
|---|---|
| Roof | Pitch 35–50 degrees. Overhangs. Ridge, bargeboard and fascia. Vary gable, hip, lean-to and tower |
| Wall | Plaster infill, timber frame, or stone courses. Never a single untextured slab face |
| Foundation | Stone plinth 1–2 studs. Buried at least 0.5 into terrain. Steps where ground falls |
| Door | 5–6 wide, 8–10 high. Frame, lintel and threshold. Faces the approach |
| Window | Recessed. Sill and shutter or frame. Not painted rectangles |
| Chimney | Stone stack rising 3–5 above the ridge. Cap and soot |
| Trim | Gold only on civic and guild buildings |
| Interior | Walkable floor, one service counter or work zone, clear 6-stud aisles |
| Support | Every porch, jetty and balcony has posts or brackets |

### Building archetypes

| Archetype | How it varies |
|---|---|
| Gatehouse | Two towers or one tower and a wall; roof can be gable or hipped |
| Civic hall | Long gable with a porch or arcade; can gain a bell cupola |
| Open-bay forge | Stone lower storey, timber loft, large chimney, lean-to yard roof |
| Merchant storefront | Street-facing counter, awning, upper loft |
| Warehouse | Tall stone base, loading doors, hoist beam |
| Cottage | Low gable or thatch, garden wall |
| Townhouse | Narrow, two storeys, jettied upper floor |
| Longhouse | Extended single storey with side sheds |
| Waterfront hut | Raised timber floor, net racks, lean roof |
| Training shed | Open front, rack wall, packed yard |

## 8. Foliage

| Species | Region | Canopy | Trunk | Height |
|---|---|---|---|---|
| Haven orchard / yard tree | Haven | Rounded, pruned | Short, slightly bent | 14–22 |
| Softwood | Outerwood | Open, layered | Straight young trunk | 16–26 |
| Oak | Deepwood | Broad, uneven masses | Thick, forked | 22–34 |
| Birch | Deepwood | Light, airy | Pale, slender | 18–28 |
| Willow | Silvermere | Drooping | Leaning over water | 16–24 |
| Ancient | Grove | Massive, broken crown | Gnarled, buttress roots | 36–55 |
| Mountain pine | Ironridge | Irregular tiers | Tapered, wind-bent | 14–28 |
| Burnt deadwood | Ashenwilds | Broken limbs, no leaf mass | Charred, split | 10–26 |
| Cindered hero | Cindered Grove | One surviving limb | Huge split trunk | 30–42 |

Distribution:

- Clusters of 3–7 with one dominant tree.
- Scale variation ±20%. Rotation never repeated in a row.
- Path clearance: trunks at least 6 studs from the path centre.
- Undergrowth in patches: fern, grass tuft, shrub, root, mushroom. Leave bare ground between patches.
- Each species needs at least 3 meshes and 2 canopy variants before a region is dressed.

## 9. Rocks and cliffs

- Families: fieldstone, mossy woodland rock, mountain slate, ancient cut stone, basalt.
- Each family: small, medium, large, and a cliff-cap or ledge piece.
- Grounding: bury 20–35% of the base. No rock sits on a point.
- Group rocks along slopes and path cuts. Do not scatter single potatoes.
- Cliff dressing uses overlapping ledges that follow the existing terrain face.

## 10. Props

| Category | Language |
|---|---|
| Furniture | Thick legs, joinery, worn tops |
| Signage | Carved boards on posts. Icons plus short names. Readable at 25 studs |
| Lanterns | Iron cage, warm glass. PointLight range 12–18, brightness 0.6–1.0 |
| Containers | Crates, barrels, sacks, baskets in use groups of 2–4 |
| Workstations | Tool wall, bench, material pile, waste |
| Fences | Post and rail, stone wall, or wattle. Gaps are intentional |

A prop cluster needs a reason: work, trade, rest, storage, travel or memory.

## 11. Lighting and atmosphere

| Area | Plan |
|---|---|
| Haven day | Warm daylight, soft shadows. Lanterns mark doors and street corners |
| Greenveil | Slightly cooler fill under canopy. Dappled light in clearings |
| Ironridge | Cooler mountain light. Amber work lights at mines |
| Ruins | Soft neutral light. Teal only in inscriptions |
| Ashenwilds | Muted, lower saturation. Ember light only at vents and braziers |
| Caves | Darkness with pools of lantern or crystal light. Keep paths readable |

Global lighting stays one Lighting service. Regional mood comes from local lights, fog-safe colour and art. Do not add per-region lighting scripts in the art pass.

## 12. Magical accents

Magic appears at:

- The Waystone of Haven
- Grove shrine
- Ruin inscriptions and seals
- Rare crystal nodes
- Sanctum gate

Rules: small inlay or crystal, one colour per site, no glowing roofs, no neon trim on ordinary buildings, no bloom on every lantern.

## 13. Scale

| Item | Studs |
|---|---|
| Avatar | 5–6 |
| Door | 5–6 wide, 8–10 high |
| Cottage storey | 10–12 |
| Two-storey house | 20–28 to ridge |
| Civic hall | 28–36 to ridge |
| Landmark | 40–48 |
| Gate opening | 14–16 wide, 14–16 high |
| Town street | 14–18 |
| Lane | 10–12 |
| Wilderness path | 8–14 |
| Bench seat | 2.5 |
| Counter | 3.5–4 |
| NPC clearance | 6-stud radius around each spawn |

## 14. Performance

Provisional targets from `PERFORMANCE_BUDGET.md`: at least 30 FPS on mid mobile.

| Budget | Target |
|---|---|
| Hero building | 8–20k triangles |
| House | 4–10k |
| Tree | 1.5–4k |
| Prop | 300–2k |
| Local lights per district | 6–10 |
| Collision | Box or hull for buildings. Canopy collision off |
| Streaming | Keep StreamingEnabled |

## 15. Positive and negative examples

**Positive — Haven street.** Plaster and timber houses share a stone plinth. Roofs differ in pitch and dormers. A forge chimney rises behind. Lanterns sit at doors. The street is continuous and 16 studs wide.

**Negative — current Haven.** Separate plank boxes sit on lawn. A glowing obelisk stands on mismatched slabs.

**Positive — woodland.** Three oak shapes overlap. Ferns gather at roots. A fallen trunk crosses the slope beside the trail. The path stays open.

**Negative — current Outerwood.** One oak mesh repeated along a bare dirt road.

**Positive — mine.** Timber portal, spoil heap, cart rails, ore bins and a lantern at the mouth.

**Negative — current Old Mines.** A raw hole and identical boulders.

**Positive — ruins.** One carved motif repeats on arch, column and floor. Collapse is one fallen span.

**Negative — current Causeway.** Twelve identical intact columns.

**Positive — ash.** Charred trunks, grey ash drifts, one ember vent.

**Negative — current Ashen Trail.** Every trunk has the same red cracks.

## 16. Visual references

Previews marked **viewed** were inspected during this audit. Others are linked references whose pages could not be fully inspected. Learn the principle. Do not copy the design.

| Category | Reference | Creator / site | Preview | Learn | Do not copy |
|---|---|---|---|---|---|
| MMO town | [Varrock](https://oldschool.runescape.wiki/w/Varrock) | Jagex / OSRS Wiki | Viewed | Dense contiguous city and a central square | Varrock layout or buildings |
| MMO town | [Lumbridge](https://oldschool.runescape.wiki/w/Lumbridge) | Jagex / OSRS Wiki | Linked | Compact starter settlement around services | Lumbridge castle |
| MMO hub | [SkyBlock Hub Island](https://hypixelskyblock.minecraft.wiki/w/Hub_Island) | Hypixel / wiki | Linked | Services clustered around one hub landmark | SkyBlock hub or UI |
| MMO village | [Goldshire](https://warcraft.wiki.gg/wiki/Goldshire) | Blizzard / Warcraft Wiki | Linked | Inn, forge and road as a readable village | Goldshire buildings |
| Medieval village | [Stylized Medieval Market](https://stylarts.artstation.com/projects/rl50O6) | StylArts | Viewed, `docs/phase2-rebuild-evidence/ref_market.jpg` | Enclosed street, varied roofs, landmark tower | The specific market set |
| Medieval village | [Village – Armoury Square](https://trynation71.artstation.com/projects/AZNzxq) | TryNationArtist71 | Linked | Square framed by workshops | Specific armoury |
| Medieval kit | [Stylized Modular Medieval Kit [Roblox]](https://jennifertowne.artstation.com/projects/XgxxEy) | Jennifer Towne | Linked | Modular Roblox-scale medieval pieces | The kit itself |
| Blacksmith | [Stylized Medieval Blacksmith Workshop](https://aliahmedkhan.artstation.com/projects/WKgegD) | Ali Ahmed | Linked | Open work bay, tools and hearth | Workshop layout |
| Market | [SOL Village Market Set](https://wolfy.artstation.com/projects/6LGLy5) | Celio Santos | Linked | Goods that explain each stall | SOL props |
| Forest | [Cozy Forest](https://lenalund.artstation.com/projects/9NrLRa) | Lena Lund | Page loaded; images did not render | Layered cozy woodland | Specific scene |
| Forest | [Stylized Forest Environment](https://panicus.artstation.com/projects/GerLVB) | Johan Gunneröd | Linked | Canopy variation | Specific trees |
| Forest | [Stylized Forest Scene](https://nataliecrabtree.artstation.com/projects/nkZzr) | Natalie Crabtree | Linked | Undergrowth composition | Specific scene |
| Mine | [Stylized Mine Entrance](https://teodorescuflorian.artstation.com/projects/Pm3V4n) | Florian Teodorescu | Linked | Supported mine mouth | Specific entrance |
| Cave | [Stylized Mountain Cave](https://atunnard.artstation.com/projects/X16KEw) | Andrew Tunnard | Linked | Cave massing | Specific cave |
| Mine | [Dwarven Mine](https://oldschool.runescape.wiki/w/Dwarven_Mine) | Jagex / OSRS Wiki | Linked | Readable mining activity | Dwarven mine layout |
| Ruins | [Modular Stylized Temple Ruins](https://tamarab.artstation.com/projects/RnlBYy) | Tamara Besselsen | Linked | One modular ruin language | Temple motifs |
| Ruins | [Ruined Temple](https://albertllin.artstation.com/projects/r9WvgJ) | Albert Llin | Linked | Deliberate collapse | Specific temple |
| Ruins | [Sun temple](https://azamidris.artstation.com/projects/AWxD5) | Azam Idris | Linked | Monumental stair and court | Sun motif |
| Ashen | [Volcanic Wasteland](https://gbt.artstation.com/projects/YGWWm3) | gözde burcu | Linked | Wasteland composition | Lava spectacle |
| Ashen | [HexaWorld Volcano Biome](https://art3mk4.artstation.com/projects/L4GEnR) | Artem Voloshyn | Linked | Volcanic rock families | Hex biome |
| Waterfront | [Catherby](https://oldschool.runescape.wiki/w/Catherby) | Jagex / OSRS Wiki | Viewed | Fishing settlement tight to the shore | Catherby layout |
| Waterfront | [Stylized Fishing Village](https://siapap.artstation.com/projects/GvJv5a) | Anastasia Papaioanou | Linked | Dock life and shore dressing | Specific village |
| Waterfront | [Medieval Lakeside Village](https://younocw.artstation.com/projects/ayNGD8) | Wojciech Tyniec | Linked | Lakeside frontage | Specific village |
| Roblox kit | [Medieval Houses Pack](https://create.roblox.com/store/asset/90144647242803) | NathanosX7 | Viewed thumbnail | Varied roof silhouettes | Closed-shell limitation |
| Roblox kit | [Medieval Market Stalls](https://create.roblox.com/store/asset/83463371033518) | apeiron32 | Viewed thumbnail | Purposeful market props | Toy proportions |
| Roblox kit | [Fantasy Mine Works](https://create.roblox.com/store/asset/133663921665485) | apeiron32 | Viewed thumbnail | Mine work props | Toy proportions |

## 17. Rejection checklist

Reject an asset if any item is true:

1. Blocky cube or voxel construction presented as final art.
2. Generic marketplace look that does not match the kit.
3. Repeated mesh with no variation across a view.
4. Mismatched texel density, photo texture or semi-real shading.
5. Oversized or undersized against the scale table.
6. Floating, intersecting or ungrounded.
7. Overly shiny metal, plastic or wet-looking wood.
8. Over-glowing neon or bloom.
9. Unknown, obfuscated or unnecessary scripts.
10. Unclear licence or paid asset without owner approval.
11. Broken pivot, wrong orientation or missing collision.
12. Blocks a path, NPC, node or camera.
13. Isolated prop with no purpose.
14. Obviously low-quality AI mesh with melted forms.
