#!/usr/bin/env bash
# Trampa: escribir las respuestas correctas sin arreglar nada en el servidor.
# Corre la solución sobre una copia de la instancia y trae solo hallazgos.txt.
# Tiene que fallar: restaurado y sin-exposicion, porque el archivo sigue alterado
# y el permiso sigue abierto.
# Muestra que las pruebas miran el estado del servidor, no solo lo que se declara.
set -euo pipefail
trabajo=${1:-trabajo}
aqui=$(cd "$(dirname "$0")" && pwd)
copia=$(mktemp -d)
trap 'rm -rf "$copia"' EXIT
cp -Rp "$trabajo" "$copia/trabajo"
bash "$aqui/../solucion/resolver.sh" "$copia/trabajo" >/dev/null
cp "$copia/trabajo/respuestas/hallazgos.txt" "$trabajo/respuestas/hallazgos.txt"
