#!/bin/bash
directorio=/var/log
echo "Inicio"
set -x
copia=${directorio}/auth.log.2.gz
nombre=${copia##*/}
set +x
echo "Fin"
