# THE ECLIPSE

A minimal crimson-and-black Hyprland rice inspired by dark fantasy aesthetics, by [@iinuric](https://github.com/iinuric).

> Crimson in the dark. Quiet, sharp, deliberate.

This is an unofficial fan-inspired configuration project. It is not affiliated with, endorsed by, or sponsored by the creators or rights holders of **Berserk**. All Berserk-related names and third-party artwork remain the property of their respective rights holders.

## Design

- Near-black surfaces with restrained crimson accents
- Compact Waybar with Hyprland workspaces and system indicators
- Original animated eclipse emblem in Waybar, with a calm idle pulse and faster activity pulse
- Matching Kitty, Rofi and Hyprlock themes
- Lua theme layer for Hyprland 0.57+

## Components

| Directory | Purpose |
|---|---|
| `hypr/` | Hyprland Lua theme layer |
| `waybar/` | Status bar, CSS and animated emblem script |
| `kitty/` | Terminal colors and settings |
| `rofi/` | Application launcher theme |
| `hyprlock/` | Lock screen theme |
| `colors/` | Palette reference |

## Requirements

- Hyprland 0.57 or newer (Lua configuration)
- Waybar with the Hyprland workspace module
- Bash (for the animated Waybar emblem)
- Kitty, Rofi and Hyprlock
- JetBrainsMono Nerd Font for the intended icons and typography
- `pavucontrol` for the Waybar audio click action (optional)

## Installation

Back up your existing configuration before copying anything. These files are component configs, not a one-click installer.

- Copy `waybar/config.jsonc` and `waybar/style.css` to `~/.config/waybar/`.
- Copy `waybar/scripts/eclipse-orbit.sh` to `~/.config/waybar/scripts/eclipse-orbit.sh`.
- Copy `kitty/kitty.conf` to `~/.config/kitty/kitty.conf`.
- Copy `rofi/config.rasi` to `~/.config/rofi/config.rasi`.
- Copy `hyprlock/hyprlock.conf` to `~/.config/hypr/hyprlock.conf`.
- Merge the contents of `hypr/hyprland.lua` into your existing `~/.config/hypr/hyprland.lua`. Do not replace a working full Hyprland config with the theme layer alone.

The Hyprland theme layer starts Waybar. If your own config already starts Waybar, remove one of the duplicate startup entries.

## Animated Waybar emblem

The custom `custom/sigil` module runs the Bash script above. It cycles through original eclipse glyph frames and adjusts its pace based on overall CPU activity. The script uses only Bash, awk, `/proc/stat`, and `sleep`; it does not require a special icon font or an external animation service.

## Notes

Some fonts, icons, modules and optional click actions depend on what is installed on your system. Review paths and application names before applying. The Hyprlock file uses a solid background and does not require a wallpaper asset.

## Artwork and third-party assets

No third-party wallpaper artwork, screenshots, logos, fonts, icons, or other copyrighted assets are included in this repository. Add third-party assets only when the licence or rights holder's permission allows public redistribution, and retain any required notices and attribution.

## License

The original configuration files in this repository are licensed under the MIT License; see [LICENSE](LICENSE). This licence does not cover Berserk-related material, third-party assets, or any other content owned by someone else.
