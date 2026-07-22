-- SavedVariables persists toggle states between reloads/logins.
togglzDB = togglzDB or {
  Locked = false,
  Scale = 0.80,
}

local function Ensure(key, val)
  if togglzDB[key] == nil then togglzDB[key] = val end
end

local function EnsureNum(key, val)
  if togglzDB[key] == nil or type(togglzDB[key]) ~= "number" then
    togglzDB[key] = val
  end
end

local function EnsureTable(key, val)
  if togglzDB[key] == nil or type(togglzDB[key]) ~= "table" then
    togglzDB[key] = val
  end
end

Ensure("ONOFF", true)
EnsureNum("TANKTOKEN", -1)
EnsureNum("Scale", 0.80)
EnsureNum("WarriorPanelScale", 0.50)
if togglzDB.Scale < 0.50 or togglzDB.Scale > 1.50 then
  togglzDB.Scale = 0.80
end
if togglzDB.WarriorPanelScale < 0.50 or togglzDB.WarriorPanelScale > 1.50 then
  togglzDB.WarriorPanelScale = 0.50
end

Ensure("AOE", false)
Ensure("FUNNEL", false)
Ensure("DEMORALIZE", false)
Ensure("COOLDOWNS", false)
Ensure("SHOUTS", false)
Ensure("SUNDER", false)
Ensure("INTERCEPT", false)
Ensure("CHARGE", false)
Ensure("BUILDRAGE", false)
Ensure("INTERRUPT", false)
Ensure("TAUNT", true)
Ensure("DEFENSIVE", false)
Ensure("REFLECT", false)

Ensure("DEBUFF", false)
Ensure("JUDGEOFF", false)
Ensure("JUDGESEAL", false) -- legacy key fallback

Ensure("Cooldowns", false)
Ensure("Debug", false)
Ensure("Arcane", false)
Ensure("Sting", false)

Ensure("VE", false)

Ensure("DISPELS", true)
Ensure("DISABLE_DIRECT", false)
Ensure("DAMAGE", false)
Ensure("MANA", false)
Ensure("COH_OFF", false)
Ensure("OPENWORLD", false)

Ensure("TOTEMS", true)
Ensure("TOTEMTWIST", false)
Ensure("TOTEM_EARTH", "None")
Ensure("TOTEM_FIRE", "None")
Ensure("TOTEM_WATER", "Mana Spring Totem")
Ensure("TOTEM_AIR", "None")
EnsureTable("TotemPanel", { X = 220, Y = -40 })

Ensure("WARLOCK_CURSE", "None")
Ensure("WARLOCK_PET", "Imp")
EnsureTable("WarlockPanel", { X = 220, Y = -220 })
Ensure("WARRIOR_SHOUT", "Off")
EnsureTable("WarriorPanel", { X = 220, Y = -100 })
Ensure("PALADIN_AURA", "Retribution Aura")
Ensure("PALADIN_BLESSING", "Off")
Ensure("PALADIN_SEALDEBUFF", "Off")
Ensure("PALADIN_TWISTSEAL", "Blood/Martyr")
Ensure("PALADIN_PROT_AURA", "Retribution Aura")
Ensure("PALADIN_PROT_BLESSING", "Off")
Ensure("PALADIN_PROT_SEALDEBUFF", "Off")
Ensure("PALADIN_PROT_KEEPSEAL", "Righteousness")
Ensure("PALADIN_HOLY_AURA", "Concentration Aura")
Ensure("PALADIN_HOLY_BLESSING", "Off")
Ensure("PALADIN_HOLY_SEALDEBUFF", "Off")
Ensure("PALADIN_HOLY_FLASHOFF", "Off")
EnsureTable("PaladinPanel", { X = 220, Y = -160 })

Ensure("AUTO", true)
Ensure("TREEFORM", true)
Ensure("BUFFS", true)
Ensure("PET", true)
Ensure("PETPASSIVE", false)
Ensure("MULTISHOTOFF", false)
Ensure("DOTS", true)
Ensure("DRAIN_SOUL", false)
Ensure("OOC", false)

Ensure("KIDNEY", false)
Ensure("OPENER_CHEAPSHOT", false)
Ensure("OPENER_GARROTE", false)
Ensure("OPENER_AMBUSH", false)

Ensure("FINISHER_EVISCERATE", false)
Ensure("FINISHER_EXPOSE", false)
Ensure("FINISHER_RUPTURE", false)
Ensure("FINISHER_KIDNEY", false)
Ensure("FINISHER_SLICE", false)

Ensure("STEALTH", false)
Ensure("CYCLONE", false)
Ensure("ROOTS", false)
Ensure("HIBERNATE", false)
Ensure("MAIM", false)
Ensure("LIFEBLOOM", false)
Ensure("BEAR", false)

Ensure("WAND", false)

Ensure("FROSTBOLT", false)
Ensure("RANK1FROSTBOLT", false)  -- hidden, macro-only (/tg rank1frostbolt); no bar row

EnsureTable("Minimap", { Hide = false, Angle = 220 })
if togglzDB.Minimap.Hide == nil then togglzDB.Minimap.Hide = false end
if togglzDB.Minimap.Angle == nil then togglzDB.Minimap.Angle = 220 end
if togglzDB.TotemPanel.X == nil then togglzDB.TotemPanel.X = 220 end
if togglzDB.TotemPanel.Y == nil then togglzDB.TotemPanel.Y = -40 end
if togglzDB.WarlockPanel.X == nil then togglzDB.WarlockPanel.X = 220 end
if togglzDB.WarlockPanel.Y == nil then togglzDB.WarlockPanel.Y = -220 end
if togglzDB.WarriorPanel.X == nil then togglzDB.WarriorPanel.X = 220 end
if togglzDB.WarriorPanel.Y == nil then togglzDB.WarriorPanel.Y = -100 end
if togglzDB.PaladinPanel.X == nil then togglzDB.PaladinPanel.X = 220 end
if togglzDB.PaladinPanel.Y == nil then togglzDB.PaladinPanel.Y = -160 end

local FONT_PATH  = "Interface\\AddOns\\Togglz\\fonts\\Crackvetica.ttf"
local SOUND_PATH = "Interface\\AddOns\\Togglz\\sounds\\Menu Choice.ogg"

local function Bool(v) return v and true or false end

local SHAMAN_TOTEM_OPTIONS = {
  earth = { "None", "Stoneskin Totem", "Strength of Earth Totem", "Tremor Totem" },
  fire  = { "None" },
  water = { "None", "Mana Spring Totem", "Healing Stream Totem" },
  air   = { "None", "Wrath of Air Totem", "Grace of Air Totem", "Windfury Totem", "Grounding Totem" },
}

local SHAMAN_TOTEM_KEYS = {
  earth = "TOTEM_EARTH",
  fire = "TOTEM_FIRE",
  water = "TOTEM_WATER",
  air = "TOTEM_AIR",
}

local SHAMAN_TOTEM_LABELS = {
  earth = "Earth",
  fire = "Fire",
  water = "Water",
  air = "Air",
}

local SHAMAN_TOTEM_COLORS = {
  earth = { 0.86, 0.45, 0.12 },
  fire = { 0.78, 0.16, 0.16 },
  water = { 0.00, 0.44, 0.87 },
  air = { 0.38, 0.77, 1.00 },
}

local WARLOCK_CURSE_OPTIONS = { "None", "Curse of Doom", "Curse of the Elements", "Curse of Recklessness", "Curse of Agony", "Curse of Weakness", "Curse of Exhaustion", "Curse of Tongues" }
local WARLOCK_PET_OPTIONS = { "Felguard", "Imp", "Voidwalker", "Succubus", "Felhunter" }
local WARRIOR_SHOUT_OPTIONS = { "Off", "Battle Shout", "Commanding Shout" }

local PALADIN_AURA_OPTIONS = { "None", "Retribution Aura", "Devotion Aura", "Concentration Aura", "Sanctity Aura", "Crusader Aura" }
local PALADIN_BLESSING_OPTIONS = { "Off", "Blessing of Might", "Blessing of Wisdom", "Blessing of Kings", "Blessing of Sanctuary" }
local PALADIN_SEALDEBUFF_OPTIONS = { "Off", "Crusader", "Wisdom", "Light", "Justice" }
local PALADIN_TWISTSEAL_OPTIONS = { "Blood/Martyr", "Venge/Corrupt", "Righteousness" }
local PALADIN_PROT_AURA_OPTIONS = { "None", "Retribution Aura", "Devotion Aura", "Concentration Aura" }
local PALADIN_PROT_BLESSING_OPTIONS = { "Off", "Blessing of Sanctuary", "Blessing of Kings", "Blessing of Wisdom", "Blessing of Might" }
local PALADIN_PROT_SEALDEBUFF_OPTIONS = { "Off", "Crusader", "Wisdom", "Light", "Justice" }
local PALADIN_PROT_KEEPSEAL_OPTIONS = { "Righteousness", "Wisdom", "Venge/Corrupt" }
local PALADIN_HOLY_AURA_OPTIONS = { "Concentration Aura", "Devotion Aura", "Retribution Aura", "Shadow Resistance Aura", "Frost Resistance Aura", "Fire Resistance Aura" }
local PALADIN_HOLY_BLESSING_OPTIONS = { "Off", "Blessing of Wisdom", "Blessing of Kings", "Blessing of Might", "Blessing of Sanctuary" }
local PALADIN_HOLY_SEALDEBUFF_OPTIONS = { "Off", "Crusader", "Wisdom", "Light", "Justice" }
local PALADIN_HOLY_FLASHOFF_OPTIONS = { "Off", "On" }
local PALADIN_NODOWNRANK_OPTIONS = { "Off", "On" }

local function ListIndex(list, value)
  if type(list) ~= "table" or #list == 0 then return 1 end
  for i = 1, #list do
    if list[i] == value then return i end
  end
  return 1
