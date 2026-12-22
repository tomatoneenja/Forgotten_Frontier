# Temporary generator for Phase 0 registers. Run once; keep or delete after use.
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def write_csv(path: Path, fieldnames: list[str], rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames, extrasaction="ignore")
        w.writeheader()
        for row in rows:
            w.writerow(row)


# --- MVP Traceability -------------------------------------------------------

TRACE_FIELDS = [
    "requirement_id",
    "source_section",
    "requirement",
    "phase",
    "task",
    "implementation_location",
    "test_id",
    "evidence_ref",
    "status",
    "notes",
]


def req(
    rid: str,
    source: str,
    requirement: str,
    phase: int | str,
    task: str = "",
    location: str = "",
    test_id: str = "",
    evidence: str = "",
    status: str = "MISSING",
    notes: str = "",
) -> dict:
    return {
        "requirement_id": rid,
        "source_section": source,
        "requirement": requirement,
        "phase": phase,
        "task": task,
        "implementation_location": location,
        "test_id": test_id,
        "evidence_ref": evidence,
        "status": status,
        "notes": notes,
    }


trace: list[dict] = []

# Phase 0 — verified against this audit
trace += [
    req("P0-0.1-01", "DEVELOPMENT_ROADMAP Sec 0.1", "Cursor project opens from permanent folder", 0, "env-setup", r"D:\Forgotten_Frontier", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.1-02", "DEVELOPMENT_ROADMAP Sec 0.1", "Roblox Studio development place created and opens", 0, "env-setup", "placeId 105526720975275", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE", "Forgotten Frontier — Development; universeId 10792352391"),
    req("P0-0.1-03", "DEVELOPMENT_ROADMAP Sec 0.1", "Git repository initialized", 0, "env-setup", ".git", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.1-04", "DEVELOPMENT_ROADMAP Sec 0.1", "Remote repository configured", 0, "env-setup", "origin/main", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.1-05", "DEVELOPMENT_ROADMAP Sec 0.1", "Initial project commit created", 0, "env-setup", "358e974", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE", "Working tree has uncommitted Phase 0 scaffold/docs"),
    req("P0-0.1-06", "DEVELOPMENT_ROADMAP Sec 0.1", "Rojo and Studio plugin installed and working", 0, "batch-0b", "rokit.toml; default.project.json", "TE-2026-12-21-ROJO-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-ROJO-REVERIFY", "PARTIAL", "CLI build PASS; rojo serve on 34872; live plugin Connect UI not agent-verified (KI-004)"),
    req("P0-0.1-07", "DEVELOPMENT_ROADMAP Sec 0.1", "Studio MCP configured for development place", 0, "env-setup", ".cursor/mcp.json", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.1-08", "DEVELOPMENT_ROADMAP Sec 0.1", "Cursor project rules loaded", 0, "env-setup", ".cursor/rules/; AGENTS.md", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.1-09", "DEVELOPMENT_ROADMAP Sec 0.1", "Project documentation accessible to Cursor", 0, "docs", "docs/; AGENT_START_HERE.md", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.1-10", "DEVELOPMENT_ROADMAP Sec 0.1", "Development and production places kept separate", 0, "ops", "Dev place only open", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "IMPLEMENTED_NOT_VERIFIED", "Creator Hub production place not audited this session"),
    req("P0-0.1-11", "DEVELOPMENT_ROADMAP Sec 0.1", "Studio place/asset backup process documented", 0, "docs", "CONTENT_ASSET_REGISTER.md; AGENT_START_HERE.md", "", "KNOWN_ISSUES.md#KI-005", "PARTIAL", "Cloud place + register notes; formal SOP still thin"),
    req("P0-0.2-01", "DEVELOPMENT_ROADMAP Sec 0.2", "Server/client/shared ownership boundaries", 0, "scaffold", "src/server; src/client; src/shared", "TE-2026-12-21-ROJO-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-ROJO-REVERIFY", "VERIFIED_COMPLETE"),
    req("P0-0.2-02", "DEVELOPMENT_ROADMAP Sec 0.2", "Server and client bootstrapping implemented", 0, "scaffold", "ServerBootstrap; ClientBootstrap", "TE-2026-12-21-PLAYTEST-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-PLAYTEST-REVERIFY", "VERIFIED_COMPLETE", "Prior playtest logs + console residue confirm bootstraps"),
    req("P0-0.2-03", "DEVELOPMENT_ROADMAP Sec 0.2", "Service init order and dependencies explicit", 0, "scaffold", "src/server/ServerBootstrap.server.luau", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "IMPLEMENTED_NOT_VERIFIED", "Order documented in bootstrap comments"),
    req("P0-0.2-04", "DEVELOPMENT_ROADMAP Sec 0.2", "Shared configuration and constants centralized", 0, "scaffold", "src/shared/Config.luau", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.2-05", "DEVELOPMENT_ROADMAP Sec 0.2", "Central item definitions/registry", 0, "later", "", "", "", "MISSING", "Not required for Phase 0 exit beyond stubs"),
    req("P0-0.2-06", "DEVELOPMENT_ROADMAP Sec 0.2", "Central asset registry/catalogue", 0, "docs", "CONTENT_ASSET_REGISTER.md; ASSET_SOURCING_REGISTER.csv", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "PARTIAL", "Tracking registers seeded; in-game asset registry module not yet"),
    req("P0-0.2-07", "DEVELOPMENT_ROADMAP Sec 0.2", "Remote event/function definitions organized", 0, "scaffold", "ReplicatedStorage.Remotes; RemoteNames; RemotesBootstrap", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "PARTIAL", "ProfileStatus remote; Remotes folder present"),
    req("P0-0.2-08", "DEVELOPMENT_ROADMAP Sec 0.2", "Shared type definitions available", 0, "scaffold", "src/shared/Types.luau", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.2-09", "DEVELOPMENT_ROADMAP Sec 0.2", "Logging and error-reporting utilities", 0, "scaffold", "src/shared/Logger.luau", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-0.2-10", "DEVELOPMENT_ROADMAP Sec 0.2", "Reusable utilities limited to genuine shared needs", 0, "scaffold", "src/shared", "", "", "PARTIAL", "Policy: add only when needed"),
    req("P0-0.2-11", "DEVELOPMENT_ROADMAP Sec 0.2", "Basic testing strategy for pure logic", 0, "docs", "tests/README.md", "", "", "PARTIAL", "Strategy documented; automated unit suite not yet"),
    req("P0-0.3-01", "DEVELOPMENT_ROADMAP Sec 0.3", "Player join and leave lifecycle handled", 0, "profile", "ServerBootstrap PlayerAdded/Removing", "TE-2026-12-21-PLAYTEST-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-PLAYTEST-REVERIFY", "VERIFIED_COMPLETE", "Console residue shows PlayerAdded/Removing"),
    req("P0-0.3-02", "DEVELOPMENT_ROADMAP Sec 0.3", "Player profile loading and saving centralized", 0, "profile", "src/server/Services/ProfileService.luau", "TE-2026-12-21-PLAYTEST-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-PLAYTEST-REVERIFY", "PARTIAL", "Centralized; durable path blocked by KI-006"),
    req("P0-0.3-03", "DEVELOPMENT_ROADMAP Sec 0.3", "Data schema versioned", 0, "profile", "PLAYER_DATA_SCHEMA.md; Config.SCHEMA_VERSION=1", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "IMPLEMENTED_NOT_VERIFIED"),
    req("P0-0.3-04", "DEVELOPMENT_ROADMAP Sec 0.3", "Durable vs temporary/session state separated", 0, "profile", "ProfileService envelope + session", "TE-2026-12-21-PLAYTEST-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-PLAYTEST-REVERIFY", "PARTIAL"),
    req("P0-0.3-05", "DEVELOPMENT_ROADMAP Sec 0.3", "Session locking implemented", 0, "profile", "ProfileService sessionLock", "", "", "PARTIAL", "Coded; not multi-server verified"),
    req("P0-0.3-06", "DEVELOPMENT_ROADMAP Sec 0.3", "Autosave and shutdown-save paths", 0, "profile", "StartAutosave; BindToClose", "", "", "PARTIAL", "Coded; skips ephemeral Studio profiles"),
    req("P0-0.3-07", "DEVELOPMENT_ROADMAP Sec 0.3", "Retry and recovery behavior defined", 0, "profile", "PROFILE_LOAD_RETRIES", "", "", "PARTIAL"),
    req("P0-0.3-08", "DEVELOPMENT_ROADMAP Sec 0.3", "Failed loads fail safely; never overwrite inaccessible data", 0, "profile", "ProfileService fail-closed", "TE-2026-12-21-PLAYTEST-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-PLAYTEST-REVERIFY", "PARTIAL", "Ephemeral fallback verified; durable fail-closed needs API Services"),
    req("P0-0.3-09", "DEVELOPMENT_ROADMAP Sec 0.3", "Development data isolated from production", 0, "profile", "FF_Dev_PlayerProfiles_v1", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE", "Dev store name only"),
    req("P0-0.3-10", "DEVELOPMENT_ROADMAP Sec 0.3", "Basic loading and error states visible to players", 0, "profile", "ClientBootstrap FF_LoadState", "TE-2026-12-21-PLAYTEST-REVERIFY", "TEST_EVIDENCE.md#TE-2026-12-21-PLAYTEST-REVERIFY", "VERIFIED_COMPLETE", "Ready UI observed in prior playtest"),
    req("P0-0.4-01", "DEVELOPMENT_ROADMAP Sec 0.4", "Server authoritative for critical outcomes", 0, "policy", "server services", "", "SECURITY_REVIEW.md", "PARTIAL", "Policy locked; no gameplay remotes yet"),
    req("P0-0.4-02", "DEVELOPMENT_ROADMAP Sec 0.4", "Client requests treated as untrusted", 0, "policy", "", "", "SECURITY_REVIEW.md", "PARTIAL"),
    req("P0-0.4-03", "DEVELOPMENT_ROADMAP Sec 0.4", "Server validates range/ownership/qty/cooldown/prereq", 0, "interactable", "", "", "", "MISSING", "Deferred to first tagged interactable"),
    req("P0-0.4-04", "DEVELOPMENT_ROADMAP Sec 0.4", "Remote rate limits and validation", 0, "interactable", "", "", "", "MISSING"),
    req("P0-0.4-05", "DEVELOPMENT_ROADMAP Sec 0.4", "Currency/inventory/rewards via controlled server APIs", 0, "later", "", "", "", "MISSING"),
    req("P0-0.4-06", "DEVELOPMENT_ROADMAP Sec 0.4", "Important transactions atomic or recoverable", 0, "later", "", "", "", "MISSING"),
    req("P0-DOC-01", "PROMPT 0 / AGENT pack", "AGENT_START_HERE.md present", 0, "docs", "AGENT_START_HERE.md", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-DOC-02", "PROMPT 0 / AGENT pack", "AGENT_HANDOFF.md present", 0, "docs", "AGENT_HANDOFF.md", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-DOC-03", "PROMPT 0 / AGENT pack", "ASSET_SOURCING_REGISTER.csv seeded from Part II", 0, "docs", "ASSET_SOURCING_REGISTER.csv", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
    req("P0-DOC-04", "PROMPT 0 / AGENT pack", "SECURITY_REVIEW.md and PERFORMANCE_BUDGET.md present", 0, "docs", "SECURITY_REVIEW.md; PERFORMANCE_BUDGET.md", "TE-2026-12-21-FOUNDATION", "TEST_EVIDENCE.md#TE-2026-12-21-FOUNDATION", "VERIFIED_COMPLETE"),
]

# Later roadmap phases — checklist items as MISSING / POST_MVP
PHASE_ITEMS: list[tuple[str, str, str, int, str]] = [
    # phase, section, requirement, phase_num, task
    ("1.1", "Player interaction", "Interaction detection and prompts", 1, "interaction"),
    ("1.1", "Player interaction", "Context-sensitive prompts for resource nodes and workstations", 1, "interaction"),
    ("1.1", "Player interaction", "Server-side distance and interaction validation", 1, "interaction"),
    ("1.1", "Player interaction", "Interaction cooldowns and invalid-state handling", 1, "interaction"),
    ("1.1", "Player interaction", "Basic NPC interaction foundation", 1, "interaction"),
    ("1.2", "Mining prototype", "Resource-node definitions", 1, "mining"),
    ("1.2", "Mining prototype", "Initial ore/resource types", 1, "mining"),
    ("1.2", "Mining prototype", "Node interaction and progress feedback", 1, "mining"),
    ("1.2", "Mining prototype", "Tool requirements and mining speed", 1, "mining"),
    ("1.2", "Mining prototype", "Successful resource rewards", 1, "mining"),
    ("1.2", "Mining prototype", "Mining XP and progress feedback", 1, "mining"),
    ("1.2", "Mining prototype", "Node depletion and regeneration", 1, "mining"),
    ("1.2", "Mining prototype", "Server-side reward validation", 1, "mining"),
    ("1.2", "Mining prototype", "Failure/cooldown/success feedback", 1, "mining"),
    ("1.3", "Inventory prototype", "Item definitions and stable item identifiers", 1, "inventory"),
    ("1.3", "Inventory prototype", "Stackable material handling", 1, "inventory"),
    ("1.3", "Inventory prototype", "Non-stackable/equipment instance handling", 1, "inventory"),
    ("1.3", "Inventory prototype", "Central inventory add/remove/count/transfer API", 1, "inventory"),
    ("1.3", "Inventory prototype", "Inventory capacity rules", 1, "inventory"),
    ("1.3", "Inventory prototype", "Basic inventory interface", 1, "inventory"),
    ("1.3", "Inventory prototype", "Item icons/names/rarity/descriptions for prototype items", 1, "inventory"),
    ("1.3", "Inventory prototype", "Inventory persistence", 1, "inventory"),
    ("1.3", "Inventory prototype", "Full inventory and invalid request handling", 1, "inventory"),
    ("1.4", "Progression prototype", "XP award API", 1, "progression"),
    ("1.4", "Progression prototype", "Level calculation and XP requirements", 1, "progression"),
    ("1.4", "Progression prototype", "Mining skill progression", 1, "progression"),
    ("1.4", "Progression prototype", "Level-up feedback", 1, "progression"),
    ("1.4", "Progression prototype", "Basic unlock/reward example", 1, "progression"),
    ("1.4", "Progression prototype", "Progress persistence", 1, "progression"),
    ("1.4", "Progression prototype", "Server-side XP grant validation", 1, "progression"),
    ("1.5", "Smithing/crafting prototype", "Central recipe definitions", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Material and quantity requirements", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Workstation interaction", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Server crafting validation", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Atomic material consumption and item output", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Basic crafting interface", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Crafting feedback and error states", 1, "smithing"),
    ("1.5", "Smithing/crafting prototype", "Crafted item persistence", 1, "smithing"),
    ("1.6", "Equipment prototype", "Initial equipment slot model", 1, "equipment"),
    ("1.6", "Equipment prototype", "Equip and unequip operations", 1, "equipment"),
    ("1.6", "Equipment prototype", "Equipment-derived statistic calculations", 1, "equipment"),
    ("1.6", "Equipment prototype", "One meaningful craftable upgrade", 1, "equipment"),
    ("1.6", "Equipment prototype", "Equipment interface and comparison basics", 1, "equipment"),
    ("1.6", "Equipment prototype", "Equipment persistence", 1, "equipment"),
    ("1.7", "Vertical-slice persistence", "Save inventory and material quantities", 1, "persistence"),
    ("1.7", "Vertical-slice persistence", "Save player and skill XP/levels", 1, "persistence"),
    ("1.7", "Vertical-slice persistence", "Save equipment", 1, "persistence"),
    ("1.7", "Vertical-slice persistence", "Save relevant unlocks", 1, "persistence"),
    ("1.7", "Vertical-slice persistence", "Rejoin and restore same state", 1, "persistence"),
    ("1.7", "Vertical-slice persistence", "Abrupt disconnect / failed save scenarios (dev data)", 1, "persistence"),
    ("1.7", "Vertical-slice persistence", "Failed load never creates/saves blank replacement", 1, "persistence"),
]

for section, topic, requirement, phase, task in PHASE_ITEMS:
    rid = f"P{phase}-{section.replace('.', '')}-{len([r for r in trace if r['requirement_id'].startswith(f'P{phase}-{section.replace('.', '')}-')])+1:02d}"
    # simpler sequential per section
    pass

# Rebuild phase 1+ with clean IDs
counters: dict[str, int] = {}


def add_phase(section: str, requirement: str, phase: int, task: str, status: str = "MISSING", notes: str = "") -> None:
    key = f"P{phase}-{section}"
    counters[key] = counters.get(key, 0) + 1
    rid = f"{key}-{counters[key]:02d}"
    trace.append(
        req(
            rid,
            f"DEVELOPMENT_ROADMAP Sec {section}",
            requirement,
            phase,
            task,
            status=status,
            notes=notes,
        )
    )


for section, topic, requirement, phase, task in PHASE_ITEMS:
    add_phase(section, requirement, phase, task)

# Phase 2
for section, items, task in [
    (
        "2.1",
        [
            "Basic weapon attack framework",
            "Weapon definitions and attack properties",
            "Hit detection and server-side damage validation",
            "Damage/stat calculation rules",
            "Player health and defeat handling",
            "Enemy health and damage handling",
            "Cooldowns and attack-state validation",
            "Attack animations and readable hit feedback",
            "Combat XP and reward framework",
            "Respawn behavior and safe recovery",
            "Basic combat balance pass",
        ],
        "combat",
    ),
    (
        "2.2",
        [
            "Data-driven enemy definitions",
            "Health/damage/movement/reward configuration",
            "AI states idle/patrol/alert/chase/attack/return/defeat",
            "Target selection and aggro rules",
            "Attack patterns and telegraphs",
            "Enemy movement and navigation",
            "Spawn/despawn and respawn handling",
            "Loot/drop tables",
            "Distinct enemy families and variants",
            "Elite enemy configuration",
            "Difficulty and group-scaling hooks",
        ],
        "enemies",
    ),
    (
        "2.3",
        [
            "Six rarity tiers Common through Mythic",
            "Named unique items outside standard rarity ladder",
            "Weapons armour accessories gathering tools consumables",
            "Approved equipment slot model including two weapons and two accessories",
            "Stable item instance identifiers for unique equipment",
            "Item statistics and requirements",
            "Tier-based upgrades with defined caps",
            "No item durability system",
            "No item destruction on failed upgrades",
            "Enchantments with limited replaceable slots",
            "Equipment/set bonuses",
            "Multiple loadouts if in MVP scope",
            "Permanent transmog unlock foundation if in MVP",
            "Personal/hybrid loot rules",
            "Boss/event participation eligibility",
            "Reward eligibility / bad-luck protection",
            "Distinct feedback for rare/special drops",
        ],
        "equipment-loot",
    ),
    (
        "2.4-Mining",
        [
            "Multiple ore/resource types and tiers",
            "Tool requirements and speed progression",
            "Mining skill XP and unlocks",
            "Resource locations and rare discoveries",
        ],
        "skills-mining",
    ),
    (
        "2.4-Woodcutting",
        [
            "Multiple tree types and tiers",
            "Tool requirements and speed progression",
            "Wood resources and Woodcutting XP",
            "Unlocks and rare discoveries",
        ],
        "skills-woodcutting",
    ),
    (
        "2.4-Fishing",
        [
            "Multiple fishing locations",
            "Fish varieties and location-specific catches",
            "Rod requirements/progression",
            "Fishing XP and reward feedback",
            "Rare catches and discoveries",
        ],
        "skills-fishing",
    ),
    (
        "2.4-Smithing",
        [
            "Ore processing/refining",
            "Ingots and intermediate materials",
            "Equipment and tool recipes",
            "Smithing progression and unlocks",
            "Batch crafting for supported recipes",
        ],
        "skills-smithing",
    ),
    (
        "2.4-Combat",
        [
            "Enemy progression for first region",
            "Combat XP and unlocks",
            "Weapon progression and build choices",
            "Multiple enemy types and difficulty tiers",
        ],
        "skills-combat",
    ),
    (
        "2.5",
        [
            "One primary currency (name TBD/approved)",
            "Specialized account-bound currencies only where justified",
            "Currency reward sources and optional sinks",
            "No mandatory upkeep costs",
            "NPC merchant framework and reference pricing",
            "Central transaction service",
            "Server-side transaction validation and logging",
            "Basic economy safeguards",
        ],
        "economy",
    ),
    (
        "2.6",
        [
            "Player level and progression",
            "Individual skill levels",
            "Equipment and item progression",
            "Content unlock prerequisites",
            "Collection/region discovery tracking",
            "Basic player profile display",
            "Achievement/title framework where practical",
        ],
        "progression",
    ),
]:
    for item in items:
        add_phase(section, item, 2, task)

# Phase 3
for section, items, task in [
    (
        "3.1",
        [
            "Main town layout and spawn point",
            "Distinctive magical landmark",
            "Main NPC locations",
            "Blacksmith and workstations",
            "Merchant and bank/storage access",
            "Marketplace access point",
            "Skill activity/training areas",
            "Portals/travel points",
            "Signage landmarks and navigation",
            "Social/gathering spaces",
            "Ambient sounds lighting and VFX",
        ],
        "hub",
    ),
    (
        "3.2",
        [
            "Region entrance and hub transition",
            "Four recognizable subareas",
            "Resource-gathering districts for core skills",
            "Enemy camps and patrol routes",
            "Roaming enemies and elite encounters",
            "Outpost or secondary POI",
            "Hidden locations and secrets",
            "Looping/branching paths shortcuts verticality",
            "Landmarks and environmental storytelling",
            "Collectibles and exploration rewards",
            "Region discovery/journal tracking",
        ],
        "region",
    ),
    (
        "3.3",
        [
            "Resource regeneration rules",
            "NPC interaction points",
            "Quest and objective locations",
            "Chests/discoveries",
            "Travel/return-to-hub path",
            "Unlockable area access and prerequisites",
            "Region boundaries and safe transitions",
            "Server/world-state for repeatable content",
        ],
        "world-interaction",
    ),
    (
        "3.4",
        [
            "Reusable modular environment kits",
            "Handcrafted POI combinations",
            "Terrain and landscaping",
            "Trees plants rocks buildings props",
            "Lighting and atmospheric effects",
            "Environmental animation",
            "Ambient audio",
            "Visual navigation cues",
            "Streaming/performance review for target devices",
            "Remove unused assets and instances",
        ],
        "env-art",
    ),
]:
    for item in items:
        add_phase(section, item, 3, task)

# Phase 4–9 condensed but granular
for section, items, task, phase in [
    (
        "4.1",
        [
            "Opening premise and player introduction",
            "Short onboarding/introductory quest arc",
            "Regional mystery and local stakes",
            "Recognizable NPC cast",
            "Short readable dialogue and environmental lore",
            "Main first-region questline",
            "Satisfying local conclusion",
            "Larger mystery hook without requiring sequel",
        ],
        "story",
        4,
    ),
    (
        "4.2",
        [
            "Gathering quests",
            "Combat quests",
            "Crafting quests",
            "Exploration quests",
            "NPC-specific questlines",
            "Multi-stage quests",
            "Optional rewards and unlocks",
            "Quest completion feedback",
            "Dialogue skip/advance reliability",
        ],
        "side-quests",
        4,
    ),
    (
        "4.3",
        [
            "Data-driven quest definitions",
            "Objective types and progress tracking",
            "Quest prerequisites and stages",
            "Quest journal and active tracking",
            "World markers/prompts",
            "Server-authoritative objective completion",
            "Reward validation and delivery",
            "Quest state persistence",
            "Party objective sharing with participation validation",
            "Recovery from disconnects/interrupted interactions",
        ],
        "quest-system",
        4,
    ),
    (
        "4.4",
        [
            "Regional contracts",
            "Gathering objectives",
            "Combat bounties",
            "Optional daily welcome/activity reward structure",
            "Weekly objectives",
            "Rotating bonus activities",
            "Participation-based event rewards",
            "No punitive attendance streak",
        ],
        "repeatables",
        4,
    ),
    (
        "5.1",
        [
            "Dungeon entrance and requirements",
            "Reserved/private instance creation",
            "Solo and flexible party entry",
            "Party-size rules and readiness checks",
            "Difficulty/scaling preserving solo viability",
            "Dungeon layout and navigation",
            "Encounter progression and checkpoints",
            "Enemy groups and encounter mechanics",
            "Reward and completion conditions",
            "Failure reset and re-entry rules",
            "Instance cleanup and lifecycle",
            "Reconnect behavior where feasible",
        ],
        "dungeon",
        5,
    ),
    (
        "5.2",
        [
            "Dungeon boss distinct silhouette",
            "Readable attack patterns and telegraphs",
            "Multiple meaningful phases/behaviors",
            "Server-authoritative damage and completion",
            "Solo/party tuning",
            "Defeat conditions and reward distribution",
            "Replayability and re-entry rules",
        ],
        "dungeon-boss",
        5,
    ),
    (
        "5.3",
        [
            "Reusable event framework",
            "One or two regional event types",
            "Event announcements start/end state",
            "Participation tracking and anti-AFK validation",
            "Contribution/participation reward rules",
            "One regional event boss",
            "Predictable event windows/scheduling",
            "Event cooldown and reset behavior",
        ],
        "events",
        5,
    ),
    (
        "5.4",
        [
            "Guaranteed relevant participation rewards",
            "Rare drops with disclosed rules",
            "Eligibility based on meaningful contribution",
            "Selected bad-luck protection",
            "No rewards for passive AFK alone",
            "Fair solo and group rewards",
            "Rewards do not invalidate progression curve",
        ],
        "reward-balance",
        5,
    ),
    (
        "6.1",
        [
            "Party creation and disbanding",
            "Party invitations accept/decline",
            "Party member list and status",
            "Party leader and transfer",
            "Joining/leaving behavior",
            "Privacy and invitation settings",
            "Ready checks",
            "Dungeon party entry",
            "Shared objective progress with participation validation",
            "Modest cooperative bonuses",
            "Reconnect handling",
        ],
        "party",
        6,
    ),
    (
        "6.2",
        [
            "Player profiles and progression display",
            "Titles and selected achievements",
            "Roblox friends integration",
            "Player inspection",
            "Secure direct trading",
            "Marketplace interactions",
            "Leaderboards if in launch scope",
            "Mute/block controls",
            "Report pathway and moderation process",
            "Privacy controls",
            "Use Roblox-supported chat/safety features only",
        ],
        "social",
        6,
    ),
    (
        "6.3",
        [
            "Guilds post-MVP unless owner changes scope",
            "Player housing post-MVP unless owner changes scope",
        ],
        "post-mvp-social",
        6,
    ),
]:
    for item in items:
        status = "POST_MVP" if section == "6.3" else "MISSING"
        add_phase(section, item, phase, task, status=status)

# Phase 7 UI screens / polish
UI_SCREENS = [
    "Loading screen and loading/error states",
    "Main HUD",
    "Health and combat state display",
    "Currency display",
    "XP and skill progression display",
    "Hotbar/action controls",
    "Inventory UI",
    "Equipment UI",
    "Skill menu",
    "Quest journal and objective tracking",
    "Map/navigation UI",
    "Player profile UI",
    "Settings UI",
    "Notifications and reward feedback",
    "Dialogue UI",
    "Crafting/refining UI",
    "Trading UI",
    "Marketplace UI",
    "Dungeon/event interface and announcements",
]
for item in UI_SCREENS:
    add_phase("7.1", item, 7, "ui")

for item in [
    "Consistent item icon style",
    "Rarity colours plus symbols/borders (not colour-only)",
    "Readable tooltips and descriptions",
    "Equipment comparison",
    "Reward notifications",
    "Loot presentation and special drop feedback",
    "Upgrade feedback",
    "Collection log presentation",
]:
    add_phase("7.2", item, 7, "item-presentation")

for item in [
    "Final logo after world identity established",
    "Consistent colour palette and typography",
    "Shared fantasy design language with regional identities",
    "Finished hub and first-region art pass",
    "Recognizable NPC designs",
    "Distinct enemy silhouettes and families",
    "Weapons armour tools and item icons",
    "Gathering and combat VFX",
    "UI iconography and visual feedback",
    "Consistent lighting and material treatment",
]:
    add_phase("7.3", item, 7, "visual-identity")

for item in [
    "Player gathering animations",
    "Core combat animations",
    "Crafting/workstation animations",
    "Enemy movement and attack animations",
    "Boss animations and readable cues",
    "Core VFX timing aligned with gameplay",
    "Hub and regional ambience",
    "Gathering combat crafting and UI SFX",
    "Level-up and reward sounds",
    "Music for hub region and combat",
    "Volume controls and sensible defaults",
]:
    add_phase("7.4", item, 7, "anim-audio")

for item in [
    "Readable text sizing and contrast",
    "Clear interaction prompts",
    "Rarity not colour-only",
    "Adjustable music and effects volume",
    "Camera settings where appropriate",
    "Responsive UI scaling",
    "Mobile interaction and combat controls",
    "Controller navigation and interactions",
    "Touch targets large enough on mobile",
    "Localization-ready text separated from code",
]:
    add_phase("7.5", item, 7, "a11y")

# Phase 8
for section, items, task in [
    (
        "8.1",
        [
            "Approve primary currency name and rules",
            "Confirm sources and sinks for all currencies",
            "Confirm regional NPC merchant/reference pricing",
            "Global fixed-price marketplace for launch",
            "Partial stacks where designed",
            "Listing fees and transparent transaction fees",
            "Listing state and transaction outcomes clear",
            "Price history/average if in launch scope",
            "Direct trade with double confirmation",
            "Recipient/quantity confirmation and trade-change invalidation",
            "Transaction logs and recovery path",
            "Safeguards against duplication spoofed values replay",
            "Account-bound specialized currencies where required",
            "Buy orders remain post-MVP",
        ],
        "economy-completion",
    ),
    (
        "8.2",
        [
            "Curated shop after core gameplay testing",
            "Earnable cosmetics through play",
            "Cosmetic outfits",
            "Weapon appearances",
            "Emotes",
            "Titles",
            "Cosmetic pet items/appearances",
            "Temporary visual effects/transformations",
            "Cosmetic presets/loadouts",
            "Three or four cohesive permanent cosmetic gamepasses if justified",
            "Recipient-bound cosmetic gifting if included",
            "Clear product names descriptions prices",
            "Secure server-side purchase receipt processing",
            "Idempotent receipt handling and purchase recovery",
            "Test purchases in correct test environment",
            "No paid XP/damage/drop-rate/progression boosts",
            "No paid randomized loot",
            "No misleading urgency or opaque bundles",
        ],
        "monetization",
    ),
    (
        "8.3",
        [
            "First-session completion milestones telemetry",
            "Tutorial/introduction completion telemetry",
            "Time/reach to first meaningful reward",
            "Skill activity and progression distribution",
            "Quest start/completion/abandonment",
            "Dungeon/event participation and completion",
            "Session duration and return rates",
            "Menu/UI friction metrics",
            "Marketplace and economy activity",
            "Purchase outcomes if monetization enabled",
            "Error rates and critical failures",
            "Documented analytics review process",
        ],
        "analytics",
    ),
    (
        "8.4",
        [
            "Event scheduling/configuration process",
            "Content configuration without risky code for small adjustments",
            "Update and deployment procedure",
            "Server/error monitoring",
            "Bug-report process",
            "Player feedback process",
            "Community moderation procedure",
            "Update announcement process",
            "Rollback procedure",
            "Incident response for data/economy/security",
            "Restricted staff/developer permissions",
        ],
        "live-ops",
    ),
]:
    for item in items:
        status = "POST_MVP" if "Buy orders" in item else "MISSING"
        notes = "Owner approval required before activating monetization" if section == "8.2" else ""
        add_phase(section, item, 8, task, status=status, notes=notes)

# Phase 9 QA / launch
for section, items, task in [
    (
        "9.1",
        [
            "Functional playthrough of all five skill loops",
            "Combat encounter suite",
            "Quest suite",
            "Dungeon and boss suite",
            "Event suite",
            "Inventory equipment crafting economy suite",
            "Party trade marketplace suite",
            "Save/rejoin suite",
            "Failure and invalid-input suite",
            "Security/exploit attempt suite (authorized)",
            "Performance suite PC/mobile/controller",
            "Accessibility and readability suite",
        ],
        "qa",
    ),
    (
        "9.2",
        [
            "Closed playtest with unfamiliar players",
            "Feedback triage into tasks",
            "Critical bugs fixed or accepted with mitigation",
            "Onboarding clarity validated",
            "Economy and progression feel validated",
            "No known critical data-loss paths",
        ],
        "playtest",
    ),
    (
        "9.3",
        [
            "Store page assets and copy prepared",
            "Experience icon and thumbnails accurate",
            "Short trailer/screenshots from real gameplay",
            "Community rules and support pathway",
            "Launch announcement plan",
            "No promises of unfinished features",
        ],
        "publicity",
    ),
    (
        "9.4",
        [
            "Production place/environment configured separately",
            "Production DataStores isolated from development",
            "Permissions and publish rights confirmed",
            "Monetization products inactive until approved",
            "Rollback plan documented",
            "Launch checklist completed and owner-approved",
        ],
        "launch-ops",
    ),
]:
    for item in items:
        add_phase(section, item, 9, task)

# Explicit out-of-MVP / constraints
for item, notes in [
    ("No Roblox private servers in planned feature set", "Decision #257 supersedes #217"),
    ("Guilds out of MVP", ""),
    ("Housing out of MVP", ""),
    ("Extra regions beyond hub+first region out of MVP", ""),
    ("Extra skills beyond five launch skills out of MVP", ""),
    ("Buy orders out of MVP", ""),
    ("No paid gameplay boosts / XP / damage / drop-rate advantages", "Decisions #272/#274 supersede #266"),
    ("No paid randomized rewards", ""),
    ("No additional premium currency or MVP subscription", ""),
]:
    add_phase("POST-MVP", item, "POST_MVP", "scope", status="POST_MVP", notes=notes)

# Part II asset categories as individual requirements (traceability)
ASSET_CATS = []  # filled below with same list as sourcing register


# --- Asset sourcing register ------------------------------------------------

ASSET_FIELDS = [
    "AssetKey",
    "DisplayName",
    "Category",
    "Subcategory",
    "Phase",
    "Priority",
    "SourceType",
    "Creator",
    "AssetId",
    "SourceURL",
    "DateChecked",
    "Price",
    "RightsStatus",
    "Attribution",
    "ScriptsPresent",
    "ScriptsReviewed",
    "Dependencies",
    "RigOrFormat",
    "Scale",
    "Pivot",
    "Collision",
    "TextureOrAudioBudget",
    "PerformanceStatus",
    "ApprovalStatus",
    "StudioPath",
    "PlaceholderPath",
    "ReplacementBrief",
    "TestEvidence",
    "Notes",
    "SourcingStatus",
]


def asset_row(
    key: str,
    name: str,
    category: str,
    subcategory: str,
    phase: str,
    priority: str = "MVP",
    notes: str = "",
) -> dict:
    return {
        "AssetKey": key,
        "DisplayName": name,
        "Category": category,
        "Subcategory": subcategory,
        "Phase": phase,
        "Priority": priority,
        "SourceType": "",
        "Creator": "",
        "AssetId": "",
        "SourceURL": "",
        "DateChecked": "",
        "Price": "",
        "RightsStatus": "",
        "Attribution": "",
        "ScriptsPresent": "",
        "ScriptsReviewed": "",
        "Dependencies": "",
        "RigOrFormat": "",
        "Scale": "",
        "Pivot": "",
        "Collision": "",
        "TextureOrAudioBudget": "",
        "PerformanceStatus": "",
        "ApprovalStatus": "NOT REVIEWED",
        "StudioPath": "",
        "PlaceholderPath": "",
        "ReplacementBrief": "",
        "TestEvidence": "",
        "Notes": notes,
        "SourcingStatus": "NOT SOURCED",
    }


assets: list[dict] = []

# A. World / hub
hub_items = [
    ("HUB-ENTRY-ARCH", "Town entry arch/gate and sign", "World", "Hub"),
    ("HUB-PLAZA-LANDMARK", "Central plaza landmark fountain or magical beacon", "World", "Hub"),
    ("HUB-NOTICE-BOARD", "Notice board", "World", "Hub"),
    ("HUB-MAIN-ROAD", "Main road", "World", "Hub"),
    ("HUB-SECONDARY-LANES", "Secondary lanes", "World", "Hub"),
    ("HUB-STAIRS-RAMPS", "Stairs/ramps", "World", "Hub"),
    ("HUB-SAFE-SPAWN", "Safe spawn area", "World", "Hub"),
    ("HUB-BUILDING-SHELLS", "Building shells", "World", "Hub"),
    ("HUB-MODULAR-WALL-KIT", "Modular wall/roof/door/window kit", "World", "Hub"),
    ("HUB-INN-EXTERIOR", "Inn/rest area exterior", "World", "Hub"),
    ("HUB-INN-INTERIOR", "Inn/rest area interior", "World", "Hub"),
    ("HUB-BLACKSMITH-EXTERIOR", "Blacksmith exterior", "World", "Hub"),
    ("HUB-FORGE-INTERIOR", "Forge interior", "World", "Hub"),
    ("HUB-ANVIL", "Anvil", "World", "Hub"),
    ("HUB-FURNACE", "Furnace", "World", "Hub"),
    ("HUB-BELLOWS", "Bellows", "World", "Hub"),
    ("HUB-TOOL-RACKS", "Tool racks", "World", "Hub"),
    ("HUB-MERCHANT-STALL", "General merchant stall/shop", "World", "Hub"),
    ("HUB-MERCHANT-INTERIOR", "Merchant shop interior", "World", "Hub"),
    ("HUB-DISPLAY-COUNTERS", "Display counters/shelves/signage", "World", "Hub"),
    ("HUB-FISHING-WATERFRONT", "Fishing access/waterfront", "World", "Hub"),
    ("HUB-BANK-KIOSK", "Bank/storage building or kiosk", "World", "Hub"),
    ("HUB-MARKETPLACE-KIOSK", "Marketplace access kiosk/board", "World", "Hub"),
    ("HUB-QUEST-BOARD", "Quest/contract board", "World", "Hub"),
    ("HUB-TRAINING-AREA", "Training area/target dummies", "World", "Hub"),
    ("HUB-SKILL-STATIONS", "Skill station props", "World", "Hub"),
    ("HUB-PARTY-AREA", "Party/social gathering area", "World", "Hub"),
    ("HUB-NPC-HOMES", "NPC homes/workstations", "World", "Hub"),
    ("HUB-PROP-LANTERNS", "Lanterns", "World", "HubProps"),
    ("HUB-PROP-BANNERS", "Banners/flags", "World", "HubProps"),
    ("HUB-PROP-CRATES", "Crates/barrels", "World", "HubProps"),
    ("HUB-PROP-CARTS", "Carts", "World", "HubProps"),
    ("HUB-PROP-BENCHES", "Benches/planters", "World", "HubProps"),
    ("HUB-PROP-FENCES", "Fences/bridges", "World", "HubProps"),
    ("HUB-PROP-LAMPS-SIGNS", "Lamps/signs/clutter props", "World", "HubProps"),
    ("HUB-AMBIENT-NPC-PATHS", "Hub ambient NPC paths/idle spots", "World", "Hub"),
    ("HUB-SKYLINE", "Hub background skyline and distant mountains", "World", "Hub"),
    ("HUB-SPAWN-VFX", "Spawn VFX", "VFX", "Hub"),
    ("HUB-SAFEZONE-MARKER", "Safe-zone marker", "World", "Hub"),
    ("HUB-TRAVEL-PORTAL", "Travel portal/gate", "World", "Hub"),
]
for key, name, cat, sub in hub_items:
    assets.append(asset_row(key, name, cat, sub, "3", notes="Part II Sec A Hub"))

for i in range(1, 5):
    prefix = f"SUB{i}"
    for suffix, name in [
        ("LANDMARK", "Dominant landmark silhouette"),
        ("ENTRANCE", "Subarea entrance/transition landmark"),
        ("MAIN-PATH", "Main path"),
        ("LOOP-A", "Loop/branch A"),
        ("LOOP-B", "Loop/branch B"),
        ("SHORTCUT", "Shortcut or traversal unlock"),
        ("RESOURCE-DISTRICT", "Resource district"),
        ("ENEMY-SPACE", "Enemy encounter space/camp/patrol"),
        ("LORE-LANDMARK", "Exploration collectible/lore landmark"),
        ("SECRET", "Secret/hidden location"),
        ("VIGNETTE", "Environmental storytelling vignette"),
        ("PALETTE", "Palette/material/foliage set"),
        ("AMBIENCE", "Local ambient audio bed"),
        ("SIGNAGE", "Navigation signage/landmarks"),
        ("BOUNDS", "Out-of-bounds boundary treatment"),
        ("DAYNIGHT", "Day/night lighting response"),
        ("PERF-PASS", "Performance and mobile readability pass"),
    ]:
        assets.append(
            asset_row(
                f"{prefix}-{suffix}",
                f"Subarea {i} — {name}",
                "World",
                f"Subarea{i}",
                "3",
                notes="Part II Sec A Forgotten Frontier subareas; names provisional",
            )
        )

for key, name in [
    ("OUTPOST-EXTERIOR", "Outpost exterior structure and signage"),
    ("OUTPOST-SAFEZONE", "Outpost safe-zone visual boundary"),
    ("OUTPOST-NPC", "Outpost NPC/service point(s)"),
    ("OUTPOST-SERVICES", "Outpost restock/quest/contract if approved"),
    ("OUTPOST-STORAGE", "Outpost storage/merchant if explicitly in design"),
    ("OUTPOST-SPAWN", "Outpost spawn/respawn/checkpoint marker"),
    ("OUTPOST-PROPS", "Outpost ambient props lighting local audio"),
]:
    assets.append(asset_row(key, name, "World", "Outpost", "3", notes="Part II Sec A Outpost"))

for key, name in [
    ("KIT-FLOOR", "Modular floor pieces"),
    ("KIT-WALL", "Modular wall pieces"),
    ("KIT-CORNER", "Modular corner pieces"),
    ("KIT-PILLAR", "Modular pillar/arch"),
    ("KIT-STAIRS", "Modular stairs/ramp/platform"),
    ("KIT-BRIDGE", "Modular bridge/rail/fence"),
    ("KIT-ROOF", "Modular roof/trim"),
    ("KIT-DOOR-WINDOW", "Modular door/window"),
    ("KIT-BEAM", "Modular beam/support"),
    ("KIT-ROCK-CLIFF", "Rock/cliff formations"),
    ("KIT-TERRAIN-MAT", "Ground/terrain materials"),
    ("KIT-PATH", "Path pieces"),
    ("KIT-RUBBLE", "Rubble/roots"),
    ("KIT-FOLIAGE-GRASS", "Grass/shrubs/flowers"),
    ("KIT-TREES", "Trees/stumps/fallen logs"),
    ("KIT-MUSHROOMS-VINES", "Mushrooms/vines"),
    ("KIT-WATER", "Water edges/shallow water/waterfalls"),
    ("KIT-CAVE", "Cave pieces/crystals"),
    ("KIT-ORE-DEPOSITS", "Ore deposit props"),
    ("KIT-FISHING-SPOT", "Fishing spot props"),
    ("KIT-PROP-CRATES", "Common crates/barrels/sacks/baskets"),
    ("KIT-PROP-TOOLS", "Common tools/signs/torches/lanterns"),
    ("KIT-PROP-CHAINS", "Chains/ropes/carts"),
    ("KIT-PROP-CAMP", "Campfires/tents/tables/chairs"),
    ("KIT-PROP-CLUTTER", "Books/scrolls/jars/bottles/clutter"),
    ("KIT-LIGHTING", "Lighting fixtures/particles/decals"),
    ("KIT-EMITTERS", "Ambient emitters and sound emitters"),
    ("KIT-COLLISION-PROXIES", "Collision proxies / interaction anchors / nav markers"),
]:
    assets.append(asset_row(key, name, "World", "SharedKit", "3", notes="Part II Sec A Shared environment kit"))

# B. Characters / equipment
for key, name in [
    ("PLAYER-R15-BASELINE", "R15-compatible default movement baseline"),
    ("PLAYER-STARTER-OUTFIT", "Starter adventurer outfit/accessory"),
    ("PLAYER-WEAPON-GRIPS", "Weapon/tool grip attachments"),
    ("PLAYER-DUAL-WEAPON-DISPLAY", "Two active weapon display states"),
    ("PLAYER-EQ-ATTACH-POINTS", "Equipment attachment points (helmet/chest/legs/boots/accessories)"),
    ("PLAYER-PET-OFFSET", "Cosmetic companion attachment/follow offset"),
    ("PLAYER-NAMEPLATE", "Character nameplate/health/status display rules"),
    ("PLAYER-PREVIEW-MANNEQUIN", "Appearance preview mannequin/viewport"),
    ("PLAYER-TRANSMOG-RIG", "Optional transmog preview rig"),
]:
    assets.append(asset_row(key, name, "Character", "Player", "2-7", notes="Part II Sec B Player"))

for key, name in [
    ("NPC-BASE-RIG", "Reusable NPC base rig and style guide"),
    ("NPC-UNIQUE-SILHOUETTE", "Per-named-NPC unique silhouette/accessory/colour cue"),
    ("NPC-FACE-OUTFIT", "Per-named-NPC face/appearance and outfit kit"),
    ("NPC-IDLE-TALK-GESTURE", "NPC idle/talk/gesture/service animations"),
    ("NPC-NAMEPLATE-ROLE", "NPC nameplate and role indicator"),
    ("NPC-INTERACT-ANCHOR", "NPC interaction anchor / dialogue camera framing"),
    ("NPC-COLLISION-PATH", "NPC collision pathing idle location"),
    ("NPC-PORTRAIT", "Dialogue portrait/icon if used"),
    ("NPC-SERVICE-PROP", "Service-specific props"),
    ("NPC-AMBIENT-VARIANTS", "Ambient NPC generic variants"),
]:
    assets.append(asset_row(key, name, "Character", "NPC", "4", notes="Part II Sec B NPCs"))

for key, name in [
    ("ENEMY-BASE-RIG", "Enemy base rig/mesh/model (per family)"),
    ("ENEMY-SILHOUETTE", "Enemy readable silhouette"),
    ("ENEMY-ANIM-SET", "Enemy idle/locomotion/alert/attack/hit/defeat anim set"),
    ("ENEMY-HEALTHBAR", "Enemy health bar/elite marker/status"),
    ("ENEMY-WEAPON-ATTACH", "Enemy weapon/held prop attachments"),
    ("ENEMY-VFX-HOOKS", "Enemy VFX hooks for telegraphs/attacks"),
    ("ENEMY-AUDIO-HOOKS", "Enemy footstep/attack/hit/defeat audio hooks"),
    ("ENEMY-HITBOX-NAV", "Enemy hitbox and navigation validation"),
    ("ENEMY-VARIANT", "Optional enemy visual variant"),
    ("BOSS-PHASE-PRESENTATION", "Boss phase transition/signature/vulnerability/defeat presentation"),
]:
    assets.append(asset_row(key, name, "Character", "Enemy", "2-5", notes="Part II Sec B Enemy families"))

for key, name in [
    ("ICON-WEAPON-FAMILIES", "Weapon family icons with clear silhouettes"),
    ("ICON-ARMOUR-SETS", "Armour set silhouettes helmet/chest/legs/boots"),
    ("ICON-ACCESSORIES", "Accessory icons"),
    ("ICON-TOOLS", "Pickaxe/axe/fishing rod/smithing tool icons"),
    ("ICON-CONSUMABLES", "Consumable and material icons"),
    ("ICON-ORE-WOOD-FISH-INGOT", "Ore/wood/fish/ingot icons"),
    ("ICON-QUEST-SPECIAL", "Quest/collectible/artifact/journal/key/boss token icons"),
    ("ICON-RARITY-TREATMENTS", "Six rarity treatments symbol/border/colour"),
    ("ICON-UNIQUE-FRAME", "Named unique item icon frame"),
    ("UI-INV-SLOT-BG", "Inventory slot backgrounds equipped/locked/favourite markers"),
    ("UI-ITEM-VIEWPORT", "3D preview mannequin or item viewport"),
]:
    assets.append(asset_row(key, name, "UI", "ItemIcons", "1-7", notes="Part II Sec B Equipment and item icons"))

# C. UI system
for key, name in [
    ("UI-COLOR-TOKENS", "Shared colour tokens dark slate/gold/teal"),
    ("UI-TYPOGRAPHY", "Typography scale and text styles"),
    ("UI-SPACING-STATES", "Spacing radius borders shadows interaction states"),
    ("UI-ICON-FAMILY", "UI icon family consistent style"),
    ("UI-COMP-PANEL", "Panel/modal/tooltip/tab components"),
    ("UI-COMP-CONTROLS", "Button/segmented/slider/toggle/checkbox/dropdown"),
    ("UI-COMP-LISTS", "Scroll list/grid/badge/progress/notification"),
    ("UI-COMP-STATES", "Empty/loading/error/confirmation dialog components"),
    ("UI-SOUND-FAMILY", "UI sound family"),
    ("UI-TRANSITIONS", "Short UI transition animations"),
    ("UI-SAFE-AREA", "Safe-area layout rules and responsive constraints"),
]:
    assets.append(asset_row(key, name, "UI", "System", "7", notes="Part II Sec C Global system"))

ui_screens = [
    ("UI-SCR-LOADING", "Loading/connecting/reconnecting screen"),
    ("UI-SCR-ONBOARDING", "First-time onboarding prompts and tutorial objective"),
    ("UI-SCR-HUD", "Main HUD health/resources/currency/XP/activity/objective"),
    ("UI-SCR-SKILL-NOTIF", "Skill XP/level-up notification"),
    ("UI-SCR-INTERACT-PROMPT", "Interaction prompt hold progress unavailable reason"),
    ("UI-SCR-INVENTORY", "Inventory screen"),
    ("UI-SCR-EQUIPMENT", "Equipment/loadout screen"),
    ("UI-SCR-SKILLS", "Skills screen five skills milestones specializations"),
    ("UI-SCR-COMBAT-HOTBAR", "Combat hotbar/action UI cooldown feedback"),
    ("UI-SCR-QUEST-JOURNAL", "Quest journal"),
    ("UI-SCR-OBJECTIVE-TRACKER", "Pinned objective tracker"),
    ("UI-SCR-DIALOGUE", "Dialogue panel with bounded choices"),
    ("UI-SCR-MAP", "Map/minimap/compass"),
    ("UI-SCR-CRAFTING", "Crafting/refining screen"),
    ("UI-SCR-MERCHANT", "Merchant/shop screen"),
    ("UI-SCR-BANK", "Bank/storage screen if included"),
    ("UI-SCR-MARKETPLACE", "Marketplace screens"),
    ("UI-SCR-TRADE", "Direct trade screens"),
    ("UI-SCR-PARTY", "Party panel invite privacy ready check"),
    ("UI-SCR-GROUP-FINDER", "Group finder only if approved"),
    ("UI-SCR-PROFILE", "Player profile and privacy controls"),
    ("UI-SCR-COLLECTIONS", "Collections/achievement/title display"),
    ("UI-SCR-COSMETICS", "Cosmetic wardrobe/pet/emote preview"),
    ("UI-SCR-SETTINGS", "Settings audio/graphics/UI scale/reduced motion/camera"),
    ("UI-SCR-SOCIAL-WHEEL", "Social interaction wheel emotes signals"),
    ("UI-SCR-NOTIFICATIONS", "Notifications event boss dungeon results"),
    ("UI-SCR-REPORT", "Report/mute/block UI"),
    ("UI-SCR-NEWS", "In-game news/update panel"),
    ("UI-SCR-NETWORK-ERRORS", "Error/retry/offline states for network screens"),
    ("UI-SCR-PURCHASE", "Purchase preview/confirmation/receipt if cosmetics enabled"),
]
for key, name in ui_screens:
    assets.append(asset_row(key, name, "UI", "Screens", "7", notes="Part II Sec C Screens"))

# D. Animation
for key, name in [
    ("ANIM-PLAYER-IDLE", "Player idle / alternate idle"),
    ("ANIM-PLAYER-WALK-RUN", "Player walk/run"),
    ("ANIM-PLAYER-JUMP-FALL-LAND", "Player jump/fall/land"),
    ("ANIM-PLAYER-CLIMB-SWIM", "Player climb/swim if used"),
    ("ANIM-TOOL-HOLD", "Tool idle/hold pickaxe/axe/rod/smithing"),
    ("ANIM-WEAPON-IDLE", "Weapon idle per weapon family"),
    ("ANIM-EQUIP-SWAP", "Equip/unequip and weapon swap"),
    ("ANIM-EMOTES", "Emote/quick social gestures"),
    ("ANIM-MINING", "Mining wind-up/strike/recovery"),
    ("ANIM-WOODCUTTING", "Woodcutting wind-up/chop/recovery"),
    ("ANIM-FISHING", "Fishing cast/wait/bite/reel/fail"),
    ("ANIM-SMITHING", "Smithing hammering/refining/craft complete"),
    ("ANIM-COLLECT-CHEST", "Collect/pickup and chest open"),
    ("ANIM-NPC-SERVICE", "NPC service/talk gestures"),
    ("ANIM-COMBAT-BASIC", "Weapon-family basic attacks/combos"),
    ("ANIM-COMBAT-HEAVY", "Heavy/charged attack if in design"),
    ("ANIM-COMBAT-DEFENSE", "Block/guard/dodge/roll if in design"),
    ("ANIM-PLAYER-HIT-DEFEAT", "Hit reaction/stagger/knockback/defeat/respawn"),
    ("ANIM-ENEMY-SET", "Enemy idle/patrol/alert/attack/hit/defeat"),
    ("ANIM-BOSS-SIGNATURE", "Boss signature moves and phase changes"),
    ("ANIM-VICTORY", "Victory/loot celebration where suitable"),
]:
    assets.append(asset_row(key, name, "Animation", "Gameplay", "2-7", notes="Part II Sec D Animation"))

# E. VFX
for key, name in [
    ("VFX-GATHER-HIT", "Gathering hit spark/dust"),
    ("VFX-NODE-DEPLETE", "Node depleted"),
    ("VFX-NODE-RESPAWN", "Resource respawn"),
    ("VFX-WOOD-CHIPS", "Wood chips/leaves"),
    ("VFX-FISH-WATER", "Fishing water ripple/bite splash/catch reveal"),
    ("VFX-SMITHING", "Smithing sparks/forge glow/refining success"),
    ("VFX-COMBAT-HIT", "Combat hit impact by damage family"),
    ("VFX-CRIT", "Critical cue if applicable"),
    ("VFX-BLOCK", "Block/deflect cue if applicable"),
    ("VFX-DEFEAT", "Defeat effect"),
    ("VFX-XP-LEVELUP", "Skill XP gain/level-up/milestone/specialization"),
    ("VFX-LOOT", "Loot drop/rarity reveal/valuable pickup/chest open"),
    ("VFX-QUEST", "Quest accept/update/complete"),
    ("VFX-DISCOVERY", "Rare discovery/landmark/artifact"),
    ("VFX-BOSS", "Boss spawn/phase/telegraph/defeat"),
    ("VFX-EVENT", "Regional event start/contribution/milestone/result"),
    ("VFX-DUNGEON", "Dungeon entry/exit/complete"),
    ("VFX-TELEPORT", "Teleport/travel"),
    ("VFX-COSMETIC", "Cosmetic pet/emote effects"),
    ("VFX-UI", "UI hover/click/confirm/error/loading"),
]:
    assets.append(asset_row(key, name, "VFX", "Gameplay", "2-7", notes="Part II Sec E VFX; needs low-cost fallback"))

# F. Audio
for key, name in [
    ("AUD-HUB-AMBIENCE", "Hub ambience bed"),
    ("AUD-SUBAREA-AMBIENCE", "Subarea ambience beds (per area)"),
    ("AUD-INTERIOR-AMBIENCE", "Interior/forge/water/cave/forest/wind ambience"),
    ("AUD-FOOTSTEPS", "Player footsteps by surface family"),
    ("AUD-UI", "UI open/close/click/confirm/back/error"),
    ("AUD-INTERACT", "Interaction prompt feedback"),
    ("AUD-MINING", "Mining strike/depletion/respawn"),
    ("AUD-WOODCUTTING", "Woodcutting chop/tree fall/pickup"),
    ("AUD-FISHING", "Fishing cast/bite/reel/catch"),
    ("AUD-SMITHING", "Smithing hammer/refine/craft success/failure"),
    ("AUD-COMBAT", "Combat swings/impacts/alerts/attacks/hits/defeat"),
    ("AUD-PROGRESSION", "XP/level-up/unlock/quest SFX"),
    ("AUD-LOOT-STINGERS", "Loot rarity stingers (restrained)"),
    ("AUD-BOSS", "Boss warning/phase/attack/defeat"),
    ("AUD-EVENT", "Event announcement/result"),
    ("AUD-DUNGEON", "Dungeon entry/encounter/complete"),
    ("AUD-PARTY-TRADE", "Party invite/ready check/trade confirmation"),
    ("AUD-MUSIC-HUB", "Hub theme"),
    ("AUD-MUSIC-REGION", "Region theme(s)"),
    ("AUD-MUSIC-COMBAT", "Combat music layer"),
    ("AUD-MUSIC-DUNGEON", "Dungeon/boss music layer"),
    ("AUD-MUSIC-EVENT", "Optional event theme"),
]:
    assets.append(asset_row(key, name, "Audio", "Gameplay", "3-7", notes="Part II Sec F Audio"))

# G. Marketing
for key, name in [
    ("MKT-LOGO", "Approved game logo/emblem and wordmark"),
    ("MKT-ICON", "Roblox experience icon"),
    ("MKT-THUMBNAILS", "Thumbnail set showing actual gameplay"),
    ("MKT-TRAILER", "Accurate short gameplay trailer"),
    ("MKT-SCREENSHOTS", "Screenshot set hub/region/skills/combat/dungeon/party/cosmetics"),
    ("MKT-STORE-COPY", "Short feature descriptions and store-page copy"),
    ("MKT-COMMUNITY", "Community rules update-note template bug-report instructions"),
]:
    assets.append(asset_row(key, name, "Marketing", "PreRelease", "9", priority="LAUNCH", notes="Part II Sec G Marketing; pre-release only"))

# Existing Studio graybox placeholders already present
for key, name, path in [
    ("PLACEHOLDER-BASEPLATE", "Baseplate graybox floor", "Workspace.Baseplate"),
    ("PLACEHOLDER-SPAWN", "Default SpawnLocation", "Workspace.SpawnLocation"),
    ("PLACEHOLDER-TERRAIN", "Default Terrain", "Workspace.Terrain"),
]:
    row = asset_row(key, name, "World", "Graybox", "0", priority="TEMP", notes="Studio default; PLACEHOLDER")
    row["SourcingStatus"] = "PLACEHOLDER_IN_PLACE"
    row["StudioPath"] = path
    row["ApprovalStatus"] = "DRAFT"
    row["SourceType"] = "Studio default"
    assets.append(row)

# Traceability rows for each asset category
for a in assets:
    if a["AssetKey"].startswith("PLACEHOLDER-"):
        continue
    counters_key = "ASSET"
    counters[counters_key] = counters.get(counters_key, 0) + 1
    rid = f"ASSET-{counters[counters_key]:03d}"
    trace.append(
        req(
            rid,
            "PROMPT PACK Part II",
            a["DisplayName"],
            a["Phase"],
            "asset-sourcing",
            status="MISSING",
            notes=f"{a['Category']}/{a['Subcategory']}; see ASSET_SOURCING_REGISTER.csv#{a['AssetKey']}",
        )
    )

write_csv(ROOT / "MVP_TRACEABILITY.csv", TRACE_FIELDS, trace)
write_csv(ROOT / "ASSET_SOURCING_REGISTER.csv", ASSET_FIELDS, assets)
print(f"Wrote {len(trace)} traceability rows and {len(assets)} asset rows")
