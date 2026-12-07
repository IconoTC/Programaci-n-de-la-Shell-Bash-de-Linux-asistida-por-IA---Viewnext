#!/bin/bash
while getopts ":vrn:" opcion; do
    case $opcion in
        v) echo "v" ;;
        r) echo "r" ;;
        n) echo "n=$OPTARG" ;;
        \?) echo "Opción -$OPTARG no válida" >&2
            exit 2 ;;
        :)  echo "Falta el valor de -$OPTARG" >&2
            exit 2 ;;
    esac
done
