#!/usr/bin/env bash

IMG="$(realpath "$1")"

if [ -z "$IMG" ]; then
  echo "Uso: wallpaper.sh /ruta/a/imagen.jpg"
  exit 1
fi 

hyprctl hyprpaper wallpaper "HDMI-A-2 ,$IMG"

wallust run "$IMG"

hyprctl reload
killall -SIGUSR2 waybar 2>/dev/null
