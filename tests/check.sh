#!/usr/bin/env bash
# Static checks plus an install/uninstall round trip in a throwaway HOME.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
fail=0
ok() { echo "ok    $1"; }
bad() { echo "FAIL  $1"; fail=1; }
check() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else bad "$name"; fi; }
opt() { local tool=$1; shift; if command -v "$tool" >/dev/null; then check "$@"; else echo "skip  $1 ($tool not installed)"; fi; }

for f in install.sh uninstall.sh scripts/*.sh */scripts/*.sh; do check "bash -n $f" bash -n "$f"; done
opt shellcheck shellcheck shellcheck -S warning -x install.sh uninstall.sh scripts/*.sh */scripts/*.sh tests/check.sh
for f in hypr/*.lua; do opt luac "lua syntax $f" luac -p "$f"; done
for f in fish/*.fish; do opt fish "fish syntax $f" fish --no-execute "$f"; done
for f in waybar/config.jsonc fastfetch/config.jsonc; do
    check "json $f" python3 -c 'import json,re,sys; json.loads(re.sub(r"(?m)^\s*//.*$","",open(sys.argv[1]).read()))' "$f"
done

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
scripts/gen-colors.sh "$tmp/gen" >/dev/null 2>&1
if [[ -d $tmp/gen ]] && (cd "$tmp/gen" && find . -type f) | while read -r f; do cmp -s "$tmp/gen/$f" "$f" || exit 1; done
then ok "generated colour files match palette.conf"; else bad "generated colour files are stale"; fi

h=$tmp/home
mkdir -p "$h/.config/kitty" "$h/.config/fish" "$h/dotfiles"
echo mine > "$h/.config/kitty/kitty.conf"
echo untouched > "$h/.config/fish/config.fish"
echo linked > "$h/dotfiles/dunstrc"
mkdir -p "$h/.config/dunst" && ln -s "$h/dotfiles/dunstrc" "$h/.config/dunst/dunstrc"
run() { HOME=$h "$@" >"$tmp/log" 2>&1; }
# install.sh refuses root, so containers running as root need an unprivileged user.
if ((EUID == 0)); then echo "skip  install round trip (run as a normal user)"; else
    check "dry run writes nothing" eval 'run ./install.sh -n --no-packages && [[ ! -e $h/.config/waybar ]]'
    check "install" run ./install.sh -y --no-packages
    check "reinstall" run ./install.sh -y --no-packages
    check "symlink target untouched" grep -qx linked "$h/dotfiles/dunstrc"
    check "user config.fish untouched" grep -qx untouched "$h/.config/fish/config.fish"
    check "scripts executable" test -x "$h/.config/rofi/scripts/powermenu.sh"
    echo edited >> "$h/.config/cava/config"
    check "uninstall" run ./uninstall.sh
    check "original restored" grep -qx mine "$h/.config/kitty/kitty.conf"
    check "symlink restored" test -L "$h/.config/dunst/dunstrc"
    check "edited file kept" grep -qx edited "$h/.config/cava/config"
    check "installed file removed" test ! -e "$h/.config/waybar/style.css"
    check "bad component rejected" eval '! run ./install.sh -c nope --no-packages'
fi
exit $fail
