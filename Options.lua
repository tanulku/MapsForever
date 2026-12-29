-- MapsForever - Settings window (/maps settings, minimap Left-click, Options > AddOns > Maps Forever)
-- Dark metal window frame over a dark stone body, dark crimson header band with
-- the Maps Forever emblem and Minimap button toggle, and an aged-parchment page.

local ADDON, ns = ...

local O = {}
ns.Options = O

local SERIF = "Fonts\\MORPHEUS.TTF"
local SANS = "Fonts\\FRIZQT__.TTF"
local WHITE = "Interface\\Buttons\\WHITE8x8"

local C = {
  INK = { 0.14, 0.09, 0.04 },
  INK_MUTED = { 0.36, 0.27, 0.19 },
  PARCHMENT = { 0.90, 0.81, 0.61 },
  PARCHMENT_EDGE = { 0.35, 0.23, 0.09 },
  SECTION = { 0.13, 0.05, 0.05 },
  RULE = { 0.75, 0.16, 0.13 },
  GOLD = { 0.91, 0.77, 0.36 },
  LIGHT_TITLE = { 0.91, 0.83, 0.63 },
  LIGHT_TEXT = { 0.85, 0.78, 0.63 },
}

local CHROME_LAYOUTS = { "ButtonFrameTemplateNoPortrait", "PortraitFrameTemplateMinimizable" }
local PARCHMENT_ATLASES = { "QuestBG-Parchment", "QuestDetailsBackgrounds", "Professions-Recipe-Background" }

local frame

local function Text(parent, size, color, serif, justify)
  local fs = parent:CreateFontString(nil, "OVERLAY")
  fs:SetFont(serif and SERIF or SANS, size, "")
  fs:SetTextColor(color[1], color[2], color[3])
  fs:SetShadowOffset(0, 0)
  fs:SetJustifyH(justify or "LEFT")
  return fs
end

local function Rule(parent, color, alpha, height)
  local t = parent:CreateTexture(nil, "ARTWORK")
  t:SetColorTexture(color[1], color[2], color[3], alpha or 0.6)
  if t.SetSnapToPixelGrid then t:SetSnapToPixelGrid(true) end
  if t.SetTexelSnappingBias then t:SetTexelSnappingBias(0) end
  local h = height or 1
  if PixelUtil and PixelUtil.SetHeight then
    PixelUtil.SetHeight(t, h, h)
  else
    t:SetHeight(h)
  end
  return t
end

local function Window(f)
  local bg = f:CreateTexture(nil, "BACKGROUND", nil, -8)
  bg:SetPoint("TOPLEFT", 3, -3)
  bg:SetPoint("BOTTOMRIGHT", -3, 3)
  bg:SetColorTexture(0.07, 0.06, 0.06, 0.97)
  local rock = f:CreateTexture(nil, "BACKGROUND", nil, -7)
  rock:SetAllPoints(bg)
  rock:SetTexture("Interface\\FrameGeneral\\UI-Background-Rock", "REPEAT", "REPEAT")
  rock:SetHorizTile(true)
  rock:SetVertTile(true)
  rock:SetVertexColor(0.42, 0.38, 0.38, 0.6)

  local applied = false
  if NineSliceUtil and NineSliceUtil.ApplyLayoutByName then
    local ok, border = pcall(CreateFrame, "Frame", nil, f, "NineSlicePanelTemplate")
    if ok and border then
      border:SetAllPoints()
      border:SetFrameLevel(f:GetFrameLevel() + 20)
      for _, layout in ipairs(CHROME_LAYOUTS) do
        if pcall(NineSliceUtil.ApplyLayoutByName, border, layout) then
          applied = true
          break
        end
      end
      if not applied then border:Hide() end
    end
  end
  if not applied then
    f:SetBackdrop({ edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border", edgeSize = 24,
      insets = { left = 6, right = 6, top = 6, bottom = 6 } })
    f:SetBackdropBorderColor(0.6, 0.58, 0.55, 1)
  end
  f.inset = applied and { top = 26, side = 8, bottom = 8 } or { top = 26, side = 10, bottom = 10 }

  local titleLayer = CreateFrame("Frame", nil, f)
  titleLayer:SetAllPoints()
  titleLayer:SetFrameLevel(f:GetFrameLevel() + 25)
  local title = Text(titleLayer, 12, C.LIGHT_TITLE, false, "CENTER")
  title:SetPoint("TOP", 0, applied and -5 or -9)
  title:SetText("Maps Forever")

  local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
  close:SetFrameLevel(f:GetFrameLevel() + 30)
  close:SetPoint("TOPRIGHT", applied and 1 or -4, applied and 0 or -4)
  close:SetScript("OnClick", function() f:Hide() end)
