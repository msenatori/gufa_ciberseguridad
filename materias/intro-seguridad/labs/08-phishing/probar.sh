#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
inicio=$(python3 ronda.py)
numero=$(printf '%s\n' "$inicio" | awk 'NR==1 {print $2}')
[[ $(grep -c '?' <<< "$inicio") == 4 ]]
tabla=$(python3 ronda.py "$numero")
[[ "$tabla" == "$(python3 ronda.py "$numero")" ]]
[[ "$(cut -d' ' -f1-3 <<< "$inicio")" == "$(cut -d' ' -f1-3 <<< "$tabla")" ]]
letras=$(awk 'NR>2 {printf "%s", ($4==$2 ? "R" : ($4==$3 ? "C" : "E"))}' <<< "$tabla")
salida=$(bash check.sh "$numero" "$letras")
[[ "$salida" == "$(awk 'NR>2 {print $1, $4} END {print "Coincidencias: 4/4"}' <<< "$tabla")" ]]

rechazar() {
    local esperado=$1 estado=0
    shift
    bash check.sh "$@" >/dev/null 2>&1 || estado=$?
    [[ "$estado" == "$esperado" ]]
}
otra=C
[[ ${letras:0:1} != C ]] || otra=R
rechazar 1 "$numero" "$otra${letras:1}"
rechazar 2 "$numero" "${letras:1}"
rechazar 2 "$numero" "X${letras:1}"
rechazar 2 00000000 "$letras"
rechazar 2 "$numero"
rechazar 2 "$numero" "$letras" extra
echo 'Ronda, revelación, cartelera y seis negativos: bien.'
