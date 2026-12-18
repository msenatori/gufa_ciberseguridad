# La explicación del comparador

Caso ficticio. Este programa compara dos números guardados en la memoria. Si son iguales, muestra un código de aviso; si no, muestra la diferencia.

| Buzón | Contenido | Nombre |
| --- | --- | --- |
| 00 | 510 | LDA 10 |
| 01 | 211 | SUB 11 |
| 02 | 705 | BRZ 05 |
| 03 | 902 | OUT |
| 04 | 000 | HLT |
| 05 | 512 | LDA 12 |
| 06 | 902 | OUT |
| 07 | 000 | HLT |
| 10 | 042 | Dato |
| 11 | 042 | Dato |
| 12 | 777 | Dato: código de aviso |

Alguien pidió una explicación de lo que hace el programa y recibió esta, ordenada y segura. **Tiene tres afirmaciones equivocadas.**

- **A.** Después de la instrucción del buzón 00, el acumulador vale 42, porque LDA 10 copia el contenido del buzón 10.
- **B.** Después de la instrucción del buzón 01, el buzón 11 queda en 0, porque la resta se guarda donde estaba el número restado.
- **C.** En el buzón 02, la CPU salta al 05 porque el acumulador vale 0.
- **D.** La instrucción del buzón 03 se ejecuta una vez, porque viene justo después de la comparación.
- **E.** En el buzón 05, LDA 12 carga 777 en el acumulador, y el buzón 12 sigue valiendo 777.
- **F.** Como 777 no es una instrucción válida, la CPU se detiene apenas lo carga en el buzón 05.
- **G.** La CPU ejecuta seis instrucciones en total.
- **H.** Si el buzón 11 valiera 040, la salida sería 2 y la CPU ejecutaría cinco instrucciones.

Antes de hacer la traza, anotá tu veredicto para cada afirmación. Después hacé la traza completa. Para cada afirmación equivocada, citá la fila de tu traza que la refuta y escribí la afirmación que sí firmarías. Para cada afirmación correcta, señalá qué fila la respalda. Guardá tu dictamen antes de abrir la solución.
