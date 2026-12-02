#!/usr/bin/env bash

# Comprueba que la ruta recibida corresponda a un fichero legible.
if [[ -z ${1-} || ! -f $1 || ! -r $1 ]]; then
    printf 'Uso: %s FICHERO_LEGIBLE\n' "$0" >&2
    exit 1
fi

# Inicia el contador en 1.
numero=1
# Lee y numera las líneas conservando espacios, barras y la última línea.
while IFS= read -r linea || [[ -n $linea ]]; do
    printf '%d: %s\n' "$numero" "$linea"
    ((numero++))
done < "$1"
