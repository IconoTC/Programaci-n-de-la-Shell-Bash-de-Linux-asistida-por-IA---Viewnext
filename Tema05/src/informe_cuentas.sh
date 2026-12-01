#!/bin/bash
# informe_cuentas.sh: resumen de las cuentas de un fichero tipo /etc/passwd
# Uso: ./informe_cuentas.sh [-v] [fichero]

# 1) Argumentos: -v opcional (modo detallado) y fichero opcional
verboso=0
if [[ $1 == "-v" ]]; then
    verboso=1
    shift
fi
fichero=${1:-../datos/cuentas.txt}

# 2) Validaciones: cada error va a la salida de errores, con su estado
if [[ ! -f $fichero ]]; then
    echo "Error: no existe $fichero" >&2
    exit 1
elif [[ ! -r $fichero ]]; then
    echo "Error: no se puede leer $fichero" >&2
    exit 2
fi

# 3) Variables de trabajo: contador, array indexado y array asociativo
sistema=0
normales=()
declare -A shells

# 4) Lectura del fichero, una cuenta por vuelta
while IFS=: read -r usuario _ uid _ _ _ shell; do
    # Se ignoran las líneas vacías y los comentarios
    [[ -z $usuario || $usuario == \#* ]] && continue

    # Clasificación por UID
    if (( uid < 1000 )); then
        (( sistema++ ))
    else
        normales+=("$usuario")
    fi

    # Cuenta por shell y tipo de acceso
    (( shells[$shell]++ ))
    case $shell in
        */nologin|*/false) acceso="sin acceso" ;;
        *)                 acceso="con acceso" ;;
    esac

    # Detalle solo con -v
    if (( verboso )); then
        printf '%-10s %5d %-20s %s\n' "$usuario" "$uid" "$shell" "$acceso"
    fi
done < "$fichero"

# 5) Resumen final
echo "Fichero: $fichero"
echo "Cuentas de sistema: $sistema"
echo "Cuentas normales: ${#normales[@]} (${normales[*]})"
echo "Cuentas por shell:"
for s in "${!shells[@]}"; do
    printf '  %-20s %d\n' "$s" "${shells[$s]}"
done | sort

# 6) Estado de salida: 3 si no hay cuentas normales
if (( ${#normales[@]} == 0 )); then
    echo "Aviso: no hay cuentas normales" >&2
    exit 3
fi
