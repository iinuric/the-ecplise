# THE ECLIPSE

A minimal crimson-and-black Hyprland rice inspired by dark fantasy aesthetics, by [@iinuric](https://github.com/iinuric).

> Crimson in the dark. Quiet, sharp, deliberate.

This is an unofficial fan-inspired configuration project. It is not affiliated with, endorsed by, or sponsored by the creators or rights holders of **Berserk**. All Berserk-related names and third-party artwork remain the property of their respective rights holders.

## Project status and development

THE ECLIPSE is an actively evolving personal project. Some features may be incomplete, behave inconsistently, or require additional setup depending on your system. You may encounter bugs, configuration issues, missing features, or other unexpected problems.

I'm the project's author and I'm working to improve it, investigate reported issues, and fix problems as time allows. Please understand that fixes and updates may not arrive immediately. I'm currently a school student, and with my final examinations approaching, my studies have to come first. Development may therefore be slower or temporarily paused during busy academic periods.

Thank you for your patience, understanding, and interest in the project. I appreciate it. Please feel free to report issues clearly and respectfully; I'll review them when I can. There is no promise that every issue can be fixed quickly, but I'll do my best to keep improving THE ECLIPSE.

## Design

- Near-black surfaces with restrained crimson accents
- Compact Waybar with Hyprland workspaces and system indicators
- Original animated eclipse emblem in Waybar, with a calm idle pulse and faster activity pulse
- Matching Kitty, Rofi and Hyprlock themes
- Lua theme layer for Hyprland 0.57+

## Components

| Directory | Purpose |
|---|---|
| `hypr/` | Hyprland Lua theme layer and keybindings |
| `waybar/` | Status bar, CSS and animated emblem script |
| `kitty/` | Terminal colors and settings |
| `rofi/` | Application launcher theme |
| `hyprlock/` | Lock screen theme |
| `colors/` | Palette reference |

## Requirements

- Hyprland 0.57 or newer (Lua configuration)
- Waybar with the Hyprland workspace module
- `swaybg` for wallpaper startup
- Bash (for the animated Waybar emblem)
- Kitty, Wofi, Dolphin, Rofi and Hyprlock
- `wpctl` (WirePlumber), `brightnessctl` and `playerctl` for the optional media keys
- JetBrainsMono Nerd Font for the intended icons and typography
- `pavucontrol` for the Waybar audio click action (optional)

## Installation

Back up your existing configuration before copying anything. These files are component configs, not a one-click installer.

- Copy `waybar/config.jsonc` and `waybar/style.css` to `~/.config/waybar/`.
- Copy `waybar/scripts/eclipse-orbit.sh` to `~/.config/waybar/scripts/eclipse-orbit.sh`.
- Copy `kitty/kitty.conf` to `~/.config/kitty/kitty.conf`.
- Copy `rofi/config.rasi` to `~/.config/rofi/config.rasi`.
- Copy `hyprlock/hyprlock.conf` to `~/.config/hypr/hyprlock.conf`.
- Merge the contents of `hypr/hyprland.lua` into your existing `~/.config/hypr/hyprland.lua`. Do not replace a working full Hyprland config with this theme layer alone.

The Hyprland Lua file starts Waybar and swaybg from the Hyprland session-start hook, rather than from a terminal. By default, the wallpaper path is:

```text
~/Pictures/wallpaper/berserk.jpeg
```

Change `wallpaperPath` near the top of `hypr/hyprland.lua` to the location of your own image. If your main Hyprland config already starts Waybar or swaybg, remove one of the duplicate startup entries.

## Keybindings

| Shortcut | Action |
|---|---|
| Super + Enter | Kitty |
| Super + D / Space | Wofi app launcher |
| Super + E / O | Dolphin |
| Super + B | Brave |
| Super + Q / C | Close focused window |
| Super + V | Toggle floating |
| Super + P | Pseudo-tile |
| Super + J | Toggle split |
| Super + Arrow keys | Change focused window |
| Super + 1–0 | Switch workspaces 1–10 |
| Super + Shift + 1–0 | Move window to workspaces 1–10 |
| Super + S | Toggle special workspace |
| Super + Shift + S | Move window to special workspace |
| Super + M | Exit Hyprland |

Laptop volume, microphone mute, brightness and media keys are also mapped when their corresponding utilities are installed.

## Lua API and troubleshooting notes

- Window actions use the native Lua dispatchers, such as `hl.dsp.window.close()`, `hl.dsp.window.float({ action = "toggle" })`, and `hl.dsp.focus({ direction = "left" })`.
- Do not replace these with shell strings such as `hyprctl dispatch killactive` passed to the Lua dispatcher API. That form caused dispatcher errors in the tested Hyprland Lua setup.
- The previously suggested `hl.rule({...})` example is intentionally not included; it was not supported by the tested installation and caused configuration errors.
- Kitty is left as a normal tiled terminal. Its overlap/placement behaviour still needs to be diagnosed on the target setup; this config does not claim to solve that issue.
- Validate changes with `hyprctl reload` and `hyprctl configerrors`.

## Animated Waybar emblem

The custom `custom/sigil` module runs the Bash script above. It cycles through original eclipse glyph frames and adjusts its pace based on overall CPU activity. The script uses only Bash, awk, `/proc/stat`, and `sleep`; it does not require a special icon font or an external animation service.

## Notes

Some fonts, icons, modules and optional click actions depend on what is installed on your system. Review paths and application names before applying. The Hyprlock file uses a solid background and does not require a wallpaper asset.

## Artwork and third-party assets

No third-party wallpaper artwork, screenshots, logos, fonts, icons, or other copyrighted assets are included in this repository. Add third-party assets only when the licence or rights holder's permission allows public redistribution, and retain any required notices and attribution.

## License

The original configuration files in this repository are licensed under the MIT License; see [LICENSE](LICENSE). This licence does not cover Berserk-related material, third-party assets, or any other content owned by someone else.
