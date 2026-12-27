#!/usr/bin/env bash
# THE ECLIPSE — animated eclipse glyph for Waybar.
# Frame speed responds to overall CPU activity. Spawns no processes per frame.
set -u

frames=("◔" "◑" "◕" "●" "◕" "◑")
index=0
usage=0
prev_total=0
prev_idle=0
next_sample=0

# A pipe nobody writes to: `read -t` on it is a fork-free sleep.
exec {nap}<> <(:)

sample_cpu() {
    local -a f
    local v total=0 idle dt di
    read -r -a f < /proc/stat || return
    for v in "${f[@]:1:8}"; do (( total += v )); done
    (( idle = f[4] + f[5] ))
    (( dt = total - prev_total, di = idle - prev_idle ))
    (( dt > 0 )) && (( usage = 100 * (dt - di) / dt ))
    prev_total=$total
    prev_idle=$idle
}

sample_cpu
while :; do
    if (( SECONDS >= next_sample )); then
        sample_cpu
        (( next_sample = SECONDS + 2 ))
    fi

    # Slow, calm orbit while idle; quicker pulse during activity.
    if (( usage >= 35 )); then delay=0.14; state=active; else delay=0.30; state=idle; fi
    [[ ${frames[index]} == "●" ]] && state=full

    # Exit when Waybar closes the pipe.
    printf '{"text":"%s","class":"%s"}\n' "${frames[index]}" "$state" || exit 0
    (( index = (index + 1) % ${#frames[@]} ))
    read -r -t "$delay" -u "$nap"
done
