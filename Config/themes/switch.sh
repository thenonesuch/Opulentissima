#!/bin/bash
# ⚜ The Valet of Seasons ⚜
# Present thy chosen season, and the estate shall dress accordingly.
theme="$1"
base="$HOME/.config/themes"

[ -z "$theme" ] && { echo "usage: switch.sh <apricity|viridescent|everblush|rubescent>"; exit 1; }
[ -f "$base/wallpaper/$theme.jpg" ] || { echo "Alas, the season '$theme' is unknown to this house."; exit 1; }

# Let the current season be proclaimed by symlink
ln -sf "$base/dunst/$theme.dunstrc"     "$base/dunst/current.dunstrc"
ln -sf "$base/kitty/$theme.conf"        "$base/kitty/current.conf"
ln -sf "$base/rofi/$theme.rasi"         "$base/rofi/current.rasi"
ln -sf "$base/jgmenu/$theme.jgmenurc"   "$base/jgmenu/current.jgmenurc"
ln -sf "$base/qutebrowser/$theme.py"    "$base/qutebrowser/current.py"
ln -sf "$base/wallpaper/$theme.jpg"     "$base/wallpaper/current.jpg"
echo "$theme" > "$base/current.txt"

# Those servants who must be summoned anew
sh "$base/bspwm/$theme.sh"
nitrogen --set-zoom-fill "$base/wallpaper/current.jpg" --save
pkill dunst; nohup dunst -conf "$base/dunst/current.dunstrc" >/dev/null 2>&1 &
pkill -USR1 kitty 2>/dev/null
pgrep -x qutebrowser >/dev/null && qutebrowser ':config-source' >/dev/null 2>&1

sed -i -E "s/theme = \"(apricity|viridescent|everblush|rubescent|dark_horizon)\"/theme = \"$theme\"/" "$HOME/.config/nvim/lua/chadrc.lua"
case "$theme" in
  apricity)    accent="#c98f4e"; shadow="#1a120b" ;;
  viridescent) accent="#8fbf2f"; shadow="#0d1408" ;;
  everblush)   accent="#8ccf7e"; shadow="#141a1b" ;;
  rubescent)   accent="#ff2222"; shadow="#140000" ;;
esac
sed -i "s|shadow-color = \"#[0-9a-fA-F]*\"; # THEME_ACCENT|shadow-color = \"$accent\"; # THEME_ACCENT|" ~/.config/bspwm/config/picom.conf
sed -i "s|shadow-color = \"#[0-9a-fA-F]*\"; # THEME_SHADOW|shadow-color = \"$shadow\"; # THEME_SHADOW|" ~/.config/bspwm/config/picom.conf
pkill -USR1 picom

# GTK and cursor shall follow the season's fashion
ln -sf "$base/gtk/$theme.css" ~/.local/share/themes/rice/gtk-3.0/current.css
sed -i "s/^gtk-cursor-theme-name=.*/gtk-cursor-theme-name=$theme/" ~/.config/gtk-3.0/settings.ini
sed -i "s/^Xcursor.theme:.*/Xcursor.theme:                 $theme/" ~/.Xresources
sed -i "s/^Xcursor.size:.*/Xcursor.size:                  24/" ~/.Xresources
xrdb -merge ~/.Xresources 2>/dev/null || true
sed -i "s|^Gtk/CursorThemeName .*|Gtk/CursorThemeName \"$theme\"|" ~/.config/bspwm/config/xsettingsd
XCURSOR_THEME="$theme" XCURSOR_SIZE=24 xsetroot -cursor_name left_ptr
sed -i 's|^Net/ThemeName .*|Net/ThemeName "Everblush"|' ~/.config/bspwm/config/xsettingsd
pkill xsettingsd; nohup xsettingsd -c ~/.config/bspwm/config/xsettingsd >/dev/null 2>&1 &
sleep 0.3
sed -i 's|^Net/ThemeName .*|Net/ThemeName "rice"|' ~/.config/bspwm/config/xsettingsd
pkill xsettingsd; nohup xsettingsd -c ~/.config/bspwm/config/xsettingsd >/dev/null 2>&1 &

# Icons, too, shall dress for the season
case "$theme" in
  apricity)    icon="Gruvbox-Plus-Dark" ;;
  everblush)   icon="BeautyLine" ;;
  viridescent) icon="viridescent-i" ;;
  rubescent)   icon="rubescent-i" ;;
  *)           icon="BeautyLine" ;;
esac
sed -i "s/^gtk-icon-theme-name=.*/gtk-icon-theme-name=$icon/" ~/.config/gtk-3.0/settings.ini
sed -i "s|^Net/IconThemeName .*|Net/IconThemeName \"$icon\"|" ~/.config/bspwm/config/xsettingsd
pkill xsettingsd; nohup xsettingsd -c ~/.config/bspwm/config/xsettingsd >/dev/null 2>&1 &

# A flourish of sound, and the herald's proclamation
sound="$HOME/.config/themes/sounds/$theme.mp3"
[ -f "$sound" ] && setsid mpv --no-video --really-quiet "$sound" >/dev/null 2>&1 &

case "$theme" in
  apricity)    herald="󰖨 The sun doth rise upon a gilded realm" ;;
  everblush)   herald="󰌪 A verdant hush descendeth upon the land" ;;
  viridescent) herald="󰌪 The emerald wilds reclaim their throne" ;;
  rubescent)   herald="󰈸 Crimson dominion is hereby proclaimed" ;;
esac
sleep 0.3
notify-send -i "$HOME/.config/themes/wallpaper/current.jpg" \
  "⚜ ${theme^}" "$herald"
