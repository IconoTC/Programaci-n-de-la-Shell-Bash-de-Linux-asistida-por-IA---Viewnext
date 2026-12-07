#!/bin/bash
# Comprueba el módulo servicios.sh
source "$(dirname "$0")/comprobar.lib"
preparar_modulo servicios.sh revisar_servicios

llamar "$datos_tema/servicios.txt"
comparar "servicios.txt" "nginx: failed
mariadb: inactive
Servicios no activos: 2" 1

printf '%s\n' 'sshd active' 'cron active' > "$trabajo/activos.txt"
llamar "$trabajo/activos.txt"
comparar "todos activos" "Servicios no activos: 0" 0
terminar
