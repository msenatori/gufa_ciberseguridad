# Solución: la explicación del comparador

La traza con los datos del enunciado:

| PC al empezar | Instrucción | ACC después | Memoria que cambia | Salida | PC al terminar |
| --- | --- | --- | --- | --- | --- |
| 00 | 510 LDA 10 | 42 | | | 01 |
| 01 | 211 SUB 11 | 0 | | | 02 |
| 02 | 705 BRZ 05 (salta) | 0 | | | 05 |
| 05 | 512 LDA 12 | 777 | | | 06 |
| 06 | 902 OUT | 777 | | 777 | 07 |
| 07 | 000 HLT | 777 | | | 08 |

Las equivocadas son **B**, **D** y **F**.

- **B está mal.** SUB cambia el acumulador, no la memoria: $\mathrm{ACC} \leftarrow \mathrm{ACC} - M[11]$. En la fila del 01 no cambia ningún buzón; el 11 sigue valiendo 42 y el acumulador pasa a 0. La que firmaría: «Después del 01, el acumulador vale 0 y el buzón 11 sigue en 42». Para darse cuenta había que mirar qué lado de la flecha cambia. La parecida que sí es correcta es E: ahí también se dice qué pasa con el buzón leído, y LDA no lo cambia.
- **D está mal.** BRZ saltó: el contador de programa pasó de 02 a 05, y el 03 nunca aparece en la traza. Que una instrucción esté «justo después» en la tabla no dice que se ejecute: lo decide el contador de programa. La que firmaría: «Con estos datos, la instrucción del 03 no se ejecuta». C, que habla del mismo salto, es correcta.
- **F está mal.** LDA 12 copia el 777 al acumulador como dato; no lo ejecuta. La CPU solo ejecuta lo que busca en el buzón que señala el contador de programa, y el contador nunca llega al 12. Además, 777 sí se puede leer como instrucción: sería BRZ 77. La que firmaría: «En el 05, el 777 se carga como dato; la máquina sigue con el OUT del 06 y se detiene en el 07». Es el error más convincente porque mezcla una idea de la clase (un número puede ser instrucción) con el momento equivocado (cargarlo no es ejecutarlo).

Las correctas y su respaldo:

- **A:** fila del 00, el acumulador pasa a 42.
- **C:** fila del 02, el acumulador vale 0 y el contador de programa pasa a 05.
- **E:** fila del 05, el acumulador pasa a 777 y ningún buzón cambia.
- **G:** la traza tiene seis filas.
- **H:** con 40 en el buzón 11, SUB deja $42 - 40 = 2$, BRZ no salta, OUT muestra 2 y HLT se ejecuta en el 04: son las instrucciones de los buzones 00 a 04, cinco en total. Una afirmación correcta puede sonar tan rebuscada como una equivocada: hay que comprobarla igual.
