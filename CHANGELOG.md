# Changelog

## 1.0.4 - Dedup Coords, Multi-Floor Caves & CI (2026-12-29)

### Fixed
- **Gather Data & Multi-Floor Caves (`GatherData.lua`, `WorldMap.lua`):** Read live `EntryX`/`EntryY` coordinates in `PushRenderItem` so deduplicated nodes move immediately without invalidating the skill index, and fixed multi-floor cave auto-switching when walking outside the active floor's bounds (preserving manual floor clicks inside overlapping bounds).

### Optimized & Tooling
- **Map & Dungeon Indexing (`WorldMap.lua`, `CaveData.lua`, `DungeonData.lua`, `DungeonRenderer.lua`):** Cached `RenderDungeonEntrances` per `mapID` (versioned by `DungeonData.packVersion`), unit-filtered `UNIT_SPELLCAST_SENT` to `"player"`, and lazy-indexed `CaveData.lua`/`DungeonData.lua` with precomputed `boss.nameLow` and `ent.isPortal`.
- Added `.luacheckrc`, pure-Lua `tests/run.lua`, `.github/workflows/ci.yml`, and updated `.pkgmeta` ignores.

## 1.0.3 - GatherData Crash Fix & Map Performance (2026-12-29)

### Fixed
- **Gather Data Skill-Band Index (`GatherData.lua`):** Restored the missing `BAND_SIZE`, `NODE_TYPES`, `skillIndexByMap`, `InvalidateMapIndex`, and `BuildMapSkillIndex` block to fix `attempt to index global 'skillIndexByMap' (a nil value)` in `GetNodesForRender`.

### Optimized
- **Compact Node Storage & Indexing (`GatherData.lua`, `WorldMap.lua`):** Migrated SavedVariables node entries transparently in place to compact arrays `{rx, ry, typeCode, nameOrCatIdx, req?}` with a `500`-node/map cap, O(1) normalized-name deduplication (`nameIndexByMap`), and incremental band-index inserts.
- **Map & Dungeon Hot Paths (`WorldMap.lua`, `DungeonData.lua`):** Replaced the cave smooth `OnUpdate` with a `0.1 s` `C_Timer` ticker, added a cave floor bounding-box fast path before full cave scans, stopped the position ticker in dungeon view (preserving hover header fade via `OnEnter`/`OnLeave`), change-guarded fallback player/group pins, and precomputed `d.levelNum` for dungeon sorting.

## 1.0.2 - Cleanup, Minimap Ring & Hygiene (2026-12-29)

### Changed & Cleaned Up
- **Minimap Button Spacing (`Core.lua`, `Minimap.lua`):** Changed default `minimapAngle` to `175` to sit collision-free across the Forever addon ring.
- **Map & Gather Cleanup (`WorldMap.lua`, `DungeonRenderer.lua`, `GatherData.lua`, `DungeonData.lua`):** Reused scratch tables, cached difficulty labels, gated outdoor cave checks, deduplicated `UpdateCavePlayerPinOnly` and `F.SyncFollowPlayerMap`, added `TRILINEAR` filtering on dungeon art, removed unreachable pin-drag scaffolding and empty dungeon stubs, and updated `.toc` and help text.
- **Repo Hygiene:** Normalized tracked file modes to `100644` (`core.filemode = false`) and upgraded CI to `actions/checkout@v5`.

## 1.0.1 - Coexistence, Layering & Performance Fixes (2026-12-29)

### Fixed & Optimized
- **Maps Forever Pack Hook (`DungeonData.lua`):** Chained `_G.MapsForever_RegisterPackDungeons` and added `_G.MapsForeverPackPayload` replay so optional pack dungeons load reliably regardless of load order.
- **Layering & Coexistence (`Options.lua`, `Core.lua`, `WorldMap.lua`):** Moved the settings window from `HIGH` to `MEDIUM` strata with a delayed map `Raise()` so the map always opens cleanly above settings, removed false overlap warnings against paused **Arsenal Forever** / **Spot Forever**, and added combat-lockdown guards on `HideUIPanel`.
- **Performance & UI Polish (`GatherData.lua`, `WorldMap.lua`, `Options.lua`, `Minimap.lua`):** Unregistered login event after startup, tightened `GatherData`/`WorldMap`/`Nodes` caching and wheel behavior, fixed single-Esc closing on the MapPack popup, refreshed `O:Show()` state live, and enabled `TRILINEAR` texture filtering.