end

local function EnsureShamanTotemDefaults()
  for element, key in pairs(SHAMAN_TOTEM_KEYS) do
    local list = SHAMAN_TOTEM_OPTIONS[element]
    local idx = ListIndex(list, togglzDB[key])
    togglzDB[key] = list[idx] or "None"
  end
end

local function EnsureWarlockPickerDefaults()
  togglzDB.WARLOCK_CURSE = WARLOCK_CURSE_OPTIONS[ListIndex(WARLOCK_CURSE_OPTIONS, togglzDB.WARLOCK_CURSE)]
  togglzDB.WARLOCK_PET = WARLOCK_PET_OPTIONS[ListIndex(WARLOCK_PET_OPTIONS, togglzDB.WARLOCK_PET)]
end

local function EnsureWarriorUtilityDefaults()
  togglzDB.WARRIOR_SHOUT = WARRIOR_SHOUT_OPTIONS[ListIndex(WARRIOR_SHOUT_OPTIONS, togglzDB.WARRIOR_SHOUT)]
end

local function NormalizePaladinAura(v)
  if v == nil or v == "Off" then return "None" end
  if v == "Retri Aura" then return "Retribution Aura" end
  if v == "Dev Aura" then return "Devotion Aura" end
  if v == "Conc Aura" then return "Concentration Aura" end
  if v == "Crus Aura" then return "Crusader Aura" end
  return v
end

local function NormalizePaladinBlessing(v)
  if v == nil or v == "None" then return "Off" end
  if v == "BoM" then return "Blessing of Might" end
  if v == "BoW" then return "Blessing of Wisdom" end
  if v == "BoK" then return "Blessing of Kings" end
  if v == "BoS" then return "Blessing of Sanctuary" end
  return v
end

local function NormalizePaladinSealDebuff(v)
  if v == "None" then return "Off" end
  if v == "Judgement of the Crusader" then return "Crusader" end
  if v == "Judgement of Wisdom" then return "Wisdom" end
  if v == "Judgement of Light" then return "Light" end
  if v == "Judgement of Justice" then return "Justice" end
  return v
end

local function NormalizePaladinNoDownRank(v)
  if v == true or v == "On" or v == "ON" then return "On" end
  return "Off"
end

local function NormalizePaladinTwistSeal(v)
  if v == "Vengeance" or v == "Corruption" or v == "Seal of Vengeance/Corruption" then
    return "Venge/Corrupt"
  end
  if v == "Seal of Blood/Martyr" then return "Blood/Martyr" end
  if v == "Seal of Righteousness" then return "Righteousness" end
  return v
end

local function EnsurePaladinUtilityDefaults()
  local aura = NormalizePaladinAura(togglzDB.PALADIN_AURA)
  local blessing = NormalizePaladinBlessing(togglzDB.PALADIN_BLESSING)
  local debuff = NormalizePaladinSealDebuff(togglzDB.PALADIN_SEALDEBUFF)
  local twist = NormalizePaladinTwistSeal(togglzDB.PALADIN_TWISTSEAL)
  local noDownRank = NormalizePaladinNoDownRank(togglzDB.PALADIN_NODOWNRANK)

  togglzDB.PALADIN_AURA = PALADIN_AURA_OPTIONS[ListIndex(PALADIN_AURA_OPTIONS, aura)]
  togglzDB.PALADIN_BLESSING = PALADIN_BLESSING_OPTIONS[ListIndex(PALADIN_BLESSING_OPTIONS, blessing)]
  togglzDB.PALADIN_SEALDEBUFF = PALADIN_SEALDEBUFF_OPTIONS[ListIndex(PALADIN_SEALDEBUFF_OPTIONS, debuff)]
  togglzDB.PALADIN_TWISTSEAL = PALADIN_TWISTSEAL_OPTIONS[ListIndex(PALADIN_TWISTSEAL_OPTIONS, twist)]
  togglzDB.PALADIN_NODOWNRANK = PALADIN_NODOWNRANK_OPTIONS[ListIndex(PALADIN_NODOWNRANK_OPTIONS, noDownRank)]
end

local function EnsurePaladinProtUtilityDefaults()
  local aura = NormalizePaladinAura(togglzDB.PALADIN_PROT_AURA)
  local blessing = NormalizePaladinBlessing(togglzDB.PALADIN_PROT_BLESSING or togglzDB.PALADIN_BLESSING)
  local debuff = NormalizePaladinSealDebuff(togglzDB.PALADIN_PROT_SEALDEBUFF)
  local keep = NormalizePaladinTwistSeal(togglzDB.PALADIN_PROT_KEEPSEAL)

  togglzDB.PALADIN_PROT_AURA = PALADIN_PROT_AURA_OPTIONS[ListIndex(PALADIN_PROT_AURA_OPTIONS, aura)]
  togglzDB.PALADIN_PROT_BLESSING = PALADIN_PROT_BLESSING_OPTIONS[ListIndex(PALADIN_PROT_BLESSING_OPTIONS, blessing)]
  togglzDB.PALADIN_PROT_SEALDEBUFF = PALADIN_PROT_SEALDEBUFF_OPTIONS[ListIndex(PALADIN_PROT_SEALDEBUFF_OPTIONS, debuff)]
  togglzDB.PALADIN_PROT_KEEPSEAL = PALADIN_PROT_KEEPSEAL_OPTIONS[ListIndex(PALADIN_PROT_KEEPSEAL_OPTIONS, keep)]
end

local function EnsurePaladinHolyUtilityDefaults()
  local aura = NormalizePaladinAura(togglzDB.PALADIN_HOLY_AURA or togglzDB.PALADIN_AURA)
  local blessing = NormalizePaladinBlessing(togglzDB.PALADIN_HOLY_BLESSING or togglzDB.PALADIN_BLESSING)
  local debuff = NormalizePaladinSealDebuff(togglzDB.PALADIN_HOLY_SEALDEBUFF or togglzDB.PALADIN_SEALDEBUFF)
  local flashOff = NormalizePaladinNoDownRank(togglzDB.PALADIN_HOLY_FLASHOFF)

  togglzDB.PALADIN_HOLY_AURA = PALADIN_HOLY_AURA_OPTIONS[ListIndex(PALADIN_HOLY_AURA_OPTIONS, aura)]
  togglzDB.PALADIN_HOLY_BLESSING = PALADIN_HOLY_BLESSING_OPTIONS[ListIndex(PALADIN_HOLY_BLESSING_OPTIONS, blessing)]
  togglzDB.PALADIN_HOLY_SEALDEBUFF = PALADIN_HOLY_SEALDEBUFF_OPTIONS[ListIndex(PALADIN_HOLY_SEALDEBUFF_OPTIONS, debuff)]
  togglzDB.PALADIN_HOLY_FLASHOFF = PALADIN_HOLY_FLASHOFF_OPTIONS[ListIndex(PALADIN_HOLY_FLASHOFF_OPTIONS, flashOff)]
end

EnsureShamanTotemDefaults()
EnsureWarlockPickerDefaults()
EnsureWarriorUtilityDefaults()
EnsurePaladinUtilityDefaults()
EnsurePaladinProtUtilityDefaults()
EnsurePaladinHolyUtilityDefaults()

local function ApplyFont(fs, size, flags, fallbackObj, fallbackScale)
  if not fs then return end
  local ok = fs:SetFont(FONT_PATH, size, flags or "OUTLINE")
  if not ok then
    if fallbackObj then fs:SetFontObject(fallbackObj) end
    if fallbackScale then fs:SetScale(fallbackScale) end
  end
end

local function GetPlayerClass()
  local _, class = UnitClass("player")
  return class or "UNKNOWN"
end

local ApplyLock

local alertFrame = CreateFrame("Frame", "togglzAlertFrame", UIParent)
alertFrame:SetSize(1, 1)
alertFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 180)
alertFrame:Hide()

local alertText = alertFrame:CreateFontString(nil, "OVERLAY")
alertText:SetPoint("CENTER", alertFrame, "CENTER", 0, 0)
alertText:SetFont("Fonts\\FRIZQT__.TTF", 66, "OUTLINE")
alertText:SetTextColor(0.2, 1.0, 0.2, 1.0)

local alertUntil = 0
alertFrame:SetScript("OnUpdate", function()
  if GetTime() > alertUntil then alertFrame:Hide() end
end)

local function ToggleAnnounce(text)
  alertText:SetText(text)
  alertUntil = GetTime() + 0.9
  alertFrame:Show()
  if PlaySoundFile then
    pcall(PlaySoundFile, SOUND_PATH, "Master")
  end
end

