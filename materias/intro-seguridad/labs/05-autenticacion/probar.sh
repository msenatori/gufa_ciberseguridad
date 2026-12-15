#!/bin/sh
set -eu
lab=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"

rechazar() {
    if sh "$lab/$1.sh" >/dev/null 2>&1; then
        echo "Se aceptó un caso inválido: $2" >&2
        exit 1
    fi
}

resolver() {
    # Contrastar la consigna usando solo las actas públicas.
    awk '
    NR == 1 {print}
    $1 == "Caso" {caso=$2; n=0; next}
    NR > 2 {
        id[$2]=$1; dato[$2]=$3
        if (++n==5) {
            print caso, (dato["Inventario"]=="distinta"?"agenda":"ambas"), id["Inventario"],
                  (dato["Prueba"]=="memoria"?"uno":"dos"), id["Prueba"],
                  (dato["Respaldo"]=="telefono"?"perdido":"disponible"), id["Respaldo"],
                  (dato["Cierre"]+0 < dato["Retorno"]+0?"pendiente":"cubre"), id["Retorno"], id["Cierre"]
        }
    }' trabajo/actas.txt > trabajo/respuestas.txt
    sh "$lab/check.sh"
}

mkdir externo
echo intacto > externo/testigo
ln -s externo trabajo
rechazar preparar directorio
rechazar check directorio
test -L trabajo
unlink trabajo
mkdir trabajo
ln -s ../externo/testigo trabajo/respuestas.txt
rechazar preparar enlace
test -L trabajo/respuestas.txt
unlink trabajo/respuestas.txt
sh "$lab/preparar.sh"
rechazar check vacio
resolver
cp trabajo/respuestas.txt primera
cp trabajo/actas.txt original
rechazar preparar repeticion
cmp original trabajo/actas.txt
cmp primera trabajo/respuestas.txt
sed '2s/ ambas / incorrecta /;2s/ agenda / incorrecta /' primera > trabajo/respuestas.txt
rechazar check etiqueta
awk 'NR==2 {$2=($2=="ambas"?"agenda":"ambas")}1' primera > trabajo/respuestas.txt
rechazar check alcance
awk 'NR==2 {$4=($4=="dos"?"uno":"dos")}1' primera > trabajo/respuestas.txt
rechazar check factores
awk 'NR==4 {$6=($6=="perdido"?"disponible":"perdido")}1' primera > trabajo/respuestas.txt
rechazar check respaldo
awk 'NR==3 {$8=($8=="cubre"?"pendiente":"cubre")}1' primera > trabajo/respuestas.txt
rechazar check intervalo
awk 'NR==4 {$9=$10}1' primera > trabajo/respuestas.txt
rechazar check referencia
sed '3d' primera > trabajo/respuestas.txt
rechazar check omision
awk 'NR==2 {fila=$0} NR==3 {$0=fila}1' primera > trabajo/respuestas.txt
rechazar check duplicado
cp primera trabajo/respuestas.txt
echo cambio >> trabajo/actas.txt
rechazar check alteracion
cp original trabajo/actas.txt
for archivo in respuestas.txt actas.txt; do
    mv "trabajo/$archivo" copia
    ln -s "../copia" "trabajo/$archivo"
    rechazar check enlace
    test -L "trabajo/$archivo"
    unlink "trabajo/$archivo"
    ln copia "trabajo/$archivo"
    rechazar check compartido
    unlink "trabajo/$archivo"
    mv copia "trabajo/$archivo"
done
cmp primera trabajo/respuestas.txt
cmp original trabajo/actas.txt
mv trabajo anterior
ln -s anterior trabajo
rechazar check carpeta
unlink trabajo
sh "$lab/preparar.sh"
cp primera trabajo/respuestas.txt
rechazar check serie
resolver
test "$(cat externo/testigo)" = intacto
echo "Dos series, rechazos y preservación: OK."
