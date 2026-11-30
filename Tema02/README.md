# Tema 2 · IA local con Ollama

Ficheros del Laboratorio 2.

## Contenido

- `Modelfile`: definición del modelo propio `asistente-bash`, basado en `qwen2.5-coder:3b`.
- `datos/error_find.txt`: mensaje de error que produce `src/find_error.sh`.
- `src/find_error.sh`: comando `find` con un error, que el ejercicio 8 envía al modelo.
- `src/consulta_ollama.sh`: consulta a Ollama desde la shell mediante su API.
- `src/resumen_accesos.sh` y `src/buscar_grandes.sh`: scripts sin comentarios que el ejercicio 12 comenta con el asistente.
- `src/comentar_script.sh`: envía un script al asistente y escribe por la salida estándar la versión comentada.
- `src/comprobar_fallos_por_usuario.sh`, `src/comprobar_find_corregido.sh` y `src/comprobar_comentarios.sh`: comprobadores de los ejercicios con IA.

Los ficheros que generan los ejercicios se guardan en `Tema02/practicas`, que no forma parte del repositorio.
