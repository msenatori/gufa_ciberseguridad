#!/usr/bin/env bash
export LC_ALL=C
if ! command -v sha256sum >/dev/null; then
    sha256sum() { shasum -a 256 "$@"; }
fi

# El sello incluye la evidencia, el contenido y la decisión, no los modos.
csv=(copias/{ambar,cobre,jade,ocre}.csv)
sello() {
    sha256sum cierre.txt cambios.txt "${csv[@]}" - | sha256sum
}
