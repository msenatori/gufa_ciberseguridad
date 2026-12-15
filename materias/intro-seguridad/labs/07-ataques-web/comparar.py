"""Offline comparisons with fixed fictional data and plain text output."""

from contextlib import closing
from html import escape
import sqlite3
import sys


def collection():
    name = "D'Ávila"
    catalog = [(name,), ("Norte",), (name,)]
    # Fixed fictional text that shows what pasting the name between marks builds.
    pasted = "SELECT COUNT(*) FROM catalogo WHERE coleccion = '" + name + "'"
    statement = "SELECT COUNT(*) FROM catalogo WHERE coleccion = ?"
    with closing(sqlite3.connect(":memory:")) as db:
        db.execute("CREATE TABLE catalogo (coleccion TEXT)")
        db.executemany("INSERT INTO catalogo VALUES (?)", catalog)
        db.commit()
        # From here on the database only answers; nothing can change its rows.
        db.execute("PRAGMA query_only = ON")
        try:
            answer = "cuenta " + str(db.execute(pasted).fetchone()[0])
        except sqlite3.Error as error:
            answer = "rechazo (" + str(error) + ")"
        count = db.execute(statement, (name,)).fetchone()[0]
        rows = db.execute("SELECT COUNT(*) FROM catalogo").fetchone()[0]
    print("Concatenada:", pasted)
    print("Respuesta de SQLite:", answer)
    print("Plantilla:", statement)
    print("Parámetro:", name)
    print("Cantidad:", count)
    print("Filas del catálogo:", rows)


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
