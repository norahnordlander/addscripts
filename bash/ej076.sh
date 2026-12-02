#!/usr/bin/env bash

# Prepara la búsqueda de ficheros .txt, incluidos los ocultos.
shopt -s dotglob nullglob
estado=0
# Recorre los ficheros y construye el nombre con el prefijo bak_.
for fichero in ./*.txt; do
    [[ -f $fichero ]] || continue
    destino="./bak_${fichero#./}"
    # Comprueba si el destino existe antes de renombrar.
    if [[ -e $destino || -L $destino ]]; then
        printf 'Ya existe %s. Se conserva %s.\n' "$destino" "$fichero" >&2
        estado=1
        continue
    fi
    # Renombra con mv -n y registra los errores sin sobrescribir el destino.
    if ! mv -n -- "$fichero" "$destino" || [[ -e $fichero || -L $fichero ]]; then
        printf 'No se pudo renombrar %s.\n' "$fichero" >&2
        estado=1
    fi
done
exit "$estado"
