#!/usr/bin/awk -f
BEGIN {
    FS = ":"
    printf "%-10s %6s %-18s\n", "Usuario", "UID", "Shell"
}
/bash$/ {
    printf "%-10s %6d %-18s\n", $1, $3, $7
    total++
}
END { printf "Total de usuarios: %d\n", total }
