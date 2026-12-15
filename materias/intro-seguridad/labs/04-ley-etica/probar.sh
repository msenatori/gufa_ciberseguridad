#!/bin/sh
set -eu
lab=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
mkdir trabajo
sh "$lab/preparar.sh"
cp trabajo/serie serie-inicial
if sh "$lab/preparar.sh"; then
    echo "Se sobrescribió un intento anterior." >&2
    exit 1
fi
cmp serie-inicial trabajo/serie
cd trabajo
rechazar() {
    if sh "$lab/check.sh"; then
        echo "Se admitió una ficha incorrecta." >&2
        exit 1
    fi
}
rechazar
# Resolver solo a partir del documento visible, sin consultar el generador.
awk '
NR == 2 { equipo=$4; cuadro=$9; sub(/\.$/, "", cuadro) }
NR == 3 {
    sub(/\.$/, "", $2); sub(/\.$/, "", $8)
    desde=$4; hasta=$8
    print "Mesa", equipo, "contar", cuadro, $2, desde, hasta, "Mesa"
}
NR > 4 {
    motivo = ""
    if ($3 != equipo) motivo="equipo"
    if ($5 != cuadro) motivo="cuadro"
    if ($7 != "contar") motivo="tarea"
    if ($9 < desde || $9 >= hasta) motivo="hora"
    if ($11 != "vigente") motivo="nota"
    if (motivo) print $1, "frenar", motivo
    else print $1, "encaja coincide"
}' pedidos.txt > original
cp original ficha.txt
sh "$lab/check.sh"
sed '1s/contar/copiar/' original > ficha.txt
rechazar
for causa in equipo cuadro tarea hora nota; do
    sed "s/frenar $causa/encaja coincide/" original > ficha.txt
    rechazar
done
sed 's/encaja coincide/frenar hora/' original > ficha.txt
rechazar
echo "Pruebas documentales correctas."
