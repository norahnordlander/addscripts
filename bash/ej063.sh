#!/usr/bin/env bash

# Guarda los nombres en un array y conserva juntos los nombres compuestos.
nombres=('Ana' 'Luis' 'María José' 'Pablo')
# Recorre el array con for y saluda a cada persona.
for nombre in "${nombres[@]}"; do
    printf '¡Hola, %s!\n' "$nombre"
done
