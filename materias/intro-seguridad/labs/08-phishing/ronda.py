"""Cartelera ficticia: cada salida se deduce de los datos y de su origen."""

import random
import re
import secrets
import sys


def tabla(numero):
    azar = random.Random(numero)
    tipos = ["aviso", "confirmada", "pendiente", azar.choice(
        ["aviso", "confirmada", "pendiente"]
    )]
    azar.shuffle(tipos)
    filas = []
    for letra, tipo in zip("ABCD", tipos):
        inicial, propuesta = azar.sample(range(9, 22), 2)
        origen = "Aviso" if tipo == "aviso" else "Directorio"
        hora = propuesta
        if tipo == "pendiente":
            hora = None
        elif tipo == "confirmada":
            hora = azar.choice([inicial, propuesta])
        filas.append((letra, inicial, propuesta, hora, origen))
    return filas


def consecuencia(inicial, propuesta, hora, origen, opcion):
    salida = {"C": propuesta, "R": inicial, "E": None}[opcion]
    if origen == "Aviso" or hora is None:
        motivo = ("el contacto lo dio el propio aviso" if origen == "Aviso"
                  else "el responsable no informó hora")
        if salida is None:
            return True, f"Hueco: {motivo}. Horario sin confirmar."
        verbo = "Repetiste" if opcion == "R" else "Anunciaste"
        return False, f"{verbo} las {salida} sin respaldo independiente: {motivo}."
    if salida is None:
        return False, f"Hueco: el público no recibió la hora confirmada de las {hora}."
    if salida == hora:
        return True, f"El público recibió la hora confirmada de las {hora}."
    distancia = abs(salida - hora)
    unidad = "hora" if distancia == 1 else "horas"
    sentido = "antes" if salida < hora else "tarde"
    return False, (f"Anunciaste las {salida}; la actividad es a las {hora}. "
                   f"El público llegaría {distancia} {unidad} {sentido}.")


def comprobar(filas, letras):
    aciertos = 0
    for (fila, *datos), opcion in zip(filas, letras):
        acierto, efecto = consecuencia(*datos, opcion)
        print(f"{fila} {opcion}: {efecto}")
        aciertos += acierto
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
    print("Fila Inicial Propuesta Hora Origen")
    for fila, inicial, propuesta, hora, origen in filas:
        print(fila, inicial, propuesta, (hora or "—") if args else "?",
              origen if args else "?")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
