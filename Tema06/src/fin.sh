#!/bin/bash
trap 'echo "Fin"' EXIT
trap 'echo "Fallo en la línea $LINENO" >&2' ERR
echo "Empezamos"
cat datos.txt
echo "Seguimos"
