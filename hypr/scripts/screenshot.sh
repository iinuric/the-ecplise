#!/usr/bin/env bash
# Usage: screenshot.sh area|screen
set -euo pipefail
dir="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
case "${1:-area}" in
    area) geometry=$(slurp) || exit 0; grim -g "$geometry" "$file" ;;
    screen) grim "$file" ;;
    *) echo "usage: screenshot.sh area|screen" >&2; exit 2 ;;
esac
wl-copy --type image/png < "$file"
notify-send -a "THE ECLIPSE" -i "$file" "Screenshot saved" "$file" || true
