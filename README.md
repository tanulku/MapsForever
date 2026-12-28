# Maps Forever

**Version:** `1.0.0`  
**Target Client:** World of Warcraft: Forever (`Interface: 16001`)  
**Author:** tanulku  
**License:** MIT (see [LICENSE](LICENSE))  
**Support / Donations:** [Buy me a coffee on Ko-fi](https://ko-fi.com/tanulku)

Standalone floating **World Map**, **Open-World Cave & Mine Maps**, **Dungeon & Raid Maps**, and **Local Gathering Nodes** combined into a single lightweight addon for *World of Warcraft: Forever* — completely isolated from Blizzard's `M` World Map and `Shift+M` Battlefield Map.

## Features

### Standalone Floating World Map
- **Borderless Card Design:** Rounded corners, soft 9-slice 3D drop shadow, and a fade-on-hover header strip.
- **Full Resizing & Opacity:** Drag to move, drag the bottom-right gold grip or use the **Width** controls (`260–960 px`), and tune **Opacity** (`10%–100%` in settings or `-`/`+` in the hover header).
- **Live Open-World & Battleground Data:** Renders `C_Map` art tiles, discovered exploration overlays, live battleground objectives/flags/vehicles, your corpse marker, open-world coordinates, and a native `UnitPositionFrame` rotating player arrow with class-colored party/raid dots.
- **Open-World Entrance Swirls:** Zone maps display clickable dungeon and raid entrance swirls (including separate Stratholme Live & Service gates, with unreleased raids filtered out).
- **Navigation:** Right-click (or click the back arrow) to zoom out to the parent map; click the arrow button to return to your current zone or instance.

### Open-World Cave & Mine Maps
- **33 Classic Caves, Mines & Pre-Instance Approaches (40 floors)** using native Blizzard 12-tile artwork loaded directly from the game client.
- **Live Tracking:** Smooth 20 Hz rotating player arrow, live coordinates, class-colored party/raid dots, automatic indoor switching, hover-only `< / >` floor switcher, and clickable interior dungeon portal swirls (Deadmines, Gnomeregan, Uldaman, Blackrock Mountain, Scarlet Monastery, Wailing Caverns, Maraudon).

### Dungeon & Raid Maps
- **32 Live WoW Forever Instances:** **20 Classic dungeons** (native 12-tile art, including Blizzard's real Classic `ScholomanceOLD` 4-floor layout), **9 WoW Forever dungeons** (native client WDT minimap tiles for The Hall of Thanes, Ruins of Lordaeron, Excavation Site: Wetlands, and City of Dalaran Streets; weathered parchment schematics for the remaining encrypted instances), and **3 live raids** (Onyxia's Lair, The Barrow Deeps, Hyjal Summit).
- **Original Weathered Parchment Backdrop:** Classic-matched procedural parchment texture (`Media/parchment_bg.tga`) with tattered borders, ripped corners, and custom silhouette masking (`Media/hall_of_thanes_mask.tga`) — zero third-party or extracted Blizzard map artwork bundled.
- **Calibrated Boss & Rare Markers:** 308 bosses (including 48 silver rare pins) with manually verified in-game pin placement, hover-only `< / >` floor switcher, and clickable floor gates. No fake player-position tracking inside instances.
- **Persistent Boss Kill Tracking:** Auto-marks defeated bosses via `BOSS_KILL`, `ENCOUNTER_END`, dead-target checks, and saved instance lockouts (or manually via `Alt+Left-click`). Preserves progress across `/reload`, corpse runs, and browsing other maps, while automatically resetting 5-man runs when you enter a fresh group/run (or manually via `/maps resetkills`).

### Local Gathering Nodes (Mining & Herbalism)
- **58-Node Catalog (Classic + WoW Forever):** Includes Mining and Herbalism metadata with profession-aware difficulty coloring (Orange, Yellow, Green, Grey, Red).
- **Event-Only Live Auto-Recorder:** Automatically records gathered nodes (including custom WoW Forever nodes) across both open-world zones and caves with zero `COMBAT_LOG` usage and zero idle CPU.
- **Filters & Manual Editing:** Toggle Mining/Herbalism, auto-record, **Only my professions**, **Skill** difficulty filter (`All` / `Can Gather` / `Skill-Ups`), and `Min`/`Max` skill range inputs (`0–350`). `Alt+Left-click` anywhere on a world/cave map (or `/maps addnode`) to add a node; right-click (menu) or `Alt+Right-click` to delete.

### Performance & Compatibility
- **0% CPU When Closed:** Registers zero game events and runs zero background loops while the map window is closed (only lightweight watchers when opt-in dungeon auto-open or instance boss tracking is enabled).
- **WoW Forever (`16001`) Safe:** Guards API returns with `pcall` + `issecretvalue` and never uses `COMBAT_LOG_EVENT_UNFILTERED`, `C_DeathRecap`, or `C_Navigation.GetFrame()`.
- **Coexists with Arsenal Forever / Spot Forever:** Uses its own folder, SavedVariables (`MapsForeverDB`), frames, and slash commands (`/maps`, `/mf`, `/mapsforever`).

## Controls & Commands

| Input | Action |
|---|---|
| `/maps` or `/mf` | Toggle the floating map window |
| `/maps dungeons` | Open the Dungeon & Raid Browser |
| `/maps settings` | Open or close Maps Forever settings |
| `/maps reset` | Reset map size, opacity, and position |
| `/maps resetkills` | Clear saved boss kills |
| `/maps gather` | Print saved gathering node stats |
| `/maps addnode <mining\|herb> <name> [req]` | Add a gathering node at your position |
| `/maps cleargather zone` / `all` | Clear saved gathering nodes |
| Minimap **Left-click** | Open or close settings |
| Minimap **Shift + Left-click** | Open Dungeon & Raid Browser |
| Minimap **Right-click** | Toggle floating map window |
| Minimap **Drag** | Move the button around the minimap |
| Dungeon **Right-click** | Open / close Dungeon & Raid Browser |
| Boss pin **Alt + Left-click** | Toggle boss defeated / alive |
| World/Cave **Alt + Left-click** | Add gathering node at cursor |
| Gather pin **Right-click** / **Alt + Right-click** | Node menu / instant delete |

Also registered in Blizzard's **Options → AddOns → Maps Forever** and the **AddOn Compartment** menu.

## Install
1. Copy or extract the `MapsForever` folder into `World of Warcraft/_forever_/Interface/AddOns/`.
2. Launch the game or type `/reload`.

## Releasing
Releases are built by [BigWigs' packager](https://github.com/BigWigsMods/packager) (`.github/workflows/release.yml`, `.pkgmeta`) whenever a `v*` tag is pushed.