end

local function EdgeShade(parent, point, size, vertical, flip, alpha)
  local c = C.PARCHMENT_EDGE
  local t = parent:CreateTexture(nil, "BACKGROUND", nil, 2)
  t:SetTexture(WHITE)
  if vertical then
    t:SetPoint(point .. "LEFT")
    t:SetPoint(point .. "RIGHT")
    t:SetHeight(size)
  else
    t:SetPoint("TOP" .. point)
    t:SetPoint("BOTTOM" .. point)
    t:SetWidth(size)
  end
  local ok = false
  if CreateColor then
    local dark, clear = CreateColor(c[1], c[2], c[3], alpha), CreateColor(c[1], c[2], c[3], 0)
    ok = pcall(t.SetGradient, t, vertical and "VERTICAL" or "HORIZONTAL",
      flip and dark or clear, flip and clear or dark)
  end
  if not ok then t:SetColorTexture(c[1], c[2], c[3], alpha * 0.4) end
end

local function Page(parent)
  local f = CreateFrame("Frame", nil, parent, "BackdropTemplate")
  f:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12,
    insets = { left = 3, right = 3, top = 3, bottom = 3 } })
  f:SetBackdropBorderColor(0.12, 0.09, 0.06, 1)
  local page = CreateFrame("Frame", nil, f)
  page:SetPoint("TOPLEFT", 3, -3)
  page:SetPoint("BOTTOMRIGHT", -3, 3)
  page:SetFrameLevel(math.max(0, f:GetFrameLevel()))
  local base = page:CreateTexture(nil, "BACKGROUND", nil, 0)
  base:SetAllPoints()
  base:SetColorTexture(C.PARCHMENT[1], C.PARCHMENT[2], C.PARCHMENT[3], 1)
  if C_Texture and C_Texture.GetAtlasInfo then
    for _, name in ipairs(PARCHMENT_ATLASES) do
      local ok, info = pcall(C_Texture.GetAtlasInfo, name)
      if ok and info then
        local art = page:CreateTexture(nil, "BACKGROUND", nil, 1)
        art:SetAllPoints()
        pcall(art.SetAtlas, art, name)
        break
      end
    end
  end
  EdgeShade(page, "TOP", 26, true, false, 0.55)
  EdgeShade(page, "BOTTOM", 26, true, true, 0.55)
  EdgeShade(page, "LEFT", 30, false, true, 0.6)
  EdgeShade(page, "RIGHT", 30, false, false, 0.6)
  return f
end

local function Section(parent)
  local f = CreateFrame("Frame", nil, parent)
  local bg = f:CreateTexture(nil, "BACKGROUND", nil, 1)
  bg:SetAllPoints()
  bg:SetColorTexture(C.SECTION[1], C.SECTION[2], C.SECTION[3], 0.94)
  local top = Rule(f, C.RULE, 0.7)
  top:SetPoint("TOPLEFT")
  top:SetPoint("TOPRIGHT")
  local bottom = f:CreateTexture(nil, "ARTWORK")
  bottom:SetColorTexture(0, 0, 0, 0.8)
  bottom:SetPoint("BOTTOMLEFT")
  bottom:SetPoint("BOTTOMRIGHT")
  bottom:SetHeight(1)
  return f
end

local function Heading(parent, text, x, y, width)
  local h = Text(parent, 15, C.INK, true)
  h:SetPoint("TOPLEFT", x, y)
  h:SetText(text)
  local r = Rule(parent, C.RULE, 0.55, 2)
  if PixelUtil and PixelUtil.SetPoint then
    PixelUtil.SetPoint(r, "TOPLEFT", h, "BOTTOMLEFT", 0, -3)
    PixelUtil.SetWidth(r, width)
  else
    r:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 0, -3)
    r:SetWidth(width)
  end
  return h
end

local function Button(parent, text, w, onClick)
  local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
  b:SetSize(w, 22)
  b:SetText(text)
  if onClick then b:SetScript("OnClick", onClick) end
  return b
