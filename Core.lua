-- MapsForever - Core: startup, defaults, secret-safe helpers, coexistence notice, AddOns panel, and /maps

local ADDON, ns = ...
_G.MapsForever = ns

local function Print(...)
  print("|cffd93a3aMaps|r |cffe7c45bForever|r:", ...)
end
ns.Print = Print

-- Shared WoW Forever (16001) secret-value guards
local issecret = issecretvalue or function() return false end
ns.IsSecret = issecret

function ns.CleanNum(v)
  if not issecret(v) and type(v) == "number" then return v end
  return nil
end

function ns.CleanStr(v)
  if not issecret(v) and type(v) == "string" and v ~= "" then return v end
  return nil
end

ns.DEFAULTS = {
  minimapButton = true,        -- Maps Forever button on the minimap
  minimapAngle = 200,          -- distinct angle around the minimap (Arsenal 225, Spot 250, Aggro 275)
  worldMapOpen = false,        -- standalone floating map open state (WorldMap.lua)
  worldMapWidth = 440,         -- map width in px (260-440)
  worldMapAlpha = 1.0,         -- map opacity (0.10-1.00)
  autoSwitchCaves = true,      -- auto-switch to Blizzard cave/mine micro-dungeon maps indoors in open world
  autoSwitchDungeon = true,    -- switch to matching dungeon map upon entering a dungeon or raid
  autoOpenDungeon = false,     -- opt-in auto-open floating map on entering a dungeon/raid (0% CPU when off)
  dungeonShowBosses = true,    -- show numbered boss, rare boss, and entrance markers on dungeon maps
  dungeonTrackBossKills = true, -- auto-check defeated bosses on BOSS_KILL / ENCOUNTER_END / saved lockouts
  dungeonPinsUnlocked = false, -- unlock dungeon boss/rare/entrance pins so they can be dragged to new positions
  gatherShowMining = true,      -- show saved Mining nodes on world & cave maps
  gatherShowHerbs = true,       -- show saved Herbalism nodes on world & cave maps
  gatherRecordNodes = true,     -- auto-record nodes when mining or gathering herbs (event-only)
  gatherSkillFilter = "all",    -- "all" | "gatherable" (hide red) | "skillup" (hide red & grey)
  gatherMinSkill = 0,           -- minimum node skill level shown (0-350)
  gatherMaxSkill = 350,         -- maximum node skill level shown (0-350)
}

local function IsAddonLoadedByName(name, globalRef)
  if globalRef ~= nil then return true end
  if C_AddOns and C_AddOns.IsAddOnLoaded then
    local ok, loaded = pcall(C_AddOns.IsAddOnLoaded, name)
    if ok and loaded then return true end
  elseif IsAddOnLoaded then
    local ok, loaded = pcall(IsAddOnLoaded, name)
    if ok and loaded then return true end
  end
  return false
end

