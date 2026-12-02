#!/usr/bin/env bash

# Pide dos números enteros y la operación por teclado.
read -r -p 'Primer número entero: ' primero || exit 1
read -r -p 'Segundo número entero: ' segundo || exit 1
read -r -p 'Operación (+, -, x, /): ' operacion || exit 1

# Valida los números y quita los ceros iniciales para operar en decimal.
if [[ $primero =~ ^([+-]?)0*([0-9]{1,9})$ ]]; then
    primero="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"
    primero=$((primero))
else
    printf 'El primer número debe ser un entero de hasta 9 cifras significativas.\n' >&2
    exit 1
fi
if [[ $segundo =~ ^([+-]?)0*([0-9]{1,9})$ ]]; then
    segundo="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"
    segundo=$((segundo))
else
    printf 'El segundo número debe ser un entero de hasta 9 cifras significativas.\n' >&2
    exit 1
fi

# Selecciona la operación con case y comprueba el divisor antes de dividir.
case "$operacion" in
    +) resultado=$((primero + segundo)) ;;
    -) resultado=$((primero - segundo)) ;;
    x) resultado=$((primero * segundo)) ;;
    /)
        if (( segundo == 0 )); then
            printf 'No se puede dividir entre cero.\n' >&2
            exit 1
        fi
        resultado=$((primero / segundo))
        ;;
    *) printf 'Operación no válida.\n' >&2; exit 1 ;;
esac
printf 'Resultado: %s\n' "$resultado"
