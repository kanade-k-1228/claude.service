#!/usr/bin/env bash

set -euo pipefail

DST=~/.config/systemd/user
UNIT="claude@.service"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

{
    systemctl --user list-units --all --type=service --no-legend 'claude@*.service' 2>/dev/null | awk '{print $1}'
    systemctl --user list-unit-files --type=service --no-legend 'claude@*.service' 2>/dev/null | awk '{print $1}'
} | sort -u > "$tmp" || true

if [ -s "$tmp" ]; then
    echo "Stopping and disabling:"
    sed 's/^/  /' "$tmp"
    echo

    while read -r unit; do
        [ -z "$unit" ] && continue
        systemctl --user stop "$unit" 2>/dev/null || true
        systemctl --user disable "$unit" 2>/dev/null || true
    done < "$tmp"
else
    echo "No claude@* instances found."
fi

if [ -f "$DST/$UNIT" ]; then
    rm -f "$DST/$UNIT"
    echo "Removed: $DST/$UNIT"
fi

systemctl --user daemon-reload
systemctl --user reset-failed 2>/dev/null || true

echo "Done."
