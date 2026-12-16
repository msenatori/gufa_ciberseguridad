#!/usr/bin/env bash
source "$(dirname "$0")/comun.sh"
for dir in trabajo trabajo/datos trabajo/ensayo; do
    [[ -d $dir && ! -L $dir ]] || fallar 'Revisá las carpetas.'
done
cd ./trabajo
for archivo in .sello "${insumos[@]}" datos/{arroz,sal,yerba}.csv ensayo/prueba.csv respuestas.txt; do
    [[ -f $archivo && ! -L $archivo ]] || fallar 'Faltan archivos regulares o hay enlaces.'
done
huella "${insumos[@]}" | cmp -s - .sello || fallar 'Cambiaron los datos de referencia.'
huella -c registro.txt >/dev/null || fallar 'Revisá los cambios aprobados.'
ruta=$(awk 'NR==FNR {actual[$2]=1; next} !($2 in actual) {print $2}' registro.txt cierre.sha256)
huella "$ruta" | grep -Fxq -f cierre.sha256 || fallar 'Revisá la restauración.'
cmp -s ensayo/prueba.csv "$ruta" || fallar 'El ensayo no coincide con la restauración.'
coincide=no
for copia in norte.tar.gz sur.tar.gz; do
    if tar -xOzf "$copia" "$ruta" | cmp -s - "$ruta"; then coincide=si; break; fi
done

[[ $coincide == si ]] || fallar "Ninguna copia coincide."

# Una vía sirve si ninguno de sus requisitos está perdido.
resultado=$(awk -F, '
NR > 1 {
    nombres[$1]=1
    if ($2 != "-") { filas[++n]=$1; requisitos[n]=$3 }
}
END {
    for (x in nombres) {
        for (i in perdido) delete perdido[i]
        perdido[x]=1
        total=0
        do {
            cambios=0
            for (y in nombres) {
                if (y in perdido) continue
                tiene=0
                salida=0
                for (i=1; i<=n; i++) if (filas[i]==y) {
                    tiene=1
                    sirve=1
                    m=split(requisitos[i], r, / y /)
                    for (j=1; j<=m; j++) if (r[j] in perdido) sirve=0
                    if (sirve) salida=1
                }
                if (tiene && !salida) { perdido[y]=1; total++; cambios++ }
            }
        } while (cambios)
        if (total > mayor) { mayor=total; llave=x }
    }
    print "llave=" llave
    print "total=" mayor
}' mapa.csv)
printf 'archivo=%s\ncopia=%s\n%s\n' "${ruta##*/}" "$copia" "$resultado" |
    cmp -s - respuestas.txt || fallar 'Revisá las cuatro líneas del informe.'
echo 'Restauración, cambios aprobados e informe correctos.'
