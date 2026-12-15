#!/bin/sh
set -eu
lab=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
reject() {
    if sh "$lab/$1.sh" >/dev/null 2>&1; then
        echo "Se aceptó un caso inválido: $2" >&2
        exit 1
    fi
}
ln -s . trabajo
reject preparar enlace
unlink trabajo
sh "$lab/preparar.sh"
reject check vacio
reject preparar sobrescritura
python3 -I "$lab/contrastar.py" > trabajo/respuestas.txt
sh "$lab/check.sh"
cp trabajo/respuestas.txt primera
printf '\n  \n' >> trabajo/respuestas.txt
sh "$lab/check.sh"
sed 's/LUNA/RAMA/' primera > trabajo/respuestas.txt
reject check marca
sed 's/inverso/directo/' primera > trabajo/respuestas.txt
reject check modo
sed 's/ si / no /' primera > trabajo/respuestas.txt
reject check literal
cp primera trabajo/respuestas.txt
echo x >> trabajo/mesa.txt
reject check alteracion
mkdir ronda
cd ronda
sh "$lab/preparar.sh"
cp ../primera trabajo/respuestas.txt
reject check anterior
python3 -I "$lab/contrastar.py" > trabajo/respuestas.txt
sh "$lab/check.sh"
