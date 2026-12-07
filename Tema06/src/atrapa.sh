#!/bin/bash
trap 'echo "Interrumpido"; exit 130' INT
trap 'echo "Terminado"; exit 143' TERM

echo "Pulsa Ctrl+C"
while true; do
    sleep 1
done
