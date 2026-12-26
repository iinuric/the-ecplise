-- THE ECLIPSE — Hyprland 0.57+ Lua theme layer
-- Merge this into your existing ~/.config/hypr/hyprland.lua.
-- Do not replace a working full config with this theme-only file.

-- Match Zei's monitor scaling approach: let Hyprland choose scale from
-- the display's pixel density instead of forcing 1.25.
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 6,
        border_size = 1,
        col = {
            active_border = "rgba(a3132bff)",
            inactive_border = "rgba(302027ff)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 6,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        shadow = {
            enabled = true,
            range = 12,
            render_power = 3,
            color = "rgba(000000ee)",
        },
        blur = {
            enabled = true,
            size = 4,
            passes = 2,
            vibrancy = 0.12,
        },
    },
    animations = { enabled = true },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

-- Start Waybar once when Hyprland starts.
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
end)
