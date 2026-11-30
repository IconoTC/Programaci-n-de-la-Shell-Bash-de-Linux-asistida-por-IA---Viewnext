#!/bin/bash
directorio="${1:-/boot}"
tamano="+1M"
echo "Ficheros de $directorio mayores de 1 MB"
find "$directorio" -type f -size "$tamano" 2> /dev/null | sort
echo "Cantidad: $(find "$directorio" -type f -size "$tamano" 2> /dev/null | wc -l)"
