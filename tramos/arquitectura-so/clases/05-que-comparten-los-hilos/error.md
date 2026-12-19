# El informe sobre el sumador

Caso ficticio. Para el informe del laboratorio, alguien juntó tres cosas de esta clase: el programa `sumador` de la primera lectura, un proceso, el 3120, con dos hilos; las corridas de `x86.py` de la segunda lectura, con `looping-race-nolock.s`; y la salida de `ps -L` de Ana de la tercera. La tabla de `sumador`, para que no tengas que volver:

| Página | Qué guarda | Marco | Permisos |
| --- | --- | --- | --- |
| 0 | instrucciones | 12 | leer y ejecutar |
| 1 | datos globales | 05 | leer y escribir |
| 2 | pila del hilo 1 | 17 | leer y escribir |
| 3 | pila del hilo 2 | 23 | leer y escribir |

Pidió una explicación y recibió esta, ordenada y segura. **Tiene tres afirmaciones equivocadas.**

1. La dirección virtual 13 va a la física 053 en los dos hilos de `sumador`: los dos traducen con la tabla del proceso.
2. La dirección virtual 33 va a la física 233 y la 23, a la 173, la use el hilo 1 o el hilo 2: aunque cada hilo tenga su pila, la tabla es una sola.
3. Si el hilo 1 escribe en la 33 por un error, la MMU frena la escritura y salta al sistema operativo, porque la página 3 es la pila del hilo 2.
4. Cuando el sistema operativo pasa del hilo 1 al hilo 2 de `sumador`, guarda los registros del hilo 1 en su bloque de control del hilo y carga los del hilo 2, sin cambiar de tabla de páginas.
5. Con `-a bx=1 -i 2`, la 2000 termina en 1: los dos hilos cargan un 0 antes de que alguno guarde.
6. Con `-a bx=1 -i 3`, la 2000 termina en 2. Eso prueba que `looping-race-nolock.s` no tiene una condición de carrera: con dos hilos, el resultado es el correcto.
7. En la salida de Ana, las tres filas de `./hilos 1000 600` tienen el mismo PID, el 941, porque son tres hilos del mismo proceso.
8. En la salida de Ana, cada hilo tiene sus propios archivos abiertos: si el hilo B cierra su salida estándar, el hilo A puede seguir escribiendo en la terminal.

Antes de hacer las cuentas, anotá tu veredicto para cada afirmación. Después traducí, trazá y leé las definiciones que haga falta. Para cada afirmación equivocada, escribí la traducción, la traza o la definición que la refuta, y la afirmación que sí firmarías. Para cada afirmación correcta, señalá qué la respalda. Guardá tu dictamen antes de abrir la solución.
