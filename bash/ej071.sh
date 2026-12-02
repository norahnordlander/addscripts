#!/usr/bin/env bash

# Genera un número secreto del 1 al 100 mediante RANDOM.
secreto=$(( RANDOM % 100 + 1 ))

# Pide y valida los intentos dentro del bucle.
while true; do
    read -r -p 'Adivina el número del 1 al 100: ' intento || exit 1
    if [[ ! $intento =~ ^0*([1-9][0-9]?|100)$ ]]; then
        printf 'Introduce un entero del 1 al 100.\n'
        continue
    fi
    intento=${BASH_REMATCH[1]}

    # Compara el intento con el número secreto y da una pista o termina.
    if (( intento < secreto )); then
        printf 'El número buscado es mayor.\n'
    elif (( intento > secreto )); then
        printf 'El número buscado es menor.\n'
    else
        printf '¡Acertaste!\n'
        break
    fi
done
