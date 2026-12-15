"""Prueba de mantenimiento en directorio temporal, a partir de los archivos públicos."""
from pathlib import Path
from struct import unpack

root = Path("trabajo")
log = {}
for line in (root / "extremos.txt").read_text().splitlines()[1:]:
    port, mode, word = line.split()
    log[port] = mode, word
assert len(log) == 6
rows = (root / "mesa.txt").read_text(encoding="utf8").splitlines()[1:]
with (root / "mesa.pcap").open("rb") as pcap:
    assert unpack("<IHHIIII", pcap.read(24)) == (0xa1b2c3d4, 2, 4, 0, 0, 65535, 101)
    for i, row in enumerate(rows, 1):
        number, port, length, hexdata = row.split(maxsplit=3)
        sec, us, size, original = unpack("<IIII", pcap.read(16))
        frame = pcap.read(size)
        assert len(frame) == size == original == int(length) + 40
        assert frame[12:20] == bytes([127, 0, 0, 1, 127, 0, 0, 2])
        assert unpack("!HH", frame[20:24]) == (int(port), 55000)
        assert int(number) == sec == i and us == 0
        data = frame[40:]
        assert data == bytes.fromhex(hexdata)
        mode, word = log.pop(port)
        if mode == "TLSv1.3":
            assert data[:3] == bytes.fromhex("17 03 03")
            assert int.from_bytes(data[3:5], "big") == len(data) - 5
        else:
            assert data == (word if mode == "directo" else word[::-1]).encode()
        print(i, port, length, "si" if word.encode() in data else "no", mode, word)
    assert not log and not pcap.read()
