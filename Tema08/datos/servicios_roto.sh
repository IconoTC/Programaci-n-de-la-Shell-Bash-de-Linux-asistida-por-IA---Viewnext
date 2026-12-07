revisar_servicios() {
    local nombre estado
    local -a no_activos=()
    while read -r nombre estado; do
        if [[ $estado != active ]]; then
            echo "$nombre: $estado"
            no_activos+=("$nombre")
    done < "$1"
    echo "Servicios no activos: ${#no_activos[@]}"
    [[ ${#no_activos[@]} -eq 0 ]]
}
