# THE ECLIPSE

A minimal crimson-and-black Hyprland rice inspired by dark fantasy aesthetics, by [@iinuric](https://github.com/iinuric).

> Crimson in the dark. Quiet, sharp, deliberate.

This is an unofficial fan-inspired configuration project. It is not affiliated with, endorsed by, or sponsored by the creators or rights holders of **Berserk**. All Berserk-related names and third-party artwork remain the property of their respective rights holders.

For **Arch Linux** and **Hyprland 0.57.2** (Lua configuration).

## Project status and development

THE ECLIPSE is an actively evolving personal project. Some features may be incomplete, behave inconsistently, or require additional setup depending on your system. You may encounter bugs, configuration issues, missing features, or other unexpected problems.

I'm the project's author and I'm working to improve it, investigate reported issues, and fix problems as time allows. Please understand that fixes and updates may not arrive immediately. I'm currently a school student, and with my final examinations approaching, my studies have to come first. Development may therefore be slower or temporarily paused during busy academic periods.

Thank you for your patience, understanding, and interest in the project. I appreciate it. Please feel free to report issues clearly and respectfully; I'll review them when I can. There is no promise that every issue can be fixed quickly, but I'll do my best to keep improving THE ECLIPSE.

## Install

```bash
git clone https://github.com/iinuric/the-ecplise && cd the-ecplise
./install.sh --dry-run     # see exactly what would change
./install.sh
```

The installer checks for Arch, installs only missing packages, asks before writing, and backs up every file it replaces to `~/.local/state/the-eclipse/backup/`.

**It replaces `~/.config/hypr/hyprland.lua`.** Your old one is backed up. Move personal settings (keyboard layout, extra autostarts, other binds) into `~/.config/hypr/user.lua`, which the installer never touches.

```bash
./install.sh --components waybar,rofi,kitty   # selected parts only
./install.sh --no-packages                    # copy files only
./uninstall.sh                                # restore what was there before
```

Components: `hypr waybar kitty rofi hyprlock fastfetch cava fish gtk dunst wallpapers`. Uninstall leaves any file you have edited since installing, and does not remove packages.

After installing: log out and back in, run `hyprctl configerrors`, and, if you want Fish as your login shell, `chsh -s /usr/bin/fish`.

## Dependencies

| Component | Arch packages |
|---|---|
| hypr | hyprland swaybg grim slurp wl-clipboard brightnessctl playerctl wireplumber libnotify adwaita-cursors xdg-desktop-portal-hyprland |
| waybar (0.16.0 or newer) | waybar ttf-jetbrains-mono-nerd ttf-dejavu pipewire-pulse |
| kitty | kitty ttf-jetbrains-mono-nerd |
| rofi | rofi adwaita-icon-theme ttf-jetbrains-mono-nerd |
| hyprlock | hyprlock ttf-jetbrains-mono-nerd |
| fastfetch / cava / fish | fastfetch / cava pipewire-pulse / fish |
| gtk | gtk3 gtk4 gnome-themes-extra adwaita-icon-theme adwaita-cursors ttf-jetbrains-mono |
| dunst | dunst libnotify |

Optional: `dolphin` (Super+E), Brave from Flatpak (Super+B), `pavucontrol` (click the volume module). Only one notification daemon can run, so disable any other before using Dunst.

## Keys

| Shortcut | Action |
|---|---|
| Super + Enter / D | Kitty / Rofi |
| Super + E / B | Dolphin / Brave |
| Super + Q | Close window |
| Super + F / V / P / J | Fullscreen / float / pseudo / toggle split |
| Super + arrows | Focus |
| Super + Shift + arrows | Move window |
| Super + Ctrl + arrows | Resize window |
| Super + 1-0 | Workspace 1-10 (add Shift to move the window) |
| Super + S | Special workspace (add Shift to send) |
| Super + L | Lock |
| Super + Escape, or click the Waybar eclipse | Power menu |
| Super + M | Exit Hyprland immediately |
| Print / Shift + Print | Screenshot region / screen |

Volume, microphone, brightness and media keys work, as do Super + drag to move or resize.

## Colours

`colors/palette.conf` is the only place colours are defined. After editing it, run `scripts/gen-colors.sh` and reinstall. CAVA, Dunst and Fastfetch are rendered from their `*.in` files, so edit those, not the output.

## Wallpapers

`black-sun`, `black-forest` and `long-night` are original images made by `scripts/make-wallpapers.py`. No Berserk artwork is included. If `~/Pictures/wallpaper/berserk.jpeg` exists, the desktop uses it instead; the lock screen uses `black-sun` unless you change `hyprlock.conf`.

## Machine-specific settings

- The monitor rule targets `eDP-1` at 1920x1080@144. Check the name with `hyprctl monitors`.
- The temperature module reads the AMD k10temp sensor at PCI `0000:00:18.3`. Change `hwmon-path-abs` on other hardware.

## Testing

`tests/check.sh` checks syntax, generated colours and an install/uninstall round trip.

| Part | How far it has been tested (Ubuntu 24.04 container, not Arch) |
|---|---|
| Installer, uninstaller | Run in a throwaway HOME with `--no-packages`. The pacman step is **untested**. |
| Power menu | Every branch run with stubbed system commands |
| Kitty, Fish, Fastfetch, Dunst | Run and screenshotted (older versions than Arch ships, except Fastfetch) |
| Rofi | Rendered with 1.7.5; Arch ships 2.x |
| Waybar | Layout run with 0.9.24 using Sway modules. Hyprland modules and temperature are **untested**. |
| Hyprland | Lua run against a mock; option names checked against the 0.57.2 source. **Not run in Hyprland.** |
| Hyprlock | Option names checked against the 0.9.8 source. **Not run.** |
| CAVA, GTK | CAVA 0.7.4 starts; GTK CSS parses. Appearance **not checked**. |
| Screenshot script | Syntax and shellcheck only |

## Layout note

There is no `hyprland.conf`: this rice uses Hyprland's Lua configuration only.

## Artwork and third-party assets

The wallpapers here are original. No third-party wallpaper artwork, screenshots, logos, fonts, icons, or other copyrighted assets are included in this repository. Add third-party assets only when the licence or rights holder's permission allows public redistribution, and retain any required notices and attribution.

## License

The original configuration files in this repository are licensed under the MIT License; see [LICENSE](LICENSE). This licence does not cover Berserk-related material, third-party assets, or any other content owned by their respective rights holders.
