#!/usr/bin/env bash

# Inicializa la contraseña leída y el contador de intentos.
clave=''
intentos=0

# Pide la contraseña sin mostrarla y cuenta los intentos hasta leer secreto.
until [[ $clave == secreto ]]; do
    IFS= read -r -s -p 'Contraseña: ' clave || exit 1
    printf '\n'
    ((intentos++))
    if [[ $clave != secreto ]]; then
        printf 'Contraseña incorrecta.\n'
    fi
done
printf 'Contraseña correcta. Intentos: %d\n' "$intentos"