local CLASS_TOGGLES = {
  WARRIOR = {
    DEFAULT = {
      { "OOC", "OOC" },
      { "Shouts", "SHOUTS" },
      { "Sunder", "SUNDER" },
      { "AOE", "AOE" },
      { "Funnel", "FUNNEL" },
      { "Demoralize", "DEMORALIZE" },
      { "Intercept", "INTERCEPT" },
      { "Charge", "CHARGE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Build Rage", "BUILDRAGE" },
      { "Interrupt", "INTERRUPT" },
      { "Taunt", "TAUNT" },
      { "Defensive", "DEFENSIVE" },
      { "Reflect", "REFLECT" },
    }
  },
  PALADIN = {
    HOLY = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Judge Off", "JUDGEOFF" },
      { "Damage", "DAMAGE" },
      { "Mana", "MANA" },
      { "Cooldowns", "COOLDOWNS" },
      { "Interrupt", "INTERRUPT" },
    },
    PROT = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Mana", "MANA" },
      { "Judge Off", "JUDGEOFF" },
      { "Interrupt", "INTERRUPT" },
    },
    RET = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Judge Off", "JUDGEOFF" },
      { "Debuff", "DEBUFF" },
      { "Interrupt", "INTERRUPT" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Mana", "MANA" },
      { "Cooldowns", "COOLDOWNS" },
      { "AOE", "AOE" },
      { "Judge Off", "JUDGEOFF" },
      { "Debuff", "DEBUFF" },
      { "Damage", "DAMAGE" },
      { "Interrupt", "INTERRUPT" },
    },
  },
  HUNTER = {
    DEFAULT = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Pet", "PET" },
      { "Buffs", "BUFFS" },
      { "Debug", "Debug" },
      { "Arcane", "Arcane" },
      { "Sting", "Sting" },
      { "Pet Passive", "PETPASSIVE" },
      { "Multi Shot Off", "MULTISHOTOFF" },
    },
  },

  MAGE = {
    ARCANE = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Mana", "MANA" },
      { "Frostbolt OFF", "FROSTBOLT" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Mana", "MANA" },
    },
  },

  PRIEST = {
    DISC = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Damage", "DAMAGE" },
      { "Open World", "OPENWORLD" },
      { "Mana", "MANA" },
      { "Cooldowns", "COOLDOWNS" },
    },
    HOLY = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Damage", "DAMAGE" },
      { "Open World", "OPENWORLD" },
      { "Mana", "MANA" },
      { "CoH Off", "COH_OFF" },
      { "Cooldowns", "COOLDOWNS" },
    },
    SHADOW = {
      { "OOC", "OOC" },
      { "Vampiric Embrace", "VE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Wand", "WAND" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Damage", "DAMAGE" },
      { "Open World", "OPENWORLD" },
      { "Mana", "MANA" },
      { "Vampiric Embrace", "VE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Wand", "WAND" },
    },
  },
  SHAMAN = {
    ELE = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
    },
    ENH = {
      { "OOC", "OOC" },
      { "Buffs", "BUFFS" },
      { "Totems", "TOTEMS" },
      { "Twist", "TOTEMTWIST" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
    },
    RESTO = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Disable Direct", "DISABLE_DIRECT" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Damage", "DAMAGE" },
      { "Mana", "MANA" },
      { "Totems", "TOTEMS" },
      { "Cooldowns", "COOLDOWNS" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Buffs", "BUFFS" },
      { "Dispels", "DISPELS" },
      { "Mana", "MANA" },
      { "Totems", "TOTEMS" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
    },
  },
  DRUID = {
    BALANCE = {
      { "OOC", "OOC" },
      { "Buffs", "BUFFS" },
      { "Cooldowns", "COOLDOWNS" },
    },
    FERAL = {
      { "OOC", "OOC" },
      { "Stealth", "STEALTH" },
      { "Cyclone", "CYCLONE" },
      { "Roots", "ROOTS" },
      { "Hibernate", "HIBERNATE" },
      { "Maim", "MAIM" },
      { "Lifebloom", "LIFEBLOOM" },
      { "Bear", "BEAR" },
      { "Cooldowns", "COOLDOWNS" },
    },
    RESTO = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Treeform", "TREEFORM" },
      { "Buffs", "BUFFS" },
      { "Cooldowns", "COOLDOWNS" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "Auto", "AUTO" },
      { "Treeform", "TREEFORM" },
      { "Buffs", "BUFFS" },
      { "Cooldowns", "COOLDOWNS" },
    },
  },
  WARLOCK = {
    AFFLICTION = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Dots", "DOTS" },
      { "Pet", "PET" },
      { "Mana", "MANA" },
      { "Drain Soul", "DRAIN_SOUL" },
    },
    DEMO = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Dots", "DOTS" },
      { "Pet", "PET" },
      { "Mana", "MANA" },
      { "Drain Soul", "DRAIN_SOUL" },
    },
    DESTRO = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Dots", "DOTS" },
      { "Pet", "PET" },
      { "Mana", "MANA" },
      { "Drain Soul", "DRAIN_SOUL" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
      { "Buffs", "BUFFS" },
      { "Dots", "DOTS" },
      { "Pet", "PET" },
      { "Mana", "MANA" },
      { "Drain Soul", "DRAIN_SOUL" },
    },
  },
  ROGUE = {
    COMBAT = {
      { "OOC", "OOC" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
    },
    SUBTLETY = {
      { "OOC", "OOC" },
      { "Stealth", "STEALTH" },
      { "Kidney Chain", "KIDNEY" },
      { "Cheap Shot", "OPENER_CHEAPSHOT" },
      { "Garrote", "OPENER_GARROTE" },
      { "Ambush", "OPENER_AMBUSH" },
      { "Eviscerate", "FINISHER_EVISCERATE" },
      { "Expose", "FINISHER_EXPOSE" },
      { "Rupture", "FINISHER_RUPTURE" },
      { "Kidney Shot", "FINISHER_KIDNEY" },
      { "Slice", "FINISHER_SLICE" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
    },
    DEFAULT = {
      { "OOC", "OOC" },
      { "Stealth", "STEALTH" },
      { "Kidney Chain", "KIDNEY" },
      { "Cheap Shot", "OPENER_CHEAPSHOT" },
      { "Garrote", "OPENER_GARROTE" },
      { "Ambush", "OPENER_AMBUSH" },
      { "Eviscerate", "FINISHER_EVISCERATE" },
      { "Expose", "FINISHER_EXPOSE" },
      { "Rupture", "FINISHER_RUPTURE" },
      { "Kidney Shot", "FINISHER_KIDNEY" },
      { "Slice", "FINISHER_SLICE" },
      { "AOE", "AOE" },
      { "Cooldowns", "COOLDOWNS" },
    },
  },
}

local SPEC_SIGNATURES = {
  WARRIOR = {
    ARMS = "Mortal Strike",
    FURY = "Bloodthirst",
    PROT = "Shield Slam",
  },
  PALADIN = {
    HOLY = "Holy Shock",
    PROT = "Holy Shield",
    RET = "Crusader Strike",
  },
  PRIEST = {
    DISC = "Pain Suppression",
    HOLY = "Circle of Healing",
    SHADOW = "Shadowform",
  },
  SHAMAN = {
    ELE = "Elemental Mastery",
    ENH = "Flurry",
    RESTO = "Earth Shield",
  },
  ROGUE = {
    COMBAT = "Adrenaline Rush",
    SUBTLETY = "Premeditation",
  },
  WARLOCK = {
    AFFLICTION = "Siphon Life",
    DEMO = "Soul Link",
    DESTRO = "Conflagrate",
  },
  DRUID = {
    BALANCE = "Moonkin Form",
    FERAL = "Mangle",
    RESTO = "Tree of Life",
  },
  MAGE = {
    ARCANE = "Presence of Mind",
    FIRE = "Combustion",
    FROST = "Ice Barrier",
  },
  HUNTER = {
    BM = "Bestial Wrath",
    MM = "Trueshot Aura",
    SV = "Readiness",
  },
}

local function TalentRankByName(name)
  if not name or name == "" then return 0 end
  local tabs = GetNumTalentTabs and GetNumTalentTabs() or 0
  for tab = 1, tabs do
    local numTalents = GetNumTalents and GetNumTalents(tab) or 0
    for idx = 1, numTalents do
      local tName, _, _, _, rank = GetTalentInfo(tab, idx)
      if tName == name then
        return rank or 0
      end
    end
  end
  return 0
end

local function DetectSpecKey(class)
  local specMap = SPEC_SIGNATURES[class]
  if not specMap then return nil end
  for spec, talentName in pairs(specMap) do
    if TalentRankByName(talentName) > 0 then
      return spec
    end
  end
  return nil
end

local DEFAULT_TOGGLES = {
  { "OOC", "OOC" },
  { "AOE", "AOE" },
  { "Cooldowns", "COOLDOWNS" },
}

local function WithOnOff(src)
  local t = {}
  t[1] = { "On Off", "ONOFF" }
  if src then
    for i = 1, #src do
      t[#t + 1] = src[i]
    end
  end
  return t
end

local classKey = GetPlayerClass()
local classToggles = CLASS_TOGGLES[classKey] or DEFAULT_TOGGLES
local specKey = DetectSpecKey(classKey)
local rawRows = classToggles
if type(classToggles) == "table" and classToggles.DEFAULT then
  rawRows = classToggles[specKey] or classToggles.DEFAULT
end
local rows = WithOnOff(rawRows)
local isShaman = classKey == "SHAMAN"
local isWarlock = classKey == "WARLOCK"
local isWarrior = classKey == "WARRIOR"
local isRetPaladin = classKey == "PALADIN" and specKey == "RET"
local isProtPaladin = classKey == "PALADIN" and specKey == "PROT"
local isHolyPaladin = classKey == "PALADIN" and specKey == "HOLY"

local rowH = 18
local rowGap = 6
local headerH = 34
local footerH = 28
local padTop = 10
local padBottom = 10

local totalRowsH = (#rows * rowH) + ((#rows - 1) * rowGap)
local frameW = 210
local frameH = headerH + padTop + totalRowsH + padBottom + footerH

local f = CreateFrame("Frame", "togglzFrame", UIParent, "BackdropTemplate")
f:SetSize(frameW, frameH)
f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
f:SetClampedToScreen(true)
f:SetFrameStrata("DIALOG")
f:SetScale(togglzDB.Scale)

local function ApplyMainScale(v)
  local scale = tonumber(v)
  if not scale or scale < 0.50 or scale > 1.50 then
    return false
  end

  togglzDB.Scale = scale
  f:SetScale(scale)
  return true
end

local minimapButton = CreateFrame("Button", "togglzMinimapButton", Minimap)
minimapButton:SetSize(32, 32)
minimapButton:SetFrameStrata("MEDIUM")
minimapButton:SetHitRectInsets(-11, -11, -11, -11)
minimapButton:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight", "ADD")
minimapButton:RegisterForClicks("LeftButtonUp", "RightButtonUp")
minimapButton:RegisterForDrag("LeftButton")

local ICON_OFFSET_X = 0
local ICON_OFFSET_Y = 0
local BORDER_OFFSET_X = 12
local BORDER_OFFSET_Y = -12

local minimapBackground = minimapButton:CreateTexture(nil, "BACKGROUND")
minimapBackground:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
minimapBackground:SetSize(20, 20)
minimapBackground:SetPoint("CENTER", minimapButton, "CENTER", ICON_OFFSET_X, ICON_OFFSET_Y)

local minimapIcon = minimapButton:CreateTexture(nil, "ARTWORK")
minimapIcon:SetTexture("Interface\\AddOns\\Togglz\\media\\flame.tga")
minimapIcon:SetSize(18, 18)
minimapIcon:SetPoint("CENTER", minimapButton, "CENTER", ICON_OFFSET_X, ICON_OFFSET_Y)
minimapIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

local minimapBorder = minimapButton:CreateTexture(nil, "OVERLAY")
minimapBorder:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
minimapBorder:SetSize(54, 54)
minimapBorder:SetPoint("TOPLEFT", minimapButton, "TOPLEFT", -11 + BORDER_OFFSET_X, 11 + BORDER_OFFSET_Y)

local MINIMAP_RADIUS = 80

local function UpdateMinimapButton()
  if togglzDB.Minimap.Hide then
    minimapButton:Hide()
    return
  end

  local angle = (togglzDB.Minimap.Angle or 220) * (math.pi / 180)
  local x = math.cos(angle) * MINIMAP_RADIUS
  local y = math.sin(angle) * MINIMAP_RADIUS
  minimapButton:SetPoint("CENTER", Minimap, "CENTER", x, y)
  minimapButton:Show()
end

local function SetMinimapHidden(hidden)
  togglzDB.Minimap.Hide = Bool(hidden)
  UpdateMinimapButton()
end

local function UpdateMinimapAngleFromCursor()
  local mx, my = Minimap:GetCenter()
  local scale = Minimap:GetEffectiveScale()
  local cx, cy = mx * scale, my * scale
  local px, py = GetCursorPosition()
  local dx, dy = px - cx, py - cy
  if dx == 0 and dy == 0 then return end
  local angle = math.deg(math.atan2(dy, dx))
  if angle < 0 then angle = angle + 360 end
  togglzDB.Minimap.Angle = angle
  UpdateMinimapButton()
end

minimapButton:SetScript("OnClick", function(_, button)
  if button == "LeftButton" then
    if f:IsShown() then f:Hide() else f:Show() end
  elseif button == "RightButton" then
    togglzDB.Locked = false
    if ApplyLock then ApplyLock() end
    ToggleAnnounce("UNLOCKED")
  end
end)

minimapButton:SetScript("OnEnter", function(self)
  GameTooltip:SetOwner(self, "ANCHOR_LEFT")
  GameTooltip:SetText("togglz")
  GameTooltip:AddLine("Left-click to toggle window", 0.7, 0.9, 0.7)
  GameTooltip:AddLine("Right-click to unlock window", 0.7, 0.7, 0.7)
  GameTooltip:Show()
end)

minimapButton:SetScript("OnLeave", function()
  GameTooltip:Hide()
end)

minimapButton:SetScript("OnMouseDown", function()
  minimapIcon:SetPoint("CENTER", minimapButton, "CENTER", ICON_OFFSET_X + 1, ICON_OFFSET_Y - 1)
end)

minimapButton:SetScript("OnMouseUp", function()
  minimapIcon:SetPoint("CENTER", minimapButton, "CENTER", ICON_OFFSET_X, ICON_OFFSET_Y)
end)

minimapButton:SetScript("OnDragStart", function()
  minimapButton:SetScript("OnUpdate", UpdateMinimapAngleFromCursor)
end)

minimapButton:SetScript("OnDragStop", function()
  minimapButton:SetScript("OnUpdate", nil)
end)

UpdateMinimapButton()

f:SetBackdrop({
  bgFile = "Interface\\Buttons\\WHITE8x8",
  edgeFile = "Interface\\Buttons\\WHITE8x8",
  tile = false, edgeSize = 1,
  insets = { left = 1, right = 1, top = 1, bottom = 1 }
})
f:SetBackdropColor(0.03, 0.04, 0.03, 0.88)

local CLASS_ACCENT = {
  SHAMAN = { 0.05, 0.20, 0.70 },
  PALADIN = { 0.90, 0.45, 0.75 },
  WARLOCK = { 0.45, 0.30, 0.75 },
  PRIEST = { 1.00, 1.00, 1.00 },
  ROGUE = { 0.90, 0.80, 0.20 },
  WARRIOR = { 0.55, 0.35, 0.20 },
  DRUID = { 1.00, 0.49, 0.04 },
}
local function Clamp01(v)
  if v < 0 then return 0 end
  if v > 1 then return 1 end
  return v
end
local function Brighten(c, amt)
  return Clamp01(c + amt)
end
local accent = CLASS_ACCENT[classKey] or { 0.20, 1.00, 0.35 }
local accentBorder = { Brighten(accent[1], 0.05), Brighten(accent[2], 0.0), Brighten(accent[3], 0.05) }
local accentText = { Brighten(accent[1], 0.25), Brighten(accent[2], 0.25), Brighten(accent[3], 0.25) }
local accentDot = { Brighten(accent[1], 0.15), Brighten(accent[2], 0.15), Brighten(accent[3], 0.15) }
local accentHover = { Brighten(accent[1], 0.10), Brighten(accent[2], 0.10), Brighten(accent[3], 0.10) }
local accentLockBg = { (accent[1] * 0.20) + 0.02, (accent[2] * 0.20) + 0.02, (accent[3] * 0.20) + 0.02 }

f:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.35)

local topGlow = f:CreateTexture(nil, "BORDER")
topGlow:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -1)
topGlow:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -1)
topGlow:SetHeight(26)
topGlow:SetTexture("Interface\\Buttons\\WHITE8x8")
topGlow:SetVertexColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.18)

