#!/usr/bin/env bash
# Remove only what install.sh wrote, restoring backups. Edited files are left alone.
set -euo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$ROOT/scripts/lib.sh"

selected=() dry=0
while (($#)); do
    case $1 in
        -c|--components) [[ ${2:-} ]] || die "$1 needs a list"; IFS=, read -r -a selected <<<"$2"; shift ;;
        -n|--dry-run) dry=1 ;;
        -h|--help) echo "Usage: ./uninstall.sh [--components a,b] [--dry-run]"; exit 0 ;;
        *) die "unknown option: $1" ;;
    esac
    shift
done
for c in "${selected[@]}"; do known "$c" || die "unknown component: $c"; done
[[ -f $MANIFEST ]] || die "nothing to uninstall (no manifest)"

remaining=$(mktemp)
removed=0 restored=0 left=0
while IFS=$'\t' read -r c dst sum backup; do
    keep() { printf '%s\t%s\t%s\t%s\n' "$c" "$dst" "$sum" "$backup" >> "$remaining"; }
    if ((${#selected[@]})) && [[ " ${selected[*]} " != *" $c "* ]]; then keep; continue; fi
    if [[ -e $dst || -L $dst ]]; then
        if [[ -L $dst || $(hash_of "$dst") != "$sum" ]]; then
            echo "kept (you changed it): $dst"
            [[ $backup != - ]] && echo "  original is at: $backup"
            ((++left)); keep; continue
        fi
        echo "remove  $dst"
        ((dry)) || rm "$dst"
        ((++removed))
    fi
    if [[ $backup != - ]]; then
        echo "restore $dst"
        ((dry)) || { mkdir -p "$(dirname "$dst")"; cp -a "$backup" "$dst"; }
        ((++restored))
    fi
    ((dry)) && keep
done < "$MANIFEST"

if ((dry)); then rm "$remaining"; echo "Dry run: nothing changed."; exit 0; fi
mv "$remaining" "$MANIFEST"
[[ -s $MANIFEST ]] || rm "$MANIFEST"
echo "Removed $removed, restored $restored, kept $left. Packages were not removed."
