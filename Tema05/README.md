# Tema 5 · Estructuras de control

Ficheros del Laboratorio 5.

## Contenido

- `datos/usuarios.txt`: cinco cuentas con el formato de `/etc/passwd`. Sirve para `grep`, `while read` y el ejercicio de la IA.
- `datos/inventario.txt`: el inventario del tema anterior (producto, cantidad y precio), para `mapfile`, `read -a` y las tuberías.
- `datos/rutas.txt`: tres rutas de Windows con barras invertidas, para comparar `read` con y sin `-r`.
- `datos/cuentas.txt`: fichero de cuentas con un comentario y una línea vacía, para el ejercicio integrador.
- `src/comprobar.sh`, `src/buscar.sh`, `src/servicio.sh` y `src/tipo.sh`: `if`, `elif` y `case`.
- `src/recorre.sh`: `for` sobre los argumentos con `"$@"`.
- `src/clave.sh`: `while true` con `continue` y `break`.
- `src/menu.sh`: menú con `select` y `case`.
- `src/informe_cuentas.sh`: script integrador comentado del ejercicio 12.

Los ficheros que generan los ejercicios se guardan en `Tema05/practicas`, que no forma parte del repositorio.
