#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
if [ "$#" -ne 2 ]; then
    echo 'Uso: bash check.sh NUMERO LETRAS' >&2
    exit 2
fi
exec python3 ronda.py --verificar "$@"
