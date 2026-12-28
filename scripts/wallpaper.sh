#!/usr/bin/env bash

if [ -z "$1" ]; then
  echo "Uso: wallpaper.sh /ruta/a/imagen.jpg"
  exit 1
fi

IMG="$(realpath "$1")"
CONF="$HOME/.config/hypr/hyprpaper.conf"

# 1. Guarda el fondo fijo en hyprpaper.conf para que persista al reiniciar
cat > "$CONF" <<EOF
wallpaper {
    monitor = HDMI-A-2
    path = $IMG
    fit_mode = cover
}
EOF

# 2. Aplica el fondo en caliente en la sesión actual (sin espacio antes de la coma)
hyprctl hyprpaper wallpaper "HDMI-A-2,$IMG"

# 3. Actualiza colores y recarga Hyprland y Waybar
wallust run "$IMG"

hyprctl reload
killall -SIGUSR2 waybar 2>/dev/null
