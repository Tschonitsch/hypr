#!/usr/bin/env bash
# Toggles game mode: no animations, no blur (see decoration/*_game.lua).

set -euo pipefail

# ---------- Flag ----------
flag="${XDG_RUNTIME_DIR:-/tmp}/hypr-gamemode"

# ---------- Toggle ----------
if [[ -e "$flag" ]]; then
    rm -- "$flag"
    state="off"
else
    touch -- "$flag"
    state="on"
fi

# ---------- Apply ----------
hyprctl reload >/dev/null
notify-send --transient --expire-time=2000 --app-name="Game Mode" "Game Mode" "Turned $state" || true
