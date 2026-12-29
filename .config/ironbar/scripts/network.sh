#!/usr/bin/env bash

# COLOR SCHEME (Catppuccin Frappé)
RED="#e78284"   # Red
BLUE="#85c1dc"  # Sapphire
# --------------------------------

# DEVICE ---
DEV="wlan0"
# ----------

set_net_class() {
    local net_state="$1"

    if [[ "$net_state" == "connected" ]]
    then
        ironbar style add-class iwd "connected"  >/dev/null 2>&1 || true
        ironbar style remove-class iwd "disconnected"  >/dev/null 2>&1 || true
    else
        ironbar style remove-class iwd "connected"  >/dev/null 2>&1 || true
        ironbar style add-class iwd "disconnected"  >/dev/null 2>&1 || true
    fi
}

INFO=$(iwctl station "$DEV" show 2>/dev/null)
STATE=$(echo "$INFO" | awk '$1 == "State" {print $2}')

if [[ "$STATE" == "connected" ]]; then
    SSID=$(echo "$INFO" | awk '/Connected network/ {$1=$2=""; print $0}' | xargs)
    RSSI=$(echo "$INFO" | awk '$1 == "RSSI" {print $2; exit}')

    if [[ -n "$RSSI" ]]; then
        if (( RSSI <= -100 )); then
            PCT=0
        elif (( RSSI >= -50 )); then
            PCT=100
        else
            PCT=$(( 2 * (RSSI + 100) ))
        fi

        if (( PCT >= 80 )); then
            ICON="󰤨"   # 4 bars
        elif (( PCT >= 55 )); then
            ICON="󰤥"   # 3 bars
        elif (( PCT >= 30 )); then
            ICON="󰤢"   # 2 bars
        elif (( PCT > 0 )); then
            ICON="󰤟"   # 1 bar
        else
            ICON="󰤯"   # 0 bars / weak
        fi

        # Show SSID with strength percentage and icon
        printf '<span foreground="%s">%s  %s (%s%%)</span>' "$BLUE" "$ICON" "$SSID" "$PCT"
        set_net_class "connected"
    else
        # Show SSID with generic icon
        printf '<span foreground="%s">󰤨  %s</span>' "$BLUE" "$SSID"
        set_net_class "connected"
    fi
else
    # Disconnected
    printf '<span foreground="%s">󰤭  Disconnected</span>' "$RED"
    set_net_class "disconnected"
fi

