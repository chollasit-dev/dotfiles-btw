local MOD = "SUPER"
local terminal = "kitty"
local launcher = "fuzzel"
local noti_center = "swaync-client"

--[[
Build a bind key string from space-separated mods, e.g.,

```lua
chord("CTRL SHIFT", "F1") -> "CTRL + SHIFT + F1"
```
]]
local function chord(mods, key)
  if mods == "" then
    return key
  end
  return string.gsub(mods, " ", " + ") .. " + " .. key
end

-- ============================================================
-- WORKAROUND
-- Remaps to align Linux input with each device keycap labels
-- ============================================================

-- [[ Low-profile ]]
local dareu_ek868_kbd = "dareu-ek868-bt-keyboard"
local lofree_flow84_kbd = "compx-flow84@lofree"
local low_profile_kbds = { lofree_flow84_kbd, dareu_ek868_kbd }

local remaps = {
  { "XF86MonBrightnessDown", "F1" },
  { "XF86MonBrightnessUp", "F2" },
  { "XF86LaunchA", "F3" },
  { "XF86LaunchB", "F4" },
  { "XF86KbdBrightnessDown", "F5" },
  { "XF86KbdBrightnessUp", "F6" },
  { "XF86AudioPrev", "F7" },
  { "XF86AudioPlay", "F8" },
  { "XF86AudioNext", "F9" },
  { "XF86AudioMute", "F10" },
  { "XF86AudioLowerVolume", "F11" },
  { "XF86AudioRaiseVolume", "F12" },
}

local mod_combos = {
  "",
  "SHIFT",
  "CTRL",
  "ALT",
  "CTRL SHIFT",
  "SHIFT ALT",
  "CTRL ALT",
  "CTRL SHIFT ALT",
}

for _, remap in ipairs(remaps) do
  for _, mods in ipairs(mod_combos) do
    hl.bind(chord(mods, remap[1]), hl.dsp.send_shortcut({ mods = mods, key = remap[2] }), {
      device = {
        -- `true` means include binds for devices below, otherwise exclude
        inclusive = true,
        list = low_profile_kbds,
      },
    })
  end
end

-- [[ Per devices ]]
local dareu_ek868_remaps = {
  { "ALT + Escape", { "", "Escape" } },
  { "Escape", { "", "grave" } },
}

for _, remap in ipairs(dareu_ek868_remaps) do
  hl.bind(remap[1], hl.dsp.send_shortcut({ mods = remap[2][1], key = remap[2][2] }), {
    device = {
      -- `true` means include binds for devices below, otherwise exclude
      inclusive = true,
      list = { dareu_ek868_kbd },
    },
  })
end

-- ============================================================
-- VIM MOVEMENTS
-- Vim-style navigation mainly for text editing, and elsewhere if key mappings match
-- ============================================================

local function map_vim_key(lhs_mod, lhs_key, rhs_mod, rhs_key, opts)
  local mods = lhs_mod == "" and MOD or MOD .. " " .. lhs_mod
  hl.bind(chord(mods, lhs_key), hl.dsp.send_shortcut({ mods = rhs_mod, key = rhs_key }), opts)
end

map_vim_key("", "M", "", "Return")
map_vim_key("SHIFT", "M", "SHIFT", "Return")
map_vim_key("CTRL", "M", "CTRL", "Return")
map_vim_key("ALT", "M", "ALT", "Return")
map_vim_key("CTRL SHIFT", "M", "CTRL SHIFT", "Return")
map_vim_key("ALT SHIFT", "M", "ALT SHIFT", "Return")
map_vim_key("", "H", "", "Left")
map_vim_key("SHIFT", "H", "SHIFT", "Left")
map_vim_key("CTRL", "H", "CTRL", "Left")
map_vim_key("ALT", "H", "ALT", "Left")
map_vim_key("CTRL SHIFT", "H", "CTRL SHIFT", "Left")
map_vim_key("ALT SHIFT", "H", "ALT SHIFT", "Left")
map_vim_key("", "J", "", "Down")
map_vim_key("SHIFT", "J", "SHIFT", "Down")
map_vim_key("CTRL", "J", "CTRL", "Down")
map_vim_key("ALT", "J", "ALT", "Down")
map_vim_key("CTRL SHIFT", "J", "CTRL SHIFT", "Down", { repeating = true })
map_vim_key("ALT SHIFT", "J", "ALT SHIFT", "Down")
map_vim_key("", "K", "", "Up")
map_vim_key("SHIFT", "K", "SHIFT", "Up")
map_vim_key("CTRL", "K", "CTRL", "Up")
map_vim_key("ALT", "K", "ALT", "Up")
map_vim_key("CTRL SHIFT", "K", "CTRL SHIFT", "Up", { repeating = true })
map_vim_key("ALT SHIFT", "K", "ALT SHIFT", "Up")
map_vim_key("", "L", "", "Right")
map_vim_key("SHIFT", "L", "SHIFT", "Right")
map_vim_key("CTRL", "L", "CTRL", "Right")
map_vim_key("ALT", "L", "ALT", "Right")
map_vim_key("CTRL SHIFT", "L", "CTRL SHIFT", "Right")
map_vim_key("ALT SHIFT", "L", "ALT SHIFT", "Right")

