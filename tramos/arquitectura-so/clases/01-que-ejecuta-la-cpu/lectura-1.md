# Cien buzones y un contador

Caso ficticio. En el club del barrio tienen una computadora muy simple para una sola cuenta: entra la cantidad de socios inscriptos, entra la de quienes ya pagaron la cuota y sale cuántos faltan. ¿Qué hace la máquina, paso a paso, para dar ese número?

## La máquina de esta clase

Como dice el video, una CPU real ejecuta miles de millones de instrucciones por segundo: es imposible seguirla con lápiz. Por eso vamos a usar un modelo hecho para enseñar: la computadora del hombrecito (*Little Man Computer*, LMC), que Stuart Madnick creó en 1965. Imaginá a una persona encerrada en una sala de correo, con esto alrededor:

- **La memoria**: 100 buzones numerados de 00 a 99. Cada buzón guarda un número de tres cifras, de 000 a 999. El número del buzón es su **dirección** (*address*). Lo que hay adentro es su **contenido**.
- **El [acumulador](https://es.wikipedia.org/wiki/Acumulador_(inform%C3%A1tica))** (*accumulator*): una calculadora que solo suma y resta y guarda un único número.
- **El [contador de programa](https://es.wikipedia.org/wiki/Contador_de_programa)** (*program counter*, PC): guarda la dirección del buzón donde está la próxima instrucción.
- Una bandeja de **entrada**, donde alguien deja números, y una de **salida**, donde aparecen los resultados.

El acumulador y el contador de programa son **registros** (*registers*): lugares de trabajo que están en la CPU, no en la memoria.

## Qué dice una instrucción

Una instrucción es un número de tres cifras guardado en un buzón. La primera cifra es el [código de operación](https://es.wikipedia.org/wiki/C%C3%B3digo_de_operaci%C3%B3n) (*opcode*): dice qué hacer. En las instrucciones que usan un buzón, las dos últimas cifras, que abajo se escriben $xx$, indican su dirección. $M[xx]$ se lee «el contenido del buzón $xx$», y la flecha $\leftarrow$ se lee «pasa a valer».

| Código | Nombre | Qué hace | En símbolos |
| --- | --- | --- | --- |
| 1xx | ADD | Suma al acumulador el contenido del buzón xx | $\mathrm{ACC} \leftarrow \mathrm{ACC} + M[xx]$ |
| 2xx | SUB | Resta al acumulador el contenido del buzón xx | $\mathrm{ACC} \leftarrow \mathrm{ACC} - M[xx]$ |
| 3xx | STA | Guarda el acumulador en el buzón xx. Lo que había ahí se pierde | $M[xx] \leftarrow \mathrm{ACC}$ |
| 5xx | LDA | Copia el contenido del buzón xx al acumulador | $\mathrm{ACC} \leftarrow M[xx]$ |
| 6xx | BRA | Salta: la próxima instrucción es la del buzón xx | $\mathrm{PC} \leftarrow xx$ |
| 7xx | BRZ | Salta al buzón xx solo si el acumulador vale 0 | si $\mathrm{ACC} = 0$, $\mathrm{PC} \leftarrow xx$ |
| 901 | INP | Toma un número de la entrada y lo pone en el acumulador | $\mathrm{ACC} \leftarrow$ entrada |
| 902 | OUT | Copia el acumulador a la salida | salida $\leftarrow \mathrm{ACC}$ |
| 000 | HLT | Se detiene | |

Hay una instrucción más, 8xx, que en esta clase no usamos. ADD y SUB no cambian el buzón que leen. Las nueve de la tabla alcanzan para todos los programas de la clase. En esta clase las cuentas no pasan de 999 ni bajan de 0.

## El ciclo: buscar, decodificar, ejecutar

La CPU no lee el programa entero. Repite siempre el mismo ciclo, que se llama de búsqueda y ejecución (*fetch-decode-execute*):

1. Mira el contador de programa.
2. **Busca** la instrucción que está en ese buzón.
3. Suma 1 al contador de programa, para que señale el buzón siguiente.
4. **Decodifica** la instrucción: identifica el código de operación y la dirección, si la hay.
5. **Ejecuta** la instrucción. Si es un salto, cambia el contador de programa.
6. Vuelve al paso 1, salvo que la instrucción sea HLT.

Los pasos 2 y 3, en símbolos:

$$
\text{instrucción} \leftarrow M[\mathrm{PC}] \qquad \mathrm{PC} \leftarrow \mathrm{PC} + 1
$$

```mermaid
flowchart LR
  accTitle: El ciclo de búsqueda y ejecución
  accDescr: La CPU mira el contador de programa, busca la instrucción de ese buzón, suma 1 al contador, decodifica y ejecuta. Si la instrucción no es HLT, vuelve a empezar; si es HLT, se detiene.
  A[Mirar el PC] --> B[Buscar la instrucción en ese buzón]
  B --> C[Sumar 1 al PC]
  C --> D[Decodificar]
  D --> E[Ejecutar]
  E -->|no es HLT| A
  E -->|HLT| F[Detenerse]
```

La máquina arranca con el contador de programa en 00.

## Un caso resuelto

El programa del club ocupa los buzones 00 a 07. Los buzones 08 y 09 empiezan vacíos y sirven para guardar los dos números.

| Buzón | Contenido | Nombre |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 308 | STA 08 |
| 02 | 901 | INP |
| 03 | 309 | STA 09 |
| 04 | 508 | LDA 08 |
| 05 | 209 | SUB 09 |
| 06 | 902 | OUT |
| 07 | 000 | HLT |

Entran 30 inscriptos y después 18 que ya pagaron. Antes de seguirlo, mi predicción es que sale 12. Ahora sigo la máquina, no mi intención. Cada fila es una vuelta del ciclo:

| PC al empezar | Instrucción | Qué hace | ACC después | Memoria que cambia | Salida | PC al terminar |
| --- | --- | --- | --- | --- | --- | --- |
| 00 | 901 INP | Toma el 30 de la entrada | 30 | | | 01 |
| 01 | 308 STA 08 | Guarda el acumulador en el buzón 08 | 30 | $M[08] = 30$ | | 02 |
| 02 | 901 INP | Toma el 18 y pisa el 30 del acumulador | 18 | | | 03 |
| 03 | 309 STA 09 | Guarda el acumulador en el buzón 09 | 18 | $M[09] = 18$ | | 04 |
| 04 | 508 LDA 08 | Trae de vuelta el 30 | 30 | | | 05 |
| 05 | 209 SUB 09 | Resta el contenido del buzón 09 | 12 | | | 06 |
| 06 | 902 OUT | Copia el acumulador a la salida | 12 | | 12 | 07 |
| 07 | 000 HLT | Se detiene | 12 | | | 08 |

Tres cosas para mirar en la traza:

- STA no cambia el acumulador: después de la fila 01 sigue en 30. Lo que cambia es el buzón 08.
- El segundo INP pisa el primer número en el acumulador. Por eso hacía falta guardarlo antes en el buzón 08 y traerlo de vuelta en la fila 04.
- El contador de programa ya vale una más apenas se busca la instrucción. Mientras la CPU ejecuta la del buzón 05, el PC ya dice 06. Si la instrucción es un salto, lo cambia durante la ejecución.

En cada vuelta, la CPU solo conoce el buzón que señala el contador de programa. No sabe qué viene después ni para qué sirve el programa.

> **Fuente:** adaptado de [Little man computer](https://es.wikipedia.org/wiki/Little_man_computer), de colaboradores de Wikipedia, y de la tabla de instrucciones de [Little Man Computer](https://en.wikipedia.org/w/index.php?title=Little_Man_Computer&oldid=1390085751), en inglés, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Cambios: recorte y traducción, notación en símbolos, caso del club, diagrama y traza propios.
