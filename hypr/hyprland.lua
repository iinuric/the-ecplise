-- THE ECLIPSE — Hyprland 0.57.2 Lua keybindings and startup
-- Requires Hyprland 0.57.2 with the Lua configuration API.
-- Merge this file into your existing ~/.config/hypr/hyprland.lua.
-- Do not replace your full monitor/theme configuration with this file.

local mainMod = "SUPER"

-- STARTUP: launch these directly from Hyprland, not from Kitty.
-- Change wallpaperPath if your wallpaper is stored elsewhere.
local wallpaperPath = os.getenv("HOME") .. "/Pictures/wallpaper/berserk.jpeg"

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaybg -i " .. wallpaperPath .. " -m fill")
end)

-- Load the dedicated keybinding module.
require("keybindings")
