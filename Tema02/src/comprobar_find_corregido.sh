#!/bin/bash
# Comprueba el comando find corregido por la IA (Tema 2)
# Uso: ./Tema02/src/comprobar_find_corregido.sh

fichero="Tema02/practicas/find_corregido.sh"
esperado="./copias.txt ./notas.txt"

if [ ! -f "$fichero" ]; then
    echo "ERROR no existe $fichero"
    exit 1
fi
obtenido=$(cd Tema01/datos && bash "../../$fichero" 2>&1 | sort | tr '\n' ' ')
if [ "$obtenido" = "$esperado " ]; then
    echo "OK find lista los dos ficheros .txt"
else
    echo "ERROR resultado obtenido: $obtenido"
fi
