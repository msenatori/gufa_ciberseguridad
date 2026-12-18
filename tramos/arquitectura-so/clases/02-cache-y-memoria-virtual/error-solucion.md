# Solución: la explicación del informe

Las traducciones y la caché, acceso por acceso:

| Acceso | Página | Permiso | Física | Caché |
| --- | --- | --- | --- | --- |
| buscar 03 | 0, marco 21 | X: sí | 213 | línea 3 vacía: fallo |
| leer 17 | 1, marco 05 | L: sí | 057 | línea 7 vacía: fallo |
| escribir 17 | 1, marco 05 | E: sí | 057 | línea 7 con la 057: acierto |
| leer 25 | 2, en el disco | | | fallo de página; al repetir, la física es la del marco nuevo terminada en 5 |
| buscar 04 | 0, marco 21 | X: sí | 214 | línea 4 vacía: fallo |

Las equivocadas son **D**, **F** e **I**.

- **D está mal.** La página 2 no está sin asignar: está en el disco. Leer el 25 provoca un fallo de página, el sistema operativo trae la página a un marco, actualiza la tabla y repite la instrucción, que esta vez funciona. El programa sigue; solo tarda más. La que firmaría es C, su pareja, que es correcta. Para darse cuenta había que mirar el estado de la página 2 en la tabla: «en el disco» no es lo mismo que «sin asignar». El sistema operativo puede terminar un programa por un acceso a una página sin asignar, como la 3; una página que está en el disco, en cambio, se trae.
- **F está mal.** La página 0 tiene permisos L y X, sin E: escribir en el 03 provoca una excepción. Cada permiso se controla por separado, y el código se marca sin escritura justamente para que nadie lo pise. La que firmaría: «Escribir en el 03 no está permitido: la página 0 no tiene permiso de escritura». E, que parece decir lo mismo sobre otra página, es correcta porque la página 1 sí tiene E.
- **I está mal.** Con el 90 %, $t_{\text{medio}} = 4 + 0{,}1 \cdot 100 = 14$ ciclos. Con el 95 %, $4 + 0{,}05 \cdot 100 = 9$. Baja de 14 a 9, no a la mitad, porque los 4 ciclos de la caché se pagan siempre. Lo que sí se reduce a la mitad es la parte de los fallos, de 10 a 5 ciclos. La que firmaría: «El tiempo medio bajaría de 14 a 9 ciclos». Es la más convincente porque «la mitad de fallos» suena a «la mitad de tiempo».

Las correctas y su respaldo:

- **A:** página 1, marco 05: $5 \times 10 + 7 = 57$, la física 057.
- **B:** página 0, marco 21: $21 \times 10 + 3 = 213$.
- **C:** la página 2 figura «en el disco» en la tabla.
- **E:** la página 1 tiene permiso E.
- **G:** la lectura del 17 dejó la 057 en la línea 7; la escritura va a la misma física y acierta.
- **H:** la 07 va a la $21 \times 10 + 7 = 217$ y la 17, a la 057. Las dos terminan en 7 y van a la línea 7. La traducción conserva el desplazamiento, que acá es la última cifra, así que dos direcciones virtuales con la misma última cifra siempre comparten línea. Suena raro, porque están en marcos distintos, y por eso hay que comprobarla en vez de descartarla.
