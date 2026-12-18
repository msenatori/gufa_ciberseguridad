# Una resolución de referencia

Compará con lo que escribiste. Si tu programa o tu fórmula son distintos pero tu traza los sostiene, también valen.

## 1. La cuenta regresiva

| Buzón | Contenido | Línea |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 902 | OUT |
| 02 | 706 | LOOP BRZ QUIT |
| 03 | 207 | SUB ONE |
| 04 | 902 | OUT |
| 05 | 602 | BRA LOOP |
| 06 | 000 | QUIT HLT |
| 07 | 001 | ONE DAT 1 |

QUIT quedó en el buzón 06 y ONE en el 07: por eso BRZ QUIT es 706 y SUB ONE es 207. LOOP es el buzón 02, así que BRA LOOP es 602.

Traza con la entrada 3. Ninguna instrucción escribe en la memoria.

| # | PC al empezar | Instrucción | ACC después | Salida | PC al terminar |
| --- | --- | --- | --- | --- | --- |
| 1 | 00 | 901 INP | 3 | | 01 |
| 2 | 01 | 902 OUT | 3 | 3 | 02 |
| 3 | 02 | 706 BRZ 06 (no salta) | 3 | | 03 |
| 4 | 03 | 207 SUB 07 | 2 | | 04 |
| 5 | 04 | 902 OUT | 2 | 2 | 05 |
| 6 | 05 | 602 BRA 02 | 2 | | 02 |
| 7 | 02 | 706 BRZ 06 (no salta) | 2 | | 03 |
| 8 | 03 | 207 SUB 07 | 1 | | 04 |
| 9 | 04 | 902 OUT | 1 | 1 | 05 |
| 10 | 05 | 602 BRA 02 | 1 | | 02 |
| 11 | 02 | 706 BRZ 06 (no salta) | 1 | | 03 |
| 12 | 03 | 207 SUB 07 | 0 | | 04 |
| 13 | 04 | 902 OUT | 0 | 0 | 05 |
| 14 | 05 | 602 BRA 02 | 0 | | 02 |
| 15 | 02 | 706 BRZ 06 (salta) | 0 | | 06 |
| 16 | 06 | 000 HLT | 0 | | 07 |

Salen 3, 2, 1 y 0, y la CPU ejecuta 16 instrucciones.

**La fórmula.** INP y el primer OUT se ejecutan una vez: 2 instrucciones. Cada vez que el acumulador no vale 0 hay una vuelta de 4 instrucciones (BRZ que no salta, SUB, OUT, BRA), y con la entrada $n$ hay $n$ vueltas. Al final, BRZ salta y se ejecuta HLT: 2 instrucciones más. En total:

$$
2 + 4n + 2 = 4n + 4
$$

Con $n = 0$ da 4 (INP, OUT, BRZ que salta, HLT) y con $n = 1$ da 8. Para $n = 3$ da 16, como en la traza.

**Lo que no demuestra.** La fórmula vale para entradas de 0 a 999, las que caben en un buzón. Las trazas no dicen qué hace un simulador con una entrada que no cabe: eso depende de cada simulador.

## 2. Los operandos de otra CPU

LD y ST de la Beta usan dos registros, `ra` y `rc`, y una constante de 16 bits. En la forma simbólica, LD se escribe `LD(ra, constante, rc)`. El texto aclara que ST pone primero `rc`, porque es de donde sale el dato, y después la constante y `ra`: `ST(rc, constante, ra)`.

- **Dirección:** en las dos, la CPU suma el contenido del registro `ra` y la constante. En el ejemplo, LD suma el contenido de R31 y la constante 0x1008, y la dirección queda en 0x1008. En la Beta, R31 siempre vale 0.
- **LD:** el dato que devuelve la memoria va al registro `rc`.
- **ST:** el dato sale del registro `rc` y va a la memoria, en la dirección calculada.

