<div align="center">

# 🌸 Actividad de Scripts en Bash 🌸

*Colección de 80 scripts en Bash, comentados y estructurados, desde los primeros comandos hasta los bucles anidados.*

![Bash](https://img.shields.io/badge/Bash-Scripting-FFB6C1?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Terminal-F4C2C2?style=for-the-badge&logo=linux&logoColor=white)
![Progreso](https://img.shields.io/badge/Progreso-80%20%2F%20100-FFC0CB?style=for-the-badge)

</div>

---

## 🎀 Sobre este proyecto

Este repositorio reúne las soluciones de los **80 primeros ejercicios** de una actividad práctica de **scripts en Bash**. Los archivos van de `ej001.sh` a `ej080.sh` y se organizan en la carpeta `bash`.

- 📝 **Código documentado.** Los comentarios explican qué hace cada bloque y cómo se usan las variables, los comandos y las estructuras de control.
- 📏 **Estructura limpia.** El código usa espacios e indentación para distinguir los bloques.
- ✨ **Listos para usar.** Los archivos incluyen una cabecera que indica que deben ejecutarse con Bash.
- 🛡️ **Entradas controladas.** Los ejercicios con condicionales y bucles comprueban parámetros y datos del usuario cuando corresponde.

---

## 🌷 Resumen de contenidos

- **Básicos y entorno (01–09).** Saludos, variables simples, uso de `whoami`, `date` y `pwd`, creación de directorios y operaciones aritméticas.
- **Gestión de ficheros (10–15).** Copia, movimiento y permisos, lectura del principio o del final de un archivo con `head` y `tail`, uso de `which` y `file`, y redirección de la salida estándar y de errores.
- **Variables especiales y sistema (16–19).** Variables de Bash como `$$`, `$0` y `$#`, parámetros en orden inverso, uso de memoria y disco, y enlaces duros y simbólicos.
- **Procesamiento de texto (20–30).** Lectura con `read`, extracción de campos con `cut` y `awk`, conteos con `wc`, filtros con `grep`, duplicados con `sort` y `uniq`, y transformaciones con `tr` y `sed`. Incluye consultas de UID, procesos y recuentos de ficheros y directorios.
- **Tuberías y sistema (31–40).** IP del equipo, extracción de partes de la fecha, uso de disco con `du`, selección de líneas con `head`, `tail` y `sed`, conteo de vocales, informes con `tee`, sumas con `awk`, búsqueda de palabras, procesos con `ps` y shells del sistema.
- **Primeros condicionales (41–50).** Uso de `if`, `elif` y `else` para comprobar números, ficheros, permisos, parámetros y usuarios, asignar calificaciones y comparar cadenas.
- **Condicionales y selección con `case` (51–60).** Comprobación de permisos de root, día de la semana, vocales y consonantes, opciones de línea de comandos, estado de servicios con `systemctl`, años bisiestos, extensiones de fichero, rangos de edad, conectividad con `ping` y una minicalculadora.
- **Bucles `for`, `while` y `until` (61–70).** Series de números, tablas de multiplicar, saludos, tamaños de ficheros, cuenta atrás, lectura línea a línea, sumas acumuladas, intentos de contraseña, menú repetitivo y comprobación de rutas pasadas como argumentos.
- **Bucles aplicados (71–80).** Juego de adivinanzas con `RANDOM`, creación y renombrado de ficheros en lote, tablas con bucles anidados, sumas con `continue` y `break`, lectura de `/etc/passwd`, factorial, registro de carga con `uptime` y pirámide de asteriscos.

---

## 💖 Cómo ejecutar los scripts

1. **Clona el repositorio** en tu equipo:

   ```bash
   git clone https://github.com/norahnordlander/addscripts.git
   ```

2. **Accede a la carpeta** de los scripts:

   ```bash
   cd addscripts/bash
   ```

3. **Da permisos de ejecución** si es necesario:

   ```bash
   chmod +x ej*.sh
   ```

4. **Ejecuta un script.** Algunos piden datos por teclado y otros reciben argumentos:

   ```bash
   ./ej001.sh
   ./ej052.sh
   ./ej066.sh fichero.txt
   ```

---

<div align="center">
  <p>Hecho con 🩷 y mucha dedicación.</p>
</div>
