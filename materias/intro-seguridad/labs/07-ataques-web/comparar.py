"""Offline comparisons with fixed fictional data and plain text output."""

from contextlib import closing
from html import escape
import sqlite3
import sys


def collection():
    name = "D'Ávila"
    catalog = [(name,), ("Norte",), (name,)]
    statement = "SELECT COUNT(*) FROM catalogo WHERE coleccion = ?"
    with closing(sqlite3.connect(":memory:")) as db:
        db.execute("CREATE TABLE catalogo (coleccion TEXT)")
        db.executemany("INSERT INTO catalogo VALUES (?)", catalog)
        count = db.execute(statement, (name,)).fetchone()[0]
    # Illustrate the delimiters only. The illustration is never SQL.
    print("Dibujo con marcas: ", "'", name, "'", sep="")
    print("Plantilla:", statement)
    print("Parámetro:", name)
    print("Cantidad:", count)


def note():
    text = "Papel & tinta: quedan < 20"
    print("Literal:", text)
    print("Codificado:", escape(text, quote=False))


if __name__ == "__main__":
    if sys.argv[1:] == ["coleccion"]:
        collection()
    elif sys.argv[1:] == ["nota"]:
        note()
    else:
        sys.exit("Elegí coleccion o nota.")
