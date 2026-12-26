#!/usr/bin/env bash
# THE ECLIPSE — animated eclipse glyph for Waybar.
# Frame speed responds gently to overall CPU activity.
set -u

frames=("◔" "◑" "◕" "●" "◕" "◑")
index=0

read_cpu() {
    awk '/^cpu / {
        idle = $5 + $6
        total = 0
        for (i = 2; i <= NF; i++) total += $i
        printf "%.0f %.0f\n", total, idle
        exit
    }' /proc/stat
}

read prev_total prev_idle < <(read_cpu)

while :; do
    read total idle < <(read_cpu)
    dt=$((total - prev_total))
    di=$((idle - prev_idle))
    usage=0
    if (( dt > 0 )); then
        usage=$(( (100 * (dt - di)) / dt ))
    fi

    # Slow, calm orbit while idle; quicker pulse during activity.
    if (( usage >= 35 )); then
        delay="0.14"
    else
        delay="0.30"
    fi

    printf '%s\n' "${frames[index]}"
    index=$(( (index + 1) % ${#frames[@]} ))
    prev_total=$total
    prev_idle=$idle
    sleep "$delay"
done
