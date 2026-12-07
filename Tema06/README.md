# Tema 6 · Funciones y scripts robustos

Ficheros del Tema 6 y del Laboratorio 6.

## Contenido

- `datos/prompt_extraer.txt`: prompt del ejercicio de IA, que describe `extraer_fallos.sh` por pasos.
- `src/saludar.sh`, `src/resumen.sh`, `src/resultado.sh` y `src/locales.sh`: definición y llamada de funciones, argumentos, resultado y variables locales.
- `src/utiles.sh` y `src/calcula.sh`: biblioteca de funciones cargada con `source`. `utiles.sh` no se ejecuta directamente.
- `src/principal.sh`: estructura con una función `main`.
- `src/leer.sh`, `src/opciones.sh` y `src/silencioso.sh`: lectura de opciones con `getopts`.
- `src/atrapa.sh` y `src/fin.sh`: `trap` con señales, `EXIT` y `ERR`.
- `src/informe.sh`: ejemplo integrado de `getopts` con funciones, `main` y variables `local`.
- `src/temporal.sh`: fichero temporal con `mktemp` y `trap EXIT`.
- `src/extraer_fallos.sh`: script robusto completo con `set -euo pipefail`, `getopts`, `mktemp` y `trap`.

Los ficheros de datos `accesos.log`, `sin_fallos.log` y `usuarios.txt` son comunes y
están en `datos_globales`, en la raíz del repositorio.

Los ficheros que generan los ejercicios se guardan en `Tema06/practicas`, que no forma parte del repositorio.
