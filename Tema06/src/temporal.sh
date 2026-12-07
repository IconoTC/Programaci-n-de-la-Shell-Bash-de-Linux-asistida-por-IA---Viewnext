#!/bin/bash
temporal=$(mktemp)
trap 'rm -f "$temporal"; echo "Borrado $temporal"' EXIT

echo "Fichero: $temporal"
grep FAIL ../../datos_globales/accesos.log > "$temporal"
wc -l < "$temporal"
