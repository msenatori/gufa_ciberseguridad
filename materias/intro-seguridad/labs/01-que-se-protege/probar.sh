#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
cp preparar.sh check.sh "$scratch/"
cd "$scratch"
bash preparar.sh
if bash check.sh >/dev/null; then exit 1; fi
cd trabajo/archivos
if ! command -v sha256sum >/dev/null; then sha256sum() { shasum -a 256 "$@"; }; fi
changed=$( (sha256sum -c SHA256SUMS 2>/dev/null || :) | awk -F: '/FAILED/ {print $1}')
visible=$(ls -l *.csv | awk 'substr($1,1,10) == "-rw-r--r--" {print $NF}')
broken=$(for archive in copias/*.tar.gz; do tar -tzf "$archive" >/dev/null 2>&1 || basename "$archive"; done)
printf 'integridad=%s\nexposicion=%s\ncopia=%s\n' "$changed" "$visible" "$broken" > ../respuestas.txt
cd ../..
bash check.sh
if bash preparar.sh >/dev/null 2>&1; then exit 1; fi
bash check.sh >/dev/null

cp trabajo/respuestas.txt validas.txt
awk -F= '{printf " \t%s \t= \t%s \t\r\n", $1, $2}' validas.txt > trabajo/respuestas.txt
bash check.sh
printf ' copia \t= \r\n' >> trabajo/respuestas.txt
if bash check.sh >/dev/null; then echo 'Aceptó un rótulo duplicado con espacios.' >&2; exit 1; fi

sed 's/^integridad=.*/integridad= otro.csv /' validas.txt > trabajo/respuestas.txt
if bash check.sh >/dev/null; then echo 'Aceptó un nombre incorrecto.' >&2; exit 1; fi

cp validas.txt trabajo/respuestas.txt
printf 'copia=\n' >> trabajo/respuestas.txt
if bash check.sh >/dev/null; then echo 'Aceptó un rótulo duplicado.' >&2; exit 1; fi

mv trabajo resuelto
mkdir trabajo
cp validas.txt trabajo/respuestas.txt
if bash preparar.sh >/dev/null 2>&1; then exit 1; fi
cmp validas.txt trabajo/respuestas.txt

mv trabajo parcial
mkdir trabajo
ln -s ../destino-inexistente trabajo/respuestas.txt
if bash preparar.sh >/dev/null 2>&1; then echo 'Aceptó un enlace colgante.' >&2; exit 1; fi
[[ -L trabajo/respuestas.txt && ! -e destino-inexistente && ! -e trabajo/archivos ]]
