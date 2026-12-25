#!/usr/bin/env bash
# Toggles Do Not Disturb in Quickshell and confirms it with a Quickshell popup.

set -uo pipefail

qs_bin="$(command -v qs || echo /usr/sbin/qs)"
id_file="${XDG_RUNTIME_DIR:-/tmp}/quickshell-dnd-popup-id"
log_file="${XDG_CACHE_HOME:-$HOME/.cache}/quickshell-dnd.log"

# ---------- Popup ----------
# Transient: disappears after its timeout and is not kept in the center.
# Reuses the previous popup so quick toggling does not stack them.
popup() {
    local last_id=0
    [[ -r "$id_file" ]] && last_id="$(<"$id_file")"
    [[ "$last_id" =~ ^[0-9]+$ ]] || last_id=0
    notify-send --print-id --replace-id="$last_id" --transient --expire-time=2000 \
        --app-name="Do Not Disturb" "$1" "$2" > "$id_file"
}

toggle() {
    "$qs_bin" ipc call notifications dnd >/dev/null 2>&1
}

# ---------- Current State ----------
if ! status="$("$qs_bin" ipc call notifications status 2>/dev/null)"; then
    # Without Quickshell there are no popups, so fall back to Hyprland.
    hyprctl notify 3 3000 0 "Do Not Disturb: Quickshell is not running" >/dev/null 2>&1
    exit 1
fi

# ---------- Toggle ----------
if [[ "$status" == *"dnd on"* ]]; then
    result="off"
    toggle
    popup "Turned off" "Popups are shown again."
else
    result="on"
    # Send the popup first, once enabled it would be suppressed.
    popup "Turned on" "Only critical notifications appear."
    toggle
fi

# ---------- Log ----------
printf '%s Do Not Disturb: %s\n' "$(date '+%F %T')" "$result" >> "$log_file"
