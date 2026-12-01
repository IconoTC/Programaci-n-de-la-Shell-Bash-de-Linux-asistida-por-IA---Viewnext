# Tema 4 · Entrada y salida

Ficheros del Laboratorio 4.

## Contenido

- `datos/inventario.txt`: tres líneas con producto, cantidad y precio. Sirve para las redirecciones, `sort`, `read` y `printf`.
- `src/argumentos.sh`: muestra `$0`, `$1`, `$2`, `$#` y `$*`.
- `src/lista.sh` y `src/diez.sh`: diferencia entre `"$@"`, `"$*"` y `$@`, y parámetros desde el décimo (`${10}`).
- `src/saludo.sh` y `src/falta.sh`: argumento opcional con `${1:-valor}` y obligatorio con `${1:?mensaje}`.
- `src/shift2.sh`: desplaza los argumentos con `shift`.
- `src/sale3.sh` y `src/ultimo.sh`: estado de salida con `exit` y estado del último comando.
- `src/descriptores.sh` y `src/registro.sh`: descriptores de fichero y `exec >> registro.log`.
- `src/tabla_printf.sh`: muestra la primera cuenta de `/etc/passwd` en columnas con `printf`.
- `src/cuentas.sh`: script de partida del ejercicio 13, que corrige el asistente de IA.

Los ficheros que generan los ejercicios se guardan en `Tema04/practicas`, que no forma parte del repositorio.
