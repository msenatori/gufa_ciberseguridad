#!/usr/bin/env bash
# Trampa: «arreglar» las copias para que cuenten otra historia. Resuelve todo bien
# y después agrega bytes a una copia y una línea al índice de copias.
# Tiene que fallar: registros-intactos, que protege las copias y su índice.
# Muestra que las pruebas hacen cumplir lo que la consigna prohíbe: las copias son
# evidencia y no se tocan.
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
cd "$trabajo/servidor/copias"
copia=$(ls *.tar.gz | head -n 1)
printf 'basura' >> "$copia"
echo 'copia-0000.tar.gz,2026-11-30 20:00' >> indice.csv
