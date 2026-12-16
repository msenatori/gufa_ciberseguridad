#!/usr/bin/env bash
source "$(dirname "$0")/comun.sh"
[[ ! -L trabajo ]] || fallar 'Usá una carpeta propia, sin enlaces.'
mkdir -p trabajo
cd ./trabajo
contenido=$(ls -A) || fallar 'No se pudo listar trabajo. Revisá los permisos antes de continuar.'
[[ -z $contenido ]] || fallar 'Guardá trabajo fuera del laboratorio antes de repetir.'
mkdir datos ensayo
archivos=(arroz sal yerba)
elegido=${archivos[RANDOM % 3]}
for nombre in "${archivos[@]}"; do
    echo "unidades,$((10 + RANDOM % 60))" > "datos/$nombre.csv"
done
huella datos/*.csv > cierre.sha256
copias=(norte sur)
i=$((RANDOM % 2))
tar -czf "${copias[i]}.tar.gz" datos/*.csv
for nombre in "${archivos[@]}"; do
    echo "unidades,$((70 + RANDOM % 20))" > "datos/$nombre.csv"
    if [[ $nombre != "$elegido" ]]; then
        huella "datos/$nombre.csv" >> registro.txt
    fi
done
tar -czf "${copias[1-i]}.tar.gz" datos/*.csv

# Los nombres cambian de función en cada ronda.
nombres=(correo caja compras ofertas reparto cobros agenda)
for ((i=6; i>0; i--)); do
    j=$((RANDOM % (i+1)))
    aux=${nombres[i]}
    nombres[i]=${nombres[j]}
    nombres[j]=$aux
done
asignar() { a=$1 b=$2 c=$3 d=$4 e=$5 f=$6 g=$7; }
asignar "${nombres[@]}"
{
    echo 'acceso,via,requiere'
    {
        echo "$a,-,en persona"
        echo "$b,-,en persona"
        echo "$c,1,$a"
        echo "$d,1,$a y $b"
        echo "$e,1,$c"
        echo "$e,2,$d"
        echo "$f,1,$c"
        echo "$f,2,$b"
        echo "$g,1,$c y $e"
        if (( RANDOM % 2 )); then echo "$g,2,$b"; fi
    } | sort
} > mapa.csv
huella "${insumos[@]}" > .sello
printf 'archivo=\ncopia=\nllave=\ntotal=\n' > respuestas.txt
echo 'Caso ficticio listo en trabajo/.'
