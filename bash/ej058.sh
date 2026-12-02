#!/usr/bin/env bash

# Pide la edad y valida que sea un entero.
read -r -p 'Edad: ' edad || exit 1
if [[ ! $edad =~ ^0*([0-9]{1,3})$ ]]; then
    printf 'Introduce una edad entera entre 0 y 999.\n' >&2
    exit 1
fi
edad=$((10#${BASH_REMATCH[1]}))

# Comprueba si la edad está entre 16 y 67, ambos incluidos.
if (( edad >= 16 && edad <= 67 )); then
    printf 'Está en edad laboral.\n'
else
    printf 'Está fuera de la edad laboral.\n'
fi
