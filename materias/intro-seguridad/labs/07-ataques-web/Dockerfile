FROM python:3.13-slim-bookworm@sha256:f0fa218d5b06f9b9235024fa061cde2cb141f726de52134471053d2d9b5324a3
WORKDIR /turnos
COPY ronda.py comparar.py verificar.py check.sh probar.sh ./
RUN python3 -c 'import sqlite3' && bash -n probar.sh && command -v awk && command -v tr && command -v dirname
USER 65534:65534
CMD ["bash"]
