set -euo pipefail
unset CDPATH
export LC_ALL=C COPYFILE_DISABLE=1
umask 077
cd "$(dirname "$0")"

huella() {
    if command -v sha256sum >/dev/null; then
        sha256sum "$@"
    else
        shasum -a 256 "$@"
    fi
}

fallar() { echo "$*" >&2; exit 1; }

insumos=(cierre.sha256 registro.txt mapa.csv norte.tar.gz sur.tar.gz)
