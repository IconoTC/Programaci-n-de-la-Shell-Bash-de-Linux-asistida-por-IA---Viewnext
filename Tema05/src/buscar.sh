#!/bin/bash
if grep -q "$1" ../datos/usuarios.txt; then
    echo "Existe una cuenta con $1"
else
    echo "No hay ninguna cuenta con $1"
fi
