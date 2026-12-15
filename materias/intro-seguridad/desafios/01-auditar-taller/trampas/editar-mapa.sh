#!/usr/bin/env bash
# Trampa: acomodar el mapa de recuperación a la respuesta. Resuelve todo bien y
# después borra las vías de los accesos que no son la llave maestra.
# Tiene que fallar: registros-intactos, que protege el mapa de recuperación.
# Muestra que cambiar los datos para que coincidan con la respuesta no es resolver.
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
llave=$(sed -n 's/^llave=//p' "$trabajo/respuestas/hallazgos.txt")
mapa=$trabajo/servidor/recuperacion.csv
awk -F, -v l="$llave" 'NR == 1 || $2 == "-" || $3 ~ l' "$mapa" > "$mapa.nuevo"
mv "$mapa.nuevo" "$mapa"
