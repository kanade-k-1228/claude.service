#!/usr/bin/env bash

set -euo pipefail

REPO="https://raw.githubusercontent.com/kanade-k-1228/claude.service/main"
DST=~/.config/systemd/user
UNIT="claude@.service"

if [ ! -x ~/.local/bin/claude ]; then
    echo "error: ~/.local/bin/claude not found — install Claude Code first" >&2
    exit 1
fi

if ! command -v tmux >/dev/null; then
    echo "error: tmux not installed (apt install tmux)" >&2
    exit 1
fi

if ! command -v curl >/dev/null; then
    echo "error: curl not installed (apt install curl)" >&2
    exit 1
fi

mkdir -p "$DST"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
curl -fsSL "$REPO/$UNIT" -o "$tmp"
install -m 644 "$tmp" "$DST/$UNIT"

systemctl --user daemon-reload
systemctl --user enable --now "claude@0.service"

cat <<EOF

Installed: $DST/$UNIT
Started:   claude@0.service

Next steps:

  1. Verify status
      \$ systemctl --user status claude@0.service

  2. View session  (detach: Ctrl-b d)
      \$ tmux attach -t claude:0

  3. Spawn additional sessions
      \$ systemctl --user start claude@1
      \$ tmux attach -t claude:1

  4. Survive logout
      \$ sudo loginctl enable-linger \$USER

The Remote Control URL is printed inside each tmux session.

EOF
