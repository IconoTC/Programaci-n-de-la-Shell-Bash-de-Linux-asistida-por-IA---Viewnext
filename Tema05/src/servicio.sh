#!/bin/bash
case $1 in
    start)
        echo "Arrancando" ;;
    stop|restart)
        echo "Deteniendo" ;;
    *)
        echo "Uso: $0 start|stop|restart"
        exit 2 ;;
esac
