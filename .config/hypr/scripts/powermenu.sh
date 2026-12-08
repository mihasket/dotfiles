#!/usr/bin/env bash

options=$(printf '%s\n' \
    '  Lock' \
    '󰤄  Suspend' \
    '󰐥  Shutdown' \
    '󰗼  Logout')

chosen=$(printf '%s\n' "$options" | rofi \
    -dmenu \
    -i \
    -no-custom \
    -p "" \
    -theme ~/.config/rofi/powermenu.rasi)

case "$chosen" in
"  Lock")
    hyprlock
    ;;
"󰤄  Suspend")
    hyprlock &
    sleep 1
    systemctl suspend
    ;;
"󰐥  Shutdown")
    systemctl poweroff
    ;;
"󰗼  Logout")
    command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'
    ;;
esac
