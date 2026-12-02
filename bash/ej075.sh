#!/usr/bin/env bash

# Lee /etc/passwd separando sus campos por dos puntos.
while IFS=: read -r usuario _ uid resto; do
    # Muestra el usuario y el UID cuando es 1000 o mayor.
    if (( uid >= 1000 )); then
        printf '%s\t%s\n' "$usuario" "$uid"
    fi
done < /etc/passwd
