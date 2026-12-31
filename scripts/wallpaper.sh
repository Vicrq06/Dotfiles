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
splash=false

EOF

# 2. Aplica el fondo en caliente en la sesión actual (sin espacio antes de la coma)
hyprctl hyprpaper wallpaper "HDMI-A-2,$IMG"


#2.1 Aplicar los cambios a la configuracion de forma permanente al hyprlock
cat > "$HOME/.config/hypr/hyprlock.conf" <<EOF

source = ~/.cache/wallust/colors.conf 
general {
    hide_cursor = true
    grace = 0
}

# FONDO
background {
    monitor = HDMI-A-2
    path = $IMG
    blur_passes = 2
    blur_size = 4
    color = $background
}

# HORA
label {
    monitor = HDMI-A-2
    text = cmd[update:1000] date +"%I:%M %p"

    font_family = Noto Sans
    font_size = 100
    font_weight = 300
    color = $foreground

    halign = center
    valign = center
    position = 0, 160
}

# FECHA
label {
    monitor = HDMI-A-2
    text = cmd[update:60000] date +"%A, %d de %B"

    font_family = Noto Sans
    font_size = 18
    color = $color4

    halign = center
    valign = center
    position = 0, 65
}

# USUARIO
label {
    monitor = HDMI-A-2
    text = Bienvenido, $USER

    font_family = Noto Sans
    font_size = 17
    color = $foreground

    halign = center
    valign = center
    position = 0, -15
}

# CONTRASEÑA
input-field {
    monitor = HDMI-A-2

    size = 320, 58
    rounding = 14
    outline_thickness = 2

    font_family = Noto Sans
    font_size = 16
    dots_size = 0.20
    dots_spacing = 0.30
    dots_center = true

    outer_color = $color4
    inner_color = $background
    font_color = $foreground
    check_color = $color2
    fail_color = $color1

    placeholder_text = Introduce tu contraseña...
    fail_text = Contraseña incorrecta ($ATTEMPTS)
    fade_on_empty = true
    fade_timeout = 1000

    halign = center
    valign = center
    position = 0, -400
}

animations {
    enabled = true

    bezier = smooth, 0.16, 1, 0.3, 1

    # Aparición de la pantalla
    animation = fadeIn, 1, 3, smooth

    # Desaparición al desbloquear
    animation = fadeOut, 1, 3, smooth
}

EOF
    



# 3. Actualiza colores y recarga Hyprland y Waybar
wallust run "$IMG"

hyprctl reload
killall -SIGUSR2 waybar 2>/dev/null
