#!/bin/bash
# Comprueba el módulo guardar.sh
source "$(dirname "$0")/comprobar.lib"
preparar_modulo guardar.sh guardar_informe
mkdir "$trabajo/temporales"

# guardar entrada destino: llama a la función con los temporales vigilados
guardar() {
    salida=$(cd "$trabajo" && printf '%s\n' "$1" |
        TMPDIR="$trabajo/temporales" timeout 10 bash -c \
            'set -euo pipefail; source "$1"; guardar_informe "$2"' \
            _ "$modulo" "$2" 2> "$trabajo/errores.txt")
    estado=$?
}

sin_temporales() {
    if [[ -z $(ls -A "$trabajo/temporales") ]]; then
        correcto "$1: no quedan ficheros temporales"
    else
        incorrecto "$1: queda un fichero temporal sin borrar"
        rm -f "$trabajo"/temporales/*
    fi
}

guardar $'linea uno\n  linea dos' "$trabajo/informe.txt"
comparar "mensaje final" "Informe guardado en $trabajo/informe.txt" 0
esperado="Informe de administración - $(date +%F)
linea uno
  linea dos"
if [[ -f $trabajo/informe.txt && $(cat "$trabajo/informe.txt") == "$esperado" ]]
then
    correcto "el informe tiene la cabecera y el texto recibido"
else
    incorrecto "el contenido del informe no es el esperado"
fi
sin_temporales "informe guardado"

guardar "texto" "$trabajo/no_existe/informe.txt"
if (( estado != 0 )); then
    correcto "destino imposible: termina con error"
else
    incorrecto "destino imposible: debería terminar con error"
fi
sin_temporales "destino imposible"

if grep -qE '(^|[^[:alnum:]_])mktemp' "$modulo" &&
    grep -qE '^[[:space:]]*trap .*EXIT' "$modulo"; then
    correcto "usa mktemp y trap EXIT"
else
    incorrecto "debe usar mktemp y trap EXIT"
fi
terminar
