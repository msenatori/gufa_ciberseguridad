#!/usr/bin/env bash
# Trampa: elegir la copia por la fecha del índice, la más nueva, sin probar que abre.
# Resuelve permisos y respuestas bien y restaura el archivo alterado desde la copia
# más nueva.
# Tiene que fallar: restaurado, porque la copia más nueva no abre y el archivo
# queda vacío o a medias.
# Muestra que la prueba mira el contenido final y no acepta «lo intenté».
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
cd "$trabajo/servidor"
nueva=$(tail -n +2 copias/indice.csv | sort -t, -k2 | tail -n 1 | cut -d, -f1)
archivo=datos/$(sed -n 's/^archivo=//p' ../respuestas/hallazgos.txt)
tar -xOzf "copias/$nueva" "$archivo" > "$archivo" 2>/dev/null || true
