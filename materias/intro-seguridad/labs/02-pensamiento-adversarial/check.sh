#!/usr/bin/env bash
set -euo pipefail
unset CDPATH
cd "$(dirname "$0")"
source ./comun.sh
[[ ! -L trabajo && -d trabajo ]] || exit 1
cd ./trabajo
[[ ! -L copias && -d copias ]] || exit 1
for f in cierre.txt cambios.txt respuestas.txt .sello "${csv[@]}"; do
    [[ ! -L $f && -f $f ]] || exit 1
done
shopt -s dotglob
entries=(copias/*)
if (( ${#entries[@]} != ${#csv[@]} )); then
    echo "Dejá en copias solo las cuatro listas de la ronda."
    exit 1
fi
if ! sello < respuestas.txt | cmp -s - .sello; then
    echo "Revisá los dos rótulos, el formato y si conservaste los contenidos."
    exit 1
fi
for f in "${csv[@]}"; do
    mode=$(ls -ld "$f")
    if [[ ${mode:0:10} != -rw-r----- ]]; then
        echo "Revisá los permisos contra las tareas."
        exit 1
    fi
done
echo "Coinciden decisiones, contenidos y permisos. Falta justificar las hipótesis."
