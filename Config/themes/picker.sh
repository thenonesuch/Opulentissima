#!/bin/bash
# ⚜ The Season Gallery ⚜
# Four portraits hang before thee; choose, and the estate shall obey.
base="$HOME/.config/themes"

sel=$(for t in apricity viridescent everblush rubescent; do
    printf '%s\0icon\x1f%s/wallpaper/%s.jpg\n' "$t" "$base" "$t"
done | rofi -dmenu -i -p "⚜ Choose Thy Season" -show-icons -theme "$base/rofi/current.rasi" -theme-str '
window { width: 90%; }
listview { columns: 4; lines: 1; spacing: 20px; scrollbar: false; }
element { orientation: vertical; padding: 15px; }
element-icon { size: 14em; horizontal-align: 0.5; background-color: transparent; }
element-text { horizontal-align: 0.5; margin: 10px 0px 0px 0px; background-color: transparent; }
element selected { background-color: @card-hover; border: 2px; border-color: @red; text-color: @fg; }
element-text selected { background-color: transparent; text-color: @red-bright; }
')

[ -n "$sel" ] && "$base/switch.sh" "$sel"
