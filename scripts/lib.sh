# shellcheck shell=bash disable=SC2034
# Shared by install.sh and uninstall.sh.
CONFIG="$HOME/.config"
DATA="$HOME/.local/share/the-eclipse"
STATE="$HOME/.local/state/the-eclipse"
MANIFEST="$STATE/manifest"   # component <TAB> destination <TAB> sha256 <TAB> backup-or-dash
ALL_COMPONENTS=(hypr waybar kitty rofi hyprlock fastfetch cava fish gtk dunst wallpapers)

die() { echo "error: $*" >&2; exit 1; }
hash_of() { sha256sum "$1" | cut -d' ' -f1; }
known() { local x; for x in "${ALL_COMPONENTS[@]}"; do [[ $x == "$1" ]] && return 0; done; return 1; }
