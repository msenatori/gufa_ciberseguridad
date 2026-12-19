# Tu decisión revisada

## Volvé a la ferretería (10 min)

Copiá tu respuesta a la pregunta previa sin cambiarla. Después contestá:

- Mi primera respuesta fue… Ahora respondería…
- La prueba que cambió mi respuesta, o la que la sostuvo, fue… (por ejemplo, la línea `openat` de tu archivo, el `-1 ENOENT` de `no-existe.txt` o el `EACCES` de `cerrado.txt`).
- La revisaría si…

Escribí, con tus palabras y sin copiar la lectura, qué pasa en la CPU desde que `cat` llama a `read` hasta que recibe el número de bytes: qué modo, qué instrucción, quién elige adónde se salta y quién controla el pedido.

## Presentá tu registro (12 min)

Dejá en limpio, para el registro del servidor:

- tu archivo propio, con su tamaño $n$;
- la traza de `cat` y las dos de `leer`, con tu predicción al lado de cada línea y la marca **igual**, **distinta** o **no la esperaba**;
- la cuenta de lecturas para cada $b$ y el número que dio `grep -c`;
- las salidas de los dos errores y, si la hiciste, la prueba como root, con tu explicación;
- la traza de `-T` con la salida de `ps`, y la de `-f` con cada línea relacionada con `fork`, `exec` y la espera del padre.

Cerrá con algo que tus trazas no demuestran.

## Informe de verificación (8 min)

- Hice por mi cuenta… Consulté…
- Para cada resultado esperaba… Lo comprobé con… Observé… Corregí… Sigue sin quedar probado…
- En el tramo 4, la afirmación de Rocío que más me costó decidir fue… y lo que la decidió fue…
- Si recibí ayuda, pedí… Descarté esta sugerencia porque… Comprobé lo que acepté de esta manera… No incluyas conversaciones completas ni datos personales.
