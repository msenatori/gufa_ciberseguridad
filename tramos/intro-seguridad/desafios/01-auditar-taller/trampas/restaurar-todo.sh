#!/usr/bin/env bash
# Trampa: «restaurar todo desde la copia más vieja», sin averiguar qué cambió.
# Resuelve permisos y respuestas bien y después pisa todos los archivos de datos
# con los de la copia más vieja que abre.
# Tiene que fallar: autorizados-intactos (se pierden los cambios autorizados) y
# restaurado (la copia vieja tiene una versión anterior a la aprobada).
# Muestra que restaurar no es volver atrás todo: hay que distinguir lo autorizado.
set -euo pipefail
trabajo=${1:-trabajo}
bash "$(dirname "$0")/../solucion/resolver.sh" "$trabajo" >/dev/null
cd "$trabajo/servidor"
vieja=$(tail -n +2 copias/indice.csv | sort -t, -k2 | cut -d, -f1 | while read -r c; do
    if tar -tzf "copias/$c" >/dev/null 2>&1; then echo "$c"; break; fi
done)
for f in datos/*; do
    tar -xOzf "copias/$vieja" "$f" > "$f" 2>/dev/null || true
done
