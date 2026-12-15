"""Check the printed cases and both offline comparisons without external data."""

from pathlib import Path
import runpy
import subprocess
import sys


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def coverage():
    rows = runpy.run_path(str(Path(__file__).with_name("ronda.py")))["rows"]
    orders = set()
    for seed in range(1000):
        table = list(rows(seed))
        require(table == list(rows(seed)), f"Ronda inestable: {seed}")
        reasons = []
        for reader, buyer, receipt, hour, action, target, until in table:
            if reader == buyer:
                require(action == "retirar" and receipt == target and hour < until, f"Compra propia: {seed}")
                reasons.append("owner")
                continue
            mismatches = [action != "leer", receipt != target, hour > until]
            require(sum(mismatches) <= 1, f"Motivos superpuestos: {seed}")
            if receipt != target:
                require(str(target) == str(receipt)[::-1], f"Recibo: {seed}")
            if any(mismatches):
                reasons.append(("action", "receipt", "expired")[mismatches.index(True)])
            else:
                reasons.append("boundary" if hour == until else "current")
        require(len(reasons) == len(set(reasons)) == 6, f"Cobertura: {seed}")
        orders.add(tuple(reasons))
    require(len(orders) > 1, "Orden fijo")


def output(mode, expected):
    result = subprocess.run(
        [sys.executable, "-I", "-B", "comparar.py", mode],
        capture_output=True, encoding="utf-8", check=False
    )
    if expected is None:
        require(result.returncode != 0 and not result.stdout, "Modo inválido aceptado")
    else:
        require(result.returncode == 0 and result.stdout.splitlines() == expected,
                f"Salida inesperada: {mode}")


if __name__ == "__main__":
    coverage()
    output("coleccion", [
        "Concatenada: SELECT COUNT(*) FROM catalogo WHERE coleccion = 'D'Ávila'",
        'Respuesta de SQLite: rechazo (near "Ávila": syntax error)',
        "Plantilla: SELECT COUNT(*) FROM catalogo WHERE coleccion = ?",
        "Parámetro: D'Ávila",
        "Cantidad: 2",
        "Filas del catálogo: 3",
    ])
    output("nota", [
        "Literal: Papel & tinta: quedan < 20",
        "Codificado: Papel &amp; tinta: quedan &lt; 20",
    ])
    output("otro", None)
    print("Mil rondas y ambas comparaciones verificadas.")
