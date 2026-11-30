#!/bin/bash
# Comprueba un script comentado por la IA (Tema 2)
# Uso: ./Tema02/src/comprobar_comentarios.sh original.sh comentado.sh

original="$1"
comentado="$2"

if [ ! -f "$original" ] || [ ! -f "$comentado" ]; then
    echo "ERROR faltan ficheros. Uso: comprobar_comentarios.sh original comentado"
    exit 1
fi

# Código del script: sin comentarios, sin comentarios al final de línea
# y sin líneas en blanco
codigo() {
    grep -v '^[[:space:]]*#' "$1" \
        | sed -E 's/[[:space:]]+#.*$//; s/[[:space:]]+$//' \
        | grep -v '^[[:space:]]*$'
}

if diff <(codigo "$original") <(codigo "$comentado") > /tmp/dif_comentarios.txt; then
    echo "OK el codigo no ha cambiado"
else
    echo "ERROR el modelo ha modificado el codigo"
    head -n 6 /tmp/dif_comentarios.txt
fi

# Cabecera: al menos un comentario antes de la primera línea de código
primera=$(grep -n -v -e '^#!' -e '^[[:space:]]*#' -e '^[[:space:]]*$' "$comentado" \
    | head -n 1 | cut -d ':' -f 1)
cabecera=$(head -n "$((primera - 1))" "$comentado" | grep -c '^[[:space:]]*# ')
total=$(grep -c '^[[:space:]]*# ' "$comentado")
if [ "$cabecera" -ge 1 ] && [ "$total" -ge 3 ]; then
    echo "OK tiene cabecera y comentarios"
else
    echo "ERROR falta la cabecera o hay menos de tres comentarios"
fi

if [ "$(bash "$original" 2>&1)" = "$(bash "$comentado" 2>&1)" ]; then
    echo "OK el resultado es el mismo"
else
    echo "ERROR el resultado es distinto"
fi