local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -8)
title:SetText("togglz")
title:SetTextColor(accentText[1], accentText[2], accentText[3])
ApplyFont(title, 26, "OUTLINE", "GameFontNormalLarge", 1.15)

local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", f, "TOPRIGHT", 2, 2)
close:SetScale(0.75)

f:SetMovable(true)
f:EnableMouse(true)
f:RegisterForDrag("LeftButton")
f:SetScript("OnDragStart", function(self)
  if togglzDB.Locked then return end
  self:StartMoving()
end)
f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)

local rowApply = {}
local labelByKey = {}

local function BuildLabelMap()
  local map = { ONOFF = "On Off" }
  local function ingest(list)
    for _, r in ipairs(list) do
      map[r[2]] = r[1]
    end
  end
  for _, list in pairs(CLASS_TOGGLES) do
    if list.DEFAULT then
      for _, specList in pairs(list) do
        if type(specList) == "table" then
          ingest(specList)
        end
      end
    else
      ingest(list)
    end
  end
  ingest(DEFAULT_TOGGLES)
  return map
end

labelByKey = BuildLabelMap()

local lockApply = nil

local function MakeRow(label, key, y)
  labelByKey[key] = label

  local b = CreateFrame("Button", nil, f, "BackdropTemplate")
  b:SetSize(190, rowH)
  b:SetPoint("TOPLEFT", f, "TOPLEFT", 10, y)

  b:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Buttons\\WHITE8x8",
    tile = false, edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 }
  })

  local dot = b:CreateTexture(nil, "OVERLAY")
  dot:SetSize(8, 8)
  dot:SetPoint("LEFT", b, "LEFT", 7, 0)
  dot:SetTexture("Interface\\Buttons\\WHITE8x8")

  local txt = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  txt:SetPoint("LEFT", b, "LEFT", 22, 0)
  txt:SetJustifyH("LEFT")
  txt:SetText(label)

  local st = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  st:SetPoint("RIGHT", b, "RIGHT", -8, 0)
  st:SetJustifyH("RIGHT")

  ApplyFont(txt, 16, "OUTLINE", "GameFontHighlightSmall", nil)
  ApplyFont(st, 14, "OUTLINE", "GameFontHighlightSmall", nil)

  local function Apply()
    local on = Bool(togglzDB[key])

    if key == "ONOFF" then
      if on then
        b:SetBackdropColor(0.05, 0.14, 0.07, 0.85)
        b:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.65)
        dot:SetColorTexture(accentDot[1], accentDot[2], accentDot[3], 0.95)
        txt:SetTextColor(accentText[1], accentText[2], accentText[3])
        st:SetText("ON")
        st:SetTextColor(accentDot[1], accentDot[2], accentDot[3])
      else
        b:SetBackdropColor(0.16, 0.04, 0.04, 0.92)
        b:SetBackdropBorderColor(1.00, 0.18, 0.18, 0.95)
        dot:SetColorTexture(1.00, 0.22, 0.22, 0.95)
        txt:SetTextColor(1.00, 0.76, 0.76)
        st:SetText("OFF")
        st:SetTextColor(1.00, 0.32, 0.32)
      end
      return
    end

    if key == "OOC" and on then
      b:SetBackdropColor(0.14, 0.08, 0.22, 0.85)
      b:SetBackdropBorderColor(0.62, 0.42, 0.95, 0.65)
      dot:SetColorTexture(0.78, 0.60, 1.00, 0.95)
      txt:SetTextColor(0.90, 0.82, 1.00)
      st:SetText("ON")
      st:SetTextColor(0.78, 0.60, 1.00)
      return
    end

    if on then
      b:SetBackdropColor(0.05, 0.14, 0.07, 0.85)
      b:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.55)
      dot:SetColorTexture(accentDot[1], accentDot[2], accentDot[3], 0.95)
      txt:SetTextColor(accentText[1], accentText[2], accentText[3])
      st:SetText("ON")
      st:SetTextColor(accentDot[1], accentDot[2], accentDot[3])
    else
      b:SetBackdropColor(0.06, 0.06, 0.06, 0.55)
      b:SetBackdropBorderColor(0.16, 0.18, 0.16, 0.75)
      dot:SetColorTexture(0.25, 0.28, 0.25, 0.85)
      txt:SetTextColor(0.72, 0.74, 0.72)
      st:SetText("OFF")
      st:SetTextColor(0.60, 0.62, 0.60)
    end
  end

  rowApply[key] = Apply

  b:SetScript("OnEnter", function()
    if key == "ONOFF" and not Bool(togglzDB[key]) then
      b:SetBackdropBorderColor(1.00, 0.35, 0.35, 1.00)
      return
    end
    b:SetBackdropBorderColor(accentHover[1], accentHover[2], accentHover[3], 0.85)
  end)

  b:SetScript("OnLeave", function() Apply() end)

  b:SetScript("OnClick", function()
    togglzDB[key] = not Bool(togglzDB[key])
    Apply()
    if key == "ONOFF" then
      ToggleAnnounce(togglzDB[key] and "ON" or "OFF")
    else
      ToggleAnnounce(label .. " " .. (togglzDB[key] and "ON" or "OFF"))
    end
  end)

  Apply()
