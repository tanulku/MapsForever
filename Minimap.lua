-- MapsForever - Minimap button + AddOn compartment entry
-- Left-click: settings | Shift+Left-click: browse dungeons | Right-click: toggle map | Drag: move

local ADDON, ns = ...

local MM = {}
ns.Minimap = MM

local ICON = "Interface\\AddOns\\MapsForever\\Media\\minimap"

local button

local function UpdatePosition()
  if not (button and Minimap) then return end
  local angle = math.rad((ns.db and ns.db.minimapAngle) or 200)
  local w = (Minimap.GetWidth and Minimap:GetWidth()) or 140
  local radius = (w / 2) + 6
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function DragOnUpdate()
  if not (Minimap and GetCursorPosition and ns.db) then return end
  local okM, mx, my = pcall(Minimap.GetCenter, Minimap)
  local okC, cx, cy = pcall(GetCursorPosition)
  local okS, s = pcall(Minimap.GetEffectiveScale, Minimap)
  if okM and okC and okS and mx and my and cx and cy and s and s > 0 then
    ns.db.minimapAngle = math.deg(math.atan2(cy / s - my, cx / s - mx))
    UpdatePosition()
  end
end

local function ShowTooltip(owner, anchor)
  GameTooltip:SetOwner(owner, anchor or "ANCHOR_LEFT")
  GameTooltip:AddLine("Maps Forever", 0.91, 0.77, 0.36)
  GameTooltip:AddLine("Left-click: settings", 0.8, 0.8, 0.8)
  GameTooltip:AddLine("Shift+Left-click: browse dungeons", 0.8, 0.8, 0.8)
  GameTooltip:AddLine("Right-click: toggle map window", 0.8, 0.8, 0.8)
  GameTooltip:AddLine("Drag: move this button", 0.6, 0.6, 0.6)
  GameTooltip:Show()
end

local function HandleClick(btn)
  local shift = IsShiftKeyDown and IsShiftKeyDown()
  if btn == "RightButton" then
    if ns.WorldMap then ns.WorldMap:Toggle() end
  elseif shift then
    if ns.WorldMap then ns.WorldMap:OpenDungeonPicker() end
  else
    ns:OpenSettings()
  end
end

local function Build()
  button = CreateFrame("Button", "MapsForeverMinimapButton", Minimap)
  button:SetSize(31, 31)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(8)
  button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  button:RegisterForDrag("LeftButton")
  button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

  local bg = button:CreateTexture(nil, "BACKGROUND")
  bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
  bg:SetSize(24, 24)
  bg:SetPoint("CENTER", 0, 1)
  bg:SetVertexColor(0.08, 0.06, 0.06, 1)

  local icon = button:CreateTexture(nil, "ARTWORK")
  icon:SetTexture(ICON, "CLAMP", "CLAMP", "TRILINEAR")
  icon:SetSize(22, 22)
  icon:SetPoint("CENTER", 0, 1)

  -- At 50px the ring's centre lines up with the button's centre (LibDBIcon layout).
  local border = button:CreateTexture(nil, "OVERLAY")
  border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  border:SetSize(50, 50)
  border:SetPoint("TOPLEFT")
  border:SetVertexColor(0.91, 0.77, 0.36, 1)

  button:SetScript("OnClick", function(_, btn)
    HandleClick(btn)
  end)
  button:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", DragOnUpdate)
  end)
  button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
  button:SetScript("OnHide", function(self) self:SetScript("OnUpdate", nil) end)
  button:SetScript("OnEnter", function(self) ShowTooltip(self) end)
  button:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

function MM:Init()
  if not button then Build() end
  UpdatePosition()
  button:SetShown(ns.db.minimapButton)
end

function MapsForever_OnCompartmentClick(_, btn)
  HandleClick(btn)
end

function MapsForever_OnCompartmentEnter(_, menuButton)
  ShowTooltip(menuButton, "ANCHOR_LEFT")
end

function MapsForever_OnCompartmentLeave()
  GameTooltip:Hide()
end
