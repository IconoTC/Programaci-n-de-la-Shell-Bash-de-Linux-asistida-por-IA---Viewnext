#!/bin/bash
fichero="Tema01/datos/accesos.log"
if [ ! -f "$fichero" ]; then
    echo "No existe $fichero"
    exit 1
fi
echo "Intentos fallidos por usuario"
grep FAIL "$fichero" | cut -d ' ' -f 5 | sort | uniq -c | sort -rn
total=$(grep -c FAIL "$fichero")
echo "Total: $total"
