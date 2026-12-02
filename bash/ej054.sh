#!/usr/bin/env bash

# Ejecuta el comando que corresponde a la primera opción recibida.
case "${1-}" in
    -f) date ;;
    -u) whoami ;;
    -d) pwd ;;
    -h)
        printf 'Uso: %s {-f|-u|-d|-h}\n' "$0"
        printf '  -f  Fecha y hora\n  -u  Usuario\n  -d  Directorio actual\n  -h  Ayuda\n'
        ;;
    *) printf 'Opción no válida. Usa %s -h.\n' "$0" >&2; exit 1 ;;
esac
