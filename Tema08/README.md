# Tema 8 · Técnicas de IA y proyecto final

Ficheros del Tema 8 y del Laboratorio 8.

## Contenido

- `datos/discos.txt`: salida de `df -P` de ejemplo.
- `datos/servicios.txt`: lista de servicios con su estado.
- `datos/servicios_roto.sh`: versión de `revisar_servicios` con un error de sintaxis, para el ejercicio de depuración.
- `datos/prompt_*.txt`: prompts de los ejercicios de IA (`estados`, `cuentas`, `fallos`, `discos`, `servicios`, `guardar` y `depurar`).
- `src/informe.sh`: informe de administración que carga los módulos que existan.
- `src/comprobar_*.sh`: comprobadores de cada módulo que genera el alumno.
- `src/comprobar.lib`: funciones comunes de los comprobadores. Se carga con `source`.

Los ficheros de datos `accesos.log` y `usuarios.txt` son comunes y
están en `datos_globales`, en la raíz del repositorio.

Los ficheros que generan los ejercicios se guardan en `Tema08/practicas`, que no forma parte del repositorio.
