#!/usr/bin/env bash
# Prueba un laboratorio como lo usa quien estudia.
# Uso: probar-lab.sh <carpeta del laboratorio> <linux|docker>
set -euo pipefail
cd "$1"
modo=$2

falla() { echo "::error::$*"; exit 1; }

# Con root todo se puede leer y escribir: los controles de dueño no probarían nada.
[[ "$(id -u)" != 0 ]] || falla 'Corré esto con un usuario común, no con root.'
[[ -f probar.sh ]] || falla "$1 no tiene probar.sh"
[[ ! -e trabajo ]] || falla "$1 ya tiene trabajo/: no tiene que estar en el repo"

case "$modo" in
    linux)
        correr() { "$@"; }
        ;;
    docker)
        # El mismo comando del README, sin -it porque acá no hay terminal.
        imagen=lab-en-prueba
        mkdir -p trabajo
        docker build -t "$imagen" .
        raiz=$(docker image inspect -f '{{.Config.WorkingDir}}' "$imagen")
        correr() {
            docker run --rm --network none --user "$(id -u):$(id -g)" \
                -v "$PWD/trabajo:${raiz%/}/trabajo" "$imagen" "$@"
        }
        ;;
    *) falla "Modo desconocido: $modo" ;;
esac

echo "== probar.sh ($modo)"
correr bash probar.sh

# probar.sh puede usar una carpeta temporal y no tocar trabajo/. Acá se prepara
# un caso de verdad para mirar de quién quedan los archivos.
if [[ ! -f preparar.sh ]]; then
    echo 'Sin preparar.sh: no hay trabajo/ que mirar.'
    exit 0
fi
echo "== trabajo/ ($modo), visto por el usuario $(id -u)"
correr bash preparar.sh
[[ -d trabajo ]] || falla 'preparar.sh no dejó la carpeta trabajo/'
ls -lanR trabajo
ajenos=$(find trabajo ! -uid "$(id -u)")
[[ -z "$ajenos" ]] || falla "En trabajo/ hay archivos de otro usuario: ${ajenos//$'\n'/, }"

respuestas=trabajo/respuestas.txt
if [[ -f "$respuestas" ]]; then
    # Hay editores que escriben sobre el archivo y otros que lo reemplazan.
    echo 'edición directa' >> "$respuestas"
    { cat "$respuestas"; echo 'edición por reemplazo'; } > "$respuestas.nuevo"
    mv -f "$respuestas.nuevo" "$respuestas"
    # Lo editado afuera se tiene que poder leer donde corre el laboratorio.
    correr cat "$respuestas" | cmp - "$respuestas"
    echo 'respuestas.txt se edita desde el usuario y el laboratorio lee los cambios.'
fi
