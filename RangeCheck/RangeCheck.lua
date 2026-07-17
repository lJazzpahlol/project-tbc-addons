DEFAULT_CHAT_FRAME:AddMessage("RangeCheck LOADED")

RangeCheck = RangeCheck or {}

local LRC = LibStub and LibStub("LibRangeCheck-3.0", true)
local SwingTimerLib = LibStub and LibStub("LibClassicSwingTimerAPI", true)

RangeCheck.lastISR = nil
RangeCheck.lastMin = nil
RangeCheck.lastMax = nil

RangeCheck.Swing = RangeCheck.Swing or {
  Ready = false,
  HasOH = false,
  LastDelta = 0,
  LastEventTime = 0
}

local lastSpell = nil
local lastUnit = nil
local tick = 0
local pollTick = 0

local function ResolveUnitByName(name)
  if not name or name == "" then return nil end
  if UnitName("target") == name then return "target" end
  if UnitName("focus") == name then return "focus" end
  if UnitName("mouseover") == name then return "mouseover" end
  return "target"
end

local function Now()
  return GetTime and GetTime() or 0
end

local function RoundMs(x)
  if not x then return 0 end
  if x < 0 then x = 0 end
  return math.floor((x * 1000) + 0.5)
end

local function HandToKey(hand)
  if type(hand) == "string" then
    local s = string.lower(tostring(hand))
    if s == "offhand" or s == "off" or s == "oh" then return "offhand" end
    return "mainhand"
  end
  if type(hand) == "number" and hand == 1 then return "offhand" end
  return "mainhand"
end

local function SwingInfo(unitId, hand)
  local hk = HandToKey(hand)

  if _G.UnitSwingTimerInfo then
    return _G.UnitSwingTimerInfo(unitId, hk)
  end

  if SwingTimerLib and SwingTimerLib.UnitSwingTimerInfo then
    return SwingTimerLib:UnitSwingTimerInfo(unitId, hk)
  end

  return nil, nil
end

local function UpdateSwingReady()
  local mhSpeed, mhExp = SwingInfo("player", "mainhand")
  local ohSpeed, ohExp = SwingInfo("player", "offhand")

  if mhSpeed and mhExp then
    if not RangeCheck.Swing.Ready then
      RangeCheck.Swing.Ready = true
      DEFAULT_CHAT_FRAME:AddMessage("RangeCheck: Swing data initialized")
    end
    RangeCheck.Swing.LastEventTime = Now()
  end

  if ohSpeed and ohExp and ohSpeed > 0 then
    RangeCheck.Swing.HasOH = true
  else
    RangeCheck.Swing.HasOH = false
  end
end

function RangeCheck.SwingReady()
  return (RangeCheck.Swing.Ready and 1) or 0
end

function RangeCheck.SwingSpeedMS(hand)
  if not RangeCheck.Swing.Ready then return 0 end
  local speed = select(1, SwingInfo("player", hand or "mainhand"))
  if not speed then return 0 end
  return RoundMs(speed)
end

function RangeCheck.SwingRemainMS(hand)
  if not RangeCheck.Swing.Ready then return 0 end
  local speed, exp = SwingInfo("player", hand or "mainhand")
  if not speed or not exp then return 0 end
  return RoundMs(exp - Now())
end

function RangeCheck.SwingDeltaMS()
  return RoundMs(RangeCheck.Swing.LastDelta or 0)
end

function RangeCheck.GetRange(unit)
  if not LRC then return nil, nil end
  return LRC:GetRange(unit or "target")
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("UNIT_SPELLCAST_START")
f:RegisterEvent("UNIT_SPELLCAST_CHANNEL_START")
f:RegisterEvent("UNIT_SPELLCAST_SENT")

f:SetScript("OnEvent", function(_, event, a, b, c)
  if event == "PLAYER_LOGIN" then
    C_Timer.After(1, function()
      if SwingTimerLib or _G.UnitSwingTimerInfo then
        DEFAULT_CHAT_FRAME:AddMessage("RangeCheck: Swing lib detected, polling for init")
      else
        DEFAULT_CHAT_FRAME:AddMessage("RangeCheck: Swing lib NOT detected")
      end
    end)
    return
  end

  if event == "UNIT_SPELLCAST_SENT" then
    if a == "player" then
      lastUnit = ResolveUnitByName(b)
    end
    return
  end

  if a == "player" then
    lastSpell = GetSpellInfo(c)
    if not lastUnit then lastUnit = "target" end
  end
end)

f:SetScript("OnUpdate", function(_, dt)
  tick = tick + dt
  pollTick = pollTick + dt

  if tick >= 0.20 then
    tick = 0
    if lastSpell and lastUnit then
      RangeCheck.lastISR = IsSpellInRange(lastSpell, lastUnit)
    end
    if LRC then
      local mn, mx = LRC:GetRange("target")
      RangeCheck.lastMin = mn
      RangeCheck.lastMax = mx
    end
  end

  if pollTick >= 0.20 then
    pollTick = 0
    UpdateSwingReady()
  end
end)