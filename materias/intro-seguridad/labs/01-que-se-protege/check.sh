#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/trabajo"
if ! command -v sha256sum >/dev/null; then sha256sum() { shasum -a 256 "$@"; }; fi
values=()
for field in integridad exposicion copia; do
    count=$(awk -F= -v field="$field" '$1 == field && NF > 1 { n++ } END { print n+0 }' respuestas.txt)
    [[ "$count" == 1 ]] || { echo "Se necesita una sola línea $field="; exit 1; }
    value=$(sed -n "s/^$field=//p" respuestas.txt | tr -d '\r')
    [[ -n "$value" && "$value" != *$'\n'* ]] || { echo "Revisá la línea $field"; exit 1; }
    values+=("${value##*/}")
done
actual=$(printf '%s\n' "${values[@]}" | sha256sum | cut -d' ' -f1)
if [[ "$actual" != "$(cat .control)" ]]; then
    echo 'El conjunto no coincide. Revisá las huellas, los permisos y las copias.'
    exit 1
fi
echo 'Coinciden los tres nombres. Falta justificar cada uno con evidencia.'
