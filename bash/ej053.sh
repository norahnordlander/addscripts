#!/usr/bin/env bash

# Pide una letra por teclado.
IFS= read -r -p 'Introduce una letra: ' letra || exit 1
# Compara la letra con los patrones de vocales y consonantes mediante case.
case "$letra" in
    [aeiouAEIOUáéíóúÁÉÍÓÚüÜ]) printf 'Vocal\n' ;;
    [bcdfghjklmnñpqrstvwxyzBCDFGHJKLMNÑPQRSTVWXYZ]) printf 'Consonante\n' ;;
    *) printf 'Introduce una única letra.\n' >&2; exit 1 ;;
esac
