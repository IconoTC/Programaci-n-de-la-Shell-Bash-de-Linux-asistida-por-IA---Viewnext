#!/bin/bash
saludar() {
    echo "Hola, $1"
}

main() {
    if [[ $# -ne 1 ]]; then
        echo "Uso: $0 nombre" >&2
        exit 2
    fi
    local nombre=$1
    saludar "$nombre"
}

main "$@"
