#!/usr/bin/env bash

# Pide un número del 1 al 7 por teclado.
read -r -p 'Número del 1 al 7: ' dia || exit 1
# Asocia cada número con su día mediante case y avisa si el valor no es válido.
case "$dia" in
    1) printf 'Lunes\n' ;;
    2) printf 'Martes\n' ;;
    3) printf 'Miércoles\n' ;;
    4) printf 'Jueves\n' ;;
    5) printf 'Viernes\n' ;;
    6) printf 'Sábado\n' ;;
    7) printf 'Domingo\n' ;;
    *) printf 'Introduce un número del 1 al 7.\n' >&2; exit 1 ;;
esac
