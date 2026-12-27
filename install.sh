#!/usr/bin/env bash
# THE ECLIPSE installer.
set -euo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$ROOT/scripts/lib.sh"

usage() {
    cat <<U
Usage: ./install.sh [options]
  -c, --components LIST  comma-separated (default: all)
                         ${ALL_COMPONENTS[*]}
  -n, --dry-run          show what would happen, change nothing
  -y, --yes              do not ask for confirmation
      --no-packages      copy files only; skip the Arch check and pacman
  -h, --help
Existing files are backed up first; ./uninstall.sh restores them.
U
}

selected=("${ALL_COMPONENTS[@]}")
dry=0 yes=0 packages=1
while (($#)); do
    case $1 in
        -c|--components) [[ ${2:-} ]] || die "$1 needs a list"; IFS=, read -r -a selected <<<"$2"; shift ;;
        -n|--dry-run) dry=1 ;;
        -y|--yes) yes=1 ;;
        --no-packages) packages=0 ;;
        -h|--help) usage; exit 0 ;;
        *) die "unknown option: $1 (see --help)" ;;
    esac
    shift
done
((EUID != 0)) || die "run as your normal user, not root"
for c in "${selected[@]}"; do known "$c" || die "unknown component: $c"; done

has() { [[ " ${selected[*]} " == *" $1 "* ]]; }
if { has hypr || has hyprlock; } && ! has wallpapers; then
    selected+=(wallpapers); echo "note: adding 'wallpapers' (needed by hypr/hyprlock)"
fi

pkgs_for() {
    case $1 in
        hypr) echo hyprland swaybg grim slurp wl-clipboard brightnessctl playerctl wireplumber libnotify adwaita-cursors xdg-desktop-portal-hyprland ;;
        waybar) echo waybar ttf-jetbrains-mono-nerd ttf-dejavu pipewire-pulse ;;
        kitty) echo kitty ttf-jetbrains-mono-nerd ;;
        rofi) echo rofi adwaita-icon-theme ttf-jetbrains-mono-nerd ;;
        hyprlock) echo hyprlock ttf-jetbrains-mono-nerd ;;
        fastfetch) echo fastfetch ;;
        cava) echo cava pipewire-pulse ;;
        fish) echo fish ;;
        gtk) echo gtk3 gtk4 gnome-themes-extra adwaita-icon-theme adwaita-cursors ttf-jetbrains-mono ;;
        dunst) echo dunst libnotify ;;
    esac
}

# Prints "source<TAB>destination" for each file of a component.
files_for() {
    local f
    pair() { printf '%s\t%s\n' "$ROOT/$1" "$2"; }
    case $1 in
        hypr)
            for f in hyprland keybindings animations colors; do pair "hypr/$f.lua" "$CONFIG/hypr/$f.lua"; done
            pair hypr/scripts/screenshot.sh "$CONFIG/hypr/scripts/screenshot.sh" ;;
        waybar)
            for f in config.jsonc style.css colors.css scripts/eclipse-orbit.sh; do pair "waybar/$f" "$CONFIG/waybar/$f"; done ;;
        kitty) for f in kitty.conf colors.conf; do pair "kitty/$f" "$CONFIG/kitty/$f"; done ;;
        rofi)
            for f in config.rasi colors.rasi themes/eclipse.rasi themes/power.rasi scripts/powermenu.sh; do pair "rofi/$f" "$CONFIG/rofi/$f"; done ;;
        hyprlock)
            pair hyprlock/hyprlock.conf "$CONFIG/hypr/hyprlock.conf"
            pair hyprlock/colors.conf "$CONFIG/hypr/hyprlock-colors.conf" ;;
        fastfetch)
            pair fastfetch/config.jsonc "$CONFIG/fastfetch/config.jsonc"
            pair fastfetch/logo/berserk.txt "$CONFIG/fastfetch/logo/berserk.txt" ;;
        cava) pair cava/config "$CONFIG/cava/config" ;;
        fish)
            pair fish/config.fish "$CONFIG/fish/conf.d/the-eclipse.fish"
            pair fish/colors.fish "$CONFIG/fish/conf.d/the-eclipse-colors.fish" ;;
        gtk)
            for f in gtk-3.0/settings.ini gtk-3.0/gtk.css gtk-3.0/colors.css gtk-4.0/settings.ini gtk-4.0/gtk.css gtk-4.0/colors.css; do
                pair "gtk/$f" "$CONFIG/$f"
            done ;;
        dunst) pair dunst/dunstrc "$CONFIG/dunst/dunstrc" ;;
        wallpapers) for f in "$ROOT"/wallpapers/*.jpg; do pair "wallpapers/${f##*/}" "$DATA/wallpapers/${f##*/}"; done ;;
    esac
}