map_vim_key("", "B", "CTRL", "Left")
map_vim_key("SHIFT", "B", "CTRL SHIFT", "Left")
map_vim_key("", "W", "CTRL", "Right")
map_vim_key("SHIFT", "W", "CTRL SHIFT", "Right")

map_vim_key("", "0", "", "Home")
map_vim_key("SHIFT", "0", "SHIFT", "Home")
map_vim_key("CTRL", "0", "CTRL", "Home")
map_vim_key("CTRL SHIFT", "0", "CTRL SHIFT", "Home")
map_vim_key("", "E", "", "End")
map_vim_key("SHIFT", "E", "SHIFT", "End")
map_vim_key("CTRL", "E", "CTRL", "End")
map_vim_key("CTRL SHIFT", "E", "CTRL SHIFT", "End")

map_vim_key("", "P", "", "Prior")
map_vim_key("SHIFT", "P", "SHIFT", "Prior")
map_vim_key("CTRL", "P", "CTRL", "Prior")
map_vim_key("CTRL SHIFT", "P", "CTRL SHIFT", "Prior", { repeating = true })
map_vim_key("", "N", "", "Next")
map_vim_key("SHIFT", "N", "SHIFT", "Next")
map_vim_key("CTRL", "N", "CTRL", "Next")
map_vim_key("CTRL SHIFT", "N", "CTRL SHIFT", "Next", { repeating = true })

map_vim_key("", "X", "", "Delete")
map_vim_key("SHIFT", "X", "", "BackSpace")
map_vim_key("CTRL", "X", "CTRL", "Delete")
map_vim_key("", "bracketleft", "", "Escape")

-- ============================================================
-- PROGRAMS
-- Actions for CLI, TUI, and GUI apps
-- ============================================================

