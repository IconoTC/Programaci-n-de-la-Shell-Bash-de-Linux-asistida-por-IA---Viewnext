#!/bin/bash
es_fichero() {
    [[ -f $1 ]]
}
nombre_corto() {
    echo "${1##*/}"
}

if es_fichero "$1"; then
    echo "Es un fichero"
fi
corto=$(nombre_corto "$1")
echo "$corto"
