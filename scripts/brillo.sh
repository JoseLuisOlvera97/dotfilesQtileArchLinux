#!/bin/bash

case "$1" in
    up)   xbacklight -inc 5 ;;
    down) xbacklight -dec 5 ;;
esac

# Obtener el valor actual (redondeado)
brillo=$(xbacklight -get | cut -d. -f1)

# Mostrar notificación con barra de progreso
notify-send \
    -h string:x-dunst-stack-tag:brillo \
    -h int:value:"$brillo" \
    -t 1500 \
    "󰃠 Brillo: ${brillo}%"