end

local function AttachTooltip(widget, tip)
  if not tip then return end
  widget:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(tip, 1, 1, 1, 1, true)
    GameTooltip:Show()
  end)
  widget:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

local function Set(key, value)
  ns.db[key] = value
  ns:ApplySettings()
end

local function Check(parent, label, key, tip)
  local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
  cb:SetSize(24, 24)
  cb.label = Text(cb, 12, C.INK)
  cb.label:SetPoint("LEFT", cb, "RIGHT", 2, 0)
  cb.label:SetText(label)
  cb:SetScript("OnClick", function(self) Set(key, self:GetChecked() and true or false) end)
  AttachTooltip(cb, tip)
  function cb:Refresh() self:SetChecked(ns.db[key] and true or false) end
  return cb
end

local function LightCheck(parent, label, key, tip)
  local cb = Check(parent, label, key, tip)
  cb.label:SetTextColor(C.LIGHT_TITLE[1], C.LIGHT_TITLE[2], C.LIGHT_TITLE[3])
  return cb
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------
local function Build()
  frame = CreateFrame("Frame", "MapsForeverOptions", UIParent, "BackdropTemplate")
  frame:SetSize(720, 528)
  frame:SetPoint("CENTER", 0, 30)
  -- Same strata as MapsForeverMapWindow (MEDIUM) with SetToplevel(true) so
  -- whichever window is opened or clicked last rises cleanly to the front.
  frame:SetFrameStrata("MEDIUM")
  frame:SetToplevel(true)
  frame:SetClampedToScreen(true)
  frame:SetMovable(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
  tinsert(UISpecialFrames, "MapsForeverOptions")
  Window(frame)
  local inset = frame.inset

  -- Header band
  local header = Section(frame)
  header:SetPoint("TOPLEFT", inset.side, -inset.top)
  header:SetPoint("TOPRIGHT", -inset.side, -inset.top)
  header:SetHeight(58)

  local logo = header:CreateTexture(nil, "ARTWORK")
  logo:SetTexture("Interface\\AddOns\\MapsForever\\Media\\minimap", "CLAMP", "CLAMP", "TRILINEAR")
  logo:SetSize(44, 44)
  logo:SetPoint("LEFT", 10, 0)

  local title = Text(header, 22, C.LIGHT_TITLE, true)
  title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -4)
  title:SetText("MAPS FOREVER")

  local page = Page(frame)
  page:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, -6)
  page:SetPoint("BOTTOMRIGHT", -inset.side, inset.bottom)

  frame.controls = {}
  local function Track(c) frame.controls[#frame.controls + 1] = c; return c end

  local mini = Track(LightCheck(header, "Minimap button", "minimapButton",
    "Show the Maps Forever button on the minimap. When hidden, open the map with /maps or settings with /maps settings."))
  mini:SetPoint("RIGHT", header, "RIGHT", -114, 0)

  local sub = Text(header, 11, C.LIGHT_TEXT)
  sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
  sub:SetPoint("RIGHT", mini, "LEFT", -12, 0)
  sub:SetWordWrap(false)
  sub:SetText("World, Cave & Dungeon Map for WoW Forever.")

  -- Section 1: World & Cave Map
  local h = Heading(page, "World & Cave Map", 20, -16, 664)

  local mapToggleBtn = Button(page, "Open Map", 144, function()
    if ns.WorldMap then ns.WorldMap:Toggle() end
  end)
  mapToggleBtn:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 0, -12)
  function mapToggleBtn:Refresh()
    local open = ns.WorldMap and ns.WorldMap:IsOpen()
    self:SetText(open and "Close Map" or "Open Map")
  end
  AttachTooltip(mapToggleBtn, "Open or close Maps Forever's floating map window (leaves Blizzard's M map untouched). Also /maps or /mf.")
  Track(mapToggleBtn)

  local mapSize = CreateFrame("Frame", nil, page)
  mapSize:SetSize(142, 22)
  mapSize:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 221, -12)
  mapSize:EnableMouse(true)
  local mapSizeLbl = Text(mapSize, 12, C.INK)
  mapSizeLbl:SetPoint("LEFT")
  mapSizeLbl:SetText("Width")
  local mapSizePlus = Button(mapSize, "+", 24)
  mapSizePlus:SetPoint("RIGHT")
  local mapSizeVal = Text(mapSize, 12, C.INK, false, "CENTER")
  mapSizeVal:SetWidth(46)
  mapSizeVal:SetPoint("RIGHT", mapSizePlus, "LEFT", -4, 0)
  local mapSizeMinus = Button(mapSize, "-", 24)
  mapSizeMinus:SetPoint("RIGHT", mapSizeVal, "LEFT", -4, 0)
  function mapSize:Refresh()
    local w = (ns.db and tonumber(ns.db.worldMapWidth)) or 440
    mapSizeVal:SetText(math.floor(w + 0.5) .. "px")
  end
  local function BumpMapWidth(d)
    local cur = (ns.db and tonumber(ns.db.worldMapWidth)) or 440
    if ns.WorldMap then ns.WorldMap:SetWidth(cur + d) end
  end
  mapSizeMinus:SetScript("OnClick", function() BumpMapWidth(-40) end)
  mapSizePlus:SetScript("OnClick", function() BumpMapWidth(40) end)
  AttachTooltip(mapSize, "Floating map width (260-440 px). You can also drag the gold bottom-right corner grip.")
  Track(mapSize)

  local mapAlpha = CreateFrame("Frame", nil, page)
  mapAlpha:SetSize(148, 22)
  mapAlpha:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 442, -12)
  mapAlpha:EnableMouse(true)
  local mapAlphaLbl = Text(mapAlpha, 12, C.INK)
  mapAlphaLbl:SetPoint("LEFT")
  mapAlphaLbl:SetText("Opacity")
  local mapAlphaPlus = Button(mapAlpha, "+", 24)
  mapAlphaPlus:SetPoint("RIGHT")
  local mapAlphaVal = Text(mapAlpha, 12, C.INK, false, "CENTER")
  mapAlphaVal:SetWidth(42)
  mapAlphaVal:SetPoint("RIGHT", mapAlphaPlus, "LEFT", -4, 0)
  local mapAlphaMinus = Button(mapAlpha, "-", 24)
  mapAlphaMinus:SetPoint("RIGHT", mapAlphaVal, "LEFT", -4, 0)
  function mapAlpha:Refresh()
    local pct = math.floor(((ns.db and tonumber(ns.db.worldMapAlpha)) or 1.0) * 100 + 0.5)
    mapAlphaVal:SetText(pct .. "%")
  end
  local function BumpMapAlpha(d)
    local cur = math.floor(((ns.db and tonumber(ns.db.worldMapAlpha)) or 1.0) * 100 + 0.5)
    if ns.WorldMap then ns.WorldMap:SetAlphaPct(cur + d) end
  end
  mapAlphaMinus:SetScript("OnClick", function() BumpMapAlpha(-5) end)
  mapAlphaPlus:SetScript("OnClick", function() BumpMapAlpha(5) end)
  AttachTooltip(mapAlpha, "Floating map opacity (10%-100%, in 5% steps). Also adjustable with - / + in the hover header.")
  Track(mapAlpha)

  local autoCaves = Track(Check(page, "Auto-switch to open-world cave & mine maps", "autoSwitchCaves",
    "When you walk inside a Classic cave, mine, or pre-instance approach (Deadmines exterior, Fargodeep Mine, Wailing Caverns exterior, Blackrock Mountain, etc.), show its native floor map with a live rotating player arrow."))
  autoCaves:SetPoint("TOPLEFT", mapToggleBtn, "BOTTOMLEFT", -2, -10)

  -- Section 2: Gathering Nodes
  h = Heading(page, "Gathering Nodes", 20, -124, 664)

  local showMining = Track(Check(page, "Show Mining", "gatherShowMining",
    "Show saved Mining nodes on the World Map and Cave & Mine maps."))
  showMining:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 0, -12)

  local showHerbs = Track(Check(page, "Show Herbalism", "gatherShowHerbs",
    "Show saved Herbalism nodes on the World Map and Cave & Mine maps."))
  showHerbs:SetPoint("LEFT", showMining, "LEFT", 166, 0)

  local recordNodes = Track(Check(page, "Auto-record when gathering", "gatherRecordNodes",
    "Automatically saves Mining and Herb nodes (including brand-new WoW Forever nodes) when you gather them. Uses event-only tracking (0% idle CPU)."))
  recordNodes:SetPoint("LEFT", showMining, "LEFT", 336, 0)

  local FILTER_MODES = { "all", "gatherable", "skillup" }
  local FILTER_LABELS = {
    all = "Skill: All",
    gatherable = "Skill: Can Gather",
    skillup = "Skill: Skill-Ups",
  }
  local skillFilterBtn = Button(page, "Skill: All", 144, function()
    local cur = (ns.db and ns.db.gatherSkillFilter) or "all"
    local nextMode = FILTER_MODES[1]
    for i, m in ipairs(FILTER_MODES) do
      if m == cur then
        nextMode = FILTER_MODES[(i % #FILTER_MODES) + 1]
        break
      end
    end
    Set("gatherSkillFilter", nextMode)
    if frame and frame:IsShown() then
      for _, c in ipairs(frame.controls) do c:Refresh() end
    end
  end)
  skillFilterBtn:SetPoint("TOPLEFT", showMining, "BOTTOMLEFT", 166, -8)
  function skillFilterBtn:Refresh()
    local cur = (ns.db and ns.db.gatherSkillFilter) or "all"
    self:SetText(FILTER_LABELS[cur] or "Skill: All")
  end
  AttachTooltip(skillFilterBtn, "Cycle difficulty filter: All shows every node, Can Gather hides Red (too high), Skill-Ups hides Red and Grey.")
  Track(skillFilterBtn)

  -- Clean Min / Max numeric skill range inputs (replaces +/- steppers)
  local rangeBox = CreateFrame("Frame", nil, page)
  rangeBox:SetSize(300, 22)
  rangeBox:SetPoint("TOPLEFT", showMining, "BOTTOMLEFT", 340, -8)

  local minLbl = Text(rangeBox, 12, C.INK)
  minLbl:SetPoint("LEFT", 0, 0)
  minLbl:SetText("Min")

  local minInput = CreateFrame("EditBox", nil, rangeBox, "InputBoxTemplate")
  minInput:SetSize(44, 20)
  minInput:SetPoint("LEFT", minLbl, "RIGHT", 10, 0)
  minInput:SetAutoFocus(false)
  minInput:SetNumeric(true)
  minInput:SetMaxLetters(3)
  minInput:SetJustifyH("CENTER")
  AttachTooltip(minInput, "Minimum required skill level (0-350). Press Enter or click outside to apply.")

  local rangeDash = Text(rangeBox, 12, C.INK_MUTED, false, "CENTER")
  rangeDash:SetWidth(14)
  rangeDash:SetPoint("LEFT", minInput, "RIGHT", 4, 0)
  rangeDash:SetText("-")

  local maxLbl = Text(rangeBox, 12, C.INK)
  maxLbl:SetPoint("LEFT", rangeDash, "RIGHT", 4, 0)
  maxLbl:SetText("Max")

  local maxInput = CreateFrame("EditBox", nil, rangeBox, "InputBoxTemplate")
  maxInput:SetSize(44, 20)
  maxInput:SetPoint("LEFT", maxLbl, "RIGHT", 10, 0)
  maxInput:SetAutoFocus(false)
  maxInput:SetNumeric(true)
  maxInput:SetMaxLetters(3)
  maxInput:SetJustifyH("CENTER")
  AttachTooltip(maxInput, "Maximum required skill level (0-350). Press Enter or click outside to apply.")

  local function RefreshSkillInputs()
    local lo = math.floor(((ns.db and tonumber(ns.db.gatherMinSkill)) or 0) + 0.5)
    local hi = math.floor(((ns.db and tonumber(ns.db.gatherMaxSkill)) or 350) + 0.5)
    minInput:SetText(tostring(lo))
    maxInput:SetText(tostring(hi))
  end

  local function CommitSkillRange()
    local lo = tonumber(minInput:GetText() or "") or 0
    local hi = tonumber(maxInput:GetText() or "") or 350
    lo = math.max(0, math.min(350, math.floor(lo + 0.5)))
    hi = math.max(0, math.min(350, math.floor(hi + 0.5)))
    if lo > hi then lo, hi = hi, lo end
    local changed = false
    if ns.db then
      if ns.db.gatherMinSkill ~= lo or ns.db.gatherMaxSkill ~= hi then
        ns.db.gatherMinSkill = lo
        ns.db.gatherMaxSkill = hi
        changed = true
      end
    end
    RefreshSkillInputs()
    if changed then ns:ApplySettings() end
  end

  minInput:SetScript("OnEnterPressed", function(self) CommitSkillRange(); self:ClearFocus() end)
  minInput:SetScript("OnEscapePressed", function(self) RefreshSkillInputs(); self:ClearFocus() end)
  minInput:SetScript("OnEditFocusLost", CommitSkillRange)
  maxInput:SetScript("OnEnterPressed", function(self) CommitSkillRange(); self:ClearFocus() end)
  maxInput:SetScript("OnEscapePressed", function(self) RefreshSkillInputs(); self:ClearFocus() end)
  maxInput:SetScript("OnEditFocusLost", CommitSkillRange)

  function rangeBox:Refresh()
    local isAll = ((ns.db and ns.db.gatherSkillFilter) or "all") == "all"
    rangeBox:SetShown(isAll)
    if isAll then
      RefreshSkillInputs()
    else
      minInput:ClearFocus()
      maxInput:ClearFocus()
    end
  end
  Track(rangeBox)

  local nodesBtn = Button(page, "Nodes", 144, function() O:ToggleNodesPanel() end)
  nodesBtn:SetPoint("TOPLEFT", showMining, "BOTTOMLEFT", 0, -8)
  AttachTooltip(nodesBtn, "Choose which Mining and Herbalism node types appear on the map.")
  function nodesBtn:Refresh() end
  Track(nodesBtn)

  local gatherStats = Text(page, 11, C.INK_MUTED)
  gatherStats:SetPoint("TOPLEFT", nodesBtn, "BOTTOMLEFT", 2, -14)
  gatherStats:SetWidth(664)
  gatherStats:SetWordWrap(false)
  function gatherStats:Refresh()
    if ns.GatherData then
      local st = ns.GatherData:GetStats()
      local sk = ns.GatherData:GetPlayerSkills()
      self:SetText(string.format(
        "Saved: %d nodes (%d mining, %d herbs)  |  Skills: Mining %s, Herbs %s",
        st.total, st.mining, st.herb,
        sk.mining and tostring(sk.mining) or "none",
        sk.herb and tostring(sk.herb) or "none"
      ))
    else
      self:SetText("Gathering database unavailable.")
    end
  end
  Track(gatherStats)

  -- Section 3: Dungeon Maps
  h = Heading(page, "Dungeon Maps", 20, -262, 664)

  local autoSwitch = Track(Check(page, "Auto-switch to dungeon map inside instances", "autoSwitchDungeon",
    "When you enter a Classic dungeon, WoW Forever dungeon, or live raid, automatically show its matching floor layout while the map window is open."))
  autoSwitch:SetPoint("TOPLEFT", h, "BOTTOMLEFT", 0, -12)

  local autoOpen = Track(Check(page, "Auto-open map on entering a dungeon/raid", "autoOpenDungeon",
    "Opt-in watcher that opens the floating map automatically when you zone into a dungeon or raid. Off by default (0% CPU watcher when unchecked)."))
  autoOpen:SetPoint("LEFT", autoSwitch, "LEFT", 336, 0)

  local showBosses = Track(Check(page, "Show boss, rare & entrance markers", "dungeonShowBosses",
    "Display numbered boss pins (red/gold), rare boss pins (silver), and entrance/gate pins (click to jump floors). Alt+Left-click any boss pin to toggle defeated."))
  showBosses:SetPoint("TOPLEFT", autoSwitch, "BOTTOMLEFT", 0, -6)

  local trackKills = Track(Check(page, "Auto-check defeated bosses", "dungeonTrackBossKills",
    "Automatically mark bosses defeated via BOSS_KILL, ENCOUNTER_END, and saved instance lockouts."))
  trackKills:SetPoint("LEFT", showBosses, "LEFT", 336, 0)

  local packBtn = Button(page, "Download Maps Forever Pack", 300, function() O:ToggleMapPackPopup() end)
  packBtn:SetPoint("TOPLEFT", showBosses, "BOTTOMLEFT", 0, -8)
  AttachTooltip(packBtn, "Show the CurseForge link for the Maps Forever Pack.")
  function packBtn:Refresh() end
  Track(packBtn)

  if ns.WorldMap then
    ns.WorldMap.OnStateChanged = function()
      if frame and frame:IsShown() then
        mapToggleBtn:Refresh()
        mapSize:Refresh()
        mapAlpha:Refresh()
        gatherStats:Refresh()
      end
    end
  end

  frame:SetScript("OnShow", function(self)
    for _, c in ipairs(self.controls) do c:Refresh() end
  end)
  frame:Hide()
end


---------------------------------------------------------------------------
-- Nodes panel: per-node-type visibility, opened by the Nodes button in
-- Settings. Two columns (Mining / Herbalism) list every catalogued node
-- type with a checkbox; all types are shown by default, and unchecking one
-- stores it in MapsForeverDB.gatherHiddenNodes so GatherData hides it.
---------------------------------------------------------------------------
local nodesFrame
local NODE_ROW_H = 22
local NODE_ROWS = 18

local function NodeTypeShown(name)
  local h = ns.db and ns.db.gatherHiddenNodes
  return not (type(h) == "table" and h[name])
end

local function BuildNodeColumn(parent, title, nodeType, x)
  local head = Heading(parent, title, x, -16, 252)
  local scroll = CreateFrame("ScrollFrame", nil, parent, "FauxScrollFrameTemplate")
  scroll:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -10)
  scroll:SetSize(227, NODE_ROWS * NODE_ROW_H)
  local col = { nodeType = nodeType, scroll = scroll, rows = {}, items = {} }
  for i = 1, NODE_ROWS do
    local row = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    row:SetSize(24, 24)
    row:SetPoint("TOPLEFT", scroll, "TOPLEFT", 0, -((i - 1) * NODE_ROW_H))
    row.label = Text(row, 12, C.INK)
    row.label:SetPoint("LEFT", row, "RIGHT", 2, 0)
    row.label:SetWidth(194)
    row.label:SetWordWrap(false)
    row:EnableMouseWheel(true)
    row:SetScript("OnMouseWheel", function(_, delta)
      local handler = scroll:GetScript("OnMouseWheel")
      if handler then handler(scroll, delta) end
    end)
    row:SetScript("OnClick", function(self)
      if not self.nodeName or not ns.db then return end
      if type(ns.db.gatherHiddenNodes) ~= "table" then ns.db.gatherHiddenNodes = {} end
      if self:GetChecked() then
        ns.db.gatherHiddenNodes[self.nodeName] = nil
      else
        ns.db.gatherHiddenNodes[self.nodeName] = true
      end
      ns:ApplySettings()
    end)
    col.rows[i] = row
  end
  local function PopulateItems()
    local nodes = ns.GatherData and ns.GatherData.NODES
    if not nodes then return end
    if col.itemsCount == #nodes and #col.items > 0 then return end
    wipe(col.items)
    for _, n in ipairs(nodes) do
      if n.type == col.nodeType then col.items[#col.items + 1] = n end
    end
    col.itemsCount = #nodes
  end
  function col:Refresh()
    PopulateItems()
    FauxScrollFrame_Update(self.scroll, #self.items, NODE_ROWS, NODE_ROW_H)
    local offset = FauxScrollFrame_GetOffset(self.scroll)
    for i, row in ipairs(self.rows) do
      local item = self.items[offset + i]
      if item then
        row.nodeName = item.name
        row.label:SetText(item.name)
        row:SetChecked(NodeTypeShown(item.name))
        row:Show()
      else
        row.nodeName = nil
        row:Hide()
      end
    end
  end
  scroll:SetScript("OnVerticalScroll", function(self, offset)
    FauxScrollFrame_OnVerticalScroll(self, offset, NODE_ROW_H, function() col:Refresh() end)
  end)
  return col
end

local function BuildNodesPanel()
  local f = CreateFrame("Frame", "MapsForeverNodes", UIParent, "BackdropTemplate")
  f:SetSize(600, 560)
  f:SetPoint("CENTER", 0, 30)
  f:SetFrameStrata("DIALOG")
  f:SetToplevel(true)
  f:SetClampedToScreen(true)
  f:SetMovable(true)
  f:EnableMouse(true)
  f:RegisterForDrag("LeftButton")
  f:SetScript("OnDragStart", f.StartMoving)
  f:SetScript("OnDragStop", f.StopMovingOrSizing)
  tinsert(UISpecialFrames, "MapsForeverNodes")
  Window(f)
  local inset = f.inset

  local header = Section(f)
  header:SetPoint("TOPLEFT", inset.side, -inset.top)
  header:SetPoint("TOPRIGHT", -inset.side, -inset.top)
  header:SetHeight(58)

  local logo = header:CreateTexture(nil, "ARTWORK")
  logo:SetTexture("Interface\\AddOns\\MapsForever\\Media\\minimap", "CLAMP", "CLAMP", "TRILINEAR")
  logo:SetSize(44, 44)
  logo:SetPoint("LEFT", 10, 0)

  local title = Text(header, 22, C.LIGHT_TITLE, true)
  title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -4)
  title:SetText("NODES")

  local sub = Text(header, 11, C.LIGHT_TEXT)
  sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 1, -3)
  sub:SetText("Uncheck a node type to hide it on the map. Everything is shown by default.")

  local page = Page(f)
  page:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, -6)
  page:SetPoint("BOTTOMRIGHT", -inset.side, inset.bottom)

  local miningCol = BuildNodeColumn(page, "Mining", "mining", 20)
  local herbCol = BuildNodeColumn(page, "Herbalism", "herb", 316)
  f:SetScript("OnShow", function()
    miningCol:Refresh()
    herbCol:Refresh()
  end)
  f:Hide()
  return f
