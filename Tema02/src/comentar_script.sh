#!/bin/bash
# Añade comentarios a un script de Bash con la IA local (Tema 2)
# Uso: ./Tema02/src/comentar_script.sh script.sh > script_comentado.sh

script="$1"
prompt="Añade comentarios al siguiente script de Bash. Escribe una cabecera
con su propósito y su uso, y un comentario breve antes de cada bloque de
código. Copia el código sin cambiar ni un solo carácter. Devuelve el script
completo en un único bloque de código y no añadas ninguna explicación."
jq -n --arg prompt "$prompt" --rawfile codigo "$script" \
    '{model: "asistente-bash", prompt: ($prompt + "\n\n" + $codigo),
      stream: false}' \
    | curl -sS http://127.0.0.1:11434/api/generate -d @- \
    | jq -r '.response' \
    | awk '/^```/{n++; next} n==1'
