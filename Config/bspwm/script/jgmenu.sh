#!/bin/bash
node=$(bspc query -N -n pointed 2>/dev/null)
[ -z "$node" ] && jgmenu \
    --csv-file="$HOME/.config/bspwm/config/jgmenu.txt" \
    --config-file="$HOME/.config/themes/jgmenu/current.jgmenurc"
