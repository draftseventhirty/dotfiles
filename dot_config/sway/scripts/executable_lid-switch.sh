#!/bin/bash

LAPTOP_OUTPUT="eDP-1"   # change to match your output

# Get list of currently connected outputs (excluding laptop)
external_connected=$(swaymsg -t get_outputs | jq -r --arg laptop "$LAPTOP_OUTPUT" \
    '.[] | select(.name != $laptop and .active == true) | .name' | wc -l)

lid_state=$(cat /proc/acpi/button/lid/*/state | awk '{print $2}')

if [ "$lid_state" = "closed" ]; then
    if [ "$external_connected" -gt 0 ]; then
        swaymsg output "$LAPTOP_OUTPUT" disable
    fi
else
    swaymsg output "$LAPTOP_OUTPUT" enable
fi