hl.bind(MOD .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(MOD .. " + T", hl.dsp.exec_cmd(terminal .. " -T '󰂯 Bluetui' zsh -fc bluetui"))
hl.bind(MOD .. " + SHIFT + T", hl.dsp.exec_cmd(terminal .. " -T '󰤥  Network Manager TUI' zsh -fc nmtui"))
hl.bind(MOD .. " + V", hl.dsp.exec_cmd(terminal .. " --class=clipse -T '󰅇  Clipse' zsh -fc clipse"))
hl.bind(MOD .. " + R", hl.dsp.exec_cmd(launcher))
hl.bind(MOD .. " + period", hl.dsp.exec_cmd("bemoji -t"))
hl.bind(MOD .. " + slash", hl.dsp.exec_cmd(noti_center .. " -t -sw"))
hl.bind(MOD .. " + I", hl.dsp.exec_cmd("hyprpicker -a"))

-- TODO: Add descriptions
hl.bind(MOD .. " + Print", hl.dsp.exec_cmd('~/.config/hypr/scripts/basic_screenshot.bash "fullscreen"'))
hl.bind(MOD .. " + SHIFT + Print", hl.dsp.exec_cmd('~/.config/hypr/scripts/basic_screenshot.bash "selection"'))
hl.bind(MOD .. " + ALT + Print", hl.dsp.exec_cmd('~/.config/hypr/scripts/basic_screenshot.bash "annotation"'))
hl.bind(MOD .. " + CTRL + Print", hl.dsp.exec_cmd('~/.config/hypr/scripts/wf_recorder.bash "fullscreen"'))
hl.bind(MOD .. " + CTRL + SHIFT + Print", hl.dsp.exec_cmd('~/.config/hypr/scripts/wf_recorder.bash "selection"'))

-- ============================================================
-- WINDOWS
-- Actions for Hyprland windows
-- ============================================================

hl.bind(MOD .. " + C", hl.dsp.window.close())
hl.bind(MOD .. " + SHIFT + F", hl.dsp.window.float())
hl.bind(MOD .. " + SHIFT + Space", hl.dsp.window.center())

hl.bind(MOD .. " + SHIFT + H", hl.dsp.focus({ direction = "left" }))
hl.bind(MOD .. " + SHIFT + L", hl.dsp.focus({ direction = "right" }))
hl.bind(MOD .. " + SHIFT + K", hl.dsp.focus({ direction = "up" }))
hl.bind(MOD .. " + SHIFT + J", hl.dsp.focus({ direction = "down" }))
hl.bind(MOD .. " + TAB", hl.dsp.window.cycle_next({}))

hl.bind(MOD .. " + minus", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind(MOD .. " + SHIFT + equal", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })
hl.bind(MOD .. " + SHIFT + comma", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind(MOD .. " + SHIFT + period", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })

hl.bind(MOD .. " + F", hl.dsp.window.fullscreen())

hl.bind(MOD .. " + backslash", function()
  local layout = hl.get_config("general.layout")
  hl.config({ general = { layout = layout == "dwindle" and "master" or "dwindle" } })
end)

-- ============================================================
-- WORKSPACES
-- Actions for Hyprland workspaces
-- ============================================================

hl.bind(MOD .. " + Space", hl.dsp.cursor.move_to_corner({ corner = 1 })) -- Bottom right

for i = 1, 9 do
  hl.bind(MOD .. " + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(MOD .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

local specials = {
  { "A", "terminal" },
  { "D", "discord" },
  { "G", "game" },
  { "S", "scratchpad" },
  { "Y", "brave" },
}

for _, special in ipairs(specials) do
  hl.bind(MOD .. " + " .. special[1], hl.dsp.workspace.toggle_special(special[2]))
  hl.bind(MOD .. " + SHIFT + " .. special[1], hl.dsp.window.move({ workspace = "special:" .. special[2] }))
end

-- ============================================================
-- MONITOR
-- Actions for multiple monitors and lid switch (laptop)
-- ============================================================

hl.bind(MOD .. " + mouse_up", function()
  hl.config({ cursor = { zoom_factor = hl.get_config("cursor.zoom_factor") * 1.3 } })
end, { repeating = true })
hl.bind(MOD .. " + mouse_down", function()
  hl.config({ cursor = { zoom_factor = math.max(hl.get_config("cursor.zoom_factor") * 0.7, 1) }, { repeating = true } })
end)
hl.bind(MOD .. " + CTRL + 0", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end)

hl.bind(MOD .. " + O", hl.dsp.submap("monitor"))
hl.define_submap("monitor", function()
  hl.bind("TAB", hl.dsp.focus({ monitor = "+1" }))
  hl.bind("SHIFT + TAB", hl.dsp.window.move({ monitor = "+1" }))
  hl.bind("CTRL + bracketleft", hl.dsp.submap("reset"))
end)

-- NOTE: Direct DPMS dispatches may cause glitches; delay them with a timer
hl.bind("switch:on:[lid switch]", function()
  hl.monitor({ output = "eDP-1", disabled = true })
  hl.timer(function()
    hl.dispatch(hl.dsp.dpms({ action = "disable", monitor = "eDP-1" }))
  end, { timeout = 1000, type = "oneshot" })
end, { locked = true })
hl.bind("switch:off:[lid switch]", function()
  hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto-left", scale = 1.2 })
  hl.timer(function()
    hl.dispatch(hl.dsp.dpms({ action = "enable", monitor = "eDP-1" }))
  end, { timeout = 1000, type = "oneshot" })
end, { locked = true })

-- ============================================================
-- MULTIMEDIA
-- brightness, volume, and media playback
-- ============================================================

hl.bind(
  MOD .. " + XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume --limit 1 @DEFAULT_AUDIO_SINK@ 1%+"),
  { locked = true, repeating = true }
)
hl.bind(
  MOD .. " + XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),
  { locked = true, repeating = true }
)
hl.bind(
  MOD .. " + XF86MonBrightnessUp",
  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
  { locked = true, repeating = true }
)
hl.bind(
  MOD .. " + XF86MonBrightnessDown",
  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
  { locked = true, repeating = true }
)

hl.bind(MOD .. " + XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind(
  MOD .. " + SHIFT + XF86AudioMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true }
)
hl.bind(MOD .. " + XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind(MOD .. " + XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind(MOD .. " + XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