end

local contentTopY = -headerH - padTop
for i, r in ipairs(rows) do
  local y = contentTopY - ((i - 1) * (rowH + rowGap))
  MakeRow(r[1], r[2], y)
end

local lockBtn = CreateFrame("Button", nil, f, "BackdropTemplate")
lockBtn:SetSize(190, 16)
lockBtn:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 10, 10)
lockBtn:SetBackdrop({
  bgFile = "Interface\\Buttons\\WHITE8x8",
  edgeFile = "Interface\\Buttons\\WHITE8x8",
  tile = false, edgeSize = 1,
  insets = { left = 1, right = 1, top = 1, bottom = 1 }
})

local lockTxt = lockBtn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
lockTxt:SetPoint("CENTER", lockBtn, "CENTER", 0, 0)
ApplyFont(lockTxt, 14, "OUTLINE", "GameFontDisableSmall", nil)

ApplyLock = function()
  local locked = Bool(togglzDB.Locked)
  if locked then
    lockBtn:SetBackdropColor(0.07, 0.07, 0.07, 0.70)
    lockBtn:SetBackdropBorderColor(0.22, 0.22, 0.22, 0.80)
    lockTxt:SetText("Locked")
    lockTxt:SetTextColor(0.70, 0.70, 0.70)
  else
    lockBtn:SetBackdropColor(accentLockBg[1], accentLockBg[2], accentLockBg[3], 0.70)
    lockBtn:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.40)
    lockTxt:SetText("Unlocked")
    lockTxt:SetTextColor(accentText[1], accentText[2], accentText[3])
  end
end

lockBtn:SetScript("OnClick", function()
  togglzDB.Locked = not Bool(togglzDB.Locked)
  ApplyLock()
  ToggleAnnounce(togglzDB.Locked and "LOCKED" or "UNLOCKED")
end)

ApplyLock()

local shamanPanel = nil

local function CycleShamanTotem(element, dir)
  local key = SHAMAN_TOTEM_KEYS[element]
  local list = SHAMAN_TOTEM_OPTIONS[element]
  if not key or type(list) ~= "table" or #list == 0 then return nil end

  local cur = togglzDB[key]
  local idx = ListIndex(list, cur)
  local step = dir or 1
  local nextIdx = idx + step
  if nextIdx > #list then nextIdx = 1 end
  if nextIdx < 1 then nextIdx = #list end
  togglzDB[key] = list[nextIdx]
  return togglzDB[key]
end

local function TotemDisplayName(name)
  local txt = tostring(name or "None")
  txt = txt:gsub(" Totem$", "")
  return txt
end

local function BuildShamanTotemPanel()
  if not isShaman then return end

  local p = CreateFrame("Frame", "togglzShamanTotemPanel", UIParent, "BackdropTemplate")
  p:SetSize(255, 196)
  p:SetScale(0.50)
  p:SetMovable(true)
  p:EnableMouse(true)
  p:RegisterForDrag("LeftButton")
  p:SetPoint("CENTER", UIParent, "CENTER", togglzDB.TotemPanel.X or 220, togglzDB.TotemPanel.Y or -40)
  p:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Buttons\\WHITE8x8",
    tile = false, edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 }
  })
  p:SetBackdropColor(0.02, 0.03, 0.06, 0.90)
  p:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.45)

  p:SetScript("OnDragStart", function(self)
    if togglzDB.Locked then return end
    self:StartMoving()
  end)
  p:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if type(togglzDB) ~= "table" then togglzDB = {} end
    if type(togglzDB.TotemPanel) ~= "table" then togglzDB.TotemPanel = { X = 220, Y = -40 } end

    local x, y = self:GetCenter()
    if x and y then
      local ux, uy = UIParent:GetCenter()
      if ux and uy then
        togglzDB.TotemPanel.X = math.floor((x - ux) + 0.5)
        togglzDB.TotemPanel.Y = math.floor((y - uy) + 0.5)
      end
    end
  end)

  local hdr = p:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  hdr:SetPoint("TOPLEFT", p, "TOPLEFT", 10, -9)
  hdr:SetText("Shaman Totems")
  ApplyFont(hdr, 15, "OUTLINE", "GameFontNormal", nil)
  hdr:SetTextColor(accentText[1], accentText[2], accentText[3])

  local order = { "earth", "fire", "water", "air" }
  local rowY = -30
  local btnByElement = {}

  local function ApplyElement(element)
    local b = btnByElement[element]
    if not b then return end
    local key = SHAMAN_TOTEM_KEYS[element]
    local val = TotemDisplayName(togglzDB[key])
    b.value:SetText(val)
  end

  for i = 1, #order do
    local element = order[i]
    local color = SHAMAN_TOTEM_COLORS[element] or { 0.18, 0.22, 0.28 }

    local title = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    title:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY)
    title:SetText(SHAMAN_TOTEM_LABELS[element] or element)
    ApplyFont(title, 12, "OUTLINE", "GameFontHighlightSmall", nil)
    title:SetTextColor(color[1], color[2], color[3])

    local b = CreateFrame("Button", nil, p, "BackdropTemplate")
    b:SetSize(231, 22)
    b:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY - 16)
    b:SetBackdrop({
      bgFile = "Interface\\Buttons\\WHITE8x8",
      edgeFile = "Interface\\Buttons\\WHITE8x8",
      tile = false, edgeSize = 1,
      insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    b:SetBackdropColor(color[1], color[2], color[3], 0.35)
    b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)

    b.value = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    b.value:SetPoint("CENTER", b, "CENTER", 0, 0)
    b.value:SetJustifyH("CENTER")
    ApplyFont(b.value, 13, "OUTLINE", "GameFontHighlight", nil)
    b.value:SetTextColor(0.92, 0.96, 1.00)

    b:SetScript("OnEnter", function()
      b:SetBackdropBorderColor(1.00, 1.00, 1.00, 0.95)
    end)
    b:SetScript("OnLeave", function()
      b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)
    end)
    b:SetScript("OnClick", function(_, mouseButton)
      local dir = (mouseButton == "RightButton") and -1 or 1
      local selected = CycleShamanTotem(element, dir)
      ApplyElement(element)
      ToggleAnnounce(TotemDisplayName(selected))
    end)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    btnByElement[element] = b
    ApplyElement(element)

    rowY = rowY - 40
  end

  shamanPanel = p
end

local warlockPanel = nil

local warriorPanel = nil

local function ApplyWarriorPanelScale(v)
  local scale = tonumber(v)
  if not scale or scale < 0.50 or scale > 1.50 then
    return false
  end

  togglzDB.WarriorPanelScale = scale
  if warriorPanel and warriorPanel.SetScale then
    warriorPanel:SetScale(scale)
  end
  return true
end

local function CycleListOption(key, list, dir)
  if not key or type(list) ~= "table" or #list == 0 then return nil end
  local idx = ListIndex(list, togglzDB[key])
  local step = dir or 1
  local nextIdx = idx + step
  if nextIdx > #list then nextIdx = 1 end
  if nextIdx < 1 then nextIdx = #list end
  togglzDB[key] = list[nextIdx]
  return togglzDB[key]
end

