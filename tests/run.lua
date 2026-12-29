-- Maps Forever unit tests (pure Lua). From the MapsForever root: lua tests/run.lua

wipe = function(t) for k in pairs(t) do t[k] = nil end return t end

local failed = 0
local function Test(name, fn)
  local ok, err = pcall(fn)
  print((ok and "ok   " or "FAIL ") .. name .. (ok and "" or ("\n     " .. tostring(err))))
  if not ok then failed = failed + 1 end
end

local function Eq(got, want, what)
  if got ~= want then error(string.format("%s: got %s, want %s", what, tostring(got), tostring(want)), 2) end
end

local function Load(file, ns)
  return assert(loadfile(file))("MapsForever", ns)
end

local ns = {
  db = {
    gatherNodes = {},
    gatherShowMining = true,
    gatherShowHerbs = true,
    gatherSkillFilter = "all",
    gatherMinSkill = 0,
    gatherMaxSkill = 350,
  },
}
Load("GatherData.lua", ns)
Load("CaveData.lua", ns)
Load("DungeonData.lua", ns)

Test("GatherData dedup updates live rendered coordinates without index staleness", function()
  local _, isNew1 = ns.GatherData:RecordNode(1429, "herb", "Peacebloom", 0.500, 0.500)
  Eq(isNew1, true, "first insert is new")
  local list, total = ns.GatherData:GetNodesForRender(1429, ns.db, { herb = 1 })
  Eq(total, 1, "total nodes")
  Eq(list[1].x, 0.5, "initial x")
  Eq(list[1].y, 0.5, "initial y")

  -- Deduplicate within radius: must move rendered coords immediately.
  local _, isNew2 = ns.GatherData:RecordNode(1429, "herb", "Peacebloom", 0.506, 0.504)
  Eq(isNew2, false, "second insert deduplicated")
  local list2, total2 = ns.GatherData:GetNodesForRender(1429, ns.db, { herb = 1 })
  Eq(total2, 1, "total still 1")
  Eq(list2[1].x, 0.506, "updated x")
  Eq(list2[1].y, 0.504, "updated y")
end)

Test("GatherData migrates legacy named-field nodes and filters by skill band", function()
  ns.db.gatherNodes[1430] = {
    { x = 0.25, y = 0.75, type = "mining", name = "Copper Vein" },
    { x = 0.40, y = 0.60, type = "mining", name = "Rich Thorium Vein" },
  }
  local filtDb = {
    gatherShowMining = true,
    gatherShowHerbs = false,
    gatherSkillFilter = "gatherable",
    gatherMinSkill = 0,
    gatherMaxSkill = 350,
  }
  local list, total = ns.GatherData:GetNodesForRender(1430, filtDb, { mining = 50 })
  Eq(total, 2, "two total nodes")
  Eq(#list, 1, "only copper vein gatherable at skill 50")
  Eq(list[1].name, "Copper Vein", "filtered node name")
  Eq(type(ns.db.gatherNodes[1430][1][1]), "number", "migrated to compact tuple")
end)

Test("CaveData FindCave resolves multi-floor Blackrock Mountain floor 2 outside floor 1 bounds", function()
  local cave, floorIdx = ns.CaveData:FindCave(0, -7150, -680, true, "Blackrock Mountain", "Blackrock Depths", "", 2)
  Eq(cave ~= nil, true, "matched cave")
  Eq(cave.id, "blackrock_mountain", "cave id")
  Eq(floorIdx, 2, "floor 2 matched")
end)

Test("DungeonData lazy indexes, resolves shared instanceID 229, and registers external pack data", function()
  local lbrs = ns.DungeonData:FindByInstance(229, "Blackrock Spire", "Hordemar City")
  Eq(lbrs ~= nil, true, "found LBRS/UBRS")
  local beforeVer = ns.DungeonData.packVersion
  MapsForever_RegisterPackDungeons({
    {
      id = "test_pack_dungeon",
      name = "Test Pack Dungeon",
      category = "forever",
      levels = "58-60",
      floors = {
        {
          name = "Floor 1",
          entrances = {
            { x = 0.1, y = 0.2, label = "Dungeon Entrance" },
            { x = 0.3, y = 0.4, label = "Exit" },
          },
          bosses = {
            { num = 1, name = "Test Boss", x = 0.5, y = 0.5 },
          },
        },
      },
    },
  }, {
    [1429] = { { x = 0.5, y = 0.5, dungeonId = "test_pack_dungeon" } },
  })
  Eq(ns.DungeonData.packVersion > beforeVer, true, "packVersion incremented")
  local d = ns.DungeonData:GetById("test_pack_dungeon")
  Eq(d ~= nil, true, "registered dungeon found")
  Eq(d.floors[1].bosses[1].nameLow, "test boss", "precomputed boss.nameLow")
  Eq(d.floors[1].entrances[1].isPortal, true, "precomputed entrance isPortal=true")
  Eq(d.floors[1].entrances[2].isPortal, false, "precomputed exit isPortal=false")
end)

if failed > 0 then
  print(failed .. " failed")
  os.exit(1)
end
print("all passed")