| | De dónde sale la dirección | Adónde va el dato que se carga | De dónde sale el dato que se guarda |
| --- | --- | --- | --- |
| LMC | Las dos últimas cifras de la instrucción | Al acumulador | Del acumulador |
| Beta | Un registro más una constante de la instrucción | Al registro `rc` | Del registro `rc` |

**Operando constante.** En la Beta, ADDC trae el número dentro de la instrucción: el texto da el ejemplo de sumar el contenido de R1 y la constante −3 y dejar el resultado en R3. En la LMC no hay nada parecido: para sumar 1 al acumulador, se reserva un buzón con un 1 (por ejemplo, el 07 con 001) y se usa ADD 07, como hace la cuenta regresiva con ONE.

> **Fuente:** [Computation Structures, unidad 9, diapositivas anotadas](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/pages/c9/c9s1/), de Chris Terman, MIT OpenCourseWare. Solo se enlaza ([CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.es)); el resumen y el cuadro son propios.

## 3. Tu programa

Una versión posible:

| Buzón | Contenido | Nombre |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 310 | STA 10 |
| 02 | 901 | INP |
| 03 | 110 | ADD 10 |
| 04 | 310 | STA 10 |
| 05 | 901 | INP |
| 06 | 110 | ADD 10 |
| 07 | 902 | OUT |
| 08 | 000 | HLT |
| 10 | (dato) | suma parcial |

HLT está en el 08 y el dato en el 10. No hay saltos, así que el contador de programa recorre del 00 al 08 y se detiene: nunca llega al 10.

Con 4, 5 y 6 la salida esperada es 15. Un programa que sumara solo los dos últimos mostraría 11, así que esas entradas los distinguen. Con 0, 5 y 6 no se distinguirían: los dos darían 11.

## 4. El programa de la cantina

**No lo firmaría.** El contador de programa no se detiene después de mostrar el total: no hay HLT antes de los datos. Traza con el precio 20:

| PC al empezar | Instrucción | Qué hace | ACC después | Salida | PC al terminar |
| --- | --- | --- | --- | --- | --- |
| 00 | 901 INP | Toma el 20 | 20 | | 01 |
| 01 | 106 ADD 06 | Suma el recargo, 15 | 35 | | 02 |
| 02 | 902 OUT | Muestra el total | 35 | 35 | 03 |
| 03 | 105 ADD 05 | El «precio de lista» se ejecuta: suma el contenido del buzón 05, que es 0 | 35 | | 04 |
| 04 | 902 OUT | El «código de sucursal» se ejecuta: muestra otra vez | 35 | 35 | 05 |
| 05 | 000 HLT | El «descuento» se ejecuta: se detiene | 35 | | 06 |

El 35 sale dos veces. La prueba de la encargada solo miró si aparecía 35. Que se detenga depende de que el descuento valga 0, que justo es HLT.

Con el precio de lista en 520, el buzón 03 pasa a ser LDA 20. El buzón 20 nunca se escribió y vale 0, así que la segunda salida es 0: el cliente vería 35 y después 0. Lo que decide no es lo que dicen los comentarios sino adónde llega el contador de programa.

**La versión que firmaría.** HLT en el 03, los datos después, y la dirección del recargo corregida, porque se movió del 06 al 07:

| Buzón | Contenido | Qué es |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 107 | ADD 07 (recargo) |
| 02 | 902 | OUT |
| 03 | 000 | HLT |
| 04 | 105 | Dato: precio de lista |
| 05 | 902 | Dato: código de sucursal |
| 06 | 000 | Dato: descuento |
| 07 | 015 | Dato: recargo |

**Su prueba.** Con el precio 20 sale 35 una sola vez y la máquina se detiene en el buzón 03. Con el precio de lista en 520 la salida es la misma, porque el contador de programa ya no llega al buzón 04. Lo que estas pruebas no muestran: si el recargo es el correcto para el negocio, ni qué pasa con un precio que, sumado al recargo, pase de 999.
