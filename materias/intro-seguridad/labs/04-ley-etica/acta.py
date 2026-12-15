"""Ejercicio documental ficticio. Solo se leen claves y decisiones sintéticas."""

import random
import secrets
import sys
from pathlib import Path


def caso(numero):
    azar = random.Random(numero)
    titular, otro = azar.sample(["Norte", "Sur", "Este", "Oeste"], 2)
    cuadro, anexo = azar.sample(["Luna", "Pino", "Rio", "Mar"], 2)
    inicio = azar.randint(8, 16) * 60
    fin = inicio + azar.choice([30, 45, 60])
    base = [titular, cuadro, "contar", inicio, "vigente"]
    pedidos = []
    for indice, cambio in enumerate([otro, anexo, "copiar", fin, "revocada"]):
        pedido = base.copy()
        pedido[3] = azar.randrange(inicio, fin)
        pedido[indice] = cambio
        pedidos.append(pedido)
    pedidos.extend([base, [titular, cuadro, "contar", fin - 1, "vigente"]])
    azar.shuffle(pedidos)
    return titular, cuadro, anexo, inicio, fin, pedidos


def hora(minutos):
    return f"{minutos // 60:02d}:{minutos % 60:02d}"


def preparar():
    numero = secrets.randbits(64)
    rol, cuadro, anexo, inicio, fin, pedidos = caso(numero)
    carpeta = Path("trabajo")
    # El contenedor recibe una carpeta vacía montada por quien estudia.
    carpeta.mkdir(mode=0o700, exist_ok=True)
    if carpeta.is_symlink() or any(carpeta.iterdir()):
        raise FileExistsError
    with (carpeta / "serie").open("x", encoding="ascii") as serie:
        serie.write(str(numero))
    with (carpeta / "pedidos.txt").open("x", encoding="utf-8") as salida:
        print("Feria ficticia · jornada 1 · hora local", file=salida)
        print(f"Mesa autoriza a {rol} a contar filas de {cuadro}.", file=salida)
        print(f"Excluir {anexo}. Desde {hora(inicio)} hasta antes de {hora(fin)}.", file=salida)
        print("Pedido | equipo | cuadro | tarea | hora | nota", file=salida)
        for i, (equipo, objeto, tarea, minuto, estado) in enumerate(pedidos, 1):
            print(i, equipo, objeto, tarea, hora(minuto), estado, sep=" | ", file=salida)
    with (carpeta / "ficha.txt").open("x", encoding="utf-8") as ficha:
        print("autoriza equipo tarea cuadro excluido desde hasta aviso", file=ficha)
        for i in range(1, len(pedidos) + 1):
            print(i, "decision motivo", file=ficha)
    print("Caso ficticio listo en trabajo/. No concede permiso real.")


def comprobar():
    rol, cuadro, anexo, inicio, fin, pedidos = caso(int(Path("serie").read_text(encoding="ascii")))
    lineas = Path("ficha.txt").read_text(encoding="utf-8").splitlines()
    if len(lineas) != 1 + len(pedidos):
        sys.exit("Revisá la cantidad de filas.")
    if lineas[0].split() != ["Mesa", rol, "contar", cuadro, anexo, hora(inicio), hora(fin), "Mesa"]:
        sys.exit("Revisá el alcance de la primera línea.")
    for i, (equipo, objeto, tarea, minuto, estado) in enumerate(pedidos, 1):
        limites = {
            "equipo": equipo != rol,
            "cuadro": objeto != cuadro,
            "tarea": tarea != "contar",
            "hora": not inicio <= minuto < fin,
            "nota": estado != "vigente",
        }
        motivo = next((clave for clave, fuera in limites.items() if fuera), None)
        esperado = ["frenar", motivo] if motivo else ["encaja", "coincide"]
        if lineas[i].split() != [str(i), *esperado]:
            sys.exit(f"Revisá decisión y motivo del pedido {i}.")
    print("Ficha coherente con el caso ficticio. No evalúa la prosa ni la aceptación ni acredita legalidad.")


try:
    if sys.argv[1:] == ["preparar"]:
        preparar()
    elif sys.argv[1:] == ["comprobar"]:
        comprobar()
    else:
        sys.exit("Usá preparar o comprobar.")
except FileExistsError:
    sys.exit("Usá una carpeta trabajo/ propia y vacía. Conservá el intento anterior.")
except (OSError, ValueError):
    sys.exit("Revisá la carpeta y el formato de los archivos del ejercicio.")
