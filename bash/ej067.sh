#!/usr/bin/env bash

# Pide el límite N y valida que sea un entero no negativo.
read -r -p 'N (entero no negativo): ' limite || exit 1
if [[ ! $limite =~ ^0*([0-9]{1,9})$ ]]; then
    printf 'Introduce un entero no negativo de hasta 9 cifras significativas.\n' >&2
    exit 1
fi
limite=${BASH_REMATCH[1]}

# Inicializa el contador y la suma antes de recorrer los números.
numero=1
suma=0
# Suma los enteros del 1 a N con while y muestra el total al salir.
while (( numero <= limite )); do
    ((suma += numero))
    ((numero++))
done
printf 'Suma: %d\n' "$suma"
