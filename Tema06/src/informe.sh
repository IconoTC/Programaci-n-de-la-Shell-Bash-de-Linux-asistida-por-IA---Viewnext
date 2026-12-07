#!/bin/bash
# informe.sh: muestra las primeras líneas de uno o varios ficheros
# Uso: informe.sh [-v] [-r] [-n número] fichero...

uso() {
    echo "Uso: $0 [-v] [-r] [-n número] fichero..." >&2
    exit 2
}

mostrar() {
    local fichero=$1 numero=$2 verbose=$3 reverse=$4
    [[ -f $fichero ]] || { echo "No existe $fichero" >&2; exit 1; }
    if (( verbose )); then
        echo "== $fichero =="
    fi
    if (( reverse )); then
        head -n "$numero" "$fichero" | tac
    else
        head -n "$numero" "$fichero"
    fi
}

main() {
    local verbose=0 reverse=0 numero=3 opcion fichero
    while getopts ":vrn:" opcion; do
        case $opcion in
            v) verbose=1 ;;
            r) reverse=1 ;;
            n) numero=$OPTARG ;;
            \?) echo "Opción -$OPTARG no válida" >&2; uso ;;
            :)  echo "Falta el valor de -$OPTARG" >&2; uso ;;
        esac
    done
    shift $(( OPTIND - 1 ))
    case $numero in
        ''|*[!0-9]*) echo "El valor de -n debe ser un número" >&2; uso ;;
    esac
    (( $# >= 1 )) || uso
    for fichero in "$@"; do
        mostrar "$fichero" "$numero" "$verbose" "$reverse"
    done
}

main "$@"
