#!/bin/bash
while true; do
    read -r -s -p "Contraseña: " clave; echo
    if [[ $clave != "bash2026" ]]; then
        echo "Incorrecta, otra vez"
        continue
    fi
    echo "Acceso concedido"
    break
done
