#!/usr/bin/env bash

# Recorre todos los argumentos con for y conserva las rutas con espacios.
for ruta in "$@"; do
    # Usa -f para comprobar si cada ruta es un fichero regular.
    if [[ -f $ruta ]]; then
        printf '%s: es un fichero existente.\n' "$ruta"
    else
        printf '%s: no es un fichero existente.\n' "$ruta"
    fi
done
