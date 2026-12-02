#!/usr/bin/env bash

# Incluye las entradas ocultas y evita recorrer patrones sin coincidencias.
shopt -s dotglob nullglob
# Recorre los ficheros y usa stat para mostrar el tamaño en bytes.
for fichero in ./*; do
    [[ -f $fichero ]] || continue
    bytes=$(stat -Lc '%s' -- "$fichero") || exit 1
    printf '%s ocupa %s bytes.\n' "${fichero#./}" "$bytes"
done
