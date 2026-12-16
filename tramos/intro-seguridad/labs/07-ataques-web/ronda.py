"""Synthetic receipts for an offline reading-permission exercise."""

import random
import secrets
import sys


def rows(number):
    rng = random.Random(number)
    names = ["Ada", "Sol", "Ema", "Ari", "Ian", "Luz", "Noa", "Teo"]
    cases = ["boundary", "owner", "expired", "receipt", "action", "current"]
    rng.shuffle(cases)
    receipts = rng.sample([n for n in range(11, 100) if n % 10 and n % 11], len(cases))
    for case, receipt in zip(cases, receipts):
        reader, buyer = rng.sample(names, 2)
        hour = rng.randint(10, 17)
        until = hour + rng.randint(1, 3)
        action = "leer"
        target = receipt
        if case == "boundary":
            until = hour
        elif case == "owner":
            buyer = reader
            action = "retirar"
        elif case == "expired":
            until = hour - rng.randint(1, 3)
        elif case == "receipt":
            target = int(str(receipt)[::-1])
        elif case == "action":
            action = "retirar"
        yield reader, buyer, receipt, hour, action, target, until


def allowed(reader, buyer, receipt, hour, action, target, until):
    return reader == buyer or (
        action == "leer" and receipt == target and hour <= until
    )


def main(args):
    checking = args == ["--check"]
    if checking:
        raw = input("Número de ronda: ").strip()
    elif not args:
        raw = str(secrets.randbelow(10**9))
    elif len(args) == 1:
        raw = args[0]
    else:
        raise ValueError
    if not raw.isascii() or not raw.isdigit() or len(raw) > 9:
        raise ValueError
    table = list(rows(int(raw)))
    if not checking:
        print("Ronda", raw)
        print("Fila Solicita Compró Recibo Hora Acción Delegado Hasta")
        for index, row in enumerate(table, 1):
            print(index, *row)
        return 0
    answers = input("Decisiones: ").strip().upper()
    if len(answers) != len(table) or set(answers) - set("SN"):
        raise ValueError
    different = [str(i) for i, (row, answer) in enumerate(zip(table, answers), 1)
                 if allowed(*row) != (answer == "S")]
    if different:
        print("Revisá las filas:", ", ".join(different))
        return 1
    print("Las seis decisiones coinciden con la regla.")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except (EOFError, ValueError):
        sys.exit("Usá un número de hasta nueve cifras y, al comprobar, seis letras S o N.")
