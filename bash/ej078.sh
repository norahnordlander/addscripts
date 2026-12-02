#!/usr/bin/env bash

# Lee las líneas de /etc/passwd usando los dos puntos como separador.
while IFS=: read -r usuario clave uid gid descripcion directorio shell; do
    # Muestra el nombre de usuario y su shell alineados con printf.
    printf 'El usuario %-24s usa la shell %s\n' "$usuario" "$shell"
done < /etc/passwd