end

function O:ToggleNodesPanel()
  if not nodesFrame then nodesFrame = BuildNodesPanel() end
  if nodesFrame:IsShown() then nodesFrame:Hide() else nodesFrame:Show() end
end

---------------------------------------------------------------------------
-- Map pack popup: addons cannot download or open a browser, so the button
-- shows the pack's download page in a copy box for the player to paste.
---------------------------------------------------------------------------
local MAP_PACK_URL = "https://www.curseforge.com/wow/addons/maps-forever-pack"
local packFrame

local function BuildMapPackPopup()
  local f = CreateFrame("Frame", "MapsForeverMapPack", UIParent, "BackdropTemplate")
  f:SetSize(520, 216)
  f:SetPoint("CENTER", 0, 60)
  f:SetFrameStrata("DIALOG")
  f:SetToplevel(true)
  f:SetClampedToScreen(true)
  f:SetMovable(true)
  f:EnableMouse(true)
  f:RegisterForDrag("LeftButton")
  f:SetScript("OnDragStart", f.StartMoving)
  f:SetScript("OnDragStop", f.StopMovingOrSizing)
  tinsert(UISpecialFrames, "MapsForeverMapPack")
  Window(f)
  local inset = f.inset

  local page = Page(f)
  page:SetPoint("TOPLEFT", inset.side, -inset.top)
  page:SetPoint("BOTTOMRIGHT", -inset.side, inset.bottom)

  local head = Heading(page, "Maps Forever Pack", 20, -16, 300)
  local info = Text(page, 12, C.INK)
  info:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -12)
  info:SetWidth(460)
  info:SetHeight(48)
  info:SetText("9 additional custom-map dungeons (8 Forever dungeons and Zul'Farrak) live in the separate Maps Forever Pack add-on — they only appear when the pack is installed. Get it on CurseForge and install it alongside Maps Forever.")

  local box = CreateFrame("EditBox", nil, page, "InputBoxTemplate")
  box:SetSize(460, 24)
  box:SetPoint("TOPLEFT", info, "BOTTOMLEFT", 0, -12)
  box:SetAutoFocus(false)
  box:SetText(MAP_PACK_URL)
  box:SetScript("OnEscapePressed", function(self) self:ClearFocus(); f:Hide() end)
  box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)

  local hint = Text(page, 11, C.INK_MUTED)
  hint:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -8)
  hint:SetText("Click the link and press Ctrl+C to copy it, then paste it into your browser.")

  f:SetScript("OnShow", function()
    box:SetText(MAP_PACK_URL)
    box:SetFocus()
    box:HighlightText()
  end)
  f:Hide()
  return f
end

function O:ToggleMapPackPopup()
  if not packFrame then packFrame = BuildMapPackPopup() end
  if packFrame:IsShown() then packFrame:Hide() else packFrame:Show() end
end

function O:Show()
  if not ns.db then return end
  if not frame then Build() end
  frame:Show()
  if frame.Raise then frame:Raise() end
end

function O:Hide()
  if frame then frame:Hide() end
end

function O:Toggle()
  if frame and frame:IsShown() then self:Hide() else self:Show() end
end
