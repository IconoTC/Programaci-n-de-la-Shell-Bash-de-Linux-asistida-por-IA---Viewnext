#!/bin/bash
# informe.sh: informe de administración construido por módulos
# Uso: informe.sh [-f fecha] [-u umbral] [-o informe]
set -euo pipefail

directorio_src=$(dirname "$0")
datos_globales="$directorio_src/../../datos_globales"
datos_tema="$directorio_src/../datos"
directorio_modulos="$directorio_src/../practicas"

uso() {
    echo "Uso: $0 [-f fecha] [-u umbral] [-o informe]" >&2
    exit 2
}

# Carga con source los módulos que existan
cargar_modulos() {
    local modulo
    for modulo in cuentas fallos estados discos servicios guardar; do
        if [[ -f $directorio_modulos/$modulo.sh ]]; then
            # shellcheck source=/dev/null
            source "$directorio_modulos/$modulo.sh"
        else
            echo "Falta el módulo $modulo.sh" >&2
        fi
    done
}

# Escribe el título y llama a la función de la sección, si está cargada
mostrar_seccion() {
    local titulo=$1 funcion=$2
    shift 2
    echo
    echo "== $titulo =="
    if declare -F "$funcion" > /dev/null; then
        "$funcion" "$@" || true
    else
        echo "(función $funcion no cargada)"
    fi
}

generar_informe() {
    local fecha=$1 umbral=$2
    mostrar_seccion "Cuentas" resumir_cuentas "$datos_globales/usuarios.txt"
    mostrar_seccion "Accesos fallidos" listar_fallos \
        "$datos_globales/accesos.log" "$fecha"
    mostrar_seccion "Accesos por estado" contar_por_estado \
        "$datos_globales/accesos.log"
    mostrar_seccion "Discos" revisar_discos "$datos_tema/discos.txt" "$umbral"
    mostrar_seccion "Servicios" revisar_servicios "$datos_tema/servicios.txt"
}

main() {
    local fecha=2026-11-02 umbral=80 informe="" opcion
    while getopts ":f:u:o:" opcion; do
        case $opcion in
            f) fecha=$OPTARG ;;
            u) umbral=$OPTARG ;;
            o) informe=$OPTARG ;;
            *) uso ;;
        esac
    done
    shift $(( OPTIND - 1 ))
    [[ $# -eq 0 && $umbral =~ ^[0-9]+$ ]] || uso

    cargar_modulos
    if [[ -z $informe ]]; then
        generar_informe "$fecha" "$umbral"
    elif declare -F guardar_informe > /dev/null; then
        generar_informe "$fecha" "$umbral" | guardar_informe "$informe"
    else
        echo "La opción -o necesita el módulo guardar.sh" >&2
        exit 1
    fi
}

main "$@"
