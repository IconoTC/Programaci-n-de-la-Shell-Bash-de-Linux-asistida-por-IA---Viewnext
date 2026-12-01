#!/bin/bash
# Muestra la primera cuenta de /etc/passwd en columnas
linea=$(head -n 1 /etc/passwd)
IFS=: read -r usuario _ uid _ _ _ shell <<< "$linea"
printf '%-10s %5s %s\n' Usuario UID Shell
printf '%-10s %5d %s\n' "$usuario" "$uid" "$shell"
