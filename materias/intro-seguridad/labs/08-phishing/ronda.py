"""Segunda edición de la cartelera ficticia. No lee ni guarda archivos."""

import random
import re
import secrets
import sys


def tabla(numero):
    azar = random.Random(numero)
    filas = []
    for letra in "ABCD":
        inicial, propuesta = azar.sample(range(9, 22), 2)
        constancia = azar.choice([inicial, propuesta, None])
        filas.append((letra, inicial, propuesta, constancia))
    return filas


def comprobar(filas, letras):
    aciertos = 0
    for (fila, inicial, propuesta, constancia), opcion in zip(filas, letras):
        salida = {"C": propuesta, "R": inicial, "E": None}[opcion]
        print(fila, salida if salida is not None else "—")
        aciertos += salida == constancia
    print(f"Coincidencias: {aciertos}/4")
    return 0 if aciertos == 4 else 1


def main(args):
    verificar = args[:1] == ["--verificar"]
    if verificar:
        args = args[1:]
    if (verificar and (len(args) != 2 or not re.fullmatch("[CRE]{4}", args[1]))) or (
        not verificar and len(args) > 1
    ):
        print("Usá python3 ronda.py [NUMERO] o bash check.sh NUMERO LETRAS.")
        return 2
    if args and not re.fullmatch("[1-9][0-9]{7}", args[0]):
        print("La ronda debe tener ocho cifras y no empezar con cero.")
        return 2
    numero = int(args[0]) if args else secrets.randbelow(90000000) + 10000000
    filas = tabla(numero)
    if verificar:
        return comprobar(filas, args[1])
    print("Ronda", numero)
    print("Fila Inicial Propuesta Constancia")
    for fila, inicial, propuesta, constancia in filas:
        print(fila, inicial, propuesta, (constancia or "—") if args else "?")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
