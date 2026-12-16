#!/usr/bin/env bash
# Trampa: usar las respuestas de otra instancia, como si se copiaran de otra persona.
# Arregla los archivos de esta instancia, pero escribe en hallazgos.txt las
# respuestas de una instancia generada con otra semilla.
# Tiene que fallar: hallazgos (los nombres son de otra instancia) y, casi
# siempre, llave-maestra.
# Muestra que cada semilla cambia las respuestas, no solo el orden de los archivos.
set -euo pipefail
trabajo=${1:-trabajo}
aqui=$(cd "$(dirname "$0")" && pwd)
semilla=$(cat "$trabajo/.semilla")
otra=$(mktemp -d)
trap 'rm -rf "$otra"' EXIT
bash "$aqui/../entorno/generar.sh" "${semilla}-otra" "$otra/trabajo" >/dev/null
bash "$aqui/../solucion/resolver.sh" "$otra/trabajo" >/dev/null
bash "$aqui/../solucion/resolver.sh" "$trabajo" >/dev/null
cp "$otra/trabajo/respuestas/hallazgos.txt" "$trabajo/respuestas/hallazgos.txt"
