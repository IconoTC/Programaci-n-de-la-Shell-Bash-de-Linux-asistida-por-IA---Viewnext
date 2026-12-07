#!/bin/bash
ambito="global"

cambia() {
    local ambito="local"
    creada="nueva"
    echo "dentro: $ambito"
}

cambia
echo "fuera: $ambito"
echo "creada: $creada"
