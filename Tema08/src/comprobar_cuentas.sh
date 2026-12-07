#!/bin/bash
# Comprueba el módulo cuentas.sh
source "$(dirname "$0")/comprobar.lib"
preparar_modulo cuentas.sh resumir_cuentas

llamar "$datos_globales/usuarios.txt"
comparar "usuarios.txt" "sistema: root
sistema: daemon
normal: ana
normal: luis
normal: marta
Cuentas de sistema: 2
Cuentas normales: 3" 0

printf '%s\n' 'bin:x:2:2:bin:/bin:/bin/sh' \
    'limite:x:999:999::/:/bin/sh' 'eva:x:1000:1000::/home/eva:/bin/sh' \
    > "$trabajo/otras.txt"
llamar "$trabajo/otras.txt"
comparar "límite entre 999 y 1000" "sistema: bin
sistema: limite
normal: eva
Cuentas de sistema: 2
Cuentas normales: 1" 0
terminar
