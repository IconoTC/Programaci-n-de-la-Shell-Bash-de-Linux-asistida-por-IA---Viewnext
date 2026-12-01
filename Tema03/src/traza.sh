#!/bin/bash
copia=/var/log/auth.log.2.gz
nombre=${copia##*/}
fecha=$(date +%F)
echo "Copia $nombre del $fecha"
