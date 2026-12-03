#!/bin/bash
case $1 in
    *.txt|*.md)  echo "Texto" ;;
    *.sh)        echo "Script" ;;
    [0-9]*)      echo "Empieza por cifra" ;;
    ?)           echo "Un solo carácter" ;;
    *)           echo "Otro" ;;
esac
