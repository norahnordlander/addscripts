#!/usr/bin/env bash

# Envía un solo ping a 8.8.8.8 y guarda su código de salida.
ping -c 1 -W 3 8.8.8.8 >/dev/null 2>&1
estado=$?

# Indica si el destino respondió según el código de salida de ping.
if (( estado == 0 )); then
    printf 'Hay conexión: 8.8.8.8 respondió al ping.\n'
else
    printf 'No se pudo confirmar la conexión mediante ping.\n'
fi
