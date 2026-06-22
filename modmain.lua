modimport('languages/en') -- load translation strings with English fallback
local lang = 'languages/' .. GLOBAL.LOC.GetLocaleCode()
if GLOBAL.kleifileexists(MODROOT .. lang .. '.lua') then modimport(lang) end

TUNING.HOTKEY_WORTOX = {}
local T = TUNING.HOTKEY_WORTOX
T.DEBUG = GetModConfigData('debug_mode')
T.GREED = GetModConfigData('greed_mode') ~= false -- backward compitability
T.GREED_FORCED = GetModConfigData('greed_mode') == 'forced'
T.SPIN_MARKER = not GetModConfigData('static_blink_marker')
T.USE_JAR_WHEN_BLINK_HOME = GetModConfigData('use_jar_when_blink_home')
T.handler = {} -- config name to key event handlers

modimport('keybind')

local Input = GLOBAL.TheInput
local FN = require('liolok_hotkey/wortox')

PrefabFiles = { 'blink_marker' } -- Soul Hop target position display | 灵魂跳跃目标位置显示
AddComponentPostInit('playercontroller', FN.RefreshBlinkMarkers)

AddClassPostConstruct('widgets/controls', function(self) T.CONTROLS = self end) -- to check CPMAPanel shown or not

function KeyBind(name, key)
  -- disable old binding
  if T.handler[name] then T.handler[name]:Remove() end

  -- new binding
  local function f(_key, down) return (_key == key and down and FN.IsPlaying('wortox')) and FN[name]() end
  T.handler[name] = key and (key >= 1000 and Input:AddMouseButtonHandler(f) or Input:AddKeyHandler(f))
end
