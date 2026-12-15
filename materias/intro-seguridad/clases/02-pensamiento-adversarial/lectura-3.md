# ¿Qué puede hacer cada cuenta? (7 min)

Un motivo puede explicar por qué alguien querría cambiar una lista. Los permisos muestran qué **oportunidad** tenía cada cuenta; con `chmod` podés quitar en tus copias solo el permiso que sobra sin impedir que el turno siga trabajando.

**Depósito ficticio.** Tenés dos listas de carga. La cuenta `mesa` es dueña de ambas. El grupo `salida` incluye a `ruta`; `visita` no pertenece a ese grupo. Para este ejercicio todas las cuentas llegan a la carpeta y no hay privilegios ni reglas adicionales.

```text
-rw-rw----  mesa  salida  norte.csv
-rw----r--  mesa  salida  sur.csv
```

Las columnas muestran modo, dueño, grupo y nombre. En estos archivos regulares, dejá aparte el guion inicial. Leé de a tres lugares: dueño, grupo, otros. Dentro de cada terna, `r` permite leer, `w` escribir y `x` ejecutar. Un guion en ese lugar indica que falta ese permiso.

Para cada cuenta elegí **una sola terna**:

- Si es la dueña, usá la primera, aunque también pertenezca al grupo.
- En caso contrario, si pertenece al grupo del archivo, usá la segunda.
- Si no cumple ninguna de esas condiciones, usá la tercera.

No pases a la siguiente terna si la elegida tiene guiones. Anotá en papel qué terna le toca a cada cuenta en cada lista. Tener permiso hoy tampoco te dice qué permisos había ayer ni si alguien los usó.

> **Solo consulta:** [path_resolution(7)](https://man7.org/linux/man-pages/man7/path_resolution.7.html), Linux man-pages, «Permissions», y [chmod(1)](https://man7.org/linux/man-pages/man1/chmod.1.html), David MacKenzie y Jim Meyering, GNU Coreutils, «Description». Ejercicio y tabla propios.

## El encargo del depósito

**Mismo caso ficticio.** Para despachar al norte, mesa debe leer y corregir la lista; ruta solo necesita leerla y visita no tiene tarea. En tu copia, `chmod` cambia los permisos. La letra `g` apunta al grupo, `o` a otros. El signo `-` quita el permiso indicado: por ejemplo, `chmod o-w ejemplo.csv` quita la escritura a otros sin tocar las demás posiciones.

Decidí por tu cuenta qué cambio mínimo necesita la lista norte. Dibujá cómo quedaría el modo y qué tarea todavía podría hacer ruta. Reservá la lista sur para comprobar tu criterio en el chequeo.

> **Solo consulta:** [chmod(1)](https://man7.org/linux/man-pages/man1/chmod.1.html), David MacKenzie y Jim Meyering, GNU Coreutils. Contrastá los operadores del modo simbólico con el ejemplo ficticio.
