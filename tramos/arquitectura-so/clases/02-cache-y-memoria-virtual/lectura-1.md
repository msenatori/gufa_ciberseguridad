# Una mesa chica al lado de la CPU

Como dice el video, la memoria principal, la DRAM, tarda unos 100 nanosegundos en responder, y para una CPU actual eso es demasiado. Según el artículo de Wikipedia sobre la caché, un procesador de 4 GHz puede esperar cientos de ciclos de reloj hasta tener un dato que está en la DRAM. Y la CPU va a la memoria todo el tiempo: en la clase anterior viste que cada vuelta del ciclo empieza buscando una instrucción en un buzón, y que LDA, STA, ADD y SUB además leen o escriben otro.

La salida es una memoria chica y rápida al lado de la CPU, la **caché** (*cache*), que guarda copias de los buzones usados hace poco. Es más cara por lugar, por eso es chica.

## La caché de esta clase

Seguimos con la computadora del hombrecito: 100 buzones, de 00 a 99. Le agregamos una caché de juguete, que es un modelo para seguir a mano:

- Tiene **10 líneas** (*cache lines*), numeradas de 0 a 9. Cada línea guarda la copia de **un** buzón.
- Cada buzón tiene **una sola línea posible**: la de su última cifra. El buzón 37 solo puede ir a la línea 7. Así funciona una caché de **correspondencia directa** (*direct-mapped*): al bloque $i$ le toca la línea $i \bmod n$, con $n$ líneas. Acá $n = 10$.
- Junto con la copia, la línea guarda una **etiqueta** (*tag*): la primera cifra del buzón. Si la línea 7 tiene etiqueta 3, guarda una copia del buzón 37.

Cada vez que la CPU lee o escribe un buzón, mira su línea:

- Si la línea tiene la etiqueta de ese buzón, es un **acierto** (*hit*): la caché responde rápido.
- Si está vacía o tiene otra etiqueta, es un **fallo** (*miss*): la caché pide el buzón a la memoria, que es lenta, y lo copia en esa línea. Lo que había en la línea se pisa.

En esta clase, una escritura con STA cuenta igual que una lectura: es un acceso, y después el buzón queda copiado en su línea. Cuándo se actualiza la memoria después de escribir en la caché es una decisión de diseño aparte, que acá no seguimos.

```mermaid
flowchart LR
  accTitle: Qué hace la caché con cada acceso
  accDescr: La CPU pide un buzón. La caché mira la línea de su última cifra. Si la etiqueta coincide, es un acierto y responde rápido. Si no, es un fallo: trae el buzón de la memoria, lo copia en la línea y responde.
  A[La CPU pide un buzón] --> B[Mirar la línea de su última cifra]
  B -->|la etiqueta coincide| C[Acierto: responde la caché]
  B -->|vacía u otra etiqueta| D[Fallo: traer de la memoria]
  D --> E[Copiar en la línea]
  E --> F[Responder]
```

## Un caso resuelto

Es el programa del club de la clase anterior: ocupa los buzones 00 a 07 y guarda los dos números en el 08 y el 09. Entran 30 y 18. La caché empieza vacía.

Mi predicción: como el programa no repite nada, casi todo va a ser fallo. Ahora anoto **todos** los accesos en orden, no solo las instrucciones. Cada búsqueda de instrucción es un acceso, y STA, LDA y SUB suman otro:

| # | Acceso | Buzón | Línea | Qué había en la línea | Resultado |
| --- | --- | --- | --- | --- | --- |
| 1 | buscar INP | 00 | 0 | vacía | fallo |
| 2 | buscar STA 08 | 01 | 1 | vacía | fallo |
| 3 | escribir | 08 | 8 | vacía | fallo |
| 4 | buscar INP | 02 | 2 | vacía | fallo |
| 5 | buscar STA 09 | 03 | 3 | vacía | fallo |
| 6 | escribir | 09 | 9 | vacía | fallo |
| 7 | buscar LDA 08 | 04 | 4 | vacía | fallo |
| 8 | leer | 08 | 8 | el 08 (etiqueta 0) | **acierto** |
| 9 | buscar SUB 09 | 05 | 5 | vacía | fallo |
| 10 | leer | 09 | 9 | el 09 (etiqueta 0) | **acierto** |
| 11 | buscar OUT | 06 | 6 | vacía | fallo |
| 12 | buscar HLT | 07 | 7 | vacía | fallo |

Doce accesos, dos aciertos. Los únicos aciertos son las lecturas de los buzones que el programa había escrito antes. Los otros diez son la primera vez que se toca cada buzón: ninguna caché puede tener algo que nunca se pidió. Esos se llaman fallos **forzosos** (*compulsory misses*).

## Una línea, un buzón

Ahora, otro caso ficticio. Un programa lee el buzón 08, después el 18 y después otra vez el 08. Los dos terminan en 8, así que comparten la línea 8:

| Acceso | Línea 8 antes | Resultado | Línea 8 después |
| --- | --- | --- | --- |
| leer 08 | vacía | fallo | el 08 |
| leer 18 | el 08 | fallo | el 18 |
| leer 08 | el 18 | fallo | el 08 |

Tres fallos, aunque las otras nueve líneas estén vacías. El 18 echó al 08, y después el 08 echó al 18. Es un fallo **por conflicto** (*conflict miss*): pasa en esta caché porque cada buzón tiene una sola línea posible. El tercer tipo es el fallo **por capacidad**: el programa usa a la vez más buzones de los que entran en la caché.

## Cuánto se gana

¿Vale la pena una caché si a veces falla? Depende de cuánto falla. Si la caché tarda $t_c$, un fallo agrega el tiempo de ir a la memoria, $t_m$, y $f$ es la fracción de accesos que fallan, el tiempo medio de acceso es

$$
t_{\text{medio}} = t_c + f \cdot t_m
$$

En inglés se llama *average memory access time* (AMAT). Siempre se paga la caché, porque se la mira primero; la memoria solo se paga en los fallos.

Un ejemplo del curso del MIT de la bibliografía: la caché tarda 4 ciclos y la memoria, 100. Si acierta 9 de cada 10 accesos, $f = 0{,}1$ y el tiempo medio es $4 + 0{,}1 \cdot 100 = 14$ ciclos, contra 100 sin caché. Con el programa del club, $f = 10/12$, y la caché casi no ayuda: $4 + \frac{10}{12} \cdot 100 \approx 87$ ciclos.

Una caché sirve cuando un programa vuelve a usar los mismos buzones. En la práctica vas a ver qué pasa con un programa que repite.

> **Fuente:** las definiciones de acierto y fallo, la ubicación directa y los tres tipos de fallo se adaptaron de [Caché (informática)](https://es.wikipedia.org/w/index.php?title=Cach%C3%A9_%28inform%C3%A1tica%29&oldid=176308265), de colaboradores de Wikipedia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). La fórmula del tiempo medio y el ejemplo de 4 y 100 ciclos salen de las [diapositivas anotadas de la unidad 14](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/pages/c14/c14s1/) de Computation Structures, de Chris Terman, MIT OpenCourseWare, que solo se enlazan ([CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.es)). Cambios: recorte y traducción; la caché de 10 líneas, el diagrama, las trazas y las cuentas del club son propios.
