#!/usr/bin/env bash

IMG="$1"

if [ -z "$IMG" ]; then
  echo "Uso: wallpaper.sh /ruta/a/imagen.jpg"
  exit 1
fi 

hyprctl hyprpaper preload "$IMG"
hyprctl hyprpaper wallpaper ",$IMG"
hyprctl hyprpaper unload unused

wallust run "$IMG"

hyprctl reload
killall -SIGUSR2 waybar 2>/dev/null
