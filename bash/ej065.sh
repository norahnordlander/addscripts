#!/usr/bin/env bash

# Cuenta de 10 a 0 y espera un segundo entre números con sleep.
for ((numero = 10; numero >= 0; numero--)); do
    printf '%d\n' "$numero"
    if (( numero > 0 )); then
        sleep 1
    fi
done
# Muestra el mensaje de despegue al terminar la cuenta.
printf '¡Despegue!\n'
