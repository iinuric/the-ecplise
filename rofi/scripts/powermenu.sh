#!/usr/bin/env bash
# THE ECLIPSE — power menu. Destructive actions ask first.
set -u
theme="$HOME/.config/rofi/themes/power.rasi"

menu() { rofi -dmenu -i -no-custom -theme "$theme" -p "$1"; }
confirm() { [[ $(printf 'No\nYes\n' | menu "$1?") == Yes ]]; }
lock() { pidof hyprlock >/dev/null || { hyprlock & }; }

choice=$(printf '%s\n' Lock Suspend Logout Reboot Shutdown | menu "ECLIPSE") || exit 0
case "$choice" in
    Lock) lock ;;
    Suspend) lock; sleep 1; systemctl suspend ;;
    Logout) confirm Logout && hyprctl dispatch 'hl.dsp.exit()' ;;
    Reboot) confirm Reboot && systemctl reboot ;;
    Shutdown) confirm Shutdown && systemctl poweroff ;;
esac
