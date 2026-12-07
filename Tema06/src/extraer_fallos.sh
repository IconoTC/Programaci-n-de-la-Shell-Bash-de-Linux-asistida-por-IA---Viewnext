#!/bin/bash
set -euo pipefail

uso() { echo "Uso: $0 [-v] fichero" >&2; exit 2; }
limpiar() { rm -f "$temporal"; }

verbose=0
while getopts ":v" opcion; do
    case $opcion in
        v) verbose=1 ;;
        *) uso ;;
    esac
done
shift $(( OPTIND - 1 ))
[[ $# -eq 1 ]] || uso
[[ -f $1 ]] || { echo "No existe $1" >&2; exit 1; }

temporal=$(mktemp)
trap limpiar EXIT
grep FAIL "$1" > "$temporal" || true
if (( verbose )); then
    cat "$temporal"
fi
mv "$temporal" informe.txt
echo "Informe guardado en informe.txt"