# Validate every source before touching anything.
plan=()
for c in "${selected[@]}"; do
    while IFS=$'\t' read -r src dst; do
        [[ -f $src ]] || die "missing from repository: $src"
        [[ ! -d $dst ]] || die "destination is a directory: $dst"
        plan+=("$c"$'\t'"$src"$'\t'"$dst")
    done < <(files_for "$c")
done

missing=()
if ((packages)); then
    grep -qE '^(ID|ID_LIKE)=.*arch' /etc/os-release 2>/dev/null || die "not Arch Linux (use --no-packages to copy files only)"
    command -v pacman >/dev/null || die "pacman not found"
    wanted=$(for c in "${selected[@]}"; do pkgs_for "$c"; done | tr ' ' '\n' | sed '/^$/d' | sort -u)
    # pacman -T prints unsatisfied dependencies, honouring "provides".
    [[ $wanted ]] && mapfile -t missing < <(pacman -T $wanted || true)
fi

echo "Components: ${selected[*]}"
((${#missing[@]})) && echo "Packages to install: ${missing[*]}"
changes=0
for entry in "${plan[@]}"; do
    IFS=$'\t' read -r c src dst <<<"$entry"
    if [[ ! -e $dst && ! -L $dst ]]; then echo "  new      $dst"; ((++changes))
    elif ! cmp -s "$src" "$dst"; then echo "  replace  $dst (backup kept)"; ((++changes))
    fi
done
echo "Files to write: $changes"
((dry)) && { echo "Dry run: nothing changed."; exit 0; }

if ((!yes)); then
    read -r -p "Proceed? [y/N] " answer || answer=
    [[ $answer == [yY]* ]] || die "cancelled"
fi

((${#missing[@]})) && sudo pacman -S --needed "${missing[@]}"

mkdir -p "$STATE"
touch "$MANIFEST"
backup_root="$STATE/backup/$(date +%Y%m%d-%H%M%S)-$$"
written=0 kept=0 backed=0
for entry in "${plan[@]}"; do
    IFS=$'\t' read -r c src dst <<<"$entry"
    old=$(awk -F'\t' -v d="$dst" '$2 == d' "$MANIFEST")
    backup=-
    if [[ $old ]]; then
        IFS=$'\t' read -r _ _ oldhash backup <<<"$old"
        # Edited since we installed it: keep the edit too.
        if [[ -f $dst ]] && [[ $(hash_of "$dst") != "$oldhash" ]] && ! cmp -s "$src" "$dst"; then
            mkdir -p "$backup_root$(dirname "$dst")"
            cp -a "$dst" "$backup_root$dst"
            echo "saved your edited copy: $backup_root$dst"
        fi
    elif [[ -e $dst || -L $dst ]]; then
        if cmp -s "$src" "$dst"; then ((++kept)); continue; fi   # already there, not ours
        backup="$backup_root$dst"
        mkdir -p "$(dirname "$backup")"
        cp -a "$dst" "$backup"       # -a keeps symlinks as symlinks
        ((++backed))
    fi
    mkdir -p "$(dirname "$dst")"
    [[ -L $dst ]] && rm "$dst"       # never write through a dotfile symlink
    cp "$src" "$dst"
    [[ $src == *.sh ]] && chmod +x "$dst"
    awk -F'\t' -v d="$dst" '$2 != d' "$MANIFEST" > "$MANIFEST.tmp"
    printf '%s\t%s\t%s\t%s\n' "$c" "$dst" "$(hash_of "$dst")" "$backup" >> "$MANIFEST.tmp"
    mv "$MANIFEST.tmp" "$MANIFEST"
    ((++written))
done

echo
echo "Installed: $written file(s), $backed backed up, $kept already identical."
has waybar && command -v waybar >/dev/null && {
    v=$(waybar --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1 || true)
    [[ $v && $(printf '0.16.0\n%s\n' "$v" | sort -V | head -1) != 0.16.0 ]] &&
        echo "WARNING: Waybar $v found; 0.16.0+ is needed for workspace clicks with a Lua Hyprland config."
}
has fish && echo "To make Fish your login shell: chsh -s /usr/bin/fish"
has hypr && echo "Now run: hyprctl reload && hyprctl configerrors   (then log out and in once)"
echo "Undo with: ./uninstall.sh"
