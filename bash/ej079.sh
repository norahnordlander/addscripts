#!/usr/bin/env bash

# Prepara monitor.log para guardar las muestras de esta ejecución.
log=monitor.log
: > "$log" || exit 1
# Toma tres muestras con uptime y guarda cada una con su hora.
for muestra in {1..3}; do
    hora=$(date '+%H:%M:%S') || exit 1
    carga=$(uptime) || exit 1
    printf '[%s] %s\n' "$hora" "$carga" >> "$log" || exit 1
    # Espera cinco segundos entre muestras.
    if (( muestra < 3 )); then
        sleep 5
    fi
done
# Muestra el contenido final del registro.
cat -- "$log"