## 1.0.0 - Initial standalone release (2026-12-28)

Standalone unified map addon for *World of Warcraft: Forever* (`Interface: 16001`) combining a borderless floating **World Map**, **33 Open-World Caves & Mines** (40 floors), **21 Dungeon & Raid Maps** (54 floors), and a local **Gathering Nodes** database & auto-recorder.

### Added
- **Standalone Floating World Map (`WorldMap.lua`):** Borderless rounded card with 9-slice drop shadow, fade-on-hover header, drag-to-move, aspect-locked resize grip (`260–440 px`), opacity controls (`10%–100%`), `C_Map` art tiles and exploration overlays, live battleground POIs/flags/vehicles, corpse marker, open-world coordinates, clickable dungeon/raid entrance swirls (dual Stratholme gates; unreleased raids filtered), and native `UnitPositionFrame` rotating player arrow with class-colored party/raid dots.
- **Open-World Cave & Mine Maps (`CaveData.lua`, `WorldMap.lua`):** 33 Classic caves, mines, and pre-instance approaches (40 floors) loaded from native client 12-tile FileDataIDs, with live 20 Hz rotating player arrow, live coordinates, party/raid dots, automatic indoor switching, hover-only `< / >` floor switcher, and clickable interior dungeon portal swirls.
- **Dungeon & Raid Maps (`DungeonData.lua`, `DungeonRenderer.lua`):** 21 built-in instances (54 floors) — **19 Classic dungeons** (including Blizzard's native 4-floor `Scholomance` tiles), **Onyxia's Lair**, and **City of Dalaran** — with **215 bosses** (35 silver rare markers), calibrated pin coordinates, clickable floor gates, and hover-only `< / >` floor switcher. Zero fake interior player-position tracking.
- **Optional Pack Support (`DungeonData.lua`):** Registers external dungeons and world entrances via `MapsForever_RegisterPackDungeons` when the optional **Maps Forever Pack** add-on (9 additional custom-map dungeons: 8 WoW Forever dungeons and Zul'Farrak) is installed.
- **Persistent Boss Kill Tracking (`WorldMap.lua`):** Tracks defeated bosses per dungeon in `MapsForeverDB.bossKillsByDungeon` across `/reload`, corpse runs, and browsing other maps (`BOSS_KILL`, `ENCOUNTER_END`, exact-match target checks, saved lockouts, and `Alt+Left-click`). Automatically resets 5-man runs on fresh entry/group/LFG transitions; `/maps resetkills` clears manually.
- **Local Gathering Nodes Database & Auto-Recorder (`GatherData.lua`, `WorldMap.lua`, `Options.lua`):** 58 Mining & Herbalism entries (Classic + WoW Forever), event-only live auto-recorder across world zones & caves (`0%` idle CPU), 25-point skill-band indexing, profession/difficulty/`0–350` min/max skill-range filters, `Nodes` panel to toggle each node type on or off, `Alt+Left-click` Add Node dialog (`/maps addnode`), right-click pin menu & `Alt+Right-click` delete, `/maps gather`, and `/maps cleargather [zone|all]`.
- **Settings UI, Minimap & Packaging (`Core.lua`, `Options.lua`, `Minimap.lua`):** Dark-stone and parchment settings window (`/maps settings`), minimap button + AddOn Compartment entry, Blizzard **Options → AddOns → Maps Forever** panel, non-blocking coexistence notice for **Arsenal Forever** / **Spot Forever**, `.pkgmeta`, and BigWigs packager workflow.
- **WoW Forever (`16001`) Compliance:** Secret-value (`issecretvalue`) and `pcall` guards across WoW API calls, zero `COMBAT_LOG_EVENT_UNFILTERED`, zero `C_DeathRecap`, zero `C_Navigation.GetFrame()`, and strict Lua 5.1 local limits (`WorldMap.lua` at `136` top-level locals).
