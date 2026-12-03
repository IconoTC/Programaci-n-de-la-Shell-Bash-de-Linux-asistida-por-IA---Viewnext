#!/bin/bash
# Copia dos lineas de un fichero a otro con descriptores
echo "Esta es la primera linea." > entrada.txt
echo "Esta es la segunda linea." >> entrada.txt
exec 3< entrada.txt
exec 4> salida.txt
read -r -u 3 linea1
read -r -u 3 linea2
echo "$linea1" >&4
echo "$linea2" >&4
exec 3<&-
exec 4>&-
cat salida.txt
