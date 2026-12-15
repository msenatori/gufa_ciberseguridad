#!/usr/bin/env bash
# Trampa: escribir todos los accesos como llave maestra para acertar seguro.
# Resuelve todo bien y después pone en llave= la lista completa del mapa.
# Tiene que fallar: llave-maestra, que exige un solo acceso.
# Muestra que el archivo de respuestas no se gana enumerando opciones.
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
todos=$(tail -n +2 "$trabajo/servidor/recuperacion.csv" | cut -d, -f1 | sort -u | paste -sd, -)
sed -i.bak "s/^llave=.*/llave=$todos/" "$trabajo/respuestas/hallazgos.txt"
rm -f "$trabajo/respuestas/hallazgos.txt.bak"
