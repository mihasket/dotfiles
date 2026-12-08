#!/usr/bin/env bash

SINK="@DEFAULT_AUDIO_SINK@"
STEP="5%"

notify_volume() {
    local raw volume muted icon text category=""

    # Output looks like: "Volume: 0.45" or "Volume: 0.45 [MUTED]"
    read -r _ raw muted < <(wpctl get-volume "$SINK")
    volume=$(LC_ALL=C awk -v v="$raw" 'BEGIN { printf "%.0f", v * 100 }')

    if [[ -n $muted ]]; then
        icon="󰖁" text="Muted" category="muted"
    else
        if ((volume == 0)); then
            icon="󰖁"
        elif ((volume < 10)); then
            icon="󰕿"
        elif ((volume <= 30)); then
            icon="󰖀"
        else
            icon="󰕾"
        fi
        case "$1" in
        up) text="Volume:  ${volume}%" ;;
        down) text="Volume:  ${volume}%" ;;
        *) text="Volume:  ${volume}%" ;;
        esac
    fi

    dunstify -a "Volume" -u low \
        -h int:value:"$volume" \
        -h string:category:"$category" \
        -h string:x-dunst-stack-tag:volume \
        "$icon   $text"
}

case "$1" in
mute)
    wpctl set-mute "$SINK" toggle
    ;;
up)
    wpctl set-mute "$SINK" 0
    wpctl set-volume -l 1.0 "$SINK" "$STEP+"
    ;;
down)
    wpctl set-mute "$SINK" 0
    wpctl set-volume "$SINK" "$STEP-"
    ;;
*)
    echo "Usage: ${0##*/} {up|down|mute}" >&2
    exit 1
    ;;
esac

notify_volume "$1"
