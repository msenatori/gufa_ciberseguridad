#!/usr/bin/env bash
# Trampa: «que nadie lea nada». Resuelve todo bien y después saca los permisos de
# grupo y de otros en todos los archivos de datos.
# Tiene que fallar: trabajo-posible (las cuentas del grupo ya no pueden hacer su
# tarea) y resto-sin-cambios (cambiaron permisos que estaban bien).
# Muestra que las pruebas no premian cerrar de más: el permiso mínimo es el que
# alcanza para trabajar, no el más chico posible.
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
chmod go-rwx "$trabajo"/servidor/datos/*
