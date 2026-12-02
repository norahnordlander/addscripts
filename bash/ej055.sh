#!/usr/bin/env bash

# Comprueba que se haya indicado un servicio como argumento.
if [[ -z ${1-} ]]; then
    printf 'Uso: %s SERVICIO\n' "$0" >&2
    exit 1
fi

# Consulta el servicio con systemctl y muestra si está activo.
if systemctl is-active --quiet -- "$1"; then
    printf 'El servicio %s está activo.\n' "$1"
else
    printf 'El servicio %s no está activo o no se pudo consultar.\n' "$1"
fi
