# ¿Dirección o valor?

Caso ficticio. En la cantina del club, un programa suma lo vendido a la mañana y a la tarde. Ocupa los buzones 00 a 03, y los números están en los buzones 05 y 06:

| Buzón | Contenido | Nombre |
| --- | --- | --- |
| 00 | 505 | LDA 05 |
| 01 | 106 | ADD 06 |
| 02 | 902 | OUT |
| 03 | 000 | HLT |
| 04 | 000 | (sin usar) |
| 05 | 012 | (dato: ventas de la mañana) |
| 06 | 030 | (dato: ventas de la tarde) |

¿Qué número sale?

## Las dos cifras son una dirección

En las instrucciones que usan un buzón, como LDA y ADD, las dos últimas cifras indican su dirección. LDA 05 no carga el número 5: carga **lo que hay en el buzón 05**. ADD 06 no suma 6: suma **lo que hay en el buzón 06**.

Esta es la primera fila de la traza, resuelta:

| PC al empezar | Instrucción | Qué hace | ACC después |
| --- | --- | --- | --- |
| 00 | 505 LDA 05 | Copia al acumulador el contenido del buzón 05 | 12 |
| 01 | 106 ADD 06 | ? | ? |

Completá en papel la segunda fila antes de seguir: qué hace y cuánto vale el acumulador. Vas a necesitarla en el chequeo.

Para no confundirte, preguntate en cada instrucción: «¿este número es el nombre de un buzón o lo que hay adentro?». En la tabla de la lectura anterior, $M[05]$ es el contenido del buzón 05; el 05 solo es su nombre.

## Hacia dónde va la copia

LDA y STA mueven un número entre la memoria y el acumulador, en sentidos opuestos:

- LDA copia **de la memoria al acumulador**: $\mathrm{ACC} \leftarrow M[xx]$. El buzón queda igual.
- STA copia **del acumulador a la memoria**: $M[xx] \leftarrow \mathrm{ACC}$. El acumulador queda igual y lo que había en el buzón se pierde.

Copiar nunca borra el origen, pero siempre pisa el destino. Si STA escribe en un buzón que tenía algo importante, eso ya no está.

## Si querés sumar 1

Como las dos últimas cifras de ADD indican una dirección, la LMC no tiene una instrucción que diga «sumá 1». Para sumar 1 hay que guardar un 1 en algún buzón y sumar ese buzón. Otras CPU sí tienen instrucciones que traen el número dentro de la instrucción misma, un **operando constante**. En la práctica vas a comparar las dos ideas.

## Cuántos buzones se pueden nombrar

La dirección ocupa dos cifras decimales, de 00 a 99. Por eso la máquina tiene exactamente

$$
10^2 = 100
$$

buzones: con dos cifras no se puede escribir la dirección 100. Las computadoras reales trabajan en binario, con dos símbolos, 0 y 1. Si una dirección tiene $n$ bits, se pueden nombrar

$$
2^n
$$

lugares distintos de la memoria. Con 4 bits, por ejemplo, hay $2^4 = 16$ direcciones, de 0000 a 1111. Cada bit que se agrega duplica la cantidad.

> **Fuente:** la máquina y la idea de guardar un 1 en un buzón para poder sumarlo salen de [Little man computer](https://es.wikipedia.org/wiki/Little_man_computer), de colaboradores de Wikipedia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Cambios: recorte, caso de la cantina, traza a medio hacer y cuentas de direcciones propias.
