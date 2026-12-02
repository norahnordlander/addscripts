#!/usr/bin/env bash

# Pide un año y valida que sea un entero positivo.
read -r -p 'Año: ' anio || exit 1
if [[ ! $anio =~ ^0*([1-9][0-9]{0,17})$ ]]; then
    printf 'Introduce un año entero positivo de hasta 18 cifras significativas.\n' >&2
    exit 1
fi
anio=${BASH_REMATCH[1]}

# Comprueba la divisibilidad por 4, 100 y 400 para decidir si es bisiesto.
if (( anio % 400 == 0 || (anio % 4 == 0 && anio % 100 != 0) )); then
    printf '%s es bisiesto.\n' "$anio"
else
    printf '%s no es bisiesto.\n' "$anio"
fi
