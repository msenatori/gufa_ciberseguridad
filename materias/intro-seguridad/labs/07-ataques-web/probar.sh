#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
for number in new 0 4 15 91 999999999; do
  if [ "$number" = new ]; then
    table=$(python3 -I -B ronda.py)
    number=$(printf '%s\n' "$table" | awk 'NR == 1 {print $2}')
  else
    table=$(python3 -I -B ronda.py "$number")
  fi
  test "$table" = "$(python3 -I -B ronda.py "$number")"
  answers=$(printf '%s\n' "$table" | awk 'NR > 2 {
    blocked = $6 != "leer" || $7 != $4 || $8 < $5
    printf "%s", ($2 != $3 && blocked) ? "N" : "S"
  }')
  test "${#answers}" = 6
  printf '%s\n%s\n' "$number" "$answers" | sh check.sh
  wrong=$(printf '%s' "$answers" | tr SN NS)
  if printf '%s\n%s\n' "$number" "$wrong" | sh check.sh; then exit 1; fi
done
if printf '0\nX\n' | sh check.sh; then exit 1; fi
if python3 -I -B ronda.py abc; then exit 1; fi
python3 -I -B verificar.py
echo "Rondas y controles verificados."
