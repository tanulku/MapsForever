-- MapsForever - DungeonData: Catalog of Classic Dungeons (20), WoW Forever Dungeons (9),
-- and Live Raids (3), with floor schematics, real subzone match keywords,
-- entrances/stairways, and ordered boss markers.
-- Every floor exposes texture = nil, hasTexture = false as a clean drop-in hook for
-- future custom .blp/.tga artwork without ever showing a missing-texture square.

local ADDON, ns = ...

local DD = {}
ns.DungeonData = DD

local DEFAULT_ASPECT = 668 / 1002

local LIST = {
  ---------------------------------------------------------------------------
  -- Classic Dungeons (20 — LBRS & UBRS split cleanly)
  ---------------------------------------------------------------------------
  {
    id = "ragefire_chasm",
    name = "Ragefire Chasm",
    category = "classic",
    instanceID = 389,
    levels = "13-18",
    zone = "Orgrimmar",
    floors = {
      {
        name = "The Chasm",
        tiles = { 449736, 449740, 449741, 449742, 449743, 449744, 449745, 449746, 449747, 449737, 449738, 449739 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",  label = "Entrance",       x = 0.16, y = 0.22, w = 0.18, h = 0.14, subzones = { "ragefire", "cleft" } },
          { id = "outer",  label = "Lava Bridges",   x = 0.38, y = 0.32, w = 0.20, h = 0.16, subzones = { "chasm", "bridge" } },
          { id = "ring",   label = "Seething Ring",  x = 0.56, y = 0.55, w = 0.21, h = 0.18, subzones = { "seething", "inner" } },
          { id = "altar",  label = "Jergosh's Altar",x = 0.78, y = 0.66, w = 0.19, h = 0.16, subzones = { "altar", "invoker" } },
          { id = "bazz",   label = "Bazzalan's Lair",x = 0.78, y = 0.32, w = 0.19, h = 0.15, subzones = { "bazzalan", "blade" } },
        },
        links = { { "entry", "outer" }, { "outer", "ring" }, { "ring", "altar" }, { "ring", "bazz" } },
        entrances = { { x = 0.611, y = 0.074, label = "Entrance (Orgrimmar)" } },
        bosses = {
          { num = 1, name = "Oggleflint",             x = 0.566, y = 0.384, note = "Trogg leader in upper alcove (near Maur Grimtotem)" },
          { num = 2, name = "Taragaman the Hungerer", x = 0.409, y = 0.578, note = "Central lava island" },
          { num = 3, name = "Jergosh the Invoker",    x = 0.340, y = 0.816, note = "Warlock in lower southern cavern" },
          { num = 4, name = "Bazzalan",               x = 0.420, y = 0.858, note = "Satyr in raised southern alcove" },
        },
      },
    },
  },
  {
    id = "wailing_caverns",
    name = "Wailing Caverns",
    category = "classic",
    instanceID = 43,
    levels = "17-24",
    zone = "The Barrens",
    floors = {
      {
        name = "Wailing Caverns",
        tiles = { 448454, 448458, 448459, 448460, 448461, 448462, 448463, 448464, 448465, 448455, 448456, 448457 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",  label = "Entrance & Pool", x = 0.48, y = 0.78, w = 0.21, h = 0.14, isWater = true, subzones = { "entrance", "disciple", "cavern of mists", "wailing" } },
          { id = "west",   label = "West Wing",       x = 0.20, y = 0.62, w = 0.20, h = 0.16, subzones = { "crag", "cobrahn", "skum", "fanglord" } },
          { id = "north",  label = "Hidden Grotto",   x = 0.24, y = 0.30, w = 0.20, h = 0.16, subzones = { "anacondra", "screaming", "gully" } },
          { id = "east",   label = "East Tunnels",    x = 0.74, y = 0.58, w = 0.21, h = 0.16, isWater = true, subzones = { "kresh", "serpentis", "winding", "chasm" } },
          { id = "verd",   label = "Pit of Fangs",    x = 0.74, y = 0.28, w = 0.20, h = 0.16, subzones = { "everliving", "dreaming", "verdan", "pit of fangs" } },
          { id = "mut",    label = "Naralex's Glade", x = 0.49, y = 0.22, w = 0.19, h = 0.14, subzones = { "naralex", "glade", "mutanus", "dreamer's rock" } },
        },
        links = { { "entry", "west" }, { "west", "north" }, { "entry", "east" }, { "east", "verd" }, { "north", "mut" }, { "verd", "mut" } },
        entrances = { { x = 0.461, y = 0.591, label = "Entrance (The Barrens)" } },
        bosses = {
          { num = 1, name = "Kresh",                 x = 0.386, y = 0.350, note = "Patrols lower river cavern" },
          { num = 2, name = "Lady Anacondra",        x = 0.311, y = 0.430, note = "Fanglord 1 - western ledge" },
          { num = 3, name = "Lord Cobrahn",          x = 0.158, y = 0.566, note = "Fanglord 2 - Crag of the Everliving" },
          { num = 4, name = "Lord Pythas",           x = 0.697, y = 0.606, note = "Fanglord 3 - northern overlook" },
          { num = 5, name = "Skum",                  x = 0.623, y = 0.744, note = "Southern winding cavern" },
          { num = 6, name = "Deviate Faerie Dragon", x = 0.580, y = 0.601, note = "Rare spawn near Lord Serpentis", rare = true },
          { num = 7, name = "Lord Serpentis",        x = 0.616, y = 0.535, note = "Fanglord 4 - upper ramp" },
          { num = 8, name = "Verdan the Everliving", x = 0.551, y = 0.467, note = "Above Pit of Fangs; leap shortcut behind" },
          { num = 9, name = "Mutanus the Devourer",  x = 0.345, y = 0.131, note = "Escort Disciple of Naralex from entrance" },
        },
      },
    },
  },
  {
    id = "the_deadmines",
    name = "The Deadmines",
    category = "classic",
    instanceID = 36,
    levels = "17-26",
    zone = "Westfall",
    floors = {
      {
        name = "The Deadmines",
        tileBase = "Interface\\WorldMap\\TheDeadmines\\TheDeadmines1_",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",        label = "Entrance",            x = 0.298, y = 0.134, w = 0.16, h = 0.14, subzones = { "mines", "moonbrook" } },
          { id = "upper_tunnel", label = "Upper Tunnels",       x = 0.266, y = 0.378, w = 0.16, h = 0.14 },
          { id = "lower_tunnel", label = "Lower Tunnels",       x = 0.292, y = 0.505, w = 0.16, h = 0.14 },
          { id = "quarry",       label = "Rhahk'Zor's Chamber", x = 0.365, y = 0.612, w = 0.17, h = 0.16, subzones = { "rhahk" } },
          { id = "junction",     label = "Foundry Junction",    x = 0.464, y = 0.602, w = 0.16, h = 0.14 },
          { id = "mill",         label = "Mast Room",           x = 0.504, y = 0.865, w = 0.18, h = 0.16, subzones = { "mast room", "mast", "lumber mill", "lumber", "sneed", "sawmill" } },
        },
        links = { { "entry", "upper_tunnel" }, { "upper_tunnel", "lower_tunnel" }, { "lower_tunnel", "quarry" }, { "quarry", "junction" }, { "junction", "mill" } },
        entrances = {
          { x = 0.298, y = 0.134, label = "Entrance (Westfall)" },
          { x = 0.648, y = 0.672, label = "To Ironclad Cove (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Rhahk'Zor",     x = 0.366, y = 0.610, note = "Opens first gate" },
          { num = 2, name = "Miner Johnson",   x = 0.524, y = 0.502, note = "Rare spawn in side alcove", rare = true },
          { num = 3, name = "Sneed's Shredder", x = 0.468, y = 0.866, note = "Mechanical shredder piloted by Sneed in Mast Room" },
          { num = 4, name = "Sneed",           x = 0.502, y = 0.866, note = "Drops Shredder Master" },
        },
      },
      {
        name = "Ironclad Cove",
        tileBase = "Interface\\WorldMap\\TheDeadmines\\TheDeadmines2_",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "foundry",    label = "Goblin Foundry",  x = 0.125, y = 0.758, w = 0.19, h = 0.15, subzones = { "goblin foundry", "foundry", "gilnid", "smelt" } },
          { id = "cove_entry", label = "Cove Tunnel",     x = 0.285, y = 0.525, w = 0.18, h = 0.15, subzones = { "tunnel" } },
          { id = "docks",      label = "Cove Docks",      x = 0.490, y = 0.295, w = 0.18, h = 0.16 },
          { id = "cove",       label = "The Juggernaut",  x = 0.605, y = 0.380, w = 0.24, h = 0.22, subzones = { "ironclad cove", "ironclad", "ship", "juggernaut", "juggernaught" } },
        },
        links = { { "foundry", "cove_entry" }, { "cove_entry", "docks" }, { "docks", "cove" } },
        entrances = {
          { x = 0.165, y = 0.843, label = "Back to The Deadmines (Floor 1)", targetFloor = 1 },
          { x = 0.845, y = 0.427, label = "Back Exit (Westfall)" },
        },
        bosses = {
          { num = 5, name = "Gilnid",            x = 0.122, y = 0.756, note = "Guards cannon door" },
          { num = 6, name = "Mr. Smite",         x = 0.523, y = 0.194, note = "Dock before the ship" },
          { num = 7, name = "Captain Greenskin", x = 0.575, y = 0.350, note = "Main deck" },
          { num = 8, name = "Edwin VanCleef",    x = 0.604, y = 0.456, note = "Ship upper cabin" },
          { num = 9, name = "Cookie",            x = 0.666, y = 0.431, note = "Bottom deck / stern" },
        },
      },
    },
  },
  {
    id = "shadowfang_keep",
    name = "Shadowfang Keep",
    category = "classic",
    instanceID = 33,
    levels = "22-30",
    zone = "Silverpine Forest",
    floors = {
      {
        name = "The Courtyard",
        tiles = { 448226, 448230, 448231, 448232, 448233, 448234, 448235, 448236, 448237, 448227, 448228, 448229 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",  label = "Gatehouse",     x = 0.68, y = 0.68, w = 0.18, h = 0.14, subzones = { "gatehouse", "prison", "shadowfang" } },
          { id = "court",  label = "The Courtyard", x = 0.48, y = 0.52, w = 0.20, h = 0.18, subzones = { "the courtyard", "courtyard", "stable" } },
          { id = "chapel", label = "Chapel",        x = 0.28, y = 0.60, w = 0.18, h = 0.16, subzones = { "chapel", "council", "springvale" } },
        },
        links = { { "entry", "court" }, { "court", "chapel" } },
        entrances = {
          { x = 0.705, y = 0.606, label = "Entrance (Silverpine Forest)" },
          { x = 0.365, y = 0.396, label = "To Dining Hall (Floor 2)", targetFloor = 2 },
          { x = 0.310, y = 0.635, label = "To The Wall Walk (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 1, name = "Rethilgore",                 x = 0.666, y = 0.723, note = "Prison cells; frees captive to open courtyard gate" },
          { num = 2, name = "Fel Steed / Shadow Charger", aliases = { "Fel Steed", "Shadow Charger" }, x = 0.331, y = 0.568, note = "Optional mini-boss in the courtyard stables" },
          { num = 5, name = "Commander Springvale",       x = 0.281, y = 0.604, note = "Council chapel above Dining Hall" },
        },
      },
      {
        name = "Dining Hall",
        tiles = { 448238, 448242, 448243, 448244, 448245, 448246, 448247, 448248, 448249, 448239, 448240, 448241 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "kitchen", label = "Kitchen",     x = 0.50, y = 0.25, w = 0.18, h = 0.16, subzones = { "kitchen", "butcher", "pantry" } },
          { id = "dining",  label = "Dining Hall", x = 0.34, y = 0.64, w = 0.20, h = 0.22, subzones = { "dining hall", "dining", "banquet", "silverlaine" } },
        },
        links = { { "kitchen", "dining" } },
        entrances = {
          { x = 0.585, y = 0.130, label = "Back to The Courtyard (Floor 1)", targetFloor = 1 },
          { x = 0.435, y = 0.370, label = "Stairs to Chapel (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 3, name = "Razorclaw the Butcher", x = 0.490, y = 0.250, note = "Kitchen / slaughter room" },
          { num = 4, name = "Baron Silverlaine",     x = 0.304, y = 0.774, note = "Southern end of Dining Hall" },
        },
      },
      {
        name = "The Wall Walk",
        tiles = { 448298, 448302, 448303, 448304, 448305, 448306, 448307, 448308, 448309, 448299, 448300, 448301 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "wall", label = "The Wall Walk", x = 0.50, y = 0.50, w = 0.34, h = 0.34, subzones = { "the wall walk", "wall walk", "battlement", "rampart", "walkway" } },
        },
        links = {},
        entrances = {
          { x = 0.275, y = 0.750, label = "Back to The Courtyard (Floor 1)", targetFloor = 1 },
          { x = 0.435, y = 0.430, label = "To The Vacant Den (Floor 4)", targetFloor = 4 },
        },
        bosses = {
          { num = 6, name = "Deathsworn Captain", x = 0.639, y = 0.550, note = "Rare spawn on upper rampart balcony", rare = true },
        },
      },
      {
        name = "The Vacant Den",
        tiles = { 448250, 448254, 448255, 448256, 448257, 448258, 448259, 448260, 448261, 448251, 448252, 448253 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "den", label = "The Vacant Den", x = 0.54, y = 0.50, w = 0.28, h = 0.34, subzones = { "vacant den", "blindwatcher", "watchtower", "odo" } },
        },
        links = {},
        entrances = {
          { x = 0.485, y = 0.855, label = "Back to The Wall Walk (Floor 3)", targetFloor = 3 },
          { x = 0.595, y = 0.285, label = "To Lower Observatory (Floor 5)", targetFloor = 5 },
        },
        bosses = {
          { num = 7, name = "Odo the Blindwatcher", x = 0.520, y = 0.495, note = "Side chamber inside main keep" },
        },
      },
      {
        name = "Lower Observatory",
        tiles = { 448262, 448266, 448267, 448268, 448269, 448270, 448271, 448272, 448273, 448263, 448264, 448265 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "low_obs", label = "Lower Observatory", x = 0.52, y = 0.52, w = 0.28, h = 0.30, subzones = { "lower observatory", "observatory", "fenrus" } },
        },
        links = {},
        entrances = {
          { x = 0.500, y = 0.750, label = "Back to The Vacant Den (Floor 4)", targetFloor = 4 },
          { x = 0.610, y = 0.305, label = "To Upper Observatory (Floor 6)", targetFloor = 6 },
        },
        bosses = {
          { num = 8, name = "Fenrus the Devourer", x = 0.545, y = 0.537, note = "Lower Observatory; triggers voidwalker ambush" },
          { num = 9, name = "Arugal's Voidwalker", x = 0.593, y = 0.539, note = "Optional voidwalker boss summoned after Fenrus the Devourer" },
        },
      },
      {
        name = "Upper Observatory",
        tiles = { 448274, 448278, 448279, 448280, 448281, 448282, 448283, 448284, 448285, 448275, 448276, 448277 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "up_obs", label = "Upper Observatory", x = 0.52, y = 0.52, w = 0.28, h = 0.30, subzones = { "upper observatory", "wolf master", "nandos", "gallery" } },
        },
        links = {},
        entrances = {
          { x = 0.490, y = 0.745, label = "Back to Lower Observatory (Floor 5)", targetFloor = 5 },
          { x = 0.600, y = 0.320, label = "To Arugal's Sanctum (Floor 7)", targetFloor = 7 },
        },
        bosses = {
          { num = 10, name = "Wolf Master Nandos", x = 0.550, y = 0.535, note = "Upper Observatory; opens door to Arugal" },
        },
      },
      {
        name = "Arugal's Sanctum",
        tiles = { 448286, 448290, 448291, 448292, 448293, 448294, 448295, 448296, 448297, 448287, 448288, 448289 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "sanctum", label = "Arugal's Sanctum", x = 0.64, y = 0.40, w = 0.26, h = 0.28, subzones = { "arugal", "sanctum", "godfrey", "tower", "parapet" } },
        },
        links = {},
        entrances = {
          { x = 0.485, y = 0.855, label = "Back to Upper Observatory (Floor 6)", targetFloor = 6 },
        },
        bosses = {
          { num = 11, name = "Archmage Arugal", x = 0.685, y = 0.335, note = "Final boss at top of Shadowfang Keep" },
        },
      },
    },
  },
  {
    id = "blackfathom_deeps",
    name = "Blackfathom Deeps",
    category = "classic",
    instanceID = 48,
    levels = "24-32",
    zone = "Ashenvale",
    floors = {
      {
        name = "The Pool of Ask'ar",
        tiles = { 447578, 447582, 447583, 447584, 447585, 447586, 447587, 447588, 447589, 447579, 447580, 447581 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "pool",  label = "The Pool of Ask'ar", x = 0.36, y = 0.56, w = 0.22, h = 0.20, isWater = true, subzones = { "pool of ask'ar", "ask'ar", "blackfathom", "ghamoo" } },
          { id = "ruins", label = "Moonshrine Ruins",   x = 0.22, y = 0.42, w = 0.20, h = 0.18, subzones = { "moonshrine ruins", "sarevess", "gelihast" } },
          { id = "ledge", label = "The Iron Ledge",     x = 0.56, y = 0.54, w = 0.20, h = 0.18, isWater = true, subzones = { "iron ledge", "lorgus", "aquanis" } },
        },
        links = { { "pool", "ruins" }, { "pool", "ledge" } },
        entrances = {
          { x = 0.455, y = 0.112, label = "Entrance (Ashenvale)" },
          { x = 0.528, y = 0.875, label = "To Moonshrine Sanctum (Floor 2)", targetFloor = 2 },
          { x = 0.560, y = 0.680, label = "To The Forgotten Pool (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 1, name = "Ghamoo-ra",     x = 0.330, y = 0.604, note = "Giant turtle in Pool of Ask'ar" },
          { num = 2, name = "Lady Sarevess", x = 0.110, y = 0.386, note = "Western naga ledge" },
          { num = 3, name = "Gelihast",      x = 0.541, y = 0.576, note = "Murloc shrine" },
        },
      },
      {
        name = "Moonshrine Sanctum",
        tiles = { 447590, 447594, 447595, 447596, 447597, 447598, 447599, 447600, 447601, 447591, 447592, 447593 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "sanctum", label = "Moonshrine Sanctum", x = 0.60, y = 0.72, w = 0.32, h = 0.28, subzones = { "moonshrine sanctum", "sanctum", "twilight", "kelris", "aku'mai" } },
        },
        links = {},
        entrances = {
          { x = 0.388, y = 0.255, label = "Back to Pool of Ask'ar (Floor 1)", targetFloor = 1 },
          { x = 0.877, y = 0.856, label = "Exit Portal (Ashenvale)" },
        },
        bosses = {
          { num = 4, name = "Lorgus Jett",          x = 0.326, y = 0.700, note = "Optional Twilight Hammer leader" },
          { num = 5, name = "Baron Aquanis",        x = 0.421, y = 0.721, note = "Summoned at Strange Water Globe (Horde)" },
          { num = 6, name = "Twilight Lord Kelris", x = 0.525, y = 0.810, note = "Light the 4 candles carefully after killing" },
          { num = 8, name = "Aku'mai",              x = 0.856, y = 0.860, note = "Final hydra chamber" },
        },
      },
      {
        name = "The Forgotten Pool",
        tiles = { 447602, 447606, 447607, 447608, 447609, 447610, 447611, 447612, 447613, 447603, 447604, 447605 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "forgotten", label = "The Forgotten Pool", x = 0.52, y = 0.44, w = 0.28, h = 0.26, isWater = true, subzones = { "forgotten pool", "serra'kis", "forlorn" } },
        },
        links = {},
        entrances = {
          { x = 0.415, y = 0.596, label = "Back to Pool of Ask'ar (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 7, name = "Old Serra'kis", x = 0.589, y = 0.305, note = "Underwater thresher in The Forgotten Pool" },
        },
      },
    },
  },
  {
    id = "the_stockade",
    name = "The Stockade",
    category = "classic",
    instanceID = 34,
    levels = "24-32",
    zone = "Stormwind City",
    floors = {
      {
        name = "The Stockade",
        tiles = { 455959, 455963, 455964, 455965, 455966, 455967, 455968, 455969, 455970, 455960, 455961, 455962 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",  label = "Entry Hub",    x = 0.50, y = 0.80, w = 0.20, h = 0.14, subzones = { "stockade", "entrance" } },
          { id = "west",   label = "West Wing",    x = 0.22, y = 0.52, w = 0.22, h = 0.24, subzones = { "west", "dextren" } },
          { id = "north",  label = "Center Block", x = 0.50, y = 0.30, w = 0.22, h = 0.22, subzones = { "center", "targorr" } },
          { id = "east",   label = "East Wing",    x = 0.78, y = 0.52, w = 0.22, h = 0.24, subzones = { "east", "kam", "hamhock", "bazil", "bruegal" } },
        },
        links = { { "entry", "west" }, { "entry", "north" }, { "entry", "east" } },
        entrances = { { x = 0.500, y = 0.812, label = "Entrance (Stormwind City)" } },
        bosses = {
          { num = 1, name = "Targorr the Dread",   x = 0.501, y = 0.214, note = "Northern center room (can also spawn in central/west cells)" },
          { num = 2, name = "Kam Deepfury",        x = 0.692, y = 0.309, note = "East wing north cell" },
          { num = 3, name = "Hamhock",             x = 0.782, y = 0.457, note = "East wing octagonal hall" },
          { num = 4, name = "Dextren Ward",        x = 0.219, y = 0.262, note = "West wing hub (spawns in one of the 3 adjoining cells)" },
          { num = 5, name = "Bazil Thredd",        x = 0.857, y = 0.510, note = "Far southeast cell behind East wing hall" },
          { num = 6, name = "Bruegal Ironknuckle", x = 0.608, y = 0.469, note = "Rare spawn (random inner cell in west or east wing)", rare = true },
        },
      },
    },
  },
  {
    id = "gnomeregan",
    name = "Gnomeregan",
    category = "classic",
    instanceID = 90,
    levels = "29-38",
    zone = "Dun Morogh",
    floors = {
      {
        name = "The Hall of Gears",
        tiles = { 449580, 449584, 449585, 449586, 449587, 449588, 449589, 449590, 449627, 449581, 449582, 449583 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "hall",  label = "The Hall of Gears", x = 0.50, y = 0.50, w = 0.24, h = 0.24, subzones = { "the hall of gears", "hall of gears", "the clockwerk run", "clockwerk", "grubbis" } },
          { id = "clean", label = "The Clean Zone",    x = 0.36, y = 0.67, w = 0.16, h = 0.16, subzones = { "the clean zone", "clean zone" } },
        },
        links = { { "hall", "clean" } },
        entrances = {
          { x = 0.642, y = 0.275, label = "Front Entrance (Dun Morogh)" },
          { x = 0.475, y = 0.875, label = "To The Dormitory (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Grubbis", x = 0.772, y = 0.666, note = "Side cavern escort event with Blastmaster Emi Shortfuse" },
        },
      },
      {
        name = "The Dormitory",
        tiles = { 449628, 449632, 449633, 449634, 449635, 449636, 449637, 449638, 449639, 449629, 449630, 449631 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "dorm", label = "The Dormitory", x = 0.76, y = 0.73, w = 0.22, h = 0.20, subzones = { "the dormitory", "dormitory", "viscous", "electrocutioner" } },
        },
        links = {},
        entrances = {
          { x = 0.758, y = 0.618, label = "Back to The Hall of Gears (Floor 1)", targetFloor = 1 },
          { x = 0.431, y = 0.833, label = "To Launch Bay (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 2, name = "Viscous Fallout",      x = 0.759, y = 0.464, note = "Irradiated pool in lower Hall of Gears" },
          { num = 3, name = "Electrocutioner 6000", x = 0.242, y = 0.679, note = "Central platform; drops Workshop Key" },
        },
      },
      {
        name = "Launch Bay",
        tiles = { 449640, 449644, 449645, 449646, 449647, 449648, 449649, 449650, 449651, 449641, 449642, 449643 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "bay",  label = "Launch Bay",       x = 0.27, y = 0.28, w = 0.20, h = 0.22, subzones = { "launch bay", "workshop" } },
          { id = "labs", label = "Engineering Labs", x = 0.44, y = 0.76, w = 0.20, h = 0.22, subzones = { "engineering labs", "engineering", "crowd pummeler" } },
        },
        links = { { "bay", "labs" } },
        entrances = {
          { x = 0.868, y = 0.479, label = "Back Entrance (Workshop Key)" },
          { x = 0.228, y = 0.521, label = "Back to The Dormitory (Floor 2)", targetFloor = 2 },
          { x = 0.515, y = 0.685, label = "To Tinkers' Court (Floor 4)", targetFloor = 4 },
        },
        bosses = {
          { num = 4, name = "Crowd Pummeler 9-60", x = 0.430, y = 0.877, note = "Southern upper walkway of Engineering Labs" },
        },
      },
      {
        name = "Tinkers' Court",
        tiles = { 449652, 449656, 449657, 449658, 449659, 449660, 449661, 449662, 449663, 449653, 449654, 449655 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "tinker", label = "Tinkers' Court", x = 0.31, y = 0.30, w = 0.24, h = 0.28, subzones = { "tinkers' court", "tinkers", "dark iron", "thermaplugg" } },
        },
        links = {},
        entrances = {
          { x = 0.713, y = 0.773, label = "Back to Launch Bay (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 5, name = "Dark Iron Ambassador", x = 0.278, y = 0.565, note = "Rare spawn patrolling hallway south of Tinkers' Court", rare = true },
          { num = 6, name = "Mekgineer Thermaplugg", x = 0.315, y = 0.299, note = "Final boss; click bomb dispenser buttons!" },
        },
      },
    },
  },
  {
    id = "razorfen_kraul",
    name = "Razorfen Kraul",
    category = "classic",
    instanceID = 47,
    levels = "29-38",
    zone = "The Barrens",
    floors = {
      {
        name = "Razorfen Kraul",
        tiles = { 448106, 448110, 448111, 448112, 448113, 448114, 448115, 448116, 448117, 448107, 448108, 448109 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",  label = "Entry Tunnel",    x = 0.65, y = 0.72, w = 0.18, h = 0.16, subzones = { "razorfen kraul", "roogug" } },
          { id = "east",   label = "Eastern Alcoves", x = 0.82, y = 0.46, w = 0.18, h = 0.20, subzones = { "aggem", "jargba" } },
          { id = "north",  label = "Overlord's Ridge", x = 0.54, y = 0.36, w = 0.20, h = 0.18, subzones = { "ramtusk", "halmgar" } },
          { id = "west",   label = "Bat Caves & Mound", x = 0.18, y = 0.46, w = 0.22, h = 0.30, subzones = { "agathelos", "blind hunter", "charlga" } },
        },
        links = { { "entry", "east" }, { "east", "north" }, { "north", "west" } },
        entrances = { { x = 0.714, y = 0.837, label = "Entrance (The Barrens)" } },
        bosses = {
          { num = 1, name = "Roogug",               x = 0.435, y = 0.580, note = "Optional side ramp immediately left of entrance" },
          { num = 2, name = "Aggem Thorncurse",     x = 0.807, y = 0.519, note = "Eastern thorn alcove" },
          { num = 3, name = "Death Speaker Jargba", x = 0.875, y = 0.415, note = "Far eastern alcove past Aggem" },
          { num = 4, name = "Overlord Ramtusk",     x = 0.576, y = 0.313, note = "Northern ridge" },
          { num = 5, name = "Earthcaller Halmgar",  x = 0.487, y = 0.459, note = "Rare spawn on central elevated ridge", rare = true },
          { num = 6, name = "Agathelos the Raging", x = 0.083, y = 0.687, note = "Southwestern boar pit" },
          { num = 7, name = "Blind Hunter",         x = 0.087, y = 0.487, note = "Rare spawn in southwestern bat caves", rare = true },
          { num = 8, name = "Charlga Razorflank",   x = 0.219, y = 0.310, note = "Final boss on northwestern mound" },
        },
      },
    },
  },
  {
    id = "scarlet_monastery",
    name = "Scarlet Monastery",
    category = "classic",
    instanceID = 189,
    levels = "26-45",
    zone = "Tirisfal Glades",
    floors = {
      {
        name = "Graveyard",
        tiles = { 449760, 449764, 449765, 449766, 449767, 449768, 449769, 449770, 449771, 449761, 449762, 449763 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "gy_chamber",  label = "Chamber of Atonement", x = 0.70, y = 0.60, w = 0.16, h = 0.18, subzones = { "chamber of atonement", "atonement", "interrogator", "vishas" } },
          { id = "gy_cloister", label = "Forlorn Cloister",     x = 0.42, y = 0.56, w = 0.30, h = 0.28, subzones = { "forlorn cloister", "forlorn", "graveyard" } },
          { id = "gy_tomb",     label = "Honor's Tomb",         x = 0.24, y = 0.56, w = 0.12, h = 0.16, subzones = { "honor's tomb", "tomb", "thalnos" } },
        },
        links = { { "gy_chamber", "gy_cloister" }, { "gy_cloister", "gy_tomb" } },
        entrances = { { x = 0.843, y = 0.827, label = "Graveyard Wing Entrance" } },
        bosses = {
          { num = 1, name = "Interrogator Vishas", x = 0.721, y = 0.597, note = "Chamber of Atonement" },
          { num = 2, name = "Azshir the Sleepless", x = 0.280, y = 0.472, note = "Rare spawn in Forlorn Cloister (shares spawn with Fallen Champion & Ironspine)", rare = true },
          { num = 3, name = "Fallen Champion",      x = 0.393, y = 0.479, note = "Rare spawn in Forlorn Cloister (shares spawn with Azshir & Ironspine)", rare = true },
          { num = 4, name = "Ironspine",            x = 0.319, y = 0.681, note = "Rare spawn in Forlorn Cloister (shares spawn with Azshir & Fallen Champion)", rare = true },
          { num = 5, name = "Bloodmage Thalnos",    x = 0.243, y = 0.563, note = "Final boss in Honor's Tomb" },
        },
      },
      {
        name = "Library",
        tiles = { 449772, 449776, 449777, 449778, 449779, 449780, 449781, 449782, 449783, 449773, 449774, 449775 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "lib_cloister", label = "Huntsman's Cloister",  x = 0.32, y = 0.60, w = 0.20, h = 0.26, subzones = { "huntsman's cloister", "huntsman", "loksey" } },
          { id = "lib_gallery",  label = "Gallery of Treasures", x = 0.48, y = 0.26, w = 0.22, h = 0.20, subzones = { "gallery of treasures", "treasures" } },
          { id = "lib_athenaeum", label = "Athenaeum",           x = 0.83, y = 0.54, w = 0.18, h = 0.34, subzones = { "athenaeum", "library", "doan" } },
        },
        links = { { "lib_cloister", "lib_gallery" }, { "lib_gallery", "lib_athenaeum" } },
        entrances = { { x = 0.133, y = 0.248, label = "Library Wing Entrance" } },
        bosses = {
          { num = 1, name = "Houndmaster Loksey", x = 0.294, y = 0.842, note = "Kennel south of Huntsman's Cloister" },
          { num = 2, name = "Arcanist Doan",      x = 0.834, y = 0.745, note = "Athenaeum rotunda; chest holds The Scarlet Key" },
        },
      },
      {
        name = "Armory",
        tiles = { 449784, 449788, 449789, 449790, 449791, 449792, 449793, 449794, 449795, 449785, 449786, 449787 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "arm_train", label = "Training Grounds",  x = 0.66, y = 0.80, w = 0.14, h = 0.18, subzones = { "the grand vestibule", "vestibule", "training grounds", "training" } },
          { id = "arm_halls", label = "Crusader's Armory", x = 0.74, y = 0.44, w = 0.14, h = 0.34, subzones = { "footman's armory", "crusader's armory", "armory" } },
          { id = "arm_champ", label = "Hall of Champions", x = 0.78, y = 0.11, w = 0.12, h = 0.12, subzones = { "hall of champions", "champions", "herod" } },
        },
        links = { { "arm_train", "arm_halls" }, { "arm_halls", "arm_champ" } },
        entrances = { { x = 0.609, y = 0.955, label = "Armory Entrance (Scarlet Key)" } },
        bosses = {
          { num = 1, name = "Herod", x = 0.788, y = 0.109, note = "Hall of Champions; watch for Whirlwind" },
        },
      },
      {
        name = "Cathedral",
        tiles = { 449796, 449800, 449801, 449802, 449803, 449804, 449805, 449806, 449807, 449797, 449798, 449799 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "cat_gardens", label = "Chapel Gardens",    x = 0.49, y = 0.64, w = 0.18, h = 0.30, subzones = { "chapel gardens", "gardens", "fountain" } },
          { id = "cat_chapel",  label = "Crusader's Chapel", x = 0.49, y = 0.27, w = 0.20, h = 0.24, subzones = { "crusader's chapel", "cathedral", "fairbanks", "mograine", "whitemane" } },
        },
        links = { { "cat_gardens", "cat_chapel" } },
        entrances = { { x = 0.620, y = 0.919, label = "Cathedral Entrance (Scarlet Key)" } },
        bosses = {
          { num = 1, name = "High Inquisitor Fairbanks",  x = 0.555, y = 0.251, note = "Hidden behind torch lever on right wall" },
          { num = 2, name = "Scarlet Commander Mograine", x = 0.491, y = 0.276, note = "Main altar; triggers Whitemane" },
          { num = 3, name = "High Inquisitor Whitemane",  x = 0.492, y = 0.169, note = "Inner sanctum behind Mograine" },
        },
      },
    },
  },
  {
    id = "razorfen_downs",
    name = "Razorfen Downs",
    category = "classic",
    instanceID = 129,
    levels = "37-46",
    zone = "The Barrens",
    floors = {
      {
        name = "Razorfen Downs",
        tiles = { 448094, 448098, 448099, 448100, 448101, 448102, 448103, 448104, 448105, 448095, 448096, 448097 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "caller", label = "The Caller's Chamber", x = 0.59, y = 0.34, w = 0.16, h = 0.16, subzones = { "the caller's chamber", "caller", "tuten" } },
          { id = "pens",   label = "The Murder Pens",      x = 0.75, y = 0.14, w = 0.16, h = 0.14, subzones = { "the murder pens", "murder pens", "plaguemaw" } },
          { id = "bone",   label = "The Bone Pile",        x = 0.85, y = 0.47, w = 0.18, h = 0.18, subzones = { "the bone pile", "bone pile", "mordresh" } },
          { id = "spiral", label = "Spiral of Thorns",     x = 0.44, y = 0.62, w = 0.26, h = 0.26, subzones = { "spiral of thorns", "spiral", "glutton", "amnennar", "ragglesnout" } },
        },
        links = { { "caller", "pens" }, { "caller", "bone" }, { "caller", "spiral" } },
        entrances = { { x = 0.237, y = 0.189, label = "Entrance (The Barrens)" } },
        bosses = {
          { num = 1, name = "Tuten'kash",               x = 0.590, y = 0.343, note = "Sound the gong in The Caller's Chamber" },
          { num = 2, name = "Plaguemaw the Rotting",    x = 0.465, y = 0.228, note = "Belnistrasz escort finale in The Murder Pens" },
          { num = 3, name = "Mordresh Fire Eye",        x = 0.861, y = 0.467, note = "The Bone Pile" },
          { num = 4, name = "Ragglesnout",              x = 0.335, y = 0.555, note = "Rare spawn along the Spiral of Thorns huts", rare = true },
          { num = 5, name = "Glutton",                  x = 0.345, y = 0.664, note = "Upper ramp of Spiral of Thorns" },
          { num = 6, name = "Amnennar the Coldbringer", x = 0.445, y = 0.606, note = "Final lich boss atop Spiral of Thorns" },
        },
      },
    },
  },
  {
    id = "uldaman",
    name = "Uldaman",
    category = "classic",
    instanceID = 70,
    levels = "41-51",
    zone = "Badlands",
    floors = {
      {
        name = "Hall of the Keepers",
        tiles = { 448430, 448434, 448435, 448436, 448437, 448438, 448439, 448440, 448441, 448431, 448432, 448433 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "keepers", label = "Hall of the Keepers", x = 0.58, y = 0.74, w = 0.22, h = 0.22, subzones = { "hall of the keepers", "dig one", "dig two", "map chamber" } },
          { id = "echomok", label = "Echomok Cavern",      x = 0.28, y = 0.46, w = 0.18, h = 0.32, subzones = { "echomok cavern", "echomok", "dig three", "the stone vault", "stone vault" } },
          { id = "temple",  label = "Temple Hall",         x = 0.46, y = 0.34, w = 0.18, h = 0.28, subzones = { "temple hall", "hall of the crafters", "crafters" } },
        },
        links = { { "keepers", "echomok" }, { "keepers", "temple" }, { "echomok", "temple" } },
        entrances = {
          { x = 0.681, y = 0.729, label = "Front Entrance (Badlands)" },
          { x = 0.285, y = 0.692, label = "Back Entrance (Badlands)" },
          { x = 0.476, y = 0.216, label = "To Khaz'goroth's Seat (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Revelosh",             x = 0.534, y = 0.726, note = "Western room off Hall of the Keepers" },
          { num = 2, name = "The Lost Dwarves",     x = 0.584, y = 0.920, note = "Dig Two (Horde encounter)" },
          { num = 3, name = "Ironaya",              x = 0.372, y = 0.739, note = "Map Chamber; activate Staff of Prehistoria" },
          { num = 4, name = "Obsidian Sentinel",    x = 0.287, y = 0.602, note = "Echomok Cavern north of Back Entrance" },
          { num = 5, name = "Ancient Stone Keeper", x = 0.475, y = 0.440, note = "Temple Hall" },
          { num = 6, name = "Galgann Firehammer",   x = 0.268, y = 0.328, note = "Dig Three" },
          { num = 7, name = "Grimlok",              x = 0.219, y = 0.257, note = "The Stone Vault" },
        },
      },
      {
        name = "Khaz'goroth's Seat",
        tiles = { 448442, 448446, 448447, 448448, 448449, 448450, 448451, 448452, 448453, 448443, 448444, 448445 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "seat", label = "Khaz'goroth's Seat", x = 0.55, y = 0.50, w = 0.24, h = 0.28, subzones = { "khaz'goroth's seat", "khaz'goroth", "archaedas", "norgannon" } },
        },
        links = {},
        entrances = {
          { x = 0.644, y = 0.403, label = "Back to Hall of the Keepers (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 8, name = "Archaedas", x = 0.553, y = 0.504, note = "Final titan boss; Discs of Norgannon lie north" },
        },
      },
    },
  },
  {
    id = "zul_farrak",
    name = "Zul'Farrak",
    category = "classic",
    instanceID = 209,
    levels = "44-54",
    zone = "Tanaris",
    floors = {
      {
        name = "Zul'Farrak",
        tiles = { 449820, 449824, 449825, 449826, 449827, 449828, 449829, 449830, 449831, 449821, 449822, 449823 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",  label = "Gate & Courtyard", x = 0.56, y = 0.72, w = 0.18, h = 0.22, subzones = { "zul'farrak", "gate", "zerillis" } },
          { id = "east",   label = "Temple & Cave",    x = 0.58, y = 0.27, w = 0.20, h = 0.16, subzones = { "antu'sul", "theka" } },
          { id = "grave",  label = "Shallow Graves",   x = 0.42, y = 0.18, w = 0.16, h = 0.14, subzones = { "graves", "zum'rah", "dustwraith" } },
          { id = "pyr",    label = "Great Pyramid",    x = 0.34, y = 0.24, w = 0.20, h = 0.20, subzones = { "pyramid", "sandfury", "nekrum", "ukorz" } },
          { id = "pool",   label = "Sacred Pool",      x = 0.32, y = 0.42, w = 0.16, h = 0.16, isWater = true, subzones = { "pool", "gahz", "velratha" } },
        },
        links = { { "entry", "east" }, { "east", "grave" }, { "grave", "pyr" }, { "entry", "pool" }, { "pool", "pyr" } },
        entrances = { { x = 0.566, y = 0.901, label = "Entrance (Tanaris)" } },
        bosses = {
          { num = 1,  name = "Antu'sul",              x = 0.646, y = 0.276, note = "Eastern basilisk cave" },
          { num = 2,  name = "Theka the Martyr",      x = 0.529, y = 0.264, note = "Central temple altar" },
          { num = 3,  name = "Witch Doctor Zum'rah",  x = 0.443, y = 0.176, note = "Shallow Graves plaza" },
          { num = 4,  name = "Nekrum Gutchewer",      x = 0.266, y = 0.175, note = "Great Pyramid wave event finale" },
          { num = 5,  name = "Shadowpriest Sezz'ziz", x = 0.294, y = 0.170, note = "Great Pyramid wave event finale" },
          { num = 6,  name = "Sergeant Bly",          x = 0.314, y = 0.145, note = "Optional boss at pyramid summit after wave event" },
          { num = 7,  name = "Chief Ukorz Sandscalp", x = 0.418, y = 0.330, note = "Southern plaza behind pyramid gate (with Ruuzlu)" },
          { num = 8,  name = "Ruuzlu",                x = 0.448, y = 0.330, note = "Fought alongside Chief Ukorz Sandscalp" },
          { num = 9,  name = "Hydromancer Velratha",  x = 0.289, y = 0.366, note = "Shore of Sacred Pool" },
          { num = 10, name = "Gahz'rilla",            x = 0.315, y = 0.411, note = "Sacred Pool; requires Mallet of Zul'Farrak" },
          { num = 11, name = "Zerillis",              x = 0.549, y = 0.401, note = "Rare troll patrolling central crossroads", rare = true },
          { num = 12, name = "Sandarr Dunereaver",    x = 0.524, y = 0.429, note = "Rare troll spawn on the sand dunes outside the temple", rare = true },
          { num = 13, name = "Dustwraith",            x = 0.390, y = 0.195, note = "Rare spawn near Shallow Graves", rare = true },
        },
      },
    },
  },
  {
    id = "maraudon",
    name = "Maraudon",
    category = "classic",
    instanceID = 349,
    levels = "46-55",
    zone = "Desolace",
    floors = {
      {
        name = "Caverns of Maraudon",
        tiles = { 449676, 449680, 449681, 449682, 449683, 449684, 449685, 449686, 449687, 449677, 449678, 449679 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "foulspore", label = "Foulspore Cavern",  x = 0.28, y = 0.24, w = 0.24, h = 0.26, subzones = { "foulspore cavern", "foulspore", "the noxious hollow", "noxious hollow", "noxxion", "razorlash" } },
          { id = "poison",    label = "Poison Falls",      x = 0.30, y = 0.58, w = 0.22, h = 0.24, isWater = true, subzones = { "poison falls", "poison", "gizlock" } },
          { id = "wicked",    label = "The Wicked Grotto", x = 0.54, y = 0.72, w = 0.26, h = 0.20, subzones = { "the wicked grotto", "wicked grotto", "vyletongue seat", "vyletongue" } },
        },
        links = { { "foulspore", "poison" }, { "wicked", "poison" } },
        entrances = {
          { x = 0.621, y = 0.282, label = "Orange Entrance (Foulspore Cavern)" },
          { x = 0.766, y = 0.657, label = "Purple Entrance (The Wicked Grotto)" },
          { x = 0.258, y = 0.900, label = "To Zaetar's Grave (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Noxxion",               x = 0.358, y = 0.103, note = "The Noxious Hollow (Orange wing)" },
          { num = 2, name = "Razorlash",             x = 0.163, y = 0.340, note = "Foulspore Cavern (Orange wing)" },
          { num = 3, name = "Meshlok the Harvester", x = 0.247, y = 0.874, note = "Rare bog beast patrolling Poison Falls", rare = true },
          { num = 4, name = "Lord Vyletongue",       x = 0.379, y = 0.713, note = "Vyletongue Seat (Purple wing)" },
        },
      },
      {
        name = "Zaetar's Grave",
        tiles = { 449688, 449692, 449693, 449694, 449695, 449696, 449697, 449698, 449699, 449689, 449690, 449691 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "falls", label = "Earth Song Falls", x = 0.30, y = 0.44, w = 0.24, h = 0.28, isWater = true, subzones = { "earth song falls", "earth song", "celebras", "landslide" } },
          { id = "grave", label = "Zaetar's Grave",   x = 0.34, y = 0.78, w = 0.26, h = 0.22, isWater = true, subzones = { "zaetar's grave", "zaetar", "rotgrip", "theradras" } },
        },
        links = { { "falls", "grave" } },
        entrances = {
          { x = 0.275, y = 0.068, label = "Back to Caverns of Maraudon (Floor 1)", targetFloor = 1 },
          { x = 0.287, y = 0.452, label = "Scepter of Celebras Portal (Back to Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 6, name = "Celebras the Cursed", x = 0.246, y = 0.139, note = "Crafts Scepter of Celebras" },
          { num = 7, name = "Landslide",           x = 0.409, y = 0.487, note = "Stone cavern east of Earth Song Falls" },
          { num = 5, name = "Tinkerer Gizlock",    x = 0.485, y = 0.686, note = "Central pool cavern" },
          { num = 8, name = "Rotgrip",             x = 0.414, y = 0.817, note = "Underwater channel in Zaetar's Grave" },
          { num = 9, name = "Princess Theradras",  x = 0.259, y = 0.788, note = "Final boss on Zaetar's Grave island" },
        },
      },
    },
  },
  {
    id = "sunken_temple",
    name = "The Temple of Atal'Hakkar",
    category = "classic",
    instanceID = 109,
    aliases = { "Sunken Temple" },
    levels = "50-56",
    zone = "Swamp of Sorrows",
    floors = {
      {
        name = "The Temple of Atal'Hakkar",
        tiles = { 452514, 452518, 452519, 452520, 452521, 452522, 452523, 452524, 452525, 452515, 452516, 452517 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "pit",     label = "The Pit of Sacrifice",      x = 0.50, y = 0.46, w = 0.22, h = 0.26, subzones = { "the pit of sacrifice", "the pit of refuse", "hall of serpents", "hall of the cursed", "hall of masks", "hall of ritual", "hall of bones", "hall of faces", "chamber of blood", "the broken hall", "atal'alarion" } },
          { id = "hakkar",  label = "Sanctum of the Fallen God", x = 0.24, y = 0.46, w = 0.14, h = 0.20, subzones = { "sanctum of the fallen god", "hakkar" } },
          { id = "chosen",  label = "Lair of the Chosen",        x = 0.76, y = 0.46, w = 0.14, h = 0.20, subzones = { "lair of the chosen", "jammal", "ogom" } },
          { id = "dreamer", label = "Chamber of the Dreamer",    x = 0.58, y = 0.87, w = 0.28, h = 0.14, subzones = { "chamber of the dreamer", "dreamscythe", "morphaz", "eranikus" } },
        },
        links = { { "pit", "hakkar" }, { "pit", "chosen" }, { "pit", "dreamer" } },
        entrances = {
          { x = 0.500, y = 0.104, label = "Entrance (Swamp of Sorrows)" },
        },
        bosses = {
          { num = 1, name = "Atal'alarion",          x = 0.502, y = 0.456, note = "Lower Pit of Refuse beneath center; activate 6 Troll statues" },
          { num = 2, name = "Avatar of Hakkar",      x = 0.241, y = 0.453, note = "Sanctum of the Fallen God; summon with Egg of Hakkar" },
          { num = 3, name = "Jammal'an the Prophet", x = 0.761, y = 0.454, note = "Lair of the Chosen; unlocks after killing the 6 balcony trolls (Gasher, Hukku, Loro, Mijan, Zolo, Zul'Lor)" },
          { num = 4, name = "Ogom the Wretched",     x = 0.790, y = 0.396, note = "Lair of the Chosen; fought alongside Jammal'an the Prophet" },
          { num = 5, name = "Dreamscythe & Weaver",  x = 0.501, y = 0.383, note = "Southern dragon hall" },
          { num = 6, name = "Morphaz & Hazzas",      x = 0.499, y = 0.866, note = "Eastern dragon corridor before Chamber of the Dreamer" },
          { num = 7, name = "Shade of Eranikus",     x = 0.667, y = 0.873, note = "Chamber of the Dreamer; final dragon boss" },
        },
      },
    },
  },
  {
    id = "blackrock_depths",
    name = "Blackrock Depths",
    category = "classic",
    instanceID = 230,
    levels = "52-60",
    zone = "Blackrock Mountain",
    floors = {
      {
        name = "Detention Block",
        tiles = { 447638, 447642, 447643, 447644, 447645, 447646, 447647, 447648, 447649, 447639, 447640, 447641 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "detention", label = "Detention Block",   x = 0.49, y = 0.76, w = 0.22, h = 0.28, subzones = { "detention block", "halls of the law", "ring of the law", "gerstahn", "roccor", "grebmar" } },
          { id = "highway",   label = "Dark Iron Highway", x = 0.34, y = 0.54, w = 0.22, h = 0.16, subzones = { "dark iron highway", "bael'gar", "baelgar" } },
          { id = "crafting",  label = "Hall of Crafting",  x = 0.60, y = 0.26, w = 0.18, h = 0.18, subzones = { "hall of crafting", "incendius", "fineous", "black anvil" } },
        },
        links = { { "detention", "highway" }, { "highway", "crafting" } },
        entrances = {
          { x = 0.330, y = 0.793, label = "Entrance (Blackrock Mountain)" },
          { x = 0.435, y = 0.635, label = "To Shadowforge City (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "High Interrogator Gerstahn", x = 0.474, y = 0.922, note = "Detention Block cell" },
          { num = 2, name = "Lord Roccor",                x = 0.557, y = 0.670, note = "Patrols outer ring of Detention Block" },
          { num = 3, name = "Houndmaster Grebmar",        x = 0.536, y = 0.573, note = "Northern Ring of the Law kennel" },
          { num = 4, name = "Ring of the Law",            aliases = { "Gorosh the Dervish", "Grizzle", "Eviscerator", "Ok'thor the Breaker", "Anub'shiah", "Hedrum the Creeper" }, x = 0.518, y = 0.650, note = "Arena wave boss (Gorosh / Grizzle / Eviscerator / Ok'thor / Anub'shiah / Hedrum)" },
          { num = 5, name = "Theldren",                   x = 0.482, y = 0.662, note = "T0.5 quest event summoned in Ring of the Law with Banner of Provocation", rare = true },
          { num = 6, name = "Bael'Gar",                   x = 0.256, y = 0.530, note = "Western end of Dark Iron Highway" },
          { num = 7, name = "Lord Incendius",             x = 0.565, y = 0.312, note = "Black Anvil bridge north of Shadowforge City" },
          { num = 8, name = "Fineous Darkvire",           x = 0.635, y = 0.211, note = "Hall of Crafting" },
        },
      },
      {
        name = "Shadowforge City",
        tiles = { 447650, 447654, 447655, 447656, 447657, 447658, 447659, 447660, 447661, 447651, 447652, 447653 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "garrison", label = "West & East Garrison", x = 0.42, y = 0.80, w = 0.24, h = 0.24, subzones = { "east garrison", "west garrison", "shrine of thaurissan", "the manufactory", "loregrain", "angerforge", "argelmach" } },
          { id = "city",     label = "Shadowforge City",     x = 0.54, y = 0.64, w = 0.22, h = 0.22, subzones = { "shadowforge city", "the domicile", "the black vault", "the iron hall", "the grim guzzler", "stilgiss", "phalanx" } },
          { id = "foundry",  label = "Mold Foundry",         x = 0.52, y = 0.42, w = 0.20, h = 0.20, subzones = { "chamber of enchantment", "mold foundry", "the molten bridge", "the molten core", "flamelash", "panzor" } },
          { id = "throne",   label = "The Imperial Seat",    x = 0.72, y = 0.16, w = 0.36, h = 0.18, subzones = { "summoners' tomb", "the lyceum", "the imperial seat", "the seven", "magmus", "thaurissan" } },
        },
        links = { { "garrison", "city" }, { "city", "foundry" }, { "foundry", "throne" } },
        entrances = {
          { x = 0.439, y = 0.905, label = "Back to Detention Block (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 9,  name = "Pyromancer Loregrain",      x = 0.550, y = 0.948, note = "Shrine of Thaurissan" },
          { num = 10, name = "Warder Stilgiss",           x = 0.595, y = 0.657, note = "The Black Vault / Domicile" },
          { num = 11, name = "General Angerforge",        x = 0.365, y = 0.829, note = "West Garrison" },
          { num = 12, name = "Golem Lord Argelmach",      x = 0.367, y = 0.647, note = "The Manufactory" },
          { num = 13, name = "Hurley Blackbreath",        x = 0.470, y = 0.597, note = "The Grim Guzzler; smash the Thunderbrew kegs" },
          { num = 14, name = "Ribbly Screwspigot",        x = 0.483, y = 0.587, note = "The Grim Guzzler tavern brawl" },
          { num = 15, name = "Plugger Spazzring",         x = 0.498, y = 0.634, note = "The Grim Guzzler bartender; steals Dark Iron Ale Mug" },
          { num = 16, name = "Phalanx",                   x = 0.522, y = 0.629, note = "The Grim Guzzler bar bouncer" },
          { num = 17, name = "Ambassador Flamelash",      x = 0.538, y = 0.486, note = "Chamber of Enchantment" },
          { num = 18, name = "Panzor the Invincible",     x = 0.486, y = 0.348, note = "Rare golem in Mold Foundry", rare = true },
          { num = 19, name = "The Seven",                 x = 0.539, y = 0.248, note = "Summoners' Tomb gauntlet" },
          { num = 20, name = "Magmus",                    x = 0.803, y = 0.116, note = "Flame hall east of The Lyceum" },
          { num = 21, name = "Emperor Dagran Thaurissan", x = 0.918, y = 0.116, note = "Final boss in The Imperial Seat (with Princess Moira)" },
          { num = 22, name = "Princess Moira Bronzebeard", x = 0.949, y = 0.119, note = "The Imperial Seat; fought alongside Emperor Dagran Thaurissan" },
        },
      },
    },
  },
  {
    id = "lbrs",
    name = "Lower Blackrock Spire",
    category = "classic",
    instanceID = 229,
    wingMatch = { "hordemar", "skitterweb", "tazz'alor", "tazz", "mok'doom", "mok", "halycon", "storehouse", "chamber of battle", "lower" },
    levels = "55-60",
    zone = "Blackrock Mountain",
    floors = {
      {
        name = "Hall of Blackhand",
        tiles = { 447698, 447702, 447703, 447704, 447705, 447706, 447707, 447708, 447709, 447699, 447700, 447701 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry", label = "Hall of Blackhand", x = 0.44, y = 0.46, w = 0.22, h = 0.22, subzones = { "hall of blackhand", "blackrock spire", "urok" } },
        },
        links = {},
        entrances = {
          { x = 0.369, y = 0.423, label = "Entrance (Blackrock Mountain)" },
          { x = 0.490, y = 0.385, label = "Drop to Hordemar City (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 6, name = "Urok Doomhowl", x = 0.455, y = 0.558, note = "Summoned at Urok's Tribute Pile using Omokk's Head" },
        },
      },
      {
        name = "Hordemar City",
        tiles = { 447686, 447690, 447691, 447692, 447693, 447694, 447695, 447696, 447697, 447687, 447688, 447689 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "hordemar", label = "Hordemar City", x = 0.52, y = 0.54, w = 0.28, h = 0.24, subzones = { "hordemar city", "hordemar", "mok'doom", "omokk" } },
        },
        links = {},
        entrances = {
          { x = 0.495, y = 0.455, label = "Back to Hall of Blackhand (Floor 1)", targetFloor = 1 },
          { x = 0.615, y = 0.545, label = "To Tazz'Alor (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 1, name = "Highlord Omokk",         x = 0.387, y = 0.591, note = "Mok'Doom ogre ledge; drops Omokk's Head" },
          { num = 2, name = "Spirestone Butcher",     x = 0.499, y = 0.582, note = "Rare Spirestone ogre in Hordemar City", rare = true },
          { num = 3, name = "Spirestone Battle Lord", x = 0.356, y = 0.576, note = "Rare Spirestone ogre near Highlord Omokk", rare = true },
          { num = 4, name = "Spirestone Lord Magus",  x = 0.378, y = 0.632, note = "Rare Spirestone ogre caster near Highlord Omokk", rare = true },
          { num = 5, name = "Burning Felguard",       x = 0.539, y = 0.407, note = "Rare demon summoned by Scarshield Warlocks", rare = true },
        },
      },
      {
        name = "Tazz'Alor",
        tiles = { 447662, 447666, 447667, 447668, 447669, 447670, 447671, 447672, 447673, 447663, 447664, 447665 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "tazz", label = "Tazz'Alor", x = 0.58, y = 0.56, w = 0.22, h = 0.20, subzones = { "tazz'alor", "tazz", "voone", "bannok" } },
        },
        links = {},
        entrances = {
          { x = 0.545, y = 0.465, label = "Back to Hordemar City (Floor 2)", targetFloor = 2 },
          { x = 0.610, y = 0.720, label = "To Skitterweb Tunnels (Floor 4)", targetFloor = 4 },
        },
        bosses = {
          { num = 7, name = "War Master Voone", x = 0.525, y = 0.545, note = "Tazz'Alor troll chamber" },
          { num = 8, name = "Mor Grayhoof",     x = 0.525, y = 0.600, note = "T0.5 quest boss summoned in War Master Voone's chamber", rare = true },
        },
      },
      {
        name = "Skitterweb Tunnels",
        tiles = { 447674, 447678, 447679, 447680, 447681, 447682, 447683, 447684, 447685, 447675, 447676, 447677 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "web", label = "Skitterweb Tunnels", x = 0.58, y = 0.70, w = 0.22, h = 0.18, subzones = { "skitterweb tunnels", "skitterweb", "vosh'gajin", "smolderweb", "crystal fang" } },
        },
        links = {},
        entrances = {
          { x = 0.545, y = 0.555, label = "Back to Tazz'Alor (Floor 3)", targetFloor = 3 },
          { x = 0.510, y = 0.755, label = "To Halycon's Lair (Floor 5)", targetFloor = 5 },
        },
        bosses = {
          { num = 9,  name = "Bannok Grimaxe",           x = 0.525, y = 0.752, note = "Rare orc spawn in Tazz'Alor / Skitterweb Tunnels", rare = true },
          { num = 10, name = "Shadow Hunter Vosh'gajin", x = 0.554, y = 0.693, note = "Upper bridge before spider cavern" },
          { num = 11, name = "Mother Smolderweb",        x = 0.621, y = 0.742, note = "Skitterweb Tunnels spider cavern" },
          { num = 12, name = "Crystal Fang",             x = 0.665, y = 0.712, note = "Rare spider spawn in Skitterweb Tunnels", rare = true },
        },
      },
      {
        name = "Halycon's Lair",
        tiles = { 447710, 447714, 447715, 447716, 447717, 447718, 447719, 447720, 447721, 447711, 447712, 447713 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "lair", label = "Halycon's Lair", x = 0.46, y = 0.82, w = 0.26, h = 0.14, subzones = { "halycon's lair", "halycon", "the storehouse", "storehouse", "zigris", "gizrul", "ghok" } },
        },
        links = {},
        entrances = {
          { x = 0.555, y = 0.745, label = "Back to Skitterweb Tunnels (Floor 4)", targetFloor = 4 },
          { x = 0.365, y = 0.745, label = "To Chamber of Battle (Floor 6)", targetFloor = 6 },
        },
        bosses = {
          { num = 13, name = "Quartermaster Zigris", x = 0.540, y = 0.845, note = "The Storehouse orc camp" },
          { num = 14, name = "Halycon",              x = 0.380, y = 0.841, note = "Halycon's Lair worg arena" },
          { num = 15, name = "Gizrul the Slavener",  x = 0.393, y = 0.800, note = "Spawns immediately after Halycon is defeated" },
        },
      },
      {
        name = "Chamber of Battle",
        tiles = { 447722, 447726, 447727, 447728, 447729, 447730, 447731, 447732, 447733, 447723, 447724, 447725 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "wyrm", label = "Chamber of Battle", x = 0.57, y = 0.60, w = 0.14, h = 0.14, subzones = { "chamber of battle", "wyrmthalak" } },
        },
        links = {},
        entrances = {
          { x = 0.455, y = 0.600, label = "Back to Halycon's Lair (Floor 5)", targetFloor = 5 },
        },
        bosses = {
          { num = 16, name = "Ghok Bashguud",       x = 0.358, y = 0.600, note = "Rare orc spawn near Chamber of Battle", rare = true },
          { num = 17, name = "Overlord Wyrmthalak", x = 0.578, y = 0.607, note = "Final boss in Chamber of Battle" },
        },
      },
    },
  },
  {
    id = "ubrs",
    name = "Upper Blackrock Spire",
    category = "classic",
    instanceID = 229,
    wingMatch = { "hall of binding", "dragonspire", "rookery", "blackrock stadium", "the furnace", "spire throne", "hall of ascension" },
    levels = "55-60",
    zone = "Blackrock Mountain",
    floors = {
      {
        name = "Dragonspire Hall & Spire Throne",
        tiles = { 447734, 447738, 447739, 447740, 447741, 447742, 447743, 447744, 447745, 447735, 447736, 447737 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "binding", label = "Hall of Binding",  x = 0.32, y = 0.27, w = 0.16, h = 0.16, subzones = { "hall of binding", "dragonspire hall", "dragonspire", "emberseer" } },
          { id = "rookery", label = "The Rookery",      x = 0.37, y = 0.38, w = 0.14, h = 0.12, subzones = { "the rookery", "rookery", "solakar", "jed", "goraluk" } },
          { id = "stadium", label = "Blackrock Stadium", x = 0.49, y = 0.25, w = 0.14, h = 0.18, subzones = { "blackrock stadium", "stadium", "rend", "gyth" } },
          { id = "furnace", label = "The Furnace",      x = 0.64, y = 0.34, w = 0.12, h = 0.22, subzones = { "the furnace", "furnace", "beast" } },
          { id = "throne",  label = "Spire Throne",     x = 0.35, y = 0.50, w = 0.16, h = 0.14, subzones = { "spire throne", "hall of ascension", "drakkisath" } },
        },
        links = { { "binding", "rookery" }, { "binding", "stadium" }, { "stadium", "furnace" }, { "furnace", "throne" } },
        entrances = {
          { x = 0.325, y = 0.195, label = "Entrance (Seal of Ascension)" },
        },
        bosses = {
          { num = 1, name = "Pyroguard Emberseer",     x = 0.303, y = 0.266, note = "Hall of Binding; clear Blackhand Incarcerators" },
          { num = 2, name = "Solakar Flamewreath",     x = 0.366, y = 0.381, note = "The Rookery wave event" },
          { num = 3, name = "Jed Runewatcher",         x = 0.425, y = 0.255, note = "Rare spawn patrolling Dragonspire Hall", rare = true },
          { num = 4, name = "Goraluk Anvilcrack",      x = 0.425, y = 0.345, note = "Optional armorsmith in Dragonspire Hall" },
          { num = 5, name = "Gyth",                    x = 0.487, y = 0.220, note = "Blackrock Stadium; Rend Blackhand's black drake mount" },
          { num = 6, name = "Warchief Rend Blackhand", x = 0.487, y = 0.254, note = "Blackrock Stadium waves + Gyth" },
          { num = 7, name = "The Beast",               x = 0.643, y = 0.311, note = "The Furnace; watch knockback & fear" },
          { num = 8, name = "Lord Valthalak",          x = 0.625, y = 0.365, note = "T0.5 quest boss summoned in The Beast's hall", rare = true },
          { num = 9, name = "General Drakkisath",      x = 0.350, y = 0.500, note = "Final boss in Spire Throne" },
        },
      },
    },
  },
  {
    id = "dire_maul",
    name = "Dire Maul",
    category = "classic",
    instanceID = 429,
    levels = "55-60",
    zone = "Feralas",
    floors = {
      {
        name = "East: Warpwood Quarter",
        tiles = { 449556, 449560, 449561, 449562, 449563, 449564, 449565, 449566, 449567, 449557, 449558, 449559 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "e_warp", label = "Warpwood Quarter", x = 0.34, y = 0.50, w = 0.34, h = 0.44, subzones = { "warpwood quarter", "warpwood", "hidden reach", "pusillin", "lethtendris" } },
        },
        links = {},
        entrances = {
          { x = 0.067, y = 0.388, label = "East Entrance (West Door)" },
          { x = 0.162, y = 0.850, label = "East Entrance (South Door)" },
          { x = 0.954, y = 0.508, label = "Back Exit (After Alzzin)" },
          { x = 0.440, y = 0.641, label = "To Shrine of Eldretharr (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Pusillin",    x = 0.761, y = 0.445, note = "Chase imp from entrance to Conservatory for Crescent Key" },
          { num = 2, name = "Lethtendris", x = 0.439, y = 0.482, note = "Upper central platform (with Pimgib)" },
        },
      },
      {
        name = "East: Shrine of Eldretharr",
        tiles = { 449568, 449572, 449573, 449574, 449575, 449576, 449577, 449578, 449579, 449569, 449570, 449571 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "e_shrine", label = "The Shrine of Eldretharr", x = 0.54, y = 0.52, w = 0.32, h = 0.48, subzones = { "shrine of eldretharr", "eldretharr", "conservatory", "zevrim", "hydrospawn", "alzzin" } },
        },
        links = {},
        entrances = {
          { x = 0.279, y = 0.555, label = "East Courtyard Entrance" },
          { x = 0.460, y = 0.285, label = "Back to Warpwood Quarter (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 3, name = "Zevrim Thornhoof",      x = 0.576, y = 0.744, note = "Sacrifice altar" },
          { num = 4, name = "Hydrospawn",            x = 0.536, y = 0.715, note = "Lower water pool" },
          { num = 5, name = "Alzzin the Wildshaper", x = 0.566, y = 0.289, note = "The Shrine of Eldretharr; opens exit tunnel" },
          { num = 6, name = "Isalien",               x = 0.596, y = 0.312, note = "T0.5 quest boss summoned in Alzzin the Wildshaper's hall", rare = true },
        },
      },
      {
        name = "West: Capital Gardens",
        tiles = { 449520, 449524, 449525, 449526, 449527, 449528, 449529, 449530, 449531, 449521, 449522, 449523 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "w_gard", label = "Capital Gardens", x = 0.46, y = 0.52, w = 0.50, h = 0.50, subzones = { "capital gardens", "tendris", "illyanna", "tsu'zee" } },
        },
        links = {},
        entrances = {
          { x = 0.934, y = 0.512, label = "West Entrance (North Door)" },
          { x = 0.935, y = 0.722, label = "West Entrance (South Door)" },
          { x = 0.245, y = 0.195, label = "Up to Court of the Highborne (Floor 4)", targetFloor = 4 },
          { x = 0.145, y = 0.535, label = "To Prison of Immol'thar (Floor 5)", targetFloor = 5 },
        },
        bosses = {
          { num = 7, name = "Tendris Warpwood",  x = 0.332, y = 0.536, note = "Protector ancient in central plaza" },
          { num = 8, name = "Illyanna Ravenoak", x = 0.208, y = 0.785, note = "Southwestern terrace (with Ferra)" },
        },
      },
      {
        name = "West: Court of the Highborne",
        tiles = { 449532, 449536, 449537, 449538, 449539, 449540, 449541, 449542, 449543, 449533, 449534, 449535 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "w_court", label = "Court of the Highborne", x = 0.40, y = 0.48, w = 0.28, h = 0.46, subzones = { "court of the highborne", "highborne", "kalendris" } },
        },
        links = {},
        entrances = {
          { x = 0.430, y = 0.130, label = "Down to Capital Gardens (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 9,  name = "Tsu'zee",            x = 0.323, y = 0.143, note = "Rare spawn in Court of the Highborne", rare = true },
          { num = 10, name = "Magister Kalendris", x = 0.339, y = 0.450, note = "Upper balcony" },
        },
      },
      {
        name = "West: Prison of Immol'thar",
        tiles = { 449544, 449548, 449549, 449550, 449551, 449552, 449553, 449554, 449555, 449545, 449546, 449547 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "w_pris", label = "Prison of Immol'thar", x = 0.46, y = 0.46, w = 0.44, h = 0.48, subzones = { "prison of immol'thar", "immol'thar", "athenaeum", "tortheldrin" } },
        },
        links = {},
        entrances = {
          { x = 0.761, y = 0.398, label = "Back to Capital Gardens (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 11, name = "Immol'thar",         x = 0.350, y = 0.576, note = "Disable 5 arcane pylons to drop forcefield" },
          { num = 12, name = "Lord Hel'nurath",    x = 0.386, y = 0.592, note = "Warlock Dreadsteed quest boss summoned in Immol'thar's prison", rare = true },
          { num = 13, name = "Prince Tortheldrin", x = 0.623, y = 0.231, note = "The Athenaeum library throne" },
        },
      },
      {
        name = "North: Gordok Commons",
        tiles = { 449508, 449512, 449513, 449514, 449515, 449516, 449517, 449518, 449519, 449509, 449510, 449511 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "n_gordok", label = "Gordok Commons", x = 0.48, y = 0.56, w = 0.48, h = 0.50, subzones = { "gordok commons", "gordok", "halls of destruction", "mol'dar", "slip'kik", "kromcrush", "cho'rush" } },
        },
        links = {},
        entrances = {
          { x = 0.717, y = 0.923, label = "North Entrance (Crescent Key)" },
        },
        bosses = {
          { num = 14, name = "Guard Mol'dar",         x = 0.695, y = 0.760, note = "Optional for Tribute run" },
          { num = 15, name = "Stomper Kreeg",         x = 0.622, y = 0.648, note = "Optional for Tribute run" },
          { num = 16, name = "Guard Fengus",          x = 0.495, y = 0.781, note = "Courtyard guard; drops Gordok Courtyard Key" },
          { num = 17, name = "Guard Slip'kik",        x = 0.267, y = 0.572, note = "Trapable in ice for Tribute run" },
          { num = 18, name = "Captain Kromcrush",     x = 0.318, y = 0.499, note = "Optional for Tribute run" },
          { num = 19, name = "Cho'Rush the Observer", x = 0.301, y = 0.291, note = "Ogre mage fought alongside King Gordok" },
          { num = 20, name = "King Gordok",           x = 0.319, y = 0.266, note = "Final boss on Gordok's Seat (with Cho'Rush the Observer)" },
        },
      },
    },
  },
  {
    id = "stratholme",
    name = "Stratholme",
    category = "classic",
    instanceID = 329,
    levels = "58-60",
    zone = "Eastern Plaguelands",
    floors = {
      {
        name = "Crusaders' Square (Live)",
        tiles = { 448322, 448326, 448327, 448328, 448329, 448330, 448331, 448332, 448333, 448323, 448324, 448325 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "l_sq",   label = "King's Square",     x = 0.66, y = 0.46, w = 0.26, h = 0.34, subzones = { "main gate", "king's square", "market row", "festival lane", "alonsus chapel", "forresten", "unforgiven", "skul" } },
          { id = "l_crus", label = "Crusaders' Square", x = 0.44, y = 0.26, w = 0.22, h = 0.18, subzones = { "crusaders' square", "crusader's square", "timmy" } },
          { id = "l_bast", label = "The Scarlet Bastion", x = 0.22, y = 0.62, w = 0.26, h = 0.36, subzones = { "the scarlet bastion", "the hall of lights", "the hoard", "the crimson throne", "malor", "willey", "galford", "balnazzar" } },
        },
        links = { { "l_sq", "l_crus" }, { "l_crus", "l_bast" } },
        entrances = {
          { x = 0.640, y = 0.878, label = "Main Gate Entrance (West)" },
          { x = 0.687, y = 0.879, label = "Main Gate Entrance (East)" },
          { x = 0.892, y = 0.332, label = "To The Gauntlet / Undead Side (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1,  name = "The Unforgiven",         x = 0.735, y = 0.205, note = "Festival Lane / Market Row corner" },
          { num = 2,  name = "Hearthsinger Forresten", x = 0.606, y = 0.328, note = "Rare patrol in King's Square / Market Row", rare = true },
          { num = 3,  name = "Skul",                   x = 0.575, y = 0.652, note = "Rare spawn patrolling King's Square", rare = true },
          { num = 4,  name = "Ezra Grimm",             aliases = { "Fras Siabi" }, x = 0.558, y = 0.684, note = "Optional tobacco shop boss in King's Square" },
          { num = 5,  name = "Postmaster Malown",      x = 0.800, y = 0.440, note = "Summoned by opening 3 Stratholme Postboxes" },
          { num = 6,  name = "Timmy the Cruel",        x = 0.387, y = 0.359, note = "Crusaders' Square (spawns after clearing courtyard)" },
          { num = 7,  name = "Malor the Zealous",      x = 0.298, y = 0.409, note = "Entrance to The Scarlet Bastion" },
          { num = 8,  name = "Crimson Hammersmith",    x = 0.127, y = 0.483, note = "Optional forge boss inside The Scarlet Bastion" },
          { num = 9,  name = "Cannon Master Willey",   x = 0.043, y = 0.511, note = "The Hoard armory" },
          { num = 10, name = "Archivist Galford",      x = 0.273, y = 0.750, note = "Scarlet Bastion hall" },
          { num = 11, name = "Balnazzar",              x = 0.204, y = 0.819, note = "The Crimson Throne (Grand Crusader Dathrohan)" },
          { num = 12, name = "Jarien and Sothos",      aliases = { "Jarien", "Sothos" }, x = 0.236, y = 0.838, note = "T0.5 quest bosses summoned in Balnazzar's Crimson Throne", rare = true },
        },
      },
      {
        name = "The Gauntlet (Undead)",
        tiles = { 448334, 448338, 448339, 448340, 448341, 448342, 448343, 448344, 448345, 448335, 448336, 448337 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "u_elders", label = "Elders' Square", x = 0.62, y = 0.70, w = 0.18, h = 0.22, subzones = { "service entrance", "elders' square", "elders" } },
          { id = "u_gaunt",  label = "The Gauntlet",   x = 0.64, y = 0.38, w = 0.24, h = 0.28, subzones = { "the gauntlet", "gauntlet", "anastari", "nerub", "maleki", "stonespine" } },
          { id = "u_slaugh", label = "Slaughter Square", x = 0.44, y = 0.20, w = 0.22, h = 0.18, subzones = { "slaughter square", "the slaughter house", "barthilas", "ramstein", "rivendare" } },
        },
        links = { { "u_elders", "u_gaunt" }, { "u_gaunt", "u_slaugh" } },
        entrances = {
          { x = 0.658, y = 0.905, label = "Service Entrance (Key to the City)" },
          { x = 0.586, y = 0.766, label = "Back to Crusaders' Square / Live Side (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 13, name = "Stonespine",             x = 0.650, y = 0.490, note = "Rare gargoyle patrolling The Gauntlet", rare = true },
          { num = 14, name = "Baroness Anastari",      x = 0.744, y = 0.465, note = "Eastern Ziggurat" },
          { num = 15, name = "Black Guard Swordsmith", x = 0.751, y = 0.517, note = "Optional forge boss near Baroness Anastari" },
          { num = 16, name = "Nerub'enkan",            x = 0.573, y = 0.462, note = "Western Ziggurat" },
          { num = 17, name = "Maleki the Pallid",      x = 0.674, y = 0.217, note = "Northern Ziggurat" },
          { num = 18, name = "Magistrate Barthilas",   x = 0.568, y = 0.154, note = "Guards Slaughter Square gate" },
          { num = 19, name = "Ramstein the Gorger",    x = 0.456, y = 0.198, note = "Slaughter Square; opens Baron's door" },
          { num = 20, name = "Baron Rivendare",        x = 0.391, y = 0.204, note = "The Slaughter House; 45-min bonus timer" },
        },
      },
    },
  },
  {
    id = "scholomance",
    name = "Scholomance",
    category = "classic",
    instanceID = 289,
    levels = "58-60",
    zone = "Western Plaguelands",
    floors = {
      {
        name = "The Reliquary",
        tiles = { 5332424, 5332428, 5332429, 5332430, 5332431, 5332432, 5332433, 5332434, 5332435, 5332425, 5332426, 5332427 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "rel", label = "The Reliquary", x = 0.60, y = 0.58, w = 0.32, h = 0.38, subzones = { "the reliquary", "reliquary" } },
        },
        links = {},
        entrances = {
          { x = 0.391, y = 0.652, label = "Entrance (Skeleton Key)" },
          { x = 0.794, y = 0.236, label = "To Chamber of Summoning (Floor 2)", targetFloor = 2 },
        },
        bosses = {},
      },
      {
        name = "Chamber of Summoning",
        tiles = { 5332436, 5332440, 5332441, 5332442, 5332443, 5332444, 5332445, 5332446, 5332447, 5332437, 5332438, 5332439 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "summon", label = "Chamber of Summoning", x = 0.50, y = 0.46, w = 0.32, h = 0.50, subzones = { "chamber of summoning", "the viewing room", "kirtonos", "marduk", "vectus" } },
        },
        links = {},
        entrances = {
          { x = 0.618, y = 0.255, label = "Back to The Reliquary (Floor 1)", targetFloor = 1 },
          { x = 0.265, y = 0.400, label = "Down to Jandice's Crypt (Floor 3)", targetFloor = 3 },
          { x = 0.328, y = 0.905, label = "Down to The Great Ossuary (Floor 3)", targetFloor = 3 },
          { x = 0.610, y = 0.600, label = "Up to The Upper Study (Floor 3)", targetFloor = 3 },
          { x = 0.435, y = 0.895, label = "Down to The Laboratory (Floor 4)", targetFloor = 4 },
        },
        bosses = {
          { num = 1, name = "Kirtonos the Herald", x = 0.507, y = 0.139, note = "Summon on Chamber of Summoning porch with Blood of Innocents" },
          { num = 5, name = "Marduk Blackpool",    x = 0.460, y = 0.640, note = "The Viewing Room" },
          { num = 6, name = "Vectus",              x = 0.502, y = 0.658, note = "The Viewing Room" },
        },
      },
      {
        name = "The Upper Study & Ossuary",
        tiles = { 5332448, 5332452, 5332453, 5332454, 5332455, 5332456, 5332457, 5332458, 5332459, 5332449, 5332450, 5332451 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "upper", label = "The Upper Study & Ossuary", x = 0.50, y = 0.44, w = 0.54, h = 0.48, subzones = { "the great ossuary", "hall of secrets", "hall of the damned", "the coven", "jandice", "rattlegore", "darkreaver", "polkelt", "krastinov", "malicia" } },
        },
        links = {},
        entrances = {
          { x = 0.610, y = 0.575, label = "Back to Chamber of Summoning (Floor 2)", targetFloor = 2 },
          { x = 0.680, y = 0.465, label = "Down to Headmaster's Study (Floor 4)", targetFloor = 4 },
        },
        bosses = {
          { num = 2,  name = "Jandice Barov",            x = 0.538, y = 0.145, note = "Hidden crypt beneath Chamber of Summoning" },
          { num = 3,  name = "Rattlegore",               x = 0.315, y = 0.644, note = "The Great Ossuary; drops Viewing Room Key" },
          { num = 4,  name = "Death Knight Darkreaver",  x = 0.352, y = 0.682, note = "Paladin mount quest boss summoned in The Great Ossuary", rare = true },
          { num = 9,  name = "Lorekeeper Polkelt",       x = 0.722, y = 0.220, note = "Hall of Secrets (Upper North room)" },
          { num = 10, name = "Doctor Theolen Krastinov", x = 0.885, y = 0.458, note = "Hall of the Damned (Upper East room — The Butcher)" },
          { num = 11, name = "Instructor Malicia",       x = 0.724, y = 0.703, note = "The Coven (Upper South room)" },
        },
      },
      {
        name = "Headmaster's Study & Laboratory",
        tiles = { 5332460, 5332464, 5332465, 5332466, 5332467, 5332468, 5332469, 5332470, 5332471, 5332461, 5332462, 5332463 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "study", label = "Headmaster's Study & Laboratory", x = 0.50, y = 0.42, w = 0.52, h = 0.48, subzones = { "headmaster's study", "the headmaster's study", "the laboratory", "the shadow vault", "barov family vault", "vault of the ravenian", "ras", "kormok", "illucia", "alexei", "ravenian", "gandling" } },
        },
        links = {},
        entrances = {
          { x = 0.478, y = 0.578, label = "Up to Chamber of Summoning (Floor 2)", targetFloor = 2 },
          { x = 0.625, y = 0.300, label = "Up to The Upper Study (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 7,  name = "Ras Frostwhisper",    x = 0.405, y = 0.808, note = "The Laboratory" },
          { num = 8,  name = "Kormok",              x = 0.405, y = 0.725, note = "T0.5 quest boss summoned in The Laboratory", rare = true },
          { num = 12, name = "Lady Illucia Barov",  x = 0.666, y = 0.153, note = "The Shadow Vault (Lower North room; watch Mind Control)" },
          { num = 13, name = "Lord Alexei Barov",   x = 0.788, y = 0.298, note = "Barov Family Vault (Lower East room)" },
          { num = 14, name = "The Ravenian",        x = 0.670, y = 0.484, note = "Vault of the Ravenian (Lower South room)" },
          { num = 15, name = "Darkmaster Gandling", x = 0.672, y = 0.303, note = "Headmaster's Study; spawns after clearing all 6 side rooms" },
        },
      },
    },
  },

  ---------------------------------------------------------------------------
  -- Live Raids (3: Onyxia's Lair + 2 WoW Forever Raids)
  ---------------------------------------------------------------------------
  {
    id = "onyxias_lair",
    name = "Onyxia's Lair",
    category = "raid",
    instanceID = 249,
    levels = "60",
    zone = "Dustwallow Marsh",
    floors = {
      {
        name = "Onyxia's Lair",
        tiles = { 448070, 448074, 448075, 448076, 448077, 448078, 448079, 448080, 448081, 448071, 448072, 448073 },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry", label = "Guard Tunnel", x = 0.42, y = 0.52, w = 0.24, h = 0.40, subzones = { "onyxia's lair", "tunnel" } },
          { id = "pit",   label = "Onyxia's Pit", x = 0.67, y = 0.38, w = 0.24, h = 0.34, subzones = { "onyxia", "brood", "whelp" } },
        },
        links = { { "entry", "pit" } },
        entrances = { { x = 0.339, y = 0.206, label = "Entrance (Drakefire Amulet)" } },
        bosses = {
          { num = 1, name = "Onyxia", x = 0.676, y = 0.310, note = "Watch tail sweep, whelp caves & Deep Breath" },
        },
      },
    },
  },
  {
    id = "the_barrow_deeps",
    name = "The Barrow Deeps",
    category = "raid",
    customForever = true,
    instanceID = 3052,
    aliases = { "barrow deeps", "the barrow deeps" },
    levels = "60 (10-man)",
    zone = "Mount Hyjal / Winterspring",
    floors = {
      {
        name = "Open Caverns",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "fungi",    label = "Fungi Forest",      x = 0.22, y = 0.26, w = 0.22, h = 0.20, subzones = { "fungi forest", "well of sorrow" } },
          { id = "shimmer",  label = "Shimmering Cavern", x = 0.52, y = 0.24, w = 0.24, h = 0.20, subzones = { "shimmering cavern", "lucent grotto", "amethrax" } },
          { id = "silken",   label = "Silken Hollow",     x = 0.80, y = 0.30, w = 0.22, h = 0.20, subzones = { "silken hollow", "khalith", "dreadspinner" } },
          { id = "central",  label = "The Barrow Deeps",  x = 0.50, y = 0.54, w = 0.26, h = 0.20, subzones = { "the barrow deeps", "barrow deeps", "chillhowl" } },
          { id = "blackmaw", label = "Blackmaw Den",      x = 0.24, y = 0.76, w = 0.24, h = 0.20, subzones = { "blackmaw den", "tangleclaw" } },
          { id = "lair",     label = "Lair of the Seer",  x = 0.76, y = 0.74, w = 0.24, h = 0.20, subzones = { "lair of the seer", "enfeeblement chamber" } },
        },
        links = {
          { "fungi", "central" },
          { "shimmer", "central" },
          { "silken", "central" },
          { "blackmaw", "central" },
          { "central", "lair" },
          { "fungi", "shimmer" },
          { "shimmer", "silken" },
        },
        entrances = {
          { x = 0.07, y = 0.26, label = "Mount Hyjal Entrance (Near Fungi Forest)" },
          { x = 0.52, y = 0.08, label = "Winterspring Entrance (North Approach)" },
          { x = 0.07, y = 0.76, label = "Blackmaw Hold Entrance (Deep Tunnels)" },
          { x = 0.91, y = 0.74, label = "To Vor'danar Prison (Brooch of the Wardens — Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Chillhowl",                x = 0.50, y = 0.62, note = "Open Caverns — first 5 bosses can be tackled in any order" },
          { num = 2, name = "Well of Sorrow",           x = 0.22, y = 0.34, note = "Fungi Forest (nearest Mount Hyjal entrance)" },
          { num = 3, name = "Amethrax",                 x = 0.52, y = 0.32, note = "Shimmering Cavern / Lucent Grotto" },
          { num = 4, name = "Khalith the Dreadspinner", x = 0.80, y = 0.38, note = "Silken Hollow spider caverns" },
          { num = 5, name = "Elder Tangleclaw",         x = 0.24, y = 0.84, note = "Blackmaw Den furbolg chamber" },
        },
      },
      {
        name = "Vor'danar Prison",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "chains",   label = "Vault of Chains",  x = 0.22, y = 0.50, w = 0.22, h = 0.24, subzones = { "vault of chains" } },
          { id = "desire",   label = "Prison of Desire", x = 0.50, y = 0.28, w = 0.24, h = 0.22, subzones = { "prison of desire", "sayaad", "ravus", "darlissa" } },
          { id = "vordanar", label = "Vor'danar Prison", x = 0.50, y = 0.72, w = 0.24, h = 0.22, subzones = { "vor'danar prison", "vor'danaar prison", "vor'danar", "del'lynar" } },
        },
        links = {
          { "chains", "desire" },
          { "chains", "vordanar" },
        },
        entrances = {
          { x = 0.07, y = 0.50, label = "Back to Open Caverns (Floor 1)", targetFloor = 1 },
          { x = 0.76, y = 0.50, label = "Portal to The Shadow Expanse (Floor 3)", targetFloor = 3 },
        },
        bosses = {
          { num = 6, name = "Torment of the Sayaad", aliases = { "Ravus", "Darlissa", "Ravus and Darlissa" }, x = 0.50, y = 0.37, note = "Prison of Desire (Ravus & Darlissa)" },
          { num = 7, name = "Del'lynar Songwood",    x = 0.50, y = 0.81, note = "Vor'danar Prison inner ward (requires Watchers rep + Brooch of the Wardens)" },
        },
      },
      {
        name = "The Shadow Expanse",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "raven",   label = "Seat of the Raven",  x = 0.28, y = 0.50, w = 0.24, h = 0.24, subzones = { "seat of the raven", "sonya", "darkhallow", "demonic vault" } },
          { id = "expanse", label = "The Shadow Expanse", x = 0.68, y = 0.50, w = 0.30, h = 0.32, subzones = { "the shadow expanse", "shadow expanse", "umbrinoth" } },
        },
        links = { { "raven", "expanse" } },
        entrances = {
          { x = 0.11, y = 0.50, label = "Back to Vor'danar Prison (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 8, name = "Sonya Darkhallow", x = 0.28, y = 0.62, note = "Seat of the Raven; drops Sonya's Darkened Glaive (Quel'Shalla chain)" },
          { num = 9, name = "Umbrinoth",        x = 0.68, y = 0.63, note = "Secret Pit Lord boss; unlock via Sonya's Darkened Glaive / Quel'Shalla questline" },
        },
      },
    },
  },
  {
    id = "hyjal_summit",
    name = "Hyjal Summit",
    category = "raid",
    customForever = true,
    instanceID = 2981,
    aliases = { "hyjal summit", "mount hyjal" },
    levels = "60 (20-man)",
    zone = "Mount Hyjal",
    floors = {
      {
        name = "Summit & Verdant Labyrinth",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",     label = "Hyjal Summit Approach", x = 0.20, y = 0.50, w = 0.22, h = 0.24, subzones = { "hyjal summit", "hyjal caverns", "bandalar" } },
          { id = "labyrinth", label = "Verdant Labyrinth",     x = 0.52, y = 0.30, w = 0.26, h = 0.24, subzones = { "verdant labyrinth", "ancient of decay", "time-lost" } },
          { id = "emerald",   label = "Emerald Antechamber",   x = 0.82, y = 0.30, w = 0.22, h = 0.24, subzones = { "emerald antechamber", "sylvestris", "stormwraith" } },
          { id = "hub",       label = "Summit Crossroads",     x = 0.52, y = 0.68, w = 0.28, h = 0.20, subzones = { "the sunken monolith", "burial chamber" } },
        },
        links = {
          { "entry", "hub" },
          { "hub", "labyrinth" },
          { "labyrinth", "emerald" },
        },
        entrances = {
          { x = 0.05, y = 0.50, label = "Raid Entrance (Mount Hyjal — Nordrassil)" },
          { x = 0.36, y = 0.84, label = "North Wing: To The Undergrove (Floor 2)", targetFloor = 2 },
          { x = 0.52, y = 0.86, label = "Snow Wing: To Southern Peaks (Floor 3)", targetFloor = 3 },
          { x = 0.68, y = 0.84, label = "Final Sanctum: To The Rootspire & Pinnacle (Floor 4)", targetFloor = 4 },
        },
        bosses = {
          { num = 1, name = "Bandalar, Summit Guardian",  aliases = { "Bandalar" }, x = 0.20, y = 0.60, note = "Mandatory entrance gatekeeper; unlocks all three wings" },
          { num = 2, name = "Ancient of Decay",           x = 0.45, y = 0.40, note = "Verdant Labyrinth wing (any wing order after Bandalar)" },
          { num = 3, name = "Time-Lost Battalion",        x = 0.59, y = 0.40, note = "Verdant Labyrinth wing" },
          { num = 4, name = "Sylvestris and Stormwraith", aliases = { "Sylvestris Dusksong", "Sylvestris", "Stormwraith" }, x = 0.82, y = 0.40, note = "Emerald Antechamber / Verdant Labyrinth end boss" },
        },
      },
      {
        name = "The Undergrove",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "u_entry", label = "Undergrove Tunnels", x = 0.22, y = 0.50, w = 0.22, h = 0.24, subzones = { "the undergrove", "undergrove", "gloomlurker" } },
          { id = "u_mid",   label = "Abyssal Depths",     x = 0.52, y = 0.50, w = 0.24, h = 0.24, subzones = { "gharalis" } },
          { id = "u_end",   label = "Haunted Cavern",     x = 0.82, y = 0.50, w = 0.22, h = 0.24, subzones = { "kathris" } },
        },
        links = { { "u_entry", "u_mid" }, { "u_mid", "u_end" } },
        entrances = {
          { x = 0.07, y = 0.50, label = "Back to Hyjal Summit Crossroads (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 5, name = "Old Gloomlurker",      x = 0.22, y = 0.60, note = "The Undergrove wing" },
          { num = 6, name = "Gharalis the Abyssal", x = 0.52, y = 0.60, note = "The Undergrove wing" },
          { num = 7, name = "Kathris the Haunted",  x = 0.82, y = 0.60, note = "The Undergrove wing end boss" },
        },
      },
      {
        name = "Southern Peaks",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "s_entry", label = "Southern Peaks Ridge", x = 0.22, y = 0.50, w = 0.22, h = 0.24, subzones = { "southern peaks", "anara", "eclipse" } },
          { id = "s_mid",   label = "Altar of Ala'ro",      x = 0.52, y = 0.50, w = 0.24, h = 0.24, subzones = { "ala'ro", "minderel" } },
          { id = "s_end",   label = "Stillwind Overlook",   x = 0.82, y = 0.50, w = 0.22, h = 0.24, subzones = { "stillwind" } },
        },
        links = { { "s_entry", "s_mid" }, { "s_mid", "s_end" } },
        entrances = {
          { x = 0.07, y = 0.50, label = "Back to Hyjal Summit Crossroads (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 8,  name = "Priestess of the Eclipse",  aliases = { "Anara Chillwind" }, x = 0.22, y = 0.60, note = "Southern Peaks (Anara Chillwind; watch Starfall & Lunar Marks)" },
          { num = 9,  name = "The Restoration of Ala'ro", aliases = { "Elder Minderel", "Ala'ro" }, x = 0.52, y = 0.60, note = "Southern Peaks (Elder Minderel; heal Ala'ro to full)" },
          { num = 10, name = "Tracker Stillwind",         x = 0.82, y = 0.60, note = "Southern Peaks wing end boss" },
        },
      },
      {
        name = "The Rootspire & Pinnacle",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "root",     label = "The Rootspire",       x = 0.24, y = 0.50, w = 0.22, h = 0.26, subzones = { "the rootspire", "rootspire", "council of thorns" } },
          { id = "pinnacle", label = "Dreambound Pinnacle", x = 0.55, y = 0.50, w = 0.24, h = 0.26, subzones = { "dreambound pinnacle", "pinnacle of the dream", "nythus" } },
          { id = "throne",   label = "Wild King's Seat",    x = 0.84, y = 0.50, w = 0.20, h = 0.26, subzones = { "wild king", "valdrus" } },
        },
        links = { { "root", "pinnacle" }, { "pinnacle", "throne" } },
        entrances = {
          { x = 0.07, y = 0.50, label = "Back to Hyjal Summit Crossroads (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 11, name = "Council of Thorns",     x = 0.24, y = 0.61, note = "The Rootspire (unlocks after clearing all three wings)" },
          { num = 12, name = "Nythus the Dreambound", x = 0.55, y = 0.61, note = "Dreambound Pinnacle; watch Breath of Decay & Crushing Brambles" },
          { num = 13, name = "The Wild King",         aliases = { "Valdrus Blackthorne" }, x = 0.84, y = 0.61, note = "Final boss (Valdrus Blackthorne — multi-form shapeshift encounter)" },
        },
      },
    },
  },

  ---------------------------------------------------------------------------
  -- WoW Forever Custom Dungeons (9 — all finalized)
  ---------------------------------------------------------------------------
  {
    id = "hall_of_thanes",
    name = "The Hall of Thanes",
    category = "forever",
    customForever = true,
    instanceID = 3065,
    aliases = { "hall of thanes", "the hall of thanes", "halls of thanes" },
    levels = "13-20",
    zone = "Ironforge (Dun Morogh)",
    floors = {
      {
        name = "The Hall of Thanes",
        wdtMap = {
          cols = 2, rows = 2,
          tiles = { 7726140, 7726146, 7726194, 7726200 },
          u0 = 0.0975, v0 = 0.1050, u1 = 0.9225, v1 = 0.6550,
          mask = "Interface\\AddOns\\MapsForever\\Media\\hall_of_thanes_mask.tga",
        },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",     label = "Vault Entry",          x = 0.50, y = 0.74, w = 0.22, h = 0.16, subzones = { "the hall of thanes", "hall of thanes", "old ironforge" } },
          { id = "anvilmar",  label = "Anvilmar's Rest",      x = 0.20, y = 0.55, w = 0.24, h = 0.22, subzones = { "anvilmar's rest", "anvilmar", "faldrim" } },
          { id = "ingress",   label = "Dark Iron Ingress",    x = 0.80, y = 0.55, w = 0.24, h = 0.22, subzones = { "dark iron ingress", "ingress", "magmatus", "infurnus" } },
          { id = "bridge",    label = "Keg Tunnels & Bridge", x = 0.50, y = 0.46, w = 0.22, h = 0.18, subzones = { "keg", "bridge", "plunder", "protector" } },
          { id = "reliquary", label = "Reliquary of Kings",   x = 0.50, y = 0.18, w = 0.28, h = 0.20, subzones = { "reliquary of kings", "reliquary", "durgen", "dirgehammer" } },
        },
        links = {
          { "entry", "anvilmar" },
          { "entry", "ingress" },
          { "entry", "bridge" },
          { "anvilmar", "bridge" },
          { "ingress", "bridge" },
          { "bridge", "reliquary" },
        },
        entrances = {
          { x = 0.487, y = 0.884, label = "Entrance (Old Ironforge Vault)" },
        },
        bosses = {
          { num = 1, name = "Faldrim Anvilmar",   x = 0.488, y = 0.621, note = "Anvilmar's Rest; clear trash around platform first" },
          { num = 2, name = "Magmatus",           aliases = { "Infurnus" }, x = 0.695, y = 0.430, note = "Dark Iron Ingress (encounter: Infurnus — kill Dark Iron Summoner first)" },
          { num = 3, name = "Plunder",            x = 0.487, y = 0.466, note = "Keg Tunnels & Bridge; Protector Golem with AoE knockback" },
          { num = 4, name = "Durgen Dirgehammer", x = 0.490, y = 0.120, note = "Reliquary of Kings (North final wing); check right-side vault for Treaty tablet" },
        },
      },
    },
  },
  {
    id = "ruins_of_lordaeron",
    name = "Ruins of Lordaeron",
    category = "forever",
    customForever = true,
    instanceID = 2999,
    aliases = { "ruins of lordaeron" },
    levels = "15-22",
    zone = "Tirisfal Glades",
    floors = {
      {
        name = "Ruins of Lordaeron",
        wdtMap = {
          cols = 3, rows = 2,
          tiles = { 7255730, 7255736, 7255742, 7255748, 7255754, 7255760 },
          u0 = 0.3057, v0 = 0.2596, u1 = 0.7264, v1 = 0.6803,
        },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "gate",      label = "Market Street",       x = 0.19, y = 0.50, w = 0.20, h = 0.22, subzones = { "ruins of lordaeron", "market street" } },
          { id = "alley",     label = "King's Alley",        x = 0.49, y = 0.26, w = 0.24, h = 0.22, subzones = { "king's alley", "witherfang", "abandoned" } },
          { id = "overlook",  label = "Lordamere Overlook",  x = 0.49, y = 0.74, w = 0.26, h = 0.22, subzones = { "lordamere overlook", "viktor", "bjork", "captain", "baron", "butcher", "the apothecarium", "royal quarter" } },
          { id = "graveyard", label = "Lordaeron Graveyard", x = 0.81, y = 0.50, w = 0.22, h = 0.26, subzones = { "lordaeron graveyard", "rath'mael", "sewers", "canals" } },
        },
        links = {
          { "gate", "alley" },
          { "gate", "overlook" },
          { "alley", "graveyard" },
          { "overlook", "graveyard" },
        },
        entrances = {
          { x = 0.631, y = 0.132, label = "Entrance (Tirisfal Glades / Undercity)" },
        },
        bosses = {
          { num = 1, name = "Witherfang",        x = 0.783, y = 0.288, note = "King's Alley; drops Highly Toxic Strain" },
          { num = 2, name = "The Baron",         aliases = { "The Butcher" }, x = 0.608, y = 0.868, note = "Southern crypt passage (encounter: The Butcher); drops Head of the Baron" },
          { num = 3, name = "Viktor the Vile",   x = 0.278, y = 0.782, note = "Lordamere Overlook plaza" },
          { num = 4, name = "The Abandoned",     x = 0.340, y = 0.591, note = "King's Alley crypt passage" },
          { num = 5, name = "Bjork",             x = 0.233, y = 0.122, note = "Northwestern wall tower" },
          { num = 6, name = "Rath'mael",         x = 0.402, y = 0.734, note = "Final boss in the walled Lordaeron Graveyard" },
          { num = 7, name = "Lordaeron Captain", x = 0.463, y = 0.260, rare = true, note = "Rare spawn on the northern canal bridge (friendly to Alliance; Horde-killable)" },
        },
      },
    },
  },
  {
    id = "excavation_site",
    name = "Excavation Site: Wetlands",
    category = "forever",
    customForever = true,
    instanceID = 2998,
    aliases = { "excavation site", "excavation site: wetlands" },
    levels = "26-33",
    zone = "Wetlands",
    floors = {
      {
        name = "Excavation Site: Wetlands",
        wdtMap = {
          cols = 3, rows = 2,
          tiles = { 7287260, 7287262, 7287264, 7287266, 7287268, 7287270 },
          u0 = 0.2782, v0 = 0.2976, u1 = 0.9256, v1 = 0.9450,
        },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "marsh",    label = "Lost Marsh",           x = 0.20, y = 0.50, w = 0.22, h = 0.24, isWater = true, subzones = { "excavation site: wetlands", "lost marsh", "saltspine" } },
          { id = "thicket",  label = "Stalker's Thicket",    x = 0.50, y = 0.26, w = 0.24, h = 0.22, subzones = { "stalker's thicket", "shadetooth" } },
          { id = "dig",      label = "Lost Dig Site",        x = 0.50, y = 0.74, w = 0.24, h = 0.22, subzones = { "lost dig site", "highland horror" } },
          { id = "guardian", label = "Site of the Guardian", x = 0.81, y = 0.50, w = 0.22, h = 0.26, subzones = { "site of the guardian", "relic guardian" } },
        },
        links = {
          { "marsh", "thicket" },
          { "marsh", "dig" },
          { "thicket", "guardian" },
          { "dig", "guardian" },
        },
        entrances = {
          { x = 0.868, y = 0.297, label = "Entrance (Above Whelgar's Excavation, Wetlands)" },
        },
        bosses = {
          { num = 1, name = "Saltspine",       x = 0.559, y = 0.395, note = "White crocolisk patrolling Lost Marsh" },
          { num = 2, name = "Shadetooth",      x = 0.330, y = 0.521, note = "Giant violet raptor leading Stalker's Thicket" },
          { num = 3, name = "Highland Horror", x = 0.132, y = 0.438, note = "Optional boss in the Lost Dig Site" },
          { num = 4, name = "Relic Guardian",  x = 0.383, y = 0.703, note = "Final boss: Titan stone construct at Site of the Guardian" },
        },
      },
    },
  },
  {
    id = "city_of_dalaran",
    name = "City of Dalaran",
    category = "forever",
    customForever = true,
    instanceID = 2959,
    aliases = { "city of dalaran", "dalaran" },
    levels = "28-35",
    zone = "Alterac Mountains",
    floors = {
      {
        name = "The Underbelly (Sewers)",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "sewer_in",   label = "Sewer Entrance",   x = 0.22, y = 0.50, w = 0.22, h = 0.24, isWater = true, subzones = { "sewer", "cantrips & crows" } },
          { id = "underbelly", label = "The Underbelly",   x = 0.55, y = 0.50, w = 0.28, h = 0.28, isWater = true, subzones = { "the underbelly", "underbelly", "atrexis", "lyn" } },
          { id = "ascent",     label = "Ascent to Streets", x = 0.84, y = 0.50, w = 0.18, h = 0.22, subzones = { "underbelly stairs" } },
        },
        links = { { "sewer_in", "underbelly" }, { "underbelly", "ascent" } },
        entrances = {
          { x = 0.07, y = 0.50, label = "Sewer Entrance (Alterac Mountains)" },
          { x = 0.84, y = 0.35, label = "Up to City of Dalaran Streets (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Atrexis the Grave Knight", x = 0.49, y = 0.61, note = "Ritual circle in The Underbelly with Kirin Tor Necromancers (disarms)" },
          { num = 2, name = "Lyn the Ignored",          x = 0.61, y = 0.61, rare = true, note = "Rare elite in The Underbelly" },
        },
      },
      {
        name = "City of Dalaran (Streets)",
        wdtMap = {
          cols = 3, rows = 2,
          tiles = { 6982332, 6982328, 6982395, 6982439, 6982441, 6982489 },
          u0 = 0.1883, v0 = 0.0150, u1 = 0.7583, v1 = 0.5850,
        },
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "terrace",  label = "Runeweaver Square",    x = 0.20, y = 0.50, w = 0.22, h = 0.24, subzones = { "city of dalaran", "dalaran", "runeweaver square", "runeweaver lounge", "trade district", "the violet gate", "arcane anomaly" } },
          { id = "grove",    label = "Fel Grove & Enclaves", x = 0.50, y = 0.24, w = 0.26, h = 0.22, subzones = { "fel grove", "the silver enclave", "the sky enclave", "path of renewal", "fel ancient", "arcanic enigma", "mana wraith" } },
          { id = "exchange", label = "Magus Exchange",       x = 0.50, y = 0.76, w = 0.26, h = 0.22, subzones = { "magus commerce exchange", "presage plaza", "the atrium of fortune", "the violet hold", "forge of fate", "unstable sentinel", "mana devourer" } },
          { id = "citadel",  label = "The Violet Citadel",   x = 0.81, y = 0.50, w = 0.22, h = 0.26, subzones = { "the violet citadel", "the purple parlor", "purple parlor", "shade of the archmage" } },
        },
        links = {
          { "terrace", "grove" },
          { "terrace", "exchange" },
          { "grove", "citadel" },
          { "exchange", "citadel" },
        },
        entrances = {
          { x = 0.531, y = 0.569, label = "Down to The Underbelly Sewers (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 3, name = "Arcane Anomaly",        x = 0.594, y = 0.734, note = "Round terrace past sewer exit; Arcane Bolt & Focal Blast" },
          { num = 4, name = "Fel Ancient",           x = 0.496, y = 0.453, note = "Fel-touched treant in Fel Grove" },
          { num = 5, name = "Arcanic Enigma",        aliases = { "Mana Wraith", "Mana Elemental" }, x = 0.637, y = 0.313, note = "Arcane spirit patrolling Dalaran streets" },
          { num = 6, name = "Unstable Sentinel",     x = 0.558, y = 0.257, note = "Arcane golem by Magus Commerce Exchange; 25 yd Malfunction" },
          { num = 7, name = "Mana Devourer",         aliases = { "Mana Elemental" }, x = 0.455, y = 0.698, note = "Magus Commerce Exchange / Arcane District" },
          { num = 8, name = "Shade of the Archmage", x = 0.418, y = 0.144, note = "Final boss in the Purple Parlor of The Violet Citadel; stay inside room" },
        },
      },
    },
  },
  {
    id = "the_drowned_city",
    name = "The Drowned City",
    category = "forever",
    customForever = true,
    instanceID = 2970,
    aliases = { "the drowned city", "drowned city", "i'lalai" },
    levels = "35-42",
    zone = "Stranglethorn Vale",
    floors = {
      {
        name = "The Drowned City",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "hollow",   label = "Sunken Hollow",        x = 0.20, y = 0.30, w = 0.22, h = 0.22, isWater = true, subzones = { "the drowned city", "sunken hollow", "zul'alai" } },
          { id = "shrine",   label = "Flooded Shrine",       x = 0.22, y = 0.72, w = 0.22, h = 0.22, isWater = true, subzones = { "flooded shrine", "var'taka", "zin'aka" } },
          { id = "ship",     label = "The Unsinkable",       x = 0.52, y = 0.26, w = 0.24, h = 0.22, isWater = true, subzones = { "the unsinkable", "dreadrise", "gill" } },
          { id = "archives", label = "Deep Archives & Dais", x = 0.56, y = 0.72, w = 0.32, h = 0.24, isWater = true, subzones = { "deep archives", "abyssal dais", "deathless", "umbra", "braxton" } },
          { id = "amp",      label = "Eternal Amphitheater", x = 0.84, y = 0.44, w = 0.18, h = 0.24, subzones = { "eternal amphitheater", "altar of the serpent", "min'loth" } },
        },
        links = {
          { "hollow", "shrine" },
          { "hollow", "ship" },
          { "shrine", "archives" },
          { "ship", "amp" },
          { "archives", "amp" },
        },
        entrances = {
          { x = 0.05, y = 0.30, label = "Underwater Entrance (Stranglethorn Vale)" },
          { x = 0.84, y = 0.62, label = "To Atal'Byzal / Altar of the Serpent (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Zul'Alai",             x = 0.20, y = 0.39, note = "Undead Gurubashi troll in Sunken Hollow; enrages at low health" },
          { num = 2, name = "Var'Taka",             aliases = { "Zin'aka" }, x = 0.22, y = 0.81, note = "Brinescale naga leader at Flooded Shrine" },
          { num = 3, name = "Captain Dreadrise",    x = 0.46, y = 0.35, note = "Wrecked pirate ship The Unsinkable; break bubbles" },
          { num = 4, name = "Gill",                 x = 0.58, y = 0.35, rare = true, note = "Rare spawn in the drowned ruins" },
          { num = 5, name = "Deathless Guardians",  aliases = { "Deathless Marrow" }, x = 0.45, y = 0.82, note = "Deep Archives / Abyssal Dais (Deathless Marrow)" },
          { num = 6, name = "Umbra",                x = 0.56, y = 0.82, rare = true, note = "Rare spawn in Deep Archives" },
          { num = 7, name = "Pyromancer Braxton",   aliases = { "\"Pyromancer\" Braxton" }, x = 0.67, y = 0.82, rare = true, note = "Rare fire mage spawn" },
          { num = 8, name = "Min'loth the Serpent", aliases = { "Min'loth" }, x = 0.84, y = 0.54, note = "Final boss at the Altar of the Serpent / Eternal Amphitheater" },
        },
      },
      {
        name = "Atal'Byzal",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "sanctum", label = "Atal'Byzal Sanctum", x = 0.28, y = 0.50, w = 0.24, h = 0.26, subzones = { "atal'byzal", "ataal'byzal" } },
          { id = "altar",   label = "Atal'Byzal Depths",  x = 0.68, y = 0.50, w = 0.30, h = 0.30, isWater = true, subzones = { "atal'byzal depths", "primeval" } },
        },
        links = { { "sanctum", "altar" } },
        entrances = {
          { x = 0.10, y = 0.50, label = "Back to The Drowned City (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 9, name = "Primeval Elemental", x = 0.68, y = 0.63, note = "Elemental encounter in the lower Atal'Byzal chamber" },
        },
      },
    },
  },
  {
    id = "kroldok_stronghold",
    name = "Krol'dok Stronghold",
    category = "forever",
    customForever = true,
    instanceID = 3039,
    aliases = { "krol'dok stronghold", "kroldok stronghold", "kroldok" },
    levels = "40-47",
    zone = "The Riverglades",
    floors = {
      {
        name = "Krol'dok Stronghold",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "entry",   label = "Stronghold Gate",     x = 0.15, y = 0.50, w = 0.16, h = 0.22, subzones = { "krol'dok stronghold", "kroldok" } },
          { id = "camp",    label = "Workshops & Pens",    x = 0.39, y = 0.26, w = 0.24, h = 0.22, subzones = { "grox", "kroog", "workshop" } },
          { id = "barrack", label = "Twilight Encampment", x = 0.39, y = 0.74, w = 0.24, h = 0.22, subzones = { "zarmok", "ashka", "twilight" } },
          { id = "inner",   label = "Inner Passages",      x = 0.65, y = 0.50, w = 0.22, h = 0.24, subzones = { "toof", "nar'gurk" } },
          { id = "keep",    label = "Overlord's Keep",     x = 0.88, y = 0.50, w = 0.18, h = 0.24, subzones = { "mugg", "keep" } },
        },
        links = {
          { "entry", "camp" },
          { "entry", "barrack" },
          { "camp", "inner" },
          { "barrack", "inner" },
          { "inner", "keep" },
        },
        entrances = {
          { x = 0.04, y = 0.50, label = "Entrance (Northern Riverglades)" },
        },
        bosses = {
          { num = 1, name = "Slavecrusher Grox",         x = 0.33, y = 0.35, note = "Outer workshops; watch fleeing adds" },
          { num = 2, name = "Kroog",                     x = 0.45, y = 0.35, rare = true, note = "Rare spawn in the outer yard" },
          { num = 3, name = "Twilight Commander Zarmok", aliases = { "Zarmok" }, x = 0.33, y = 0.83, note = "Twilight encampment" },
          { num = 4, name = "War Handler Ashka",         aliases = { "Handler Ashka" }, x = 0.45, y = 0.83, note = "Warg handler; watch bleeds & fears (encounter: Handler Ashka)" },
          { num = 5, name = "Bossman Toof",              aliases = { "Boss Toof", "Boss Kof" }, x = 0.60, y = 0.60, note = "Kill shamans first" },
          { num = 6, name = "Nar'gurk",                  x = 0.70, y = 0.60, note = "Guards the inner stronghold passages" },
          { num = 7, name = "Overlord Mugg",             aliases = { "Overseer Mugg" }, x = 0.88, y = 0.60, note = "Final boss in Overlord's Keep (encounter: Overseer Mugg)" },
        },
      },
    },
  },
  {
    id = "alcaz_prison",
    name = "Alcaz Prison",
    category = "forever",
    customForever = true,
    instanceID = 2994,
    aliases = { "alcaz prison", "alcaz island prison" },
    levels = "48-55",
    zone = "Dustwallow Marsh",
    floors = {
      {
        name = "Detention Cellblocks",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "cellar", label = "Cellar Entry",      x = 0.19, y = 0.50, w = 0.20, h = 0.24, subzones = { "alcaz prison", "cellar" } },
          { id = "naga",   label = "Flooded Naga Wing", x = 0.52, y = 0.28, w = 0.26, h = 0.24, isWater = true, subzones = { "naga wing", "ca'zass", "tidemistress" } },
          { id = "defias", label = "Defias Cellblock",  x = 0.52, y = 0.72, w = 0.26, h = 0.24, subzones = { "cellblock", "wrex", "questioner" } },
          { id = "stairs", label = "Vault Stairwell",   x = 0.83, y = 0.50, w = 0.18, h = 0.24, subzones = { "stairwell" } },
        },
        links = {
          { "cellar", "naga" },
          { "cellar", "defias" },
          { "naga", "stairs" },
          { "defias", "stairs" },
        },
        entrances = {
          { x = 0.05, y = 0.50, label = "Cellar Entrance (Alcaz Island, Dustwallow Marsh)" },
          { x = 0.83, y = 0.34, label = "To High-Security Vaults (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Tidemistress Ca'zass", aliases = { "Ca'zass" }, x = 0.52, y = 0.38, note = "Flooded naga wing" },
          { num = 2, name = "Overseer Wrex",        aliases = { "Wrex" }, x = 0.46, y = 0.82, note = "Defias cellblock warden" },
          { num = 3, name = "The Questioner",       aliases = { "Questioner" }, x = 0.58, y = 0.82, note = "Defias interrogation wing" },
        },
      },
      {
        name = "High-Security Vaults",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "hall",  label = "Interrogation Hall", x = 0.30, y = 0.50, w = 0.26, h = 0.26, subzones = { "interrogation", "katerina" } },
          { id = "vault", label = "Dragon's Vault",     x = 0.70, y = 0.50, w = 0.28, h = 0.28, subzones = { "dragon's vault", "blazeroar", "zarla" } },
        },
        links = { { "hall", "vault" } },
        entrances = {
          { x = 0.11, y = 0.50, label = "Back to Detention Cellblocks (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 4, name = "Katerina the Cleaner", aliases = { "Katerina" }, x = 0.30, y = 0.61, note = "Watch Grievous Garrote bleeds" },
          { num = 5, name = "Blazeroar",            aliases = { "Zarla Ober" }, x = 0.70, y = 0.62, note = "Final dragon encounter in the deep vault" },
        },
      },
    },
  },
  {
    id = "blackmaw_hold",
    name = "Blackmaw Hold",
    category = "forever",
    customForever = true,
    instanceID = 2974,
    aliases = { "blackmaw hold", "blackmaw" },
    levels = "55-60",
    zone = "Azshara",
    floors = {
      {
        name = "Blackmaw Grove & Outer Wings",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "grove",      label = "Blackmaw Grove",      x = 0.22, y = 0.50, w = 0.22, h = 0.24, subzones = { "blackmaw hold", "blackmaw grove", "behemoth", "moontouched" } },
          { id = "grotto",     label = "Festering Grotto",    x = 0.54, y = 0.24, w = 0.26, h = 0.22, subzones = { "festering grotto", "withermaw", "tunnelweb" } },
          { id = "thicket",    label = "Bonesnout's Thicket", x = 0.54, y = 0.76, w = 0.26, h = 0.22, subzones = { "bonesnout's thicket", "bonesnout", "gortek" } },
          { id = "stillwater", label = "Blackmaw Stillwater", x = 0.83, y = 0.50, w = 0.22, h = 0.26, isWater = true, subzones = { "blackmaw stillwater", "bloodmane", "mopes" } },
        },
        links = {
          { "grove", "grotto" },
          { "grove", "thicket" },
          { "grotto", "stillwater" },
          { "thicket", "stillwater" },
        },
        entrances = {
          { x = 0.06, y = 0.50, label = "Entrance (Azshara Furbolg Gate)" },
          { x = 0.83, y = 0.32, label = "To Defiled Peak & Deep Caverns (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Blackmaw Behemoth",      x = 0.17, y = 0.60, note = "Blackmaw Grove; focus Clawbert first (frenzies Behemoth)" },
          { num = 2, name = "Moontouched Wanderer",   x = 0.27, y = 0.60, rare = true, note = "Rare spawn in Blackmaw Grove" },
          { num = 3, name = "Withermaw",              x = 0.48, y = 0.33, note = "Festering Grotto; heavy tank fears (Fear Ward / Tremor Totem)" },
          { num = 4, name = "Tunnelweb Matriarch",    x = 0.60, y = 0.33, rare = true, note = "Rare spider in Festering Grotto" },
          { num = 5, name = "Bonesnout the Unbroken", aliases = { "Bonesnout" }, x = 0.48, y = 0.85, note = "Bonesnout's Thicket; clear Legashi Ritualists to strip shield" },
          { num = 6, name = "Gortek the Apprentice",  aliases = { "Gortek" }, x = 0.60, y = 0.85, rare = true, note = "Rare spawn in the outer caves" },
          { num = 7, name = "Elder Shaman Bloodmane", aliases = { "Bloodmane" }, x = 0.78, y = 0.61, note = "Blackmaw Stillwater; Chain Lightning & Feral Spirits" },
          { num = 8, name = "Mopes",                  x = 0.88, y = 0.61, rare = true, note = "Rare spawn near Blackmaw Stillwater" },
        },
      },
      {
        name = "Defiled Peak & Deep Caverns",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "cave",    label = "Lower Caverns",   x = 0.24, y = 0.50, w = 0.24, h = 0.26, subzones = { "the cave", "impaan", "sabella" } },
          { id = "sanctum", label = "Profane Sanctum", x = 0.55, y = 0.50, w = 0.24, h = 0.26, subzones = { "profane sanctum", "unbound spirit" } },
          { id = "peak",    label = "Defiled Peak",    x = 0.84, y = 0.50, w = 0.20, h = 0.26, subzones = { "defiled peak", "varrox", "bleakhoof" } },
        },
        links = { { "cave", "sanctum" }, { "sanctum", "peak" } },
        entrances = {
          { x = 0.07, y = 0.50, label = "Back to Blackmaw Grove (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 9,  name = "Impaan the Imprisoner", aliases = { "Impaan" }, x = 0.19, y = 0.61, note = "Burn imps immediately to drop damage reduction" },
          { num = 10, name = "Sabella No-Eyes",       aliases = { "Sabella" }, x = 0.29, y = 0.61, rare = true, note = "Rare spawn in the deep caverns" },
          { num = 11, name = "Unbound Spirit",        x = 0.55, y = 0.61, note = "Destroy Profane Totems channeled by adds" },
          { num = 12, name = "Varrox Bleakhoof",      aliases = { "Varrox" }, x = 0.84, y = 0.61, note = "Final boss at Defiled Peak; dodge Nightmare Detonation & interrupt" },
        },
      },
    },
  },
  {
    id = "shapers_terrace",
    name = "The Shaper's Terrace",
    category = "forever",
    customForever = true,
    instanceID = 3001,
    aliases = { "shaper's terrace", "the shaper's terrace", "shapers terrace" },
    levels = "58-60",
    zone = "Un'Goro Crater",
    floors = {
      {
        name = "The Shaper's Terrace",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "plateau", label = "Shaper's Plateau",         x = 0.19, y = 0.50, w = 0.20, h = 0.24, subzones = { "the shaper's terrace", "shaper's plateau", "walk of communion", "titanosaur" } },
          { id = "plains",  label = "Verdant Plains & Gardens", x = 0.50, y = 0.24, w = 0.30, h = 0.22, subzones = { "the verdant plains", "botanical grounds", "ravasaur", "izha'rel", "tor'rel", "venomridge", "thunderhoof" } },
          { id = "tarpits", label = "Tar Pits & Ruby Spring",   x = 0.50, y = 0.76, w = 0.30, h = 0.22, isWater = true, subzones = { "lost tar pits", "ruby spring", "direhorn", "cinder", "king op" } },
          { id = "pillar",  label = "Pillar of Assimilation",   x = 0.83, y = 0.50, w = 0.22, h = 0.26, subzones = { "pillar of assimilation", "nanaya" } },
        },
        links = {
          { "plateau", "plains" },
          { "plateau", "tarpits" },
          { "plains", "pillar" },
          { "tarpits", "pillar" },
        },
        entrances = {
          { x = 0.04, y = 0.50, label = "Entrance (North Rim, Un'Goro Crater)" },
          { x = 0.83, y = 0.32, label = "Up to Crystalline Highlands / Prismatic Talus (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1,  name = "Titanosaur",         x = 0.19, y = 0.60, note = "Roaming devilsaur along Shaper's Plateau (mounts allowed inside)" },
          { num = 2,  name = "Ravasaur Hunters",   aliases = { "Izha'Rel and Tor'Rel", "Izha'Rel", "Tor'Rel" }, x = 0.41, y = 0.33, note = "Izha'Rel & Tor'Rel raptor duo in the northern gardens" },
          { num = 3,  name = "Venomridge",         x = 0.50, y = 0.33, note = "Verdant Plains / Botanical Grounds" },
          { num = 4,  name = "Thunderhoof",        x = 0.59, y = 0.33, note = "Verdant Plains ridge" },
          { num = 5,  name = "Direhorn Matriarch", x = 0.41, y = 0.85, note = "South rim / Lost Tar Pits" },
          { num = 6,  name = "Cinder",             x = 0.50, y = 0.85, note = "Red Power Crystal Archival Panel (West Ridge / Ruby Spring)" },
          { num = 7,  name = "King Op",            x = 0.59, y = 0.85, rare = true, note = "Rare spawn on the terrace" },
          { num = 11, name = "Nanaya",             x = 0.83, y = 0.61, note = "Final boss at Pillar of Assimilation (awaken via Titan Panel)" },
        },
      },
      {
        name = "Crystalline Highlands",
        texture = nil,
        hasTexture = false,
        aspect = DEFAULT_ASPECT,
        rooms = {
          { id = "causeway",  label = "Highlands Causeway",    x = 0.28, y = 0.50, w = 0.26, h = 0.26, subzones = { "the highlands causeway", "watcher's overlook", "snowtalon" } },
          { id = "highlands", label = "Crystalline Highlands", x = 0.69, y = 0.50, w = 0.30, h = 0.28, subzones = { "crystalline highlands", "prismatic talus", "bolt", "vitrix" } },
        },
        links = { { "causeway", "highlands" } },
        entrances = {
          { x = 0.09, y = 0.50, label = "Back to The Shaper's Terrace (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 8,  name = "Snowtalon", x = 0.28, y = 0.61, note = "Blue Power Crystal Panel behind NW waterfall cave" },
          { num = 9,  name = "Bolt",      x = 0.62, y = 0.62, note = "Crystalline Highlands / Prismatic Talus crystal console" },
          { num = 10, name = "Vitrix",    x = 0.76, y = 0.62, note = "Crystalline Highlands crystal console" },
        },
      },
    },
  },
}

