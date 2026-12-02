#!/usr/bin/env bash

# Pide y valida la altura de la pirámide.
read -r -p 'Altura de la pirámide: ' altura || exit 1
if [[ ! $altura =~ ^0*([1-9][0-9]{0,8})$ ]]; then
    printf 'Introduce una altura entera positiva de hasta 9 cifras significativas.\n' >&2
    exit 1
fi
altura=${BASH_REMATCH[1]}

# Recorre las filas con el bucle exterior.
for ((fila = 1; fila <= altura; fila++)); do
    # Imprime los espacios iniciales para centrar la fila.
    for ((espacio = 0; espacio < altura - fila; espacio++)); do
        printf ' '
    done
    # Imprime los asteriscos de la fila y aumenta su número en cada vuelta.
    for ((asterisco = 0; asterisco < 2 * fila - 1; asterisco++)); do
        printf '*'
    done
    printf '\n'
done
