#!/bin/bash
case "$1" in
  qutebrowser|browser) f=browser.mp3 ;;
  monitor|system) f=system.mp3 ;;
  *) exit 0 ;;
esac
mpv --no-video --really-quiet "$HOME/.config/themes/sounds/$f" &
