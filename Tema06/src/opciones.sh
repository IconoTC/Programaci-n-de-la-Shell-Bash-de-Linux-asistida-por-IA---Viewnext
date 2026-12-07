#!/bin/bash
verbose=0
reverse=0
numero=3
while getopts "vrn:" opcion; do
    case $opcion in
        v) verbose=1 ;;
        r) reverse=1 ;;
        n) numero=$OPTARG ;;
        *) exit 2 ;;
    esac
done
shift $(( OPTIND - 1 ))
echo "verbose=$verbose reverse=$reverse numero=$numero"
echo "resto: $*"
