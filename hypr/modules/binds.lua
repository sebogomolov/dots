local s = require("modules.env")

local closeWindowBind = hl.bind(s.mainMod .. " + Q", hl.dsp.window.close())
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m region -o ~/media/Screenshots"))
hl.bind(s.mainMod .. " + Return", hl.dsp.exec_cmd(s.terminal))
hl.bind(s.mainMod .. " + W", hl.dsp.exec_cmd(s.browser))
hl.bind(s.mainMod .. " + E", hl.dsp.exec_cmd(s.editor))
hl.bind(s.mainMod .. " + F", hl.dsp.exec_cmd(s.fileManager))
hl.bind(s.mainMod .. " + D", hl.dsp.exec_cmd("pkill " .. s.menu .. " || " .. s.menu))
hl.bind(s.mainMod .. " + M", hl.dsp.exec_cmd("pkill " .. s.logout .. " || " .. s.logout))
hl.bind(s.mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(s.mainMod .. " + T", hl.dsp.exec_cmd("Telegram"))
hl.bind(s.mainMod .. " + L", hl.dsp.exec_cmd("flclash"))
hl.bind(s.mainMod .. " + X", hl.dsp.exec_cmd("keepassxc", { workspace = "3" }))
hl.bind(s.mainMod .. " + G", hl.dsp.exec_cmd("gimp", { workspace = "4" }))
hl.bind(s.mainMod .. " + O", hl.dsp.exec_cmd("obs", { workspace = "5" }))
hl.bind(s.mainMod .. " + A", hl.dsp.exec_cmd("swaync-client -t"))

hl.bind(s.mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(s.mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(s.mainMod .. " + J", hl.dsp.layout("togglesplit"))    

-- Смена фокуса окон
hl.bind(s.mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(s.mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(s.mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(s.mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Перемещение окон внутри одного workspace
hl.bind(s.mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(s.mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(s.mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(s.mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

hl.bind(s.mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("/home/sergey/.config/waybar/launch.sh"))
hl.bind(s.mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(s.mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(s.mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind("ALT + TAB", hl.dsp.focus({ workspace = "previous" }))

-- Example special workspace (scratchpad)
hl.bind(s.mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(s.mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(s.mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(s.mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(s.mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(s.mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