local function BuildWarriorUtilityPanel()
  if not isWarrior then return end

  local p = CreateFrame("Frame", "togglzWarriorUtilityPanel", UIParent, "BackdropTemplate")
  p:SetSize(255, 74)
  p:SetScale(togglzDB.WarriorPanelScale or 0.50)
  p:SetMovable(true)
  p:EnableMouse(true)
  p:RegisterForDrag("LeftButton")
  p:SetPoint("CENTER", UIParent, "CENTER", togglzDB.WarriorPanel.X or 220, togglzDB.WarriorPanel.Y or -100)
  p:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Buttons\\WHITE8x8",
    tile = false, edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 }
  })
  p:SetBackdropColor(0.12, 0.07, 0.02, 0.90)
  p:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.45)

  p:SetScript("OnDragStart", function(self)
    if togglzDB.Locked then return end
    self:StartMoving()
  end)
  p:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if type(togglzDB) ~= "table" then togglzDB = {} end
    if type(togglzDB.WarriorPanel) ~= "table" then togglzDB.WarriorPanel = { X = 220, Y = -100 } end

    local x, y = self:GetCenter()
    if x and y then
      local ux, uy = UIParent:GetCenter()
      if ux and uy then
        togglzDB.WarriorPanel.X = math.floor((x - ux) + 0.5)
        togglzDB.WarriorPanel.Y = math.floor((y - uy) + 0.5)
      end
    end
  end)

  local hdr = p:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  hdr:SetPoint("TOPLEFT", p, "TOPLEFT", 10, -9)
  hdr:SetText("Warrior Utility")
  ApplyFont(hdr, 15, "OUTLINE", "GameFontNormal", nil)
  hdr:SetTextColor(accentText[1], accentText[2], accentText[3])

  local rows = {
    { label = "Shout", key = "WARRIOR_SHOUT", options = WARRIOR_SHOUT_OPTIONS, color = { 0.88, 0.64, 0.30 } },
  }

  local rowY = -30
  local btnByKey = {}

  local function ApplyRow(row)
    local b = btnByKey[row.key]
    if not b then return end
    b.value:SetText(tostring(togglzDB[row.key] or "Off"))
  end

  for i = 1, #rows do
    local row = rows[i]
    local color = row.color

    local title = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    title:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY)
    title:SetText(row.label)
    ApplyFont(title, 12, "OUTLINE", "GameFontHighlightSmall", nil)
    title:SetTextColor(color[1], color[2], color[3])

    local b = CreateFrame("Button", nil, p, "BackdropTemplate")
    b:SetSize(231, 22)
    b:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY - 16)
    b:SetBackdrop({
      bgFile = "Interface\\Buttons\\WHITE8x8",
      edgeFile = "Interface\\Buttons\\WHITE8x8",
      tile = false, edgeSize = 1,
      insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    b:SetBackdropColor(color[1], color[2], color[3], 0.35)
    b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)

    b.value = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    b.value:SetPoint("CENTER", b, "CENTER", 0, 0)
    b.value:SetJustifyH("CENTER")
    ApplyFont(b.value, 13, "OUTLINE", "GameFontHighlight", nil)
    b.value:SetTextColor(0.92, 0.96, 1.00)

    b:SetScript("OnEnter", function()
      b:SetBackdropBorderColor(1.00, 1.00, 1.00, 0.95)
    end)
    b:SetScript("OnLeave", function()
      b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)
    end)
    b:SetScript("OnClick", function(_, mouseButton)
      local dir = (mouseButton == "RightButton") and -1 or 1
      local selected = CycleListOption(row.key, row.options, dir)
      ApplyRow(row)
      ToggleAnnounce(tostring(selected or row.label))
    end)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    btnByKey[row.key] = b
    ApplyRow(row)

    rowY = rowY - 40
  end

  warriorPanel = p
end

local function BuildWarlockPickerPanel()
  if not isWarlock then return end

  local p = CreateFrame("Frame", "togglzWarlockPickerPanel", UIParent, "BackdropTemplate")
  p:SetSize(255, 114)
  p:SetScale(0.50)
  p:SetMovable(true)
  p:EnableMouse(true)
  p:RegisterForDrag("LeftButton")
  p:SetPoint("CENTER", UIParent, "CENTER", togglzDB.WarlockPanel.X or 220, togglzDB.WarlockPanel.Y or -220)
  p:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Buttons\\WHITE8x8",
    tile = false, edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 }
  })
  p:SetBackdropColor(0.06, 0.02, 0.10, 0.90)
  p:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.45)

  p:SetScript("OnDragStart", function(self)
    if togglzDB.Locked then return end
    self:StartMoving()
  end)
  p:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if type(togglzDB) ~= "table" then togglzDB = {} end
    if type(togglzDB.WarlockPanel) ~= "table" then togglzDB.WarlockPanel = { X = 220, Y = -220 } end

    local x, y = self:GetCenter()
    if x and y then
      local ux, uy = UIParent:GetCenter()
      if ux and uy then
        togglzDB.WarlockPanel.X = math.floor((x - ux) + 0.5)
        togglzDB.WarlockPanel.Y = math.floor((y - uy) + 0.5)
      end
    end
  end)

  local hdr = p:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  hdr:SetPoint("TOPLEFT", p, "TOPLEFT", 10, -9)
  hdr:SetText("Warlock Utility")
  ApplyFont(hdr, 15, "OUTLINE", "GameFontNormal", nil)
  hdr:SetTextColor(accentText[1], accentText[2], accentText[3])

  local rows = {
    { label = "Curse", key = "WARLOCK_CURSE", options = WARLOCK_CURSE_OPTIONS, color = { 0.65, 0.42, 0.95 } },
    { label = "Pet", key = "WARLOCK_PET", options = WARLOCK_PET_OPTIONS, color = { 0.52, 0.78, 0.88 } },
  }

  local rowY = -30
  local btnByKey = {}

  local function ApplyRow(row)
    local b = btnByKey[row.key]
    if not b then return end
    b.value:SetText(tostring(togglzDB[row.key] or "None"))
  end

  for i = 1, #rows do
    local row = rows[i]
    local color = row.color

    local title = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    title:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY)
    title:SetText(row.label)
    ApplyFont(title, 12, "OUTLINE", "GameFontHighlightSmall", nil)
    title:SetTextColor(color[1], color[2], color[3])

    local b = CreateFrame("Button", nil, p, "BackdropTemplate")
    b:SetSize(231, 22)
    b:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY - 16)
    b:SetBackdrop({
      bgFile = "Interface\\Buttons\\WHITE8x8",
      edgeFile = "Interface\\Buttons\\WHITE8x8",
      tile = false, edgeSize = 1,
      insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    b:SetBackdropColor(color[1], color[2], color[3], 0.35)
    b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)

    b.value = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    b.value:SetPoint("CENTER", b, "CENTER", 0, 0)
    b.value:SetJustifyH("CENTER")
    ApplyFont(b.value, 13, "OUTLINE", "GameFontHighlight", nil)
    b.value:SetTextColor(0.92, 0.96, 1.00)

    b:SetScript("OnEnter", function()
      b:SetBackdropBorderColor(1.00, 1.00, 1.00, 0.95)
    end)
    b:SetScript("OnLeave", function()
      b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)
    end)
    b:SetScript("OnClick", function(_, mouseButton)
      local dir = (mouseButton == "RightButton") and -1 or 1
      local selected = CycleListOption(row.key, row.options, dir)
      ApplyRow(row)
      ToggleAnnounce(tostring(selected or row.label))
    end)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    btnByKey[row.key] = b
    ApplyRow(row)

    rowY = rowY - 40
  end

  warlockPanel = p
end


local paladinPanel = nil

