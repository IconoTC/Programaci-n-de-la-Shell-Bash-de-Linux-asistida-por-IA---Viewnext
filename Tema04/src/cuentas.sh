#!/bin/bash
# Muestra el usuario, el UID y la shell de las dos primeras cuentas
fichero=${1:?Falta el fichero de cuentas}
linea1=$(head -n 1 "$fichero")
linea2=$(head -n 2 "$fichero" | tail -n 1)
IFS=: read -r usuario1 _ uid1 _ _ _ shell1 <<< "$linea1"
IFS=: read -r usuario2 _ uid2 _ _ _ shell2 <<< "$linea2"
echo "Cuentas de $fichero"
echo "$usuario1 $uid1 $shell1"
echo "$usuario2 $uid2 $shell2"
echo "Aviso: solo se muestran dos cuentas"
