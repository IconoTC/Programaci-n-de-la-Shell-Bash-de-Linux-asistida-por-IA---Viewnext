#!/bin/bash
# Comprueba el módulo fallos.sh
source "$(dirname "$0")/comprobar.lib"
preparar_modulo fallos.sh listar_fallos

llamar "$datos_globales/accesos.log" 2026-11-03
comparar "fallos del 2026-11-03" "09:14:33 web01 root 203.0.113.9
11:02:55 app01 david 10.0.0.15
Fallos del 2026-11-03: 2" 0

llamar "$datos_globales/accesos.log" 2026-11-02
esperado=$(awk '$1 == "2026-11-02" && $7 == "FAIL" { print $2, $3, $5, $6 }' \
    "$datos_globales/accesos.log")
comparar "fallos del 2026-11-02" "$esperado
Fallos del 2026-11-02: 6" 0

llamar "$datos_globales/accesos.log" 2026-12-31
comparar "fecha sin fallos" "Fallos del 2026-12-31: 0" 0
terminar
