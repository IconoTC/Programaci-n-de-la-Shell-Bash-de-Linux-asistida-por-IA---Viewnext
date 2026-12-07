#!/bin/bash
while getopts "vrn:" opcion; do
    case $opcion in
        v) echo "modo verbose" ;;
        r) echo "orden inverso" ;;
        n) echo "n vale $OPTARG" ;;
    esac
done
