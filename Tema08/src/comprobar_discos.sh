#!/bin/bash
# Comprueba el módulo discos.sh
source "$(dirname "$0")/comprobar.lib"
preparar_modulo discos.sh revisar_discos

llamar "$datos_tema/discos.txt" 80
comparar "umbral 80" "/ 66% OK
/boot/efi 12% OK
/var 96% ALERTA
/home 48% OK
/srv 86% ALERTA
/dev/shm 0% OK
Sistemas en alerta: 2" 0

llamar "$datos_tema/discos.txt" 96
comparar "umbral igual al uso" "/ 66% OK
/boot/efi 12% OK
/var 96% ALERTA
/home 48% OK
/srv 86% OK
/dev/shm 0% OK
Sistemas en alerta: 1" 0

llamar "$datos_tema/discos.txt" 100
comparar "ningún sistema en alerta" "/ 66% OK
/boot/efi 12% OK
/var 96% OK
/home 48% OK
/srv 86% OK
/dev/shm 0% OK
Sistemas en alerta: 0" 0

llamar "$datos_tema/discos.txt" 9
comparar "umbral de una cifra" "/ 66% ALERTA
/boot/efi 12% ALERTA
/var 96% ALERTA
/home 48% ALERTA
/srv 86% ALERTA
/dev/shm 0% OK
Sistemas en alerta: 5" 0
terminar
