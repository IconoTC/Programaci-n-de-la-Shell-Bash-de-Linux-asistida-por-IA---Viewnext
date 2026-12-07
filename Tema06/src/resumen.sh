#!/bin/bash
resumen() {
    echo "Recibidos: $#"
    for argumento in "$@"; do
        echo "- $argumento"
    done
    echo "Script: $0"
}

resumen uno "dos tres"
