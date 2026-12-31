#!/bin/sh

set -eu

selected=$(cliphist list | rofi -dmenu -multi-select -no-custom \
	-mesg "Shift+Enter marca; Enter elimina lo marcado" \
	-p "Eliminar elementos") || exit 0
[ -n "$selected" ] || exit 0

printf '%s\n' "$selected" | cliphist delete
