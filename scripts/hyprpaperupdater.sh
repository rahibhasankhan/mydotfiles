#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/.config/hypr/wallpapers"

WALLPAPER=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
       -o -iname '*.webp' -o -iname '*.avif' \) \
    -printf '%T@ %p\n' |
    sort -nr | head -n 1 | cut -d' ' -f2-)

if [[ -z "$WALLPAPER" ]]; then
    notify-send "Wallpaper" "No wallpaper found!"
    exit 1
fi

cat > ~/.config/hypr/hyprpaper.conf << EOF
splash = false
ipc = true

wallpaper {
    monitor = eDP-1
    path = $WALLPAPER
    fit_mode = cover
}
EOF

pkill hyprpaper 2>/dev/null
nohup hyprpaper &>/dev/null &
hyprctl hyprpaper wallpaper ",$WALLPAPER"

wal --cols16 -i "$WALLPAPER" --cols16 -n

pkill waybar 2>/dev/null
nohup waybar &>/dev/null &

notify-send "Wallpaper and Theme has been updated"   
