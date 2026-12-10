#!/usr/bin/env bash
# Optional argument overrides the default wallpaper.
set -eu
wallpaper=${1:-"$HOME/.config/hypr/wallpaper.webp"}
: "${XDG_RUNTIME_DIR:?A running Wayland session is required}"

# Serialize launches; do not let the daemon inherit the lock.
exec 9>"$XDG_RUNTIME_DIR/hypr-wallpaper-${WAYLAND_DISPLAY:-wayland}.lock"
flock -n 9 || exit 0
if ! timeout 1 awww query >/dev/null 2>&1; then
    awww-daemon 9>&- &
fi

# Wait for IPC readiness, with a deadline instead of an unconditional sleep.
deadline=$((SECONDS + 15))
until timeout 1 awww query >/dev/null 2>&1; do
    if (( SECONDS >= deadline )); then
        printf 'Wallpaper: awww-daemon did not become ready within 15 seconds.\n' >&2
        exit 1
    fi
    sleep 0.2
done

if [[ ! -f "$wallpaper" ]]; then
    printf 'Wallpaper: file missing: %s; keeping the daemon cache.\n' "$wallpaper" >&2
    exit 0
fi
awww img "$wallpaper"
