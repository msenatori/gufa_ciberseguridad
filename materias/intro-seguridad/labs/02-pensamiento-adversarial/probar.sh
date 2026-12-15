#!/usr/bin/env bash
set -euo pipefail
unset CDPATH
cd "$(dirname "$0")"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
cp preparar.sh comun.sh check.sh "$scratch/"
cd "$scratch"
source ./comun.sh
reject() {
    if bash check.sh >/dev/null; then echo "Falso positivo: $1" >&2; exit 1; fi
}
bash preparar.sh
if bash preparar.sh 2>/dev/null; then exit 1; fi
reject inicial
cd trabajo/copias
sha256sum *.csv > ../antes.txt
sha256sum -c ../cambios.txt
approved=$(awk '{print $2}' ../cambios.txt)
changed=$( (sha256sum -c ../cierre.txt 2>/dev/null || :) | awk -F: '/FAILED/ {print $1}')
other=$(printf '%s\n' "$changed" | grep -vxF "$approved")
printf 'aprobado=%s\npendiente=%s\n' "$approved" "$other" > ../respuestas.txt
public=$(ls -l *.csv | awk 'substr($1,8,1)=="r" {print $NF}')
writable=$(ls -l *.csv | awk 'substr($1,6,1)=="w" {print $NF}')
chmod o-r "$public"
cd ../..
reject parcial
chmod g-w "trabajo/copias/$writable"
bash check.sh
(
    cd trabajo/copias
    sha256sum *.csv > ../despues.txt
    cmp ../antes.txt ../despues.txt
    sha256sum -c ../antes.txt
)
chmod g-r "trabajo/copias/$public"
reject exceso
chmod g+r "trabajo/copias/$public"
cp trabajo/respuestas.txt original
printf 'aprobado=%s\npendiente=%s\n' "$other" "$approved" > trabajo/respuestas.txt
reject invertidas
cp original trabajo/respuestas.txt
bash check.sh

# La segunda edición cambia la huella aunque ambos controles den lo mismo.
controls() (
    cd trabajo/copias
    if sha256sum -c ../cierre.txt 2>/dev/null; then exit 1; fi
    sha256sum -c ../cambios.txt
)
controls > controles
pending="trabajo/copias/$other"
cp -p "$pending" pendiente
echo extra >> "$pending"
controls | cmp - controles
if (cd trabajo/copias && sha256sum -c ../antes.txt >/dev/null 2>&1); then
    echo "No se detectó la segunda edición." >&2
    exit 1
fi
reject editado
mv pendiente "$pending"
bash check.sh

# Los destinos son las mismas copias válidas, siempre dentro del temporal.
for path in trabajo trabajo/copias trabajo/{cierre.txt,cambios.txt,respuestas.txt,.sello} trabajo/copias/*.csv; do
    mv "$path" "$path.real"
    ln -s "${path##*/}.real" "$path"
    reject "enlace $path"
    unlink "$path"
    mv "$path.real" "$path"
done
cp -p "$pending" trabajo/copias/extra.csv
reject extra
cmp "$pending" trabajo/copias/extra.csv
rm trabajo/copias/extra.csv
ln -s "$other" trabajo/copias/extra.csv
reject enlace-extra
unlink trabajo/copias/extra.csv
bash check.sh
(cd trabajo/copias && sha256sum *.csv) | cmp - trabajo/antes.txt
