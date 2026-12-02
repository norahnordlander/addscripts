#!/usr/bin/env bash

# Repite el menú y lee una opción en cada vuelta.
while true; do
    printf '1) Fecha\n2) Usuarios conectados\n3) Directorio actual\n0) Salir\n'
    read -r -p 'Opción: ' opcion || break
    # Ejecuta la opción con case y sale del bucle cuando se introduce 0.
    case "$opcion" in
        1) date ;;
        2) who ;;
        3) pwd ;;
        0) break ;;
        *) printf 'Opción no válida.\n' ;;
    esac
done