DD.LIST = LIST

local BY_ID = {}
for _, d in ipairs(LIST) do
  BY_ID[d.id] = d
end

function DD:GetById(id)
  return id and BY_ID[id] or nil
end

function DD:GetByCategory(category)
  local out = {}
  if category == "dungeons" then
    for _, d in ipairs(LIST) do
      if d.category == "classic" or d.category == "forever" then
        out[#out + 1] = d
      end
    end
    table.sort(out, function(a, b)
      local la = tonumber(tostring(a.levels or ""):match("^(%d+)")) or 999
      local lb = tonumber(tostring(b.levels or ""):match("^(%d+)")) or 999
      if la ~= lb then return la < lb end
      return (a.nameLow or "") < (b.nameLow or "")
    end)
  else
    for _, d in ipairs(LIST) do
      if d.category == category then
        out[#out + 1] = d
      end
    end
  end
  return out
end

function DD:CategoryCounts()
  local c = { classic = 0, forever = 0, raid = 0, dungeons = 0 }
  for _, d in ipairs(LIST) do
    if c[d.category] ~= nil then
      c[d.category] = c[d.category] + 1
    end
  end
  c.dungeons = c.classic + c.forever
  return c
end

local function Normalize(s)
  if type(s) ~= "string" then return "" end
  return s:lower():gsub("^%s+", ""):gsub("%s+$", "")
end

-- Pre-normalize keywords, aliases, labels, boss index, and instanceID lookup once at load
-- so runtime matching does zero :lower() or table allocations.
local BY_INSTANCE_ID = {}
for _, d in ipairs(LIST) do
  d.nameLow = Normalize(d.name)
  if d.instanceID and d.instanceID > 0 then
    local bucket = BY_INSTANCE_ID[d.instanceID]
    if not bucket then
      bucket = {}
      BY_INSTANCE_ID[d.instanceID] = bucket
    end
    bucket[#bucket + 1] = d
  end
  if d.aliases then
    local aLow = {}
    for i, a in ipairs(d.aliases) do
      local n = Normalize(a)
      if n ~= "" then aLow[#aLow + 1] = n end
    end
    d.aliasesLow = aLow
  end
  if d.wingMatch then
    local wLow = {}
    for i, kw in ipairs(d.wingMatch) do
      local n = Normalize(kw)
      if n ~= "" then wLow[#wLow + 1] = n end
    end
    d.wingMatchLow = wLow
  end
  local bossIndex = {}
  if d.floors then
    for fIdx, floor in ipairs(d.floors) do
      if floor.rooms then
        for _, room in ipairs(floor.rooms) do
          room.labelLow = Normalize(room.label)
          if room.subzones then
            local sLow = {}
            for _, kw in ipairs(room.subzones) do
              local n = Normalize(kw)
              if n ~= "" then sLow[#sLow + 1] = n end
            end
            room.subzonesLow = sLow
          end
        end
      end
      if floor.bosses then
        for _, boss in ipairs(floor.bosses) do
          local bn = Normalize(boss.name)
          if bn ~= "" then
            bossIndex[#bossIndex + 1] = { floorIdx = fIdx, boss = boss, nameLow = bn }
          end
          if boss.aliases then
            for _, alias in ipairs(boss.aliases) do
              local an = Normalize(alias)
              if an ~= "" then
                bossIndex[#bossIndex + 1] = { floorIdx = fIdx, boss = boss, nameLow = an }
              end
            end
          end
        end
      end
    end
  end
  d._bossIndex = bossIndex
end

function DD:FindByInstance(instanceID, instanceName, subzoneText)
  local sub = Normalize(subzoneText)
  local nameLow = Normalize(instanceName)

  -- 1. Match by numeric instanceID (handling shared LBRS/UBRS ID 229 via pre-lowered wingMatchLow).
  if type(instanceID) == "number" and instanceID > 0 then
    local matches = BY_INSTANCE_ID[instanceID]
    if matches then
      if #matches == 1 then
        return matches[1]
      end
      if sub ~= "" then
        for _, d in ipairs(matches) do
          if d.wingMatchLow then
            for _, kw in ipairs(d.wingMatchLow) do
              if sub:find(kw, 1, true) then
                return d
              end
            end
          end
        end
      end
      if nameLow ~= "" then
        for _, d in ipairs(matches) do
          if d.nameLow ~= "" and nameLow:find(d.nameLow, 1, true) then
            return d
          end
        end
      end
      return matches[1]
    end
  end

  -- 2. Fallback: pre-normalized name / alias matching (covers custom Forever dungeons).
  if nameLow ~= "" then
    for _, d in ipairs(LIST) do
      local dLow = d.nameLow
      if dLow ~= "" and (dLow == nameLow or nameLow:find(dLow, 1, true) or dLow:find(nameLow, 1, true)) then
        return d
      end
      if d.aliasesLow then
        for _, aLow in ipairs(d.aliasesLow) do
          if aLow == nameLow or nameLow:find(aLow, 1, true) then
            return d
          end
        end
      end
    end
  end

  return nil
end

function DD:MatchSubzoneFloor(dungeon, subzoneText)
  if not (dungeon and dungeon.floors) then return nil, nil end
  local sub = Normalize(subzoneText)
  if sub == "" then return nil, nil end

  -- First pass: pre-normalized room.subzonesLow keywords
  for fIdx, floor in ipairs(dungeon.floors) do
    if floor.rooms then
      for _, room in ipairs(floor.rooms) do
        if room.subzonesLow then
          for _, kw in ipairs(room.subzonesLow) do
            if sub:find(kw, 1, true) then
              return fIdx, room
            end
          end
        end
      end
    end
  end

  -- Second pass: pre-normalized room.labelLow
  for fIdx, floor in ipairs(dungeon.floors) do
    if floor.rooms then
      for _, room in ipairs(floor.rooms) do
        local lbl = room.labelLow
        if lbl and lbl ~= "" and (sub:find(lbl, 1, true) or lbl:find(sub, 1, true)) then
          return fIdx, room
        end
      end
    end
  end

  return nil, nil
end

function DD:FindBoss(dungeon, bossName, exactOnly)
  if not (dungeon and dungeon._bossIndex and type(bossName) == "string") then return nil, nil end
  local target = Normalize(bossName)
  if target == "" then return nil, nil end
  for _, entry in ipairs(dungeon._bossIndex) do
    if entry.nameLow == target then
      return entry.floorIdx, entry.boss
    end
  end
  if exactOnly or #target < 4 then return nil, nil end
  for _, entry in ipairs(dungeon._bossIndex) do
    local bn = entry.nameLow
    if #bn >= 4 and (bn:find(target, 1, true) or target:find(bn, 1, true)) then
      return entry.floorIdx, entry.boss
    end
  end
  return nil, nil
end

---------------------------------------------------------------------------
-- Open-world dungeon & raid entrance coordinates keyed by Classic uiMapID
---------------------------------------------------------------------------
local WORLD_ENTRANCES = {
  [1454] = { -- Orgrimmar
    { x = 0.526, y = 0.490, dungeonId = "ragefire_chasm" },
  },
  [1413] = { -- The Barrens
    { x = 0.460, y = 0.357, dungeonId = "wailing_caverns" },
    { x = 0.415, y = 0.896, dungeonId = "razorfen_kraul" },
    { x = 0.490, y = 0.946, dungeonId = "razorfen_downs" },
  },
  [1436] = { -- Westfall
    { x = 0.425, y = 0.718, dungeonId = "the_deadmines" },
  },
  [1421] = { -- Silverpine Forest
    { x = 0.448, y = 0.678, dungeonId = "shadowfang_keep" },
  },
  [1440] = { -- Ashenvale
    { x = 0.145, y = 0.135, dungeonId = "blackfathom_deeps" },
  },
  [1453] = { -- Stormwind City
    { x = 0.410, y = 0.560, dungeonId = "the_stockade" },
  },
  [1426] = { -- Dun Morogh
    { x = 0.244, y = 0.398, dungeonId = "gnomeregan" },
  },
  [1420] = { -- Tirisfal Glades
    { x = 0.851, y = 0.314, dungeonId = "scarlet_monastery" },
    { x = 0.634, y = 0.674, dungeonId = "ruins_of_lordaeron", label = "Ruins of Lordaeron", note = "Entrance inside the ruined capital above Undercity" },
  },
  [1455] = { -- Ironforge
    { x = 0.278, y = 0.479, dungeonId = "hall_of_thanes", label = "The Hall of Thanes", note = "Old Ironforge vault beneath Ironforge (enter via High Seat)" },
  },
  [1458] = { -- Undercity
    { x = 0.725, y = 0.114, dungeonId = "ruins_of_lordaeron", label = "Ruins of Lordaeron", note = "Ruins entrance above Undercity" },
  },
  [1437] = { -- Wetlands
    { x = 0.478, y = 0.562, dungeonId = "excavation_site", label = "Excavation Site: Wetlands", note = "Titan dig site above Whelgar's Excavation" },
  },
  [1416] = { -- Alterac Mountains
    { x = 0.085, y = 0.593, dungeonId = "city_of_dalaran", label = "City of Dalaran", note = "Enter through the city sewers (requires attunement)" },
  },
  [1418] = { -- Badlands
    { x = 0.431, y = 0.133, dungeonId = "uldaman" },
  },
  [1446] = { -- Tanaris
    { x = 0.387, y = 0.200, dungeonId = "zul_farrak" },
  },
  [1443] = { -- Desolace
    { x = 0.292, y = 0.625, dungeonId = "maraudon" },
  },
  [1435] = { -- Swamp of Sorrows
    { x = 0.696, y = 0.532, dungeonId = "sunken_temple" },
  },
  [1427] = { -- Searing Gorge
    { x = 0.348, y = 0.854, dungeonId = "blackrock_depths", label = "Blackrock Mountain (BRD / LBRS / UBRS)", note = "Blackrock Depths, Lower & Upper Blackrock Spire" },
  },
  [1428] = { -- Burning Steppes
    { x = 0.294, y = 0.382, dungeonId = "blackrock_depths", label = "Blackrock Mountain (BRD / LBRS / UBRS)", note = "Blackrock Depths, Lower & Upper Blackrock Spire" },
  },
  [1444] = { -- Feralas
    { x = 0.603, y = 0.318, dungeonId = "dire_maul" },
  },
  [1423] = { -- Eastern Plaguelands
    { x = 0.271, y = 0.116, dungeonId = "stratholme", floor = 1, label = "Stratholme: Main Gate (Live)", note = "Crusaders' Square — Main Gate Entrance" },
    { x = 0.440, y = 0.174, dungeonId = "stratholme", floor = 2, label = "Stratholme: Service Entrance (Undead)", note = "The Gauntlet — Eastwall Service Entrance (Key to the City)" },
  },
  [1422] = { -- Western Plaguelands
    { x = 0.692, y = 0.728, dungeonId = "scholomance" },
  },
  [1434] = { -- Stranglethorn Vale
    { x = 0.214, y = 0.279, dungeonId = "the_drowned_city", label = "The Drowned City", note = "Underwater entrance off Stranglethorn coast (west of Grom'gol)" },
  },
  [2548] = { -- The Riverglades
    { x = 0.375, y = 0.373, dungeonId = "kroldok_stronghold", label = "Krol'dok Stronghold", note = "Northern Riverglades, on the hill above Sunnyglade" },
  },
  [1445] = { -- Dustwallow Marsh
    { x = 0.525, y = 0.765, dungeonId = "onyxias_lair", isRaid = true },
    { x = 0.753, y = 0.141, dungeonId = "alcaz_prison", label = "Alcaz Prison", note = "Cellar of the northern prison building on Alcaz Island" },
  },
  [1447] = { -- Azshara
    { x = 0.386, y = 0.332, dungeonId = "blackmaw_hold", label = "Blackmaw Hold", note = "Furbolg gate in northwestern Azshara" },
  },
  [1449] = { -- Un'Goro Crater
    { x = 0.481, y = 0.061, dungeonId = "shapers_terrace", label = "The Shaper's Terrace", note = "Northern rim above Marshal's Refuge — climb stairs to the Titan temple" },
  },
  [2482] = { -- Mount Hyjal
    { x = 0.898, y = 0.327, dungeonId = "hyjal_summit", label = "Hyjal Summit", note = "20-Player Raid near Nordrassil", isRaid = true },
    { x = 0.689, y = 0.625, dungeonId = "the_barrow_deeps", label = "The Barrow Deeps", note = "10-Player Raid (Mount Hyjal Entrance)", isRaid = true },
  },
  [1452] = { -- Winterspring
    { x = 0.498, y = 0.472, dungeonId = "the_barrow_deeps", label = "The Barrow Deeps", note = "10-Player Raid (Winterspring Entrance)", isRaid = true },
  },
}

function DD:GetWorldEntrances(mapID)
  if type(mapID) ~= "number" then return nil end
  return WORLD_ENTRANCES[mapID]
end

function DD:FindByName(name)
  local target = Normalize(name)
  if target == "" then return nil end
  for _, d in ipairs(LIST) do
    local dLow = d.nameLow
    if dLow and dLow ~= "" and (dLow == target or target:find(dLow, 1, true) or dLow:find(target, 1, true)) then
      return d
    end
    if d.aliasesLow then
      for _, aLow in ipairs(d.aliasesLow) do
        if aLow == target or target:find(aLow, 1, true) then
          return d
        end
      end
    end
  end
  return nil
end
