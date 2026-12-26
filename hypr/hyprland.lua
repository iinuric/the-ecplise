-- THE ECLIPSE — Hyprland 0.57+ Lua theme layer
-- Merge this into your existing ~/.config/hypr/hyprland.lua.
-- Do not replace a working full config with this theme-only file.

-- Laptop display: slightly smaller UI than the previous 1.5 scale.
-- Keep the preferred resolution/refresh rate and let Hyprland position it.
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1.25,
})

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = "rgba(a3132bff)",
            inactive_border = "rgba(302027ff)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 10,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        shadow = {
            enabled = true,
            range = 18,
            render_power = 3,
            color = "rgba(000000ee)",
        },
        blur = {
            enabled = true,
            size = 5,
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
