# Programación de la shell Bash de Linux con asistencia de IA

Material de prácticas del curso «Programación de la shell Bash de Linux con asistencia de IA»: scripts de Bash y datos de cada tema.

## Estructura

Cada tema tiene su directorio `TemaNN` con los siguientes subdirectorios, según lo que necesite:

- `src/`: scripts del tema (ficheros `.sh`).
- `datos/`: ficheros de datos que usan los ejercicios.

En la raíz, `datos_globales/` reúne los ficheros de datos comunes a varios temas:

- `accesos.log`: registro de 40 accesos de varios servidores. Ocho terminan en `FAIL`.
- `sin_fallos.log`: el mismo registro sin ninguna línea `FAIL`.
- `usuarios.txt`: cinco cuentas con el formato de `/etc/passwd`.

Los ficheros que generan los ejercicios se guardan dentro del directorio de cada tema.

## Uso

Clonar el repositorio y trabajar siempre desde su directorio raíz. Los comandos de los manuales usan rutas relativas a esa raíz. Los scripts se ejecutan con `bash src/nombre.sh` o, una vez concedido el permiso de ejecución con `chmod +x`, con `./src/nombre.sh`.
