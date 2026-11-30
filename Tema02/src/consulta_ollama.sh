#!/bin/bash
# Consulta a Ollama desde la shell mediante su API (Tema 2)
# Uso: ./Tema02/src/consulta_ollama.sh "texto del prompt"

modelo="asistente-bash"
prompt="$1"

jq -n --arg modelo "$modelo" --arg prompt "$prompt" \
    '{model: $modelo, prompt: $prompt, stream: false}' \
    | curl -sS http://127.0.0.1:11434/api/generate -d @- \
    | jq -r '.response,
        "\n\(.eval_count) tokens en \((.eval_duration / 1e8 | round) / 10) s"'
