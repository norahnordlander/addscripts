#!/usr/bin/env bash

# Comprueba que se haya indicado un nombre de fichero.
if [[ -z ${1-} ]]; then
    printf 'Uso: %s FICHERO\n' "$0" >&2
    exit 1
fi

# Clasifica el fichero por su extensión usando case.
case "${1,,}" in
    *.txt) printf 'Texto\n' ;;
    *.sh) printf 'Script\n' ;;
    *.jpg|*.png) printf 'Imagen\n' ;;
    *) printf 'Tipo desconocido\n' ;;
esac