local function BuildPaladinUtilityPanel()
  if not isRetPaladin and not isProtPaladin and not isHolyPaladin then return end

  local p = CreateFrame("Frame", "togglzPaladinUtilityPanel", UIParent, "BackdropTemplate")
  p:SetSize(255, 234)
  p:SetScale(0.50)
  p:SetMovable(true)
  p:EnableMouse(true)
  p:RegisterForDrag("LeftButton")
  p:SetPoint("CENTER", UIParent, "CENTER", togglzDB.PaladinPanel.X or 220, togglzDB.PaladinPanel.Y or -160)
  p:SetBackdrop({
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Buttons\\WHITE8x8",
    tile = false, edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 }
  })
  p:SetBackdropColor(0.10, 0.08, 0.02, 0.90)
  p:SetBackdropBorderColor(accentBorder[1], accentBorder[2], accentBorder[3], 0.45)

  p:SetScript("OnDragStart", function(self)
    if togglzDB.Locked then return end
    self:StartMoving()
  end)
  p:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    if type(togglzDB) ~= "table" then togglzDB = {} end
    if type(togglzDB.PaladinPanel) ~= "table" then togglzDB.PaladinPanel = { X = 220, Y = -160 } end

    local x, y = self:GetCenter()
    if x and y then
      local ux, uy = UIParent:GetCenter()
      if ux and uy then
        togglzDB.PaladinPanel.X = math.floor((x - ux) + 0.5)
        togglzDB.PaladinPanel.Y = math.floor((y - uy) + 0.5)
      end
    end
  end)

  local hdr = p:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  hdr:SetPoint("TOPLEFT", p, "TOPLEFT", 10, -9)
  hdr:SetText("Paladin Utility")
  ApplyFont(hdr, 15, "OUTLINE", "GameFontNormal", nil)
  hdr:SetTextColor(accentText[1], accentText[2], accentText[3])

  local rows
  if isProtPaladin then
    rows = {
      { label = "Aura", key = "PALADIN_PROT_AURA", options = PALADIN_PROT_AURA_OPTIONS, color = { 0.90, 0.82, 0.44 } },
      { label = "Blessing", key = "PALADIN_PROT_BLESSING", options = PALADIN_PROT_BLESSING_OPTIONS, color = { 0.66, 0.86, 0.54 } },
      { label = "Seal Debuff", key = "PALADIN_PROT_SEALDEBUFF", options = PALADIN_PROT_SEALDEBUFF_OPTIONS, color = { 0.82, 0.60, 0.30 } },
      { label = "Keep Seal", key = "PALADIN_PROT_KEEPSEAL", options = PALADIN_PROT_KEEPSEAL_OPTIONS, color = { 0.70, 0.86, 0.98 } },
      { label = "No Down Rank", key = "PALADIN_NODOWNRANK", options = PALADIN_NODOWNRANK_OPTIONS, color = { 0.95, 0.55, 0.55 } },
    }
  elseif isHolyPaladin then
    rows = {
      { label = "Aura", key = "PALADIN_HOLY_AURA", options = PALADIN_HOLY_AURA_OPTIONS, color = { 0.90, 0.82, 0.44 } },
      { label = "Blessing", key = "PALADIN_HOLY_BLESSING", options = PALADIN_HOLY_BLESSING_OPTIONS, color = { 0.66, 0.86, 0.54 } },
      { label = "Seal Debuff", key = "PALADIN_HOLY_SEALDEBUFF", options = PALADIN_HOLY_SEALDEBUFF_OPTIONS, color = { 0.82, 0.60, 0.30 } },
      { label = "Flash Off", key = "PALADIN_HOLY_FLASHOFF", options = PALADIN_HOLY_FLASHOFF_OPTIONS, color = { 0.95, 0.55, 0.55 } },
    }
  else
    rows = {
      { label = "Aura", key = "PALADIN_AURA", options = PALADIN_AURA_OPTIONS, color = { 0.90, 0.82, 0.44 } },
      { label = "Blessing", key = "PALADIN_BLESSING", options = PALADIN_BLESSING_OPTIONS, color = { 0.66, 0.86, 0.54 } },
      { label = "Seal Debuff", key = "PALADIN_SEALDEBUFF", options = PALADIN_SEALDEBUFF_OPTIONS, color = { 0.82, 0.60, 0.30 } },
      { label = "Twist Seal", key = "PALADIN_TWISTSEAL", options = PALADIN_TWISTSEAL_OPTIONS, color = { 0.70, 0.86, 0.98 } },
      { label = "No Down Rank", key = "PALADIN_NODOWNRANK", options = PALADIN_NODOWNRANK_OPTIONS, color = { 0.95, 0.55, 0.55 } },
    }
  end

  local rowY = -30
  local btnByKey = {}

  local function ApplyRow(row)
    local b = btnByKey[row.key]
    if not b then return end
    b.value:SetText(tostring(togglzDB[row.key] or "None"))
  end

  for i = 1, #rows do
    local row = rows[i]
    local color = row.color

    local title = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    title:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY)
    title:SetText(row.label)
    ApplyFont(title, 12, "OUTLINE", "GameFontHighlightSmall", nil)
    title:SetTextColor(color[1], color[2], color[3])

    local b = CreateFrame("Button", nil, p, "BackdropTemplate")
    b:SetSize(231, 22)
    b:SetPoint("TOPLEFT", p, "TOPLEFT", 12, rowY - 16)
    b:SetBackdrop({
      bgFile = "Interface\\Buttons\\WHITE8x8",
      edgeFile = "Interface\\Buttons\\WHITE8x8",
      tile = false, edgeSize = 1,
      insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    b:SetBackdropColor(color[1], color[2], color[3], 0.35)
    b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)

    b.value = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    b.value:SetPoint("CENTER", b, "CENTER", 0, 0)
    b.value:SetJustifyH("CENTER")
    ApplyFont(b.value, 13, "OUTLINE", "GameFontHighlight", nil)
    b.value:SetTextColor(0.92, 0.96, 1.00)

    b:SetScript("OnEnter", function()
      b:SetBackdropBorderColor(1.00, 1.00, 1.00, 0.95)
    end)
    b:SetScript("OnLeave", function()
      b:SetBackdropBorderColor(color[1], color[2], color[3], 0.70)
    end)
    b:SetScript("OnClick", function(_, mouseButton)
      local dir = (mouseButton == "RightButton") and -1 or 1
      local selected = CycleListOption(row.key, row.options, dir)
      ApplyRow(row)
      ToggleAnnounce(tostring(selected or row.label))
    end)
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    btnByKey[row.key] = b
    ApplyRow(row)

    rowY = rowY - 40
  end

  paladinPanel = p
end

BuildShamanTotemPanel()
BuildWarriorUtilityPanel()
BuildWarlockPickerPanel()
BuildPaladinUtilityPanel()

SLASH_TOGGLZ1 = "/togglz"
SlashCmdList["TOGGLZ"] = function(msg)
  if msg and msg ~= "" then
    ApplyMainScale(msg)
    return
  end
  if f:IsShown() then f:Hide() else f:Show() end
end

local function Trim(s)
  if not s then return "" end
  s = tostring(s)
  s = s:gsub("^%s+", "")
  s = s:gsub("%s+$", "")
  return s
end

local function UnitToken(unit)
  if not unit or unit == "" then return nil end
  if not UnitExists(unit) then return nil end
  if UnitIsDeadOrGhost(unit) then return nil end

  if UnitIsUnit(unit, "player") then return 0 end

  for i = 1, 4 do
    local u = "party" .. i
    if UnitExists(u) and UnitIsUnit(unit, u) then return i end
  end

  for i = 1, 40 do
    local u = "raid" .. i
    if UnitExists(u) and UnitIsUnit(unit, u) then return 100 + i end
  end

  return 9999
end

local function TankNameFromToken(tok)
  if not tok or tok < 0 then return nil end
  if tok == 0 then return UnitName("player") end
  if tok >= 1 and tok <= 4 then return UnitName("party" .. tok) end
  if tok >= 101 and tok <= 140 then return UnitName("raid" .. (tok - 100)) end
  if tok == 9999 then return UnitName("player") end
  return nil
end

local function DoClearTank()
  togglzDB.TANKTOKEN = -1
  ToggleAnnounce("TANK CLEAR")
  return true
end

local function DoSetTank(unit)
  local u = unit
  if not u or u == "" then u = "target" end
  u = tostring(u):lower()

  if u == "t" then u = "target" end
  if u == "f" then u = "focus" end
  if u == "m" or u == "mo" or u == "mouseover" then u = "mouseover" end
  if u == "me" or u == "p" or u == "player" then u = "player" end

  if not UnitExists(u) then ToggleAnnounce("NO UNIT"); return false end
  if UnitIsDeadOrGhost(u) then ToggleAnnounce("DEAD"); return false end
  if not UnitIsFriend("player", u) then ToggleAnnounce("NOT FRIEND"); return false end

  local tok = UnitToken(u)
  togglzDB.TANKTOKEN = tok

  local name = TankNameFromToken(tok) or "TANK"
  ToggleAnnounce("TANK " .. name)
  return true
end

local function CanonKey(tok)
  if not tok or tok == "" then return nil end
  local t = tok:lower()

  if t == "on" or t == "off" or t == "onoff" or t == "toggle" or t == "bot" or t == "enable" or t == "disable" then return "ONOFF" end

  if t == "aoe" then return "AOE" end
  if t == "cd" or t == "cds" or t == "cooldown" or t == "cooldowns" then return "COOLDOWNS" end
  if t == "shout" or t == "shouts" then return "SHOUTS" end
  if t == "sunder" then return "SUNDER" end
  if t == "intercept" then return "INTERCEPT" end
  if t == "charge" then return "CHARGE" end
  if t == "buildrage" or t == "build" or t == "rage" then return "BUILDRAGE" end
  if t == "int" or t == "interrupt" then return "INTERRUPT" end
  if t == "taunt" then return "TAUNT" end
  if t == "def" or t == "defensive" or t == "shield" then return "DEFENSIVE" end
  if t == "reflect" or t == "sr" or t == "spellreflect" then return "REFLECT" end

  if t == "auto" then return "AUTO" end
  if t == "tree" or t == "treeform" then return "TREEFORM" end
  if t == "buff" or t == "buffs" then return "BUFFS" end
  if t == "ooc" or t == "outofcombat" or t == "out" then return "OOC" end

  if t == "pet" or t == "pets" then return "PET" end
  if t == "petpassive" or t == "passive" then return "PETPASSIVE" end
  if t == "multishotoff" or t == "msoff" or t == "nomulti" then return "MULTISHOTOFF" end
  if t == "dot" or t == "dots" then return "DOTS" end
  if t == "drainsoul" or t == "ds" or t == "drain" then return "DRAIN_SOUL" end

  if t == "dispel" or t == "dispels" then return "DISPELS" end
  if t == "disabledirect" or t == "disable_direct" or t == "directoff" or t == "nodirect" then return "DISABLE_DIRECT" end
  if t == "dmg" or t == "damage" then return "DAMAGE" end
  if t == "openworld" or t == "open" or t == "world" or t == "ow" then return "OPENWORLD" end
  if t == "mana" then return "MANA" end
  if t == "totem" or t == "totems" then return "TOTEMS" end

  if t == "debuff" then return "DEBUFF" end

  if t == "debug" then return "Debug" end
  if t == "arcane" then return "Arcane" end
  if t == "sting" then return "Sting" end

  if t == "ve" or t == "embrace" then return "VE" end
  if t == "wand" or t == "shoot" then return "WAND" end

  if t == "frostbolt" or t == "fb" then return "FROSTBOLT" end
  if t == "rank1frostbolt" or t == "r1fb" or t == "rank1fb" then return "RANK1FROSTBOLT" end

  if t == "stealth" then return "STEALTH" end
  if t == "kidney" then return "KIDNEY" end
  if t == "cheapshot" or t == "cheap" or t == "cs" then return "OPENER_CHEAPSHOT" end
  if t == "garrote" or t == "garr" then return "OPENER_GARROTE" end
  if t == "ambush" or t == "amb" then return "OPENER_AMBUSH" end

  if t == "eviscerate" or t == "evis" then return "FINISHER_EVISCERATE" end
  if t == "expose" or t == "exposearmor" then return "FINISHER_EXPOSE" end
  if t == "rupture" or t == "rup" then return "FINISHER_RUPTURE" end
  if t == "kidneyfin" or t == "kidneyfinisher" then return "FINISHER_KIDNEY" end
  if t == "slice" or t == "sliceanddice" or t == "snd" then return "FINISHER_SLICE" end

  if t == "lock" or t == "locked" then return "Locked" end

  if tok == "COOLDOWNS" or tok == "Cooldowns" or tok == "Debug" or tok == "Arcane" or tok == "Sting" then return tok end
  if tok == "ONOFF" or tok == "AOE" or tok == "SHOUTS" or tok == "SUNDER" or tok == "INTERCEPT" or tok == "CHARGE" or tok == "BUILDRAGE" or tok == "INTERRUPT" or tok == "TAUNT" or tok == "DEFENSIVE" or tok == "REFLECT" or tok == "DEBUFF" or tok == "VE" or tok == "AUTO" or tok == "TREEFORM" or tok == "BUFFS" or tok == "DISPELS" or tok == "DISABLE_DIRECT" or tok == "DAMAGE" or tok == "MANA" or tok == "PET" or tok == "PETPASSIVE" or tok == "MULTISHOTOFF" or tok == "DOTS" or tok == "DRAIN_SOUL" or tok == "STEALTH" or tok == "KIDNEY" or tok == "OPENER_CHEAPSHOT" or tok == "OPENER_GARROTE" or tok == "OPENER_AMBUSH" or tok == "FINISHER_EVISCERATE" or tok == "FINISHER_EXPOSE" or tok == "FINISHER_RUPTURE" or tok == "FINISHER_KIDNEY" or tok == "FINISHER_SLICE" or tok == "OOC" or tok == "WAND" or tok == "OPENWORLD" or tok == "FROSTBOLT" or tok == "RANK1FROSTBOLT" then return tok end

  return nil
end

local function ApplyKey(key)
  if key == "Locked" then
    ApplyLock()
    return
  end
  if rowApply[key] then rowApply[key]() end
end

local function RefreshAllRows()
  if type(ApplyLock) == "function" then ApplyLock() end
  if type(rows) == "table" then
    for i = 1, #rows do
      ApplyKey(rows[i][2])
    end
  end
end

f:SetScript("OnShow", function()
  RefreshAllRows()
end)

local _togglzRefreshFrame = CreateFrame("Frame")
_togglzRefreshFrame:RegisterEvent("PLAYER_LOGIN")
_togglzRefreshFrame:RegisterEvent("PLAYER_LOGOUT")
_togglzRefreshFrame:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_LOGIN" then
    ApplyMainScale(togglzDB.Scale)
    RefreshAllRows()
    return
  end

  if event == "PLAYER_LOGOUT" and f and f.GetScale then
    local scale = tonumber(f:GetScale())
    if scale then
      if scale < 0.50 then scale = 0.50 end
      if scale > 1.50 then scale = 1.50 end
      togglzDB.Scale = scale
    end
  end
end)

