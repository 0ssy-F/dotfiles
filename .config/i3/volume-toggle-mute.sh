#!/bin/bash

pactl set-sink-mute @DEFAULT_SINK@ toggle

if pactl get-sink-mute @DEFAULT_SINK@ | grep -q "yes"; then
    notify-send --replace-id=998 "🔇 Muted"
else
    VOL=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -oP "[0-9]+%" | head -1)
    notify-send --replace-id=998 "🔊 Unmuted" "Volume: $VOL"
fi
