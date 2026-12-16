"""Documentos de una jornada ficticia. La serie solo identifica la variante."""
import os
import random
import re
import stat
import sys
import time


def documentos(serie):
    rng = random.Random(int(serie))
    notas = ["Serie " + serie, "Casos ficticios. Horas del mismo día."]
    plantilla = ["Serie " + serie]
    resultado = ["Serie " + serie]
    for nombre in ("Archivo", "Escuela", "Mercado"):
        grupo = rng.choice(["igual", "distinta"])
        prueba = rng.choice(["memoria", "dispositivo"])
        copia = rng.choice(["telefono", "armario"])
        vuelta = rng.randint(10, 15)
        limite = vuelta + rng.choice([-2, -1, 0, 1])
        filas = [
            ("Inventario", grupo),
            ("Prueba", prueba),
            ("Respaldo", copia),
            ("Retorno", str(vuelta)),
            ("Cierre", str(limite)),
        ]
        rng.shuffle(filas)
        ids = {}
        notas.append("Caso " + nombre)
        for numero, (campo, valor) in enumerate(filas, 1):
            ids[campo] = nombre[0] + str(numero)
            notas.append(f"{ids[campo]} {campo} {valor}")
        plantilla.append(nombre + " ? ? ? ? ? ? ? ? ?")
        resultado.append(" ".join([
            nombre, "ambas" if grupo == "igual" else "agenda", ids["Inventario"],
            "dos" if prueba == "dispositivo" else "uno", ids["Prueba"],
            "disponible" if copia == "armario" else "perdido", ids["Respaldo"],
            "cubre" if limite >= vuelta else "pendiente", ids["Retorno"], ids["Cierre"]
        ]))
    return tuple("\n".join(lineas) + "\n" for lineas in (notas, plantilla, resultado))


def leer(carpeta, nombre):
    modo = os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK
    with os.fdopen(os.open(nombre, modo, dir_fd=carpeta), "rb") as archivo:
        datos = os.fstat(archivo.fileno())
        if not stat.S_ISREG(datos.st_mode) or datos.st_nlink != 1:
            raise ValueError
        contenido = archivo.read(8193)
        if len(contenido) > 8192:
            raise ValueError
        return contenido.decode("utf-8").replace("\r\n", "\n")


def preparar(carpeta):
    if os.listdir(carpeta):
        raise ValueError
    notas, plantilla, _ = documentos(str(time.time_ns()))
    for nombre, texto in (("actas.txt", notas), ("respuestas.txt", plantilla)):
        modo = os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW
        with os.fdopen(os.open(nombre, modo, 0o600, dir_fd=carpeta), "wb") as archivo:
            archivo.write(texto.encode("utf-8"))
    print("Leé trabajo/actas.txt con la leyenda del README.")


def comprobar(carpeta):
    notas = leer(carpeta, "actas.txt")
    serie = notas.split("\n", 1)[0]
    if not re.fullmatch(r"Serie [0-9]{19}", serie):
        raise ValueError
    original, _, esperado = documentos(serie[6:])
    if notas != original:
        raise ValueError
    intento = leer(carpeta, "respuestas.txt").splitlines()
    filas = esperado.splitlines()
    if len(intento) != len(filas) or intento[0] != serie:
        raise ValueError
    diferencias = [fila.split()[0] for fila, dada in zip(filas, intento)
                   if fila.split() != dada.split()]
    if diferencias:
        sys.exit("Revisá etiquetas, orden y referencias: " + ", ".join(diferencias))
    print("Coinciden las clasificaciones y sus referencias. Revisá aparte los motivos.")


def main(accion):
    if accion == "preparar":
        try:
            os.mkdir("trabajo", mode=0o700)
        except FileExistsError:
            pass  # La matriz de contenedores monta una carpeta vacía.
    carpeta = os.open("trabajo", os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        if accion == "preparar":
            preparar(carpeta)
        else:
            comprobar(carpeta)
    finally:
        os.close(carpeta)


if __name__ == "__main__":
    try:
        main(sys.argv[1])
    except (OSError, ValueError):
        sys.exit("Revisá la carpeta, la serie y el formato. Preparar exige una carpeta vacía.")
