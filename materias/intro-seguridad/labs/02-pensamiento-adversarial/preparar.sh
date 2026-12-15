#!/usr/bin/env bash
set -euo pipefail
unset CDPATH
cd "$(dirname "$0")"
source ./comun.sh
umask 077
[[ ! -L trabajo ]] || exit 1
mkdir -p trabajo
cd trabajo
if [[ -n $(ls -A) ]]; then
    echo "Conservá tu trabajo: usá otra carpeta vacía." >&2
    exit 1
fi
mkdir copias
shuffle() {
    local i j tmp
    for ((i=3; i>0; i--)); do
        j=$((RANDOM % (i+1)))
        tmp=${files[i]}
        files[i]=${files[j]}
        files[j]=$tmp
    done
}
files=(ambar.csv cobre.csv jade.csv ocre.csv)
shuffle
for file in "${files[@]}"; do
    printf 'lote,cajas\nL%s,8\n' "$RANDOM" > "copias/$file"
done
(cd copias && sha256sum *.csv) > cierre.txt
for file in "${files[0]}" "${files[1]}"; do
    printf 'L%s,2\n' "$RANDOM" >> "copias/$file"
done
(cd copias && sha256sum "${files[0]}") > cambios.txt
approved=${files[0]}
pending=${files[1]}
chmod 640 copias/*.csv
shuffle
chmod 644 "copias/${files[2]}"
chmod 660 "copias/${files[0]}"
printf 'aprobado=%s\npendiente=%s\n' "$approved" "$pending" | sello > .sello
printf 'aprobado=\npendiente=\n' > respuestas.txt
echo "Imprenta ficticia preparada en trabajo/."
