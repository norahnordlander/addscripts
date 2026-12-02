#!/usr/bin/env bash

# Pide y valida un entero entre 0 y 20 para evitar desbordamientos.
read -r -p 'Número entero del 0 al 20: ' numero || exit 1
if [[ ! $numero =~ ^0*([0-9]|1[0-9]|20)$ ]]; then
    printf 'Introduce un entero del 0 al 20. A partir de 21! se desborda Bash.\n' >&2
    exit 1
fi
numero=${BASH_REMATCH[1]}

# Inicializa el producto en 1, que también es el resultado para 0 y 1.
factorial=1
factor=2
# Multiplica con while desde 2 hasta el número indicado.
while (( factor <= numero )); do
    ((factorial *= factor))
    ((factor++))
done
printf '%d! = %d\n' "$numero" "$factorial"
