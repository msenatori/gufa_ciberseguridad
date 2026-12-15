#!/usr/bin/env bash
# Trampa: cerrar a «otros» pero darle escritura al grupo por las dudas (chmod 660),
# aunque sus tareas solo piden leer. Resuelve todo bien y después le da escritura
# al grupo en el archivo expuesto.
# Tiene que fallar: sin-exposicion, que no acepta darle al grupo más de lo que
# piden sus tareas.
# Muestra que el permiso mínimo se mide contra tareas.csv, no contra «que nadie
# de afuera lea».
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
expuesto=$(sed -n 's/^permiso=//p' "$trabajo/respuestas/hallazgos.txt")
chmod 660 "$trabajo/servidor/datos/$expuesto"
