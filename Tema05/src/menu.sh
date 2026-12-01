#!/bin/bash
PS3="Elige una opción: "
select opcion in Listar Contar Salir; do
    case $opcion in
        Listar) cat ../datos/inventario.txt ;;
        Contar) wc -l < ../datos/inventario.txt ;;
        Salir)  break ;;
        *)      echo "Opción no válida" ;;
    esac
done
