#!/usr/bin/env bash
source "$(dirname "$0")/comun.sh"
tmp=$(mktemp -d "${TMPDIR:-/tmp}/almacen.XXXXXXXX")
[[ $tmp == /* ]] || tmp=$PWD/$tmp
trap 'rm -rf "$tmp"' EXIT
cp *.sh "$tmp/"
cd "$tmp"

# Conservar todo si el directorio existe pero no se puede listar.
mkdir trabajo bin
printf 'respuesta previa\nsegunda línea\n' > original
cp original trabajo/respuestas.txt
comprobar_conservacion() {
    cmp original trabajo/respuestas.txt
    ls -A trabajo > listado
    printf 'respuestas.txt\n' | cmp - listado
}
chmod 300 trabajo
estado=0
bash preparar.sh >/dev/null 2>&1 || estado=$?
chmod 700 trabajo
[[ $estado != 0 ]] || fallar 'Aceptó trabajo con respuestas previas.'
comprobar_conservacion

# Incluso si el usuario puede leer con modo 300, forzar el fallo sin salida.
printf '%s\n' '#!/bin/sh' 'echo listado-fallido >&2' 'exit 1' > bin/ls
chmod +x bin/ls
if PATH="$tmp/bin:$PATH" bash preparar.sh >salida 2>&1; then
    fallar 'Aceptó un listado fallido.'
fi
grep -qx listado-fallido salida
comprobar_conservacion

# CDPATH no debe cambiar ni la ubicación del laboratorio ni la de trabajo.
mkdir -p alternativo/trabajo alternativo/local
mkdir local
cp *.sh local/
CDPATH="$tmp/alternativo" bash local/preparar.sh
comprobar_alternativo() {
    ls -A "$tmp/alternativo/trabajo" > "$tmp/listado"
    ls -A "$tmp/alternativo/local" >> "$tmp/listado"
    [[ ! -s $tmp/listado ]] || fallar 'Se escribió fuera del laboratorio.'
}
comprobar_alternativo
cd ./local/trabajo
rechazar() {
    if bash ../check.sh >/dev/null 2>&1; then fallar "Aceptó $1"; fi
}
rechazar 'la instancia inicial'
ruta=$(awk 'NR==FNR {ok[$2]=1; next} !ok[$2] {print $2}' registro.txt cierre.sha256)
for copia in *.tar.gz; do
    tar -xOzf "$copia" "$ruta" > ensayo/prueba.csv
    if ! cmp -s "$ruta" ensayo/prueba.csv; then break; fi
done
# Solo una raíz tiene un dependiente exclusivo por vía única.
llave=$(awk -F, 'NR>1 {n[$1]++; r[$1]=$3; if($2=="-") raiz[$1]=1}
END {for(i in r) if(n[i]==1 && (r[i] in raiz)) print r[i]}' mapa.csv)
total=4
[[ $(grep -c ',2,' mapa.csv) == 2 ]] || total=3
printf 'archivo=%s\ncopia=%s\nllave=%s\ntotal=%s\n' "${ruta##*/}" "$copia" "$llave" "$total" > respuestas.txt
rechazar 'solo el informe'
cp ensayo/prueba.csv "$ruta"
CDPATH="$tmp/alternativo" bash ../check.sh
comprobar_alternativo
cp respuestas.txt correcto
sed "s/total=.*/total=$((total+1))/" correcto > respuestas.txt
rechazar 'contar el origen'
sed "s/copia=.*/copia=otra/" correcto > respuestas.txt
rechazar 'otra copia'
cp correcto respuestas.txt
otro=$(awk 'NR==1 {print $2}' registro.txt)
cp "$otro" aprobado
tar -xOzf "$copia" "$otro" > "$otro"
rechazar 'volver todo al cierre'
cp aprobado "$otro"
bash ../check.sh
echo x >> mapa.csv
rechazar 'editar el mapa'
echo 'Pruebas completas.'
