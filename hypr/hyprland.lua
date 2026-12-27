-- THE ECLIPSE — Hyprland 0.57.2 (Lua configuration)
-- Personal overrides belong in ~/.config/hypr/user.lua (never touched by the installer).

local c = require("colors")

-- MONITORS: the TUF A15 panel, then anything else at its preferred mode.
hl.monitor({ output = "eDP-1", mode = "1920x1080@144", position = "auto", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

-- ENVIRONMENT
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- LOOK
hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 6,
        border_size = 1,
        col = {
            active_border = "rgb(" .. c.blood .. ")",
            inactive_border = "rgb(" .. c.charcoal .. ")",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 6,
        shadow = { enabled = true, range = 12, render_power = 3, color = "rgba(" .. c.black .. "cc)" },
        -- Blur off: surfaces are near-opaque and the iGPU stays idle.
        blur = { enabled = false },
    },
    dwindle = { preserve_split = true },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        background_color = "rgb(" .. c.black .. ")",
    },
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        touchpad = { natural_scroll = true },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

require("animations")

-- WINDOW RULES
hl.window_rule({ name = "eclipse-suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({
    name = "eclipse-float-dialogs",
    match = { class = "^(org\\.pulseaudio\\.pavucontrol|pavucontrol|xdg-desktop-portal-gtk)$" },
    float = true,
    size = "720 480",
    center = true,
})
hl.window_rule({
    name = "eclipse-float-file-pickers",
    match = { title = "^(Open File|Save File|Save As|File Upload)$" },
    float = true,
    center = true,
})

-- STARTUP
local home = os.getenv("HOME")
local wallpaper = home .. "/.local/share/the-eclipse/wallpapers/black-sun.jpg"
-- An existing personal wallpaper takes priority over the bundled one.
local personal = home .. "/Pictures/wallpaper/berserk.jpeg"
local f = io.open(personal, "r")
if f then
    f:close()
    wallpaper = personal
end

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaybg -i '" .. wallpaper .. "' -m fill")
    hl.exec_cmd("dunst")
end)

require("keybindings")

-- Optional personal overrides.
if package.searchpath("user", package.path) then
    require("user")
end