local function CheckCoexistence()
  local overlaps = {}
  if IsAddonLoadedByName("ArsenalForever", _G.ArsenalForever) then
    if not (_G.ArsenalForever and _G.ArsenalForever.mapPaused)
      and type(_G.ArsenalForeverDB) == "table" and _G.ArsenalForeverDB.worldMapOpen == true then
      overlaps[#overlaps + 1] = "Arsenal Forever"
    end
  end
  if IsAddonLoadedByName("SpotForever", _G.SpotForever) then
    if not (_G.SpotForever and _G.SpotForever.mapPaused)
      and type(_G.SpotForeverDB) == "table" and _G.SpotForeverDB.worldMapOpen == true then
      overlaps[#overlaps + 1] = "Spot Forever"
    end
  end
  if #overlaps > 0 then
    Print(table.concat(overlaps, " and ") .. " currently has its floating World Map open. Maps Forever stays active — close the other map window if you don't want two maps overlapping.")
  end
end

function ns:ApplySettings()
  if ns.Minimap then ns.Minimap:Init() end
  if ns.WorldMap then ns.WorldMap:ApplySettings() end
end

function ns:OpenSettings()
  if ns.Options then ns.Options:Toggle() end
end

---------------------------------------------------------------------------
-- Options > AddOns > Maps Forever
---------------------------------------------------------------------------
local function RegisterSettings()
  if not (Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory) then return end
  local canvas = CreateFrame("Frame")
  local title = canvas:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  title:SetPoint("TOPLEFT", 16, -16)
  title:SetText("Maps Forever")
  local desc = canvas:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  desc:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
  desc:SetText("Standalone floating World Map and floor-by-floor Dungeon Maps with boss locations, rare spawns, and entrance markers.")

  local open = CreateFrame("Button", nil, canvas, "UIPanelButtonTemplate")
  open:SetSize(210, 24)
  open:SetPoint("TOPLEFT", desc, "BOTTOMLEFT", 0, -16)
  open:SetText("Open Maps Forever settings")
  open:SetScript("OnClick", function()
    if SettingsPanel and SettingsPanel:IsShown() and not InCombatLockdown() then HideUIPanel(SettingsPanel) end
    if ns.Options then ns.Options:Show() end
  end)

  local mapBtn = CreateFrame("Button", nil, canvas, "UIPanelButtonTemplate")
  mapBtn:SetSize(120, 24)
  mapBtn:SetPoint("LEFT", open, "RIGHT", 8, 0)
  mapBtn:SetText("Toggle Map")
  mapBtn:SetScript("OnClick", function()
    if SettingsPanel and SettingsPanel:IsShown() and not InCombatLockdown() then HideUIPanel(SettingsPanel) end
    if ns.WorldMap then ns.WorldMap:Toggle() end
  end)

  local ok, cat = pcall(Settings.RegisterCanvasLayoutCategory, canvas, "Maps Forever")
  if ok and cat then pcall(Settings.RegisterAddOnCategory, cat) end
end

---------------------------------------------------------------------------
-- Startup
---------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(_, event, arg)
  if event == "ADDON_LOADED" then
    if arg == ADDON then
      MapsForeverDB = MapsForeverDB or {}
      ns.db = MapsForeverDB
      for k, v in pairs(ns.DEFAULTS) do
        if ns.db[k] == nil then ns.db[k] = v end
      end
      if type(ns.db.pinOverrides) ~= "table" then ns.db.pinOverrides = {} end
      if type(ns.db.gatherHiddenNodes) ~= "table" then ns.db.gatherHiddenNodes = {} end
    end
  elseif event == "PLAYER_LOGIN" then
    pcall(RegisterSettings)
    ns:ApplySettings()
    CheckCoexistence()
    frame:UnregisterEvent("ADDON_LOADED")
    frame:UnregisterEvent("PLAYER_LOGIN")
  end
end)

---------------------------------------------------------------------------
-- /maps, /mf, /mapsforever
---------------------------------------------------------------------------
SLASH_MAPSFOREVER1 = "/maps"
SLASH_MAPSFOREVER2 = "/mf"
SLASH_MAPSFOREVER3 = "/mapsforever"
SlashCmdList.MAPSFOREVER = function(msg)
  local rawMsg = strtrim(msg or "")
  msg = rawMsg:lower()
  if msg == "" or msg == "toggle" or msg == "map" then
    if ns.WorldMap then ns.WorldMap:Toggle() end
  elseif msg == "settings" or msg == "options" then
    if ns.Options then ns.Options:Toggle() end
  elseif msg == "dungeons" or msg == "dungeon" or msg == "browse" then
    if ns.WorldMap then ns.WorldMap:OpenDungeonPicker() end
  elseif msg == "reset" then
    if ns.WorldMap then ns.WorldMap:Reset() end
  elseif msg == "resetkills" or msg == "clearkills" then
    if ns.WorldMap and ns.WorldMap.ResetBossKills then ns.WorldMap:ResetBossKills() end
  elseif msg == "debug" or msg == "mapdebug" then
    if ns.WorldMap then ns.WorldMap:Debug() end
  elseif msg == "gather" or msg == "nodes" then
    if ns.WorldMap and ns.WorldMap.PrintGatherStats then ns.WorldMap:PrintGatherStats() end
  elseif msg:match("^addnode") then
    local kind, rest = rawMsg:match("^[Aa][Dd][Dd][Nn][Oo][Dd][Ee]%s+(%S+)%s+(.+)$")
    local name, reqStr = rest, nil
    if rest then
      local nPart, rPart = rest:match("^(.+)%s+(%d+)$")
      if nPart and rPart then name, reqStr = nPart, rPart end
    end
    if ns.WorldMap and ns.WorldMap.AddGatherNodeAtPlayer then
      ns.WorldMap:AddGatherNodeAtPlayer(kind, name, reqStr)
    end
  elseif msg == "cleargather" or msg == "cleargather all" then
    if ns.WorldMap and ns.WorldMap.ClearGatherNodes then ns.WorldMap:ClearGatherNodes(false) end
  elseif msg == "cleargather zone" then
    if ns.WorldMap and ns.WorldMap.ClearGatherNodes then ns.WorldMap:ClearGatherNodes(true) end
  else
    Print("standalone floating World Map and floor-by-floor Dungeon Maps.")
    print("  /maps (or /mf) - toggle map   /maps dungeons - browse dungeon maps   /maps settings - options   /maps gather - node stats   /maps addnode <mining|herb> <name> [req]   /maps reset - reset window   /maps resetkills - clear boss kills")
  end
end
