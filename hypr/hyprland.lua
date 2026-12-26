
-- ZEIBYTES-INSPIRED FULL KEYBIND SET
-- Adapted for this rice: Kitty, Wofi, Dolphin, and Brave.
-- Existing working Super+Enter / Super+D / Super+Q / Super+F are kept.

-- Apps
hl.bind("SUPER + E", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("flatpak run com.brave.Browser"))

-- Window actions and layout
hl.bind("SUPER + C", hl.dsp.exec_cmd("hyprctl dispatch killactive"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("hyprctl dispatch exit"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("hyprctl dispatch togglefloating"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("hyprctl dispatch pseudo"))
hl.bind("SUPER + J", hl.dsp.exec_cmd("hyprctl dispatch togglesplit"))

-- Focus movement
hl.bind("SUPER + LEFT", hl.dsp.exec_cmd("hyprctl dispatch movefocus l"))
hl.bind("SUPER + RIGHT", hl.dsp.exec_cmd("hyprctl dispatch movefocus r"))
hl.bind("SUPER + UP", hl.dsp.exec_cmd("hyprctl dispatch movefocus u"))
hl.bind("SUPER + DOWN", hl.dsp.exec_cmd("hyprctl dispatch movefocus d"))

-- Workspaces 1-10
hl.bind("SUPER + 1", hl.dsp.exec_cmd("hyprctl dispatch workspace 1"))
hl.bind("SUPER + 2", hl.dsp.exec_cmd("hyprctl dispatch workspace 2"))
hl.bind("SUPER + 3", hl.dsp.exec_cmd("hyprctl dispatch workspace 3"))
hl.bind("SUPER + 4", hl.dsp.exec_cmd("hyprctl dispatch workspace 4"))
hl.bind("SUPER + 5", hl.dsp.exec_cmd("hyprctl dispatch workspace 5"))
hl.bind("SUPER + 6", hl.dsp.exec_cmd("hyprctl dispatch workspace 6"))
hl.bind("SUPER + 7", hl.dsp.exec_cmd("hyprctl dispatch workspace 7"))
hl.bind("SUPER + 8", hl.dsp.exec_cmd("hyprctl dispatch workspace 8"))
hl.bind("SUPER + 9", hl.dsp.exec_cmd("hyprctl dispatch workspace 9"))
hl.bind("SUPER + 0", hl.dsp.exec_cmd("hyprctl dispatch workspace 10"))

-- Move the focused window to workspaces 1-10
hl.bind("SUPER + SHIFT + 1", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 1"))
hl.bind("SUPER + SHIFT + 2", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 2"))
hl.bind("SUPER + SHIFT + 3", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 3"))
hl.bind("SUPER + SHIFT + 4", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 4"))
hl.bind("SUPER + SHIFT + 5", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 5"))
hl.bind("SUPER + SHIFT + 6", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 6"))
hl.bind("SUPER + SHIFT + 7", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 7"))
hl.bind("SUPER + SHIFT + 8", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 8"))
hl.bind("SUPER + SHIFT + 9", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 9"))
hl.bind("SUPER + SHIFT + 0", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 10"))

-- Special workspace and workspace scrolling
hl.bind("SUPER + S", hl.dsp.exec_cmd("hyprctl dispatch togglespecialworkspace magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace special:magic"))
hl.bind("SUPER + mouse_down", hl.dsp.exec_cmd("hyprctl dispatch workspace e+1"))
hl.bind("SUPER + mouse_up", hl.dsp.exec_cmd("hyprctl dispatch workspace e-1"))

-- Mouse window movement / resizing
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop audio and brightness keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"))

-- Media controls
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- ZEIBYTES-INSPIRED FULL KEYBIND SET
-- Adapted for this rice: Kitty, Wofi, Dolphin, and Brave.
-- Existing working Super+Enter / Super+D / Super+Q / Super+F are kept.

-- Apps
hl.bind("SUPER + E", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("flatpak run com.brave.Browser"))

-- Window actions and layout
hl.bind("SUPER + C", hl.dsp.exec_cmd("hyprctl dispatch killactive"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("hyprctl dispatch exit"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("hyprctl dispatch togglefloating"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("hyprctl dispatch pseudo"))
hl.bind("SUPER + J", hl.dsp.exec_cmd("hyprctl dispatch togglesplit"))

-- Focus movement
hl.bind("SUPER + LEFT", hl.dsp.exec_cmd("hyprctl dispatch movefocus l"))
hl.bind("SUPER + RIGHT", hl.dsp.exec_cmd("hyprctl dispatch movefocus r"))
hl.bind("SUPER + UP", hl.dsp.exec_cmd("hyprctl dispatch movefocus u"))
hl.bind("SUPER + DOWN", hl.dsp.exec_cmd("hyprctl dispatch movefocus d"))

-- Workspaces 1-10
hl.bind("SUPER + 1", hl.dsp.exec_cmd("hyprctl dispatch workspace 1"))
hl.bind("SUPER + 2", hl.dsp.exec_cmd("hyprctl dispatch workspace 2"))
hl.bind("SUPER + 3", hl.dsp.exec_cmd("hyprctl dispatch workspace 3"))
hl.bind("SUPER + 4", hl.dsp.exec_cmd("hyprctl dispatch workspace 4"))
hl.bind("SUPER + 5", hl.dsp.exec_cmd("hyprctl dispatch workspace 5"))
hl.bind("SUPER + 6", hl.dsp.exec_cmd("hyprctl dispatch workspace 6"))
hl.bind("SUPER + 7", hl.dsp.exec_cmd("hyprctl dispatch workspace 7"))
hl.bind("SUPER + 8", hl.dsp.exec_cmd("hyprctl dispatch workspace 8"))
hl.bind("SUPER + 9", hl.dsp.exec_cmd("hyprctl dispatch workspace 9"))
hl.bind("SUPER + 0", hl.dsp.exec_cmd("hyprctl dispatch workspace 10"))

-- Move the focused window to workspaces 1-10
hl.bind("SUPER + SHIFT + 1", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 1"))
hl.bind("SUPER + SHIFT + 2", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 2"))
hl.bind("SUPER + SHIFT + 3", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 3"))
hl.bind("SUPER + SHIFT + 4", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 4"))
hl.bind("SUPER + SHIFT + 5", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 5"))
hl.bind("SUPER + SHIFT + 6", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 6"))
hl.bind("SUPER + SHIFT + 7", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 7"))
hl.bind("SUPER + SHIFT + 8", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 8"))
hl.bind("SUPER + SHIFT + 9", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 9"))
hl.bind("SUPER + SHIFT + 0", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace 10"))

-- Special workspace and workspace scrolling
hl.bind("SUPER + S", hl.dsp.exec_cmd("hyprctl dispatch togglespecialworkspace magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprctl dispatch movetoworkspace special:magic"))
hl.bind("SUPER + mouse_down", hl.dsp.exec_cmd("hyprctl dispatch workspace e+1"))
hl.bind("SUPER + mouse_up", hl.dsp.exec_cmd("hyprctl dispatch workspace e-1"))

-- Mouse window movement / resizing
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop audio and brightness keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"))

-- Media controls
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- Zei source config also mapped Super+quote to the browser.
hl.bind("SUPER + quotedbl", hl.dsp.exec_cmd("flatpak run com.brave.Browser"))
