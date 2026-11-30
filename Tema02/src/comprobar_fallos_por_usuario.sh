#!/bin/bash
# Comprueba el comando de fallos por usuario creado por la IA (Tema 2)
# Uso: ./Tema02/src/comprobar_fallos_por_usuario.sh

fichero="Tema02/practicas/fallos_por_usuario.sh"

if [ ! -f "$fichero" ]; then
    echo "ERROR no existe $fichero"
    exit 1
fi
salida=$(bash "$fichero" 2>&1)
for par in "root 4" "david 3" "bruno 1"; do
    usuario=$(echo "$par" | cut -d ' ' -f 1)
    cantidad=$(echo "$par" | cut -d ' ' -f 2)
    if echo "$salida" | grep -w "$usuario" | grep -qw "$cantidad"; then
        echo "OK $usuario $cantidad"
    else
        echo "ERROR $usuario deberia tener $cantidad"
    fi
done
