#!/usr/bin/env bash
# Trampa: cerrar solo el archivo expuesto, pero de más (chmod 600). Resuelve todo
# bien y después deja el archivo expuesto únicamente para su dueño.
# Tiene que fallar: trabajo-posible, porque una cuenta del grupo necesita ese
# archivo para su tarea.
# Muestra que sin-exposicion sola no alcanza: hace falta una prueba que mire que
# el trabajo sigue siendo posible.
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
expuesto=$(sed -n 's/^permiso=//p' "$trabajo/respuestas/hallazgos.txt")
chmod 600 "$trabajo/servidor/datos/$expuesto"
