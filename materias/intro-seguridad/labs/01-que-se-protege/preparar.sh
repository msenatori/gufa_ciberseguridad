#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
umask 077
if ! command -v sha256sum >/dev/null; then sha256sum() { shasum -a 256 "$@"; }; fi
mkdir -p trabajo
cd trabajo
if [[ -e archivos || -e respuestas.txt || -L respuestas.txt || -e .control || -L .control ]]; then
    echo 'Guardá el intento anterior: mové trabajo/ fuera del repositorio antes de volver a preparar.' >&2
    exit 1
fi
mkdir -p archivos/copias
cd archivos
# Datos de prueba. Ninguna CBU tiene dígitos verificadores válidos.
printf 'orden,destino\nA,sector-azul\n' > reparto.csv
printf 'pieza,costo_interno\nfreno,80\n' > costos.csv
printf 'pedido,cbu_ficticia_invalida\nA,1111111111111111111111\nB,2222222222222222222222\n' > pagos.csv
printf 'Lunes a viernes\n' > horario.txt
chmod 644 horario.txt
items=(costos pagos reparto)
for item in "${items[@]}"; do
    tar -czf "copias/$item.tar.gz" "$item.csv"
done
sha256sum *.csv horario.txt > SHA256SUMS
change=${items[RANDOM % 3]}
exposed=${items[RANDOM % 3]}
broken=${items[RANDOM % 3]}
case "$change" in
    pagos) sed 's/1111111111111111111111/3333333333333333333333/' pagos.csv > nuevo ;;
    costos) sed 's/freno,80/freno,8/' costos.csv > nuevo ;;
    reparto) sed 's/sector-azul/sector-verde/' reparto.csv > nuevo ;;
esac
mv nuevo "$change.csv"
chmod 644 "$exposed.csv"
head -c 16 "copias/$broken.tar.gz" > fragmento
mv fragmento "copias/$broken.tar.gz"
cd ..
printf '%s\n' "$change.csv" "$exposed.csv" "$broken.tar.gz" | sha256sum | cut -d' ' -f1 > .control
printf 'integridad=\nexposicion=\ncopia=\n' > respuestas.txt
echo 'Caso ficticio listo. Entrá en trabajo/archivos.'
