# Technical Architecture — Forgotten Frontier

## 1. Non-negotiable operating principles

1. The server owns authoritative game state. The client provides input and presentation.
2. Git/filesystem owns Rojo-managed code and configuration. Studio owns authored world geometry, Terrain, placements and visual scenes in this partially managed workflow.
3. Profile, item-definition, inventory, progression and transaction changes flow through centralized services.
4. Durable data is versioned and migrated. Failed loads never silently create/overwrite defaults.
5. Every remote request validates payload shape, bounds, ownership, state, distance, cooldown, permission and request frequency.
6. Build only the architecture needed for the next milestone. Avoid empty service scaffolds and speculative frameworks.
7. Do not edit the same Rojo-managed script concurrently through Cursor and Studio MCP.

## 2. Recommended Studio hierarchy

```text
DataModel
├── ReplicatedStorage
│   ├── Shared
│   │   ├── Config
│   │   ├── Types
│   │   ├── Definitions
│   │   └── Utilities
│   └── Remotes
│       ├── Combat
│       ├── Inventory
│       ├── Skills
│       ├── Quests
│       ├── Party
│       └── UI
├── ServerScriptService
│   └── Server
│       ├── Bootstrap.server.luau
│       ├── Services
│       │   ├── ProfileService
│       │   ├── TransactionService
│       │   ├── InventoryService
│       │   ├── ProgressionService
│       │   ├── CombatService
│       │   ├── GatheringService
│       │   ├── QuestService
│       │   ├── EconomyService
│       │   └── RemoteValidationService
│       └── Tests
├── ServerStorage
│   ├── Templates
│   └── ServerOnlyAssets
├── StarterPlayer
│   └── StarterPlayerScripts
│       └── Client
│           ├── Bootstrap.client.luau
│           ├── Controllers
│           └── UI
├── StarterGui
│   └── GameUI
└── Workspace
    ├── World
    ├── Interactables
    ├── ResourceNodes
    ├── EnemySpawns
    └── NPCs
```

This is a target organization, not a command to create every folder and empty service immediately. Only add a service when the next feature needs it. Anything in `ReplicatedStorage` is visible to clients; never place private server logic or secret values there.

## 3. Filesystem / Rojo layout

```text
ForgottenFrontier/
├── README.md
├── default.project.json
├── rokit.toml
├── .gitignore
├── .cursor/
│   └── rules/game-project.mdc
├── docs/
├── src/
│   ├── server/
│   ├── shared/
│   └── client/
├── assets/       # source files and approved asset metadata
└── tests/
```

Use **partially managed Rojo**: code and shared configuration are managed as files in Git; Studio remains authoritative for level layout, Terrain and the evolving scene. Roblox documents this as the usual fit for most teams using Git. Rojo is community-maintained; pin the CLI/plugin versions together and test upgrades before adopting them.

## 4. Service responsibilities and contracts

- **ProfileService:** load, validate, session-lock, migrate, snapshot, save and release profiles. Owns the only persistent profile mutation API.
- **TransactionService:** validates and applies idempotent currency/item transactions, handles preconditions and recovery metadata.
- **ItemDefinitionRegistry:** immutable definitions by stable ID; separates static item data from player-owned instances.
- **InventoryService:** add/remove/move/equip/unequip; validates capacity, ownership, binding and slot/category compatibility.
- **ProgressionService:** awards XP, calculates levels, grants milestones and manages skill/mastery progression.
- **CombatService:** validates attack requests and resolves hit, cooldown, range, damage and eligibility on the server.
- **GatheringService:** validates resource node state, tool, skill, range, timing and reward eligibility.
- **QuestService:** owns quest state transitions, objective progress and reward eligibility.
- **EconomyService:** manages wallet operations, NPC transactions, marketplace rules, fees and sinks.
- **RemoteValidationService:** shared payload schemas, rate limits and permission helpers; each domain service still validates its own business rules.

Avoid circular `require` dependencies. Bootstrap services in explicit order and pass dependencies through constructors or initialization methods. Prefer narrow APIs over exposing mutable internal tables.

## 5. Remote security pattern

Each remote call should:

1. Confirm the player profile/session is ready.
2. Validate payload structure and types.
3. Reject or clamp out-of-range numeric values.
4. Resolve all item, skill, recipe, quest and node IDs from server registries.
5. Verify ownership, distance, current state, cooldown and permissions.
6. Apply per-player and per-action rate limits.
7. Perform the authoritative server-side operation.
8. Return a compact result code and presentation-safe data.

Never accept client-supplied damage, reward amounts, item definitions, prices, level changes, ownership claims or transaction outcomes.

## 6. Data, persistence and concurrency

Use a centralized profile service with versioned schemas and migrations. Use a tested session-lock strategy and appropriate `UpdateAsync()` coordination for concurrent ownership. Stagger autosaves, prevent overlapping writes, use bounded retries/backoff and release locks on departure/shutdown. On load failure: retry within a bounded policy, then fail closed and explain that the player should retry; never overwrite inaccessible data with fresh defaults.

Use DataStores for durable progression and ownership. Use in-memory state or MemoryStore where suitable for temporary/high-frequency state. Do not persist every transient position, animation frame, combat value or resource-node cooldown unless an explicit design reason exists.

Development/test experiences must use isolated data stores and configuration. Studio API testing must never accidentally touch production data.

## 7. Transactions and purchases

Treat direct trade, marketplace settlement, crafting, dismantling, item grants and purchase receipts as server-side transactions. Each operation defines preconditions, mutations, idempotency key, audit metadata and recovery behaviour. A failed transaction must not create both sides of an exchange or grant both an item and a refund incorrectly. Two-player marketplace settlement needs pending/settled states and reconciliation.

Purchase receipts are processed server-side and idempotently. Never grant ownership from a client prompt-close event. Monetization setup is post-core-testing and requires approval.

## 8. Content and asset data

Use stable IDs and data-driven definitions. Separate an item definition (what the item is) from an item instance (a player's owned copy). Maintain an asset registry with ID, type, source, ownership/provenance, region/system usage, scale/collision notes, performance notes and approval status. Use CollectionService tags and attributes for reusable interactables where appropriate.

Generated assets are drafts until reviewed for moderation, usage rights, scale, collisions, rig compatibility, performance and visual consistency.

## 9. Performance and testing

Choose a representative lower-end mobile baseline. Measure frame-time consistency, memory, instance count, draw/texture costs, network traffic and loading time. Use the MicroProfiler and real devices. Reuse geometry/materials, limit simultaneous expensive effects, keep NPC/particle counts intentional and preserve encounter telegraphs when effects are reduced.

Test one-client and multi-client scenarios, data failures, duplicate requests, trading, party transitions, dungeon scaling and device-specific input. See `QA_AND_RELEASE_CHECKLIST.md`.

## 10. Places and environment workflow

Use one main Place initially and reserved instances for dungeons. Keep region/dungeon contracts clean enough to allow future Place separation if real constraints require it. Do not split every biome into a separate Place prematurely. Private servers are not part of the current planned feature set.
