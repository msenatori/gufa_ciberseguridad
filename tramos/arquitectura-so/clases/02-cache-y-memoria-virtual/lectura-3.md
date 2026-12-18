# Cada programa, su tabla

## Cuando la página no está

Si la página de una dirección no está en la memoria principal, la MMU no puede traducirla. Entonces lanza una excepción, el **fallo de página** (*page fault*), y la CPU deja el programa para ejecutar código del sistema operativo. Si la página está en el disco, el sistema operativo:

1. elige un marco libre; si no hay, desocupa uno, por ejemplo el de una página que no se usó hace rato, y si esa página se modificó, primero la escribe en el disco;
2. copia la página pedida del disco a ese marco;
3. actualiza la tabla: ahora la página está en la memoria, en ese marco;
4. vuelve al programa y **repite la instrucción** que causó el fallo. Esta vez la traducción funciona.

El programa sigue como si nada. Solo tardó mucho más, porque se fue al disco. Si el sistema operativo saca una y otra vez páginas que se vuelven a necesitar enseguida, la computadora pasa más tiempo moviendo páginas que ejecutando el programa: se llama **hiperpaginación** (*thrashing*).

Si la página no está en el disco ni en la memoria porque el programa nunca la pidió (en la tabla del programa A, las páginas 3 a 9 están sin asignar), también hay una excepción, y el sistema operativo decide si el programa sigue o termina.

## Permisos por página

La entrada de la tabla no tiene solo el marco. También puede decir qué se permite hacer con esa página: leer, escribir o ejecutar. La MMU lo controla en cada acceso, según qué intenta la CPU:

- buscar una instrucción en la página es **ejecutar**;
- leer un dato con LDA, ADD o SUB es **leer**;
- guardar con STA es **escribir**.

Si el permiso falta, la MMU lanza una excepción en vez de hacer el acceso. Sirve, por ejemplo, para que nadie pise el código de un programa por error: su página se marca para leer y ejecutar, pero no para escribir.

En la clase anterior apareció el [bit NX](https://es.wikipedia.org/wiki/Bit_NX) (*No eXecute*), que impide ejecutar lo que está en una zona de datos. En los procesadores x86 es justamente un bit de la entrada de la tabla de páginas: si está en 1, no se puede ejecutar código desde esa página. Es lo que frena el caso del 600 que se ejecutaba como BRA 00: si la página de los datos no tiene permiso de ejecución, cuando el contador de programa llega ahí, la MMU no deja buscar la instrucción.

## La misma dirección, dos lugares

Cada programa tiene **su propia tabla de páginas**. Cuando el sistema operativo pasa de un programa a otro, le indica a la MMU la tabla del que sigue. Por eso dos programas pueden usar la misma dirección virtual sin pisarse. Caso ficticio:

| | Tabla del programa A | Tabla del programa C |
| --- | --- | --- |
| Página 4 | marco 12 | marco 25 |

Los dos guardan algo en su dirección 40. El de A va a la física 120; el de C, a la 250.

Y hay algo más: un programa solo puede usar direcciones virtuales, y cada una pasa por su propia tabla. Un marco que no figura en su tabla no tiene ninguna dirección virtual que lo nombre. Que dos programas compartan un marco es una decisión del sistema operativo, que lo pone en las dos tablas, por ejemplo con permiso solo de lectura y ejecución.

## Para llevarte

- La caché guarda copias de lo usado hace poco. Cada acceso es un acierto o un fallo, y el tiempo medio es $t_c + f \cdot t_m$: sirve cuando el programa vuelve a usar los mismos lugares.
- En una caché de correspondencia directa, dos direcciones que comparten línea se echan entre sí, aunque haya lugar libre.
- La MMU traduce cada dirección virtual con la tabla de páginas: el número de página elige el marco y el desplazamiento no cambia.
- Un fallo de página no es un error del programa: el sistema operativo trae la página y repite la instrucción. Un acceso sin permiso o a una página sin asignar también para en el sistema operativo, que decide.
- Cada programa traduce con su propia tabla. La misma dirección virtual en dos programas nombra lugares distintos, salvo que el sistema operativo los haga compartir un marco.

> **Fuente:** el fallo de página, los pasos para atenderlo y la hiperpaginación se adaptaron de [Paginación de memoria](https://es.wikipedia.org/w/index.php?title=Paginaci%C3%B3n_de_memoria&oldid=164595704) y de [Memoria virtual](https://es.wikipedia.org/w/index.php?title=Memoria_virtual&oldid=171377864); el bit de la tabla de páginas, de [Bit NX](https://es.wikipedia.org/w/index.php?title=Bit_NX&oldid=173685273), de colaboradores de Wikipedia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Que cada programa tenga su tabla y que se cambie al pasar de uno a otro, y el bit de solo lectura para proteger el código, salen de las [diapositivas anotadas de la unidad 16](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/pages/c16/c16s1/) de Computation Structures, de Chris Terman, MIT OpenCourseWare, que solo se enlazan ([CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.es)). Cambios: recorte, traducción y reordenamiento; las tablas de A y C son propias.
