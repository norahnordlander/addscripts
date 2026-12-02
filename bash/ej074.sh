#!/usr/bin/env bash

# Inicializa la suma y lee enteros en un bucle.
suma=0
while read -r -p 'Número entero (0 para terminar): ' entrada; do
    if [[ ! $entrada =~ ^([+-]?)0*([0-9]{1,18})$ ]]; then
        printf 'Introduce un entero de hasta 18 cifras significativas.\n' >&2
        continue
    fi
    numero="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"

    # Salta los negativos con continue y termina al leer 0 con break.
    if (( numero < 0 )); then
        continue
    fi
    if (( numero == 0 )); then
        break
    fi
    # Comprueba que el resultado cabe en un entero antes de sumarlo.
    if (( suma > 9223372036854775807 - numero )); then
        printf 'La suma supera el rango de enteros de Bash.\n' >&2
        exit 1
    fi
    ((suma += numero))
done
printf 'Suma de los positivos: %d\n' "$suma"