local function LabelForKey(key)
  if key == "Locked" then return "LOCK" end
  return labelByKey[key] or key
end

local function MirrorCooldownKey(key, value)
  if key == "COOLDOWNS" then togglzDB["Cooldowns"] = Bool(value) end
  if key == "Cooldowns" then togglzDB["COOLDOWNS"] = Bool(value) end
end

local function SetKey(key, value)
  togglzDB[key] = Bool(value)
  MirrorCooldownKey(key, value)
  ApplyKey(key)
  ToggleAnnounce((key == "ONOFF") and (togglzDB[key] and "ON" or "OFF") or (LabelForKey(key) .. " " .. (togglzDB[key] and "ON" or "OFF")))
end

local function ToggleKey(key)
  togglzDB[key] = not Bool(togglzDB[key])
  MirrorCooldownKey(key, togglzDB[key])
  ApplyKey(key)
  ToggleAnnounce((key == "ONOFF") and (togglzDB[key] and "ON" or "OFF") or (LabelForKey(key) .. " " .. (togglzDB[key] and "ON" or "OFF")))
end

local function KeyToToken(key)
  if key == "ONOFF" then return "onoff" end
  if key == "COOLDOWNS" or key == "Cooldowns" then return "cooldowns" end
  if key == "SHOUTS" then return "shouts" end
  if key == "SUNDER" then return "sunder" end
  if key == "AOE" then return "aoe" end
  if key == "INTERCEPT" then return "intercept" end
  if key == "CHARGE" then return "charge" end
  if key == "BUILDRAGE" then return "buildrage" end
  if key == "INTERRUPT" then return "interrupt" end
  if key == "TAUNT" then return "taunt" end
  if key == "DEFENSIVE" then return "defensive" end
  if key == "REFLECT" then return "reflect" end
  if key == "AUTO" then return "auto" end
  if key == "TREEFORM" then return "treeform" end
  if key == "BUFFS" then return "buffs" end
  if key == "OOC" then return "ooc" end
  if key == "PET" then return "pet" end
  if key == "PETPASSIVE" then return "petpassive" end
  if key == "MULTISHOTOFF" then return "multishotoff" end
  if key == "DOTS" then return "dots" end
  if key == "DRAIN_SOUL" then return "drainsoul" end
  if key == "DISPELS" then return "dispels" end
  if key == "DISABLE_DIRECT" then return "disabledirect" end
  if key == "DAMAGE" then return "damage" end
  if key == "OPENWORLD" then return "openworld" end
  if key == "MANA" then return "mana" end
  if key == "TOTEMS" then return "totems" end
  if key == "DEBUFF" then return "debuff" end
  if key == "Sting" then return "sting" end
  if key == "Debug" then return "debug" end
  if key == "Arcane" then return "arcane" end
  if key == "VE" then return "ve" end
  if key == "FROSTBOLT" then return "frostbolt" end
  if key == "RANK1FROSTBOLT" then return "rank1frostbolt" end
  if key == "STEALTH" then return "stealth" end
  if key == "KIDNEY" then return "kidney" end
  if key == "OPENER_CHEAPSHOT" then return "cheapshot" end
  if key == "OPENER_GARROTE" then return "garrote" end
  if key == "OPENER_AMBUSH" then return "ambush" end
  if key == "FINISHER_EVISCERATE" then return "eviscerate" end
  if key == "FINISHER_EXPOSE" then return "expose" end
  if key == "FINISHER_RUPTURE" then return "rupture" end
  if key == "FINISHER_KIDNEY" then return "kidneyfin" end
  if key == "FINISHER_SLICE" then return "slice" end
  if key == "Locked" then return "lock" end
  return key:lower()
end

local function PrintHelp()
  ToggleAnnounce("TG HELP")
  DEFAULT_CHAT_FRAME:AddMessage("togglz commands")
  DEFAULT_CHAT_FRAME:AddMessage("/tg show")
  DEFAULT_CHAT_FRAME:AddMessage("/tg scale 0.8")
  DEFAULT_CHAT_FRAME:AddMessage("/tg wscale 0.5-1.5")
  DEFAULT_CHAT_FRAME:AddMessage("/tg set <name> on or off")
  DEFAULT_CHAT_FRAME:AddMessage("/tg toggle <name>")
  DEFAULT_CHAT_FRAME:AddMessage("/tg minimap show or hide")
  DEFAULT_CHAT_FRAME:AddMessage("/tg settank (target or focus)")
  DEFAULT_CHAT_FRAME:AddMessage("/tg cleartank")
  DEFAULT_CHAT_FRAME:AddMessage("/tg tank")

  local line = ""
  for i = 1, #rows do
    local key = rows[i][2]
    local tok = KeyToToken(key)
    local part = "/tg " .. tok
    if line == "" then
      line = part
    else
      if #line + #part + 2 <= 240 then
        line = line .. ", " .. part
      else
        DEFAULT_CHAT_FRAME:AddMessage(line)
        line = part
      end
    end
  end
  if line ~= "" then DEFAULT_CHAT_FRAME:AddMessage(line) end
end

SLASH_TG1 = "/tg"
SLASH_TG2 = "/togg"
SlashCmdList["TG"] = function(msg)
  msg = Trim(msg)
  if msg == "" or msg:lower() == "help" then
    PrintHelp()
    return
  end

  local a, b = msg:match("^(%S+)%s*(.*)$")
  a = Trim(a or "")
  b = Trim(b or "")

  local al = a:lower()

  if al == "show" then
    if f:IsShown() then f:Hide() else f:Show() end
    return
  end

  if al == "scale" then
    if ApplyMainScale(b) then
      ToggleAnnounce("SCALE " .. tostring(togglzDB.Scale))
    else
      ToggleAnnounce("SCALE FAIL")
    end
    return
  end

  if al == "wscale" or al == "warriorscale" then
    if ApplyWarriorPanelScale(b) then
      ToggleAnnounce("W-SCALE " .. tostring(togglzDB.WarriorPanelScale))
    else
      ToggleAnnounce("W-SCALE FAIL")
    end
    return
  end

  if al == "minimap" then
    local bl = b:lower()
    if bl == "show" or bl == "on" then SetMinimapHidden(false); return end
    if bl == "hide" or bl == "off" then SetMinimapHidden(true); return end
    SetMinimapHidden(not togglzDB.Minimap.Hide)
    return
  end

  if al == "settank" then
    if b == "" then DoSetTank("target") else DoSetTank(b) end
    return
  end

  if al == "cleartank" then
    DoClearTank()
    return
  end

  if al == "tank" then
    local arg = Trim(b):lower()

    if arg == "" then
      local tok = tonumber(togglzDB.TANKTOKEN or -1) or -1
      if tok < 0 then ToggleAnnounce("NO TANK"); return end
      local name = TankNameFromToken(tok) or ("TOKEN " .. tostring(tok))
      ToggleAnnounce("TANK " .. name)
      return
    end

    if arg == "clear" or arg == "none" or arg == "off" or arg == "reset" then
      DoClearTank()
      return
    end

    DoSetTank(arg)
    return
  end

  if al == "set" or al == "toggle" then
    local k, rest = b:match("^(%S+)%s*(.*)$")
    k = Trim(k or "")
    rest = Trim(rest or "")
    local key = CanonKey(k)
    if not key then ToggleAnnounce("UNKNOWN"); return end
    if al == "toggle" then
      ToggleKey(key)
      return
    end
    local rl = rest:lower()
    if rl == "on" or rl == "1" or rl == "true" or rl == "yes" then SetKey(key, true); return end
    if rl == "off" or rl == "0" or rl == "false" or rl == "no" then SetKey(key, false); return end
    ToggleKey(key)
    return
  end

  local key = CanonKey(a)
  if not key then ToggleAnnounce("UNKNOWN"); return end

  local bl = b:lower()
  if bl == "" then
    ToggleKey(key)
    return
  end

  if bl == "on" or bl == "1" or bl == "true" or bl == "yes" then SetKey(key, true); return end
  if bl == "off" or bl == "0" or bl == "false" or bl == "no" then SetKey(key, false); return end

  ToggleKey(key)
end
