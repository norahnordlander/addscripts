#!/usr/bin/env bash

# Inicializa los contadores de ficheros creados y presentes.
creados=0
presentes=0
for numero in {1..10}; do
    # Genera el nombre con printf y rellena el número a dos cifras.
    printf -v fichero 'fich%02d.txt' "$numero"

    # Crea el fichero si falta y protege los que ya existen.
    if [[ ! -e $fichero && ! -L $fichero ]]; then
        if (set -o noclobber; : > "$fichero"); then
            ((creados++))
        fi
    fi
    # Cuenta los ficheros presentes después de cada intento de creación.
    if [[ -f $fichero ]]; then
        ((presentes++))
    fi
done
printf 'Ficheros creados: %d. Ficheros presentes: %d de 10.\n' "$creados" "$presentes"
(( presentes == 10 ))
