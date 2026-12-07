#!/bin/bash
# Comprueba el módulo estados.sh
source "$(dirname "$0")/comprobar.lib"
preparar_modulo estados.sh contar_por_estado

llamar "$datos_globales/accesos.log"
comparar "accesos.log" "32 OK
8 FAIL" 0

printf '%s\n' '2026-11-05 10:00:00 web01 sshd eva 10.0.0.7 FAIL' \
    '2026-11-05 10:01:00 web01 sshd eva 10.0.0.7 FAIL' \
    '2026-11-05 10:02:00 web01 sshd eva 10.0.0.7 OK' > "$trabajo/pocos.log"
llamar "$trabajo/pocos.log"
comparar "registro pequeño" "2 FAIL
1 OK" 0
terminar
