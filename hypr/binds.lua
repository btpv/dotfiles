hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind("print", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/Screenshots"))
hl.bind(mainMod .. " + print", hl.dsp.exec_cmd("hyprshot -m window -o ~/Pictures/Screenshots"))
hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(terminal))
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.float())
hl.bind(mainMod .. " + M",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(
    "cliphist list | rofi -dmenu -p 'Clipboard' -theme ~/.config/rofi/clipboard.rasi| cliphist decode | wl-copy"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
if menu ~= "krunner" then
    hl.bind("ALT + SPACE", hl.dsp.exec_cmd(menu))
else
    _G.krunner = function()
        hl.dispatch(hl.dsp.exec_cmd(menu))
        krunnerOpenListener = hl.on("layer.opened", function(layer)
            if layer.namespace == "krunner" then
                krunnerOpenListener:remove()
                krunnerOldPos = hl.get_cursor_pos()
                hl.config({
                    cursor = {
                        invisible = true
                    }
                })
                hl.dispatch(hl.dsp.cursor.move({
                    x = layer.x + math.floor(layer.w / 2),
                    y = layer.y + math.floor(layer.h / 2)
                }))
                krunnerClosedListener = hl.on("layer.closed", function(layer)
                    if layer.namespace == "krunner" then
                        krunnerClosedListener:remove()
                        hl.dispatch(hl.dsp.cursor.move(krunnerOldPos))
                        hl.config({
                            cursor = {
                                invisible = false
                            }
                        })
                    end
                end)
            end
        end)

    end
    hl.bind("ALT + SPACE", _G.krunner)
end
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("killall waybar && waybar"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

local directions = {"up", "left", "down", "right"}
local binds = {{"w", "a", "s", "d"}, {"UP", "LEFT", "DOWN", "RIGHT"}}

for _, bind in ipairs(binds) do
    for i, dir in ipairs(directions) do
        local key = bind[i]
        hl.bind(mainMod .. "+" .. key, hl.dsp.focus({
            direction = dir
        }))
        hl.bind(mainMod .. "+SHIFT+" .. key, hl.dsp.window.move({
            direction = dir
        }))
    end
    for i, dir in ipairs({"-1", "+1"}) do
        local key = bind[2 * i]
        hl.bind(mainMod .. "+CTRL+" .. key, hl.dsp.focus({
            workspace = dir
        }))
        hl.bind(mainMod .. "+CTRL+SHIFT+" .. key, hl.dsp.window.move({
            workspace = dir
        }))
    end
end
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({
        workspace = i
    }))
    hl.bind(mainMod .. " + ALT +" .. key, function()
        hl.dispatch(hl.dsp.workspace.move({
            workspace = i,
            monitor = hl.get_active_monitor().name
        }))
        hl.dispatch(hl.dsp.focus({
            workspace = i
        }))
    end)
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({
        workspace = i
    }))
end
-- Cycle to the next window and bring it to top
hl.bind("ALT + TAB", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({
        mode = "top"
    }))
end)

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({
    workspace = "e+1"
}))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({
    workspace = "e-1"
}))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), {
    mouse = true
})
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), {
    mouse = true
})

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), {
    locked = true,
    repeating = true
})
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 2 @DEFAULT_AUDIO_SINK@ 5%+"), {
    locked = true,
    repeating = true
})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {
    locked = true,
    repeating = true
})
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {
    locked = true,
    repeating = true
})
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {
    locked = true,
    repeating = true
})
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e2 -n2 set 2%+"), {
    locked = true,
    repeating = true
})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e2 -n2 set 2%-"), {
    locked = true,
    repeating = true
})

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), {
    locked = true
})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), {
    locked = true
})
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), {
    locked = true
})
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), {
    locked = true
})
