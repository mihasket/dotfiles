#!/usr/bin/env bash

DIR="$HOME/.wallpaper"
CONF="$HOME/.config/hypr/hyprpaper.conf"
THEME="$HOME/.config/rofi/wallpaper.rasi"

mapfile -d '' walls < <(find -L "$DIR" -maxdepth 1 -type f \
    \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) \
    -print0 | sort -z)

if ((${#walls[@]} == 0)); then
    dunstify -a "Wallpaper" "No wallpapers found" "Add images to $DIR"
    exit 1
fi

# Each row is a name plus the image itself as its icon
index=$(for wall in "${walls[@]}"; do
    name=${wall##*/}
    printf '%s\0icon\x1f%s\n' "${name%.*}" "$wall"
done | rofi -dmenu -i -no-custom -show-icons -format i -p "󰸉" -theme "$THEME")

# Escape was pressed
[[ -z $index ]] && exit 0
selected=${walls[$index]}

# Apply to every connected monitor
while read -r monitor; do
    hyprctl hyprpaper wallpaper "$monitor,$selected,cover"
done < <(hyprctl monitors | awk '/^Monitor/ {print $2}')

# Remember the choice after a reboot (original config is backed up once)
[[ -f $CONF && ! -f $CONF.bak ]] && cp "$CONF" "$CONF.bak"
cat >"$CONF" <<EOF
splash = false
ipc = true

wallpaper {
    monitor =
    path = $selected
    fit_mode = cover
}
EOF
