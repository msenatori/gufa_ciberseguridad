#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B - <<'PY'
import itertools
import subprocess
import sys
from ronda import consecuencia, tabla


def ejecutar(*args, estado=0):
    p = subprocess.run(args, text=True, capture_output=True)
    assert p.returncode == estado, (p.returncode, p.stdout, p.stderr)
    return p.stdout.splitlines()


# Cotejo independiente de todas las opciones de la edición impresa.
papel = [
    (11, 13, 11, "Directorio"),
    (15, 14, 14, "Aviso"),
    (18, 19, 19, "Directorio"),
    (10, 12, None, "Directorio"),
]
for datos in papel:
    inicial, propuesta, hora, origen = datos
    for letra, salida in [("C", propuesta), ("R", inicial), ("E", None)]:
        bien, efecto = consecuencia(*datos, letra)
        if origen == "Aviso" or hora is None:
            assert bien == (salida is None)
            assert ("propio aviso" if origen == "Aviso" else "no informó") in efecto
            assert "llegaría" not in efecto and "hora confirmada" not in efecto
            assert ("Hueco" if salida is None else f"las {salida} sin respaldo") in efecto
        elif salida is None:
            assert not bien and f"no recibió la hora confirmada de las {hora}" in efecto
        elif salida == hora:
            assert bien and f"recibió la hora confirmada de las {hora}" in efecto
        else:
            assert not bien and f"Anunciaste las {salida}" in efecto
            assert ("1 hora antes" if salida < hora else "2 horas tarde") in efecto
assert "3 horas antes" in consecuencia(15, 12, 15, "Directorio", "C")[1]
assert "1 hora tarde" in consecuencia(13, 12, 12, "Directorio", "R")[1]

for n in range(10000000, 10000100):
    filas = tabla(n)
    assert any(o == "Aviso" and h == p for _, _, p, h, o in filas)
    assert any(o == "Directorio" and h is None for _, _, _, h, o in filas)
    assert any(o == "Directorio" and h in (i, p) for _, i, p, h, o in filas)

inicio = ejecutar(sys.executable, "ronda.py")
numero = inicio[0].split()[1]
vista = ejecutar(sys.executable, "ronda.py", numero)
assert vista == ejecutar(sys.executable, "ronda.py", numero)
assert len(vista) == len(inicio) == 6
esperadas = []
for oculta, visible in zip(inicio[2:], vista[2:]):
    fila, inicial, propuesta, hora, origen = visible.split()
    assert oculta.split() == [fila, inicial, propuesta, "?", "?"]
    if origen == "Aviso" or hora == "—":
        esperadas.append("E")
    else:
        esperadas.append("C" if hora == propuesta else "R")

for intento in itertools.product("CRE", repeat=4):
    aciertos = sum(a == b for a, b in zip(esperadas, intento))
    salida = ejecutar("bash", "check.sh", numero, "".join(intento),
                      estado=int(aciertos != 4))
    assert len(salida) == 5 and salida[-1] == f"Coincidencias: {aciertos}/4"
    for linea, fila, opcion in zip(salida, "ABCD", intento):
        assert linea.startswith(f"{fila} {opcion}: ")

for args in [(numero,), (numero, "crec"), (numero, "RRR"), (numero, "ECXC"),
             ("00000000", "CCCC"), (numero, "EEEE", "extra")]:
    ejecutar("bash", "check.sh", *args, estado=2)
ejecutar(sys.executable, "ronda.py", "abc", estado=2)
ejecutar(sys.executable, "ronda.py", numero, "extra", estado=2)
print("12 efectos impresos, 100 rondas, 81 combinaciones y 8 entradas inválidas: bien.")
PY
