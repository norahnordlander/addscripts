#!/usr/bin/env bash

# Comprueba si el identificador efectivo es 0 y avisa si faltan privilegios.
if (( EUID != 0 )); then
    printf 'Hacen falta privilegios de root.\n' >&2
    exit 1
fi
printf 'El script se está ejecutando como root.\n'
