#!/usr/bin/env bash
# Practicar un desafío en tu máquina (Linux o macOS, con Docker o sin él).
#
#   bash desafiar.sh <carpeta del desafío> [--semilla S] [--docker | --local] [--sin-terminal]
#       Genera una instancia en <carpeta del desafío>/trabajo/ y abre una terminal
#       en ella, sin red si se puede. Sin --semilla, elige una al azar.
#
#   bash desafiar.sh --verificar [<carpeta del desafío>] [--docker | --local]
#       Corre las pruebas de práctica sobre trabajo/ y escribe trabajo/resultado.json.
#
# Con Docker funcionando se usa Docker; si no, Bash local. Esta práctica no cuenta
# para aprobar: en tu máquina todo se puede cambiar.
set -euo pipefail
raiz=$(cd "$(dirname "$0")" && pwd)

uso() { sed -n '2,13s/^# \{0,1\}//p' "$0"; exit 2; }
falla() { echo "$*" >&2; exit 1; }

accion=generar; desafio=''; semilla=''; modo=auto; terminal=1
while (( $# )); do
    case $1 in
        --verificar) accion=verificar ;;
        --semilla) (( $# >= 2 )) || uso; semilla=$2; shift ;;
        --docker) modo=docker ;;
        --local) modo=local ;;
        --sin-terminal) terminal=0 ;;
        -h|--help) uso ;;
        -*) echo "Opción desconocida: $1" >&2; uso ;;
        *) [[ -z $desafio ]] || uso; desafio=$1 ;;
    esac
    shift
done

if [[ -z $desafio ]]; then
    [[ $accion == verificar ]] || uso
    # Sin carpeta: la del único desafío que tenga una instancia generada.
    candidatos=()
    for t in "$raiz"/materias/*/desafios/*/trabajo; do [[ -d $t ]] && candidatos+=("${t%/trabajo}"); done
    (( ${#candidatos[@]} == 1 )) || falla 'Indicá la carpeta del desafío: bash desafiar.sh --verificar materias/<id>/desafios/<NN-nombre>'
    desafio=${candidatos[0]}
fi
[[ -d $desafio ]] || falla "No existe la carpeta $desafio"
desafio=$(cd "$desafio" && pwd)
for f in desafio.json entorno/generar.sh pruebas/verificar.sh; do
    [[ -f $desafio/$f ]] || falla "$desafio no parece un desafío: falta $f"
done
trabajo=$desafio/trabajo

# Docker cuenta como disponible solo si responde en unos segundos: un Docker
# Desktop colgado no tiene que dejar colgado esto.
docker_responde() {
    command -v docker >/dev/null 2>&1 || return 1
    docker info >/dev/null 2>&1 &
    local p=$! i
    for (( i = 0; i < 30; i++ )); do
        if ! kill -0 "$p" 2>/dev/null; then wait "$p"; return; fi
        sleep 0.5
    done
    kill "$p" 2>/dev/null || true
    return 1
}
if [[ $modo == auto ]]; then
    if [[ -f $desafio/entorno/Dockerfile ]] && docker_responde; then modo=docker; else modo=local; fi
elif [[ $modo == docker ]]; then
    [[ -f $desafio/entorno/Dockerfile ]] || falla 'Este desafío no trae Dockerfile: usá --local.'
    docker_responde || falla 'Docker no responde. Abrilo o usá --local.'
fi

if [[ $modo == docker ]]; then
    id=$(sed -n 's/^ *"id": *"\([^"]*\)".*/\1/p' "$desafio/desafio.json" | head -n 1)
    imagen="gufa-${id//\//-}"
    # Con Docker sin root o Podman sin root, el usuario 0 del contenedor ya es tu
    # usuario: pasar --user haría que no pudieras escribir en trabajo/.
    usuario=(--user "$(id -u):$(id -g)")
    if docker info -f '{{.SecurityOptions}}' 2>/dev/null | grep -q rootless \
        || { docker --version 2>/dev/null | grep -qi podman && [[ $(id -u) != 0 ]]; }; then
        usuario=(--env SIN_USER=1)
    fi
    tty=(--env TERM="${TERM:-dumb}")
    [[ -t 0 && -t 1 ]] && tty+=(-it)
    en_docker() {
        docker run --rm --network none "${usuario[@]}" "${tty[@]}" \
            -v "$trabajo:/desafio/trabajo" -v "$desafio/pruebas:/desafio/pruebas:ro" \
            -w /desafio "$imagen" "$@"
    }
fi

if [[ $accion == verificar ]]; then
    [[ -f $trabajo/.esperado ]] || falla "No hay una instancia en $trabajo: generala con bash desafiar.sh ${desafio#"$raiz"/}"
    if [[ $modo == docker ]]; then
        docker build -q -t "$imagen" "$desafio/entorno" >/dev/null
        en_docker bash pruebas/verificar.sh trabajo
    else
        bash "$desafio/pruebas/verificar.sh" "$trabajo"
    fi
    exit
fi

if [[ -e $trabajo || -L $trabajo ]]; then
    falla "Ya hay un intento en ${trabajo#"$raiz"/}. Movelo fuera del repositorio para conservarlo y volvé a correr esto."
fi
if [[ -z $semilla ]]; then
    semilla=$(od -An -N4 -tx4 /dev/urandom | tr -d ' \n')
fi
[[ $semilla =~ ^[A-Za-z0-9_-]{1,64}$ ]] || falla 'La semilla lleva letras, números, - o _ (hasta 64).'

mkdir -p "$trabajo"
echo "Semilla: $semilla (con la misma semilla se arma la misma instancia). Modo: $modo."
if [[ $modo == docker ]]; then
    docker build -q -t "$imagen" "$desafio/entorno" >/dev/null
    en_docker bash generar.sh "$semilla" trabajo
else
    bash "$desafio/entorno/generar.sh" "$semilla" "$trabajo"
fi

relativo=${desafio#"$raiz"/}
if (( ! terminal )) || [[ ! -t 0 || ! -t 1 ]]; then
    echo "Instancia en $relativo/trabajo. Para verificar: bash desafiar.sh --verificar $relativo"
    exit 0
fi
echo "Abro una terminal en trabajo/. Al terminar, salí con exit y corré: bash desafiar.sh --verificar $relativo"
if [[ $modo == docker ]]; then
    en_docker bash -c 'cd trabajo && exec bash'
else
    cd "$trabajo"
    # Sin Docker, la red se corta solo si Linux permite espacios de nombres sin root.
    if command -v unshare >/dev/null 2>&1 && unshare --map-current-user --net true 2>/dev/null; then
        unshare --map-current-user --net bash || true
    else
        echo 'Aviso: sin Docker no se puede cortar la red en esta máquina. El desafío no la necesita.'
        bash || true
    fi
fi
