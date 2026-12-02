#!/usr/bin/env bash

# Pide un número entero y valida la entrada.
read -r -p 'Número entero: ' numero || exit 1
if [[ ! $numero =~ ^([+-]?)0*([0-9]{1,17})$ ]]; then
    printf 'Introduce un entero de hasta 17 cifras significativas.\n' >&2
    exit 1
fi
numero="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"

# Multiplica el número por cada factor del 1 al 10 y muestra el resultado.
for factor in {1..10}; do
    printf '%d x %d = %d\n' "$numero" "$factor" "$((numero * factor))"
done
