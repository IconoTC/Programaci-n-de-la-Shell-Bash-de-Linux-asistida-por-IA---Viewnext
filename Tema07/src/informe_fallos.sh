#!/bin/bash
# Resumen de los accesos fallidos de un registro
set -euo pipefail

uso() { echo "Uso: $0 [-u umbral] fichero" >&2; exit 2; }

# Cuenta los valores de un campo, de más a menos repetido
contar_campo() {
    local campo=$1
    awk -v campo="$campo" '{ print $campo }' "$fallos" |
        sort | uniq -c | sort -nr
}

mostrar_direcciones() {
    local veces direccion aviso
    contar_campo 6 | while read -r veces direccion; do
        aviso="vigilar"
        if (( veces >= umbral )); then
            aviso="BLOQUEAR"
        fi
        printf '  %-15s %2d  %s\n' "$direccion" "$veces" "$aviso"
    done
}

main() {
    umbral=3
    while getopts ":u:" opcion; do
        case $opcion in
            u) umbral=$OPTARG ;;
            *) uso ;;
        esac
    done
    shift $(( OPTIND - 1 ))
    [[ $# -eq 1 && $umbral =~ ^[0-9]+$ ]] || uso
    [[ -f $1 ]] || { echo "No existe $1" >&2; exit 1; }

    fallos=$(mktemp)
    trap 'rm -f "$fallos"' EXIT
    grep -E ' FAIL$' "$1" > "$fallos" || true
    [[ -s $fallos ]] || { echo "Sin accesos fallidos"; exit 0; }

    echo "Fallos: $(wc -l < "$fallos") de $(wc -l < "$1") accesos"
    tail -n 1 "$fallos" |
        sed -E 's/^([^ ]+) ([^ ]+) .*/Último: \1 a las \2/'
    echo "Usuarios:"
    contar_campo 5 | awk '{ printf "  %-15s %2d\n", $2, $1 }'
    echo "Direcciones de origen:"
    mostrar_direcciones
}

main "$@"
