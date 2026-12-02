#!/usr/bin/env bash

# Usa el bucle exterior para recorrer las tablas y separarlas con una línea.
for tabla in {1..10}; do
    if (( tabla > 1 )); then
        printf '\n'
    fi
    # Usa el bucle interior para mostrar los diez productos de cada tabla.
    for factor in {1..10}; do
        printf '%d x %d = %d\n' "$tabla" "$factor" "$((tabla * factor))"
    done
done
