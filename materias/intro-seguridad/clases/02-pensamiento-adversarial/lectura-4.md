# ¿Qué versión usarías hoy? (5 min)

**Pileta municipal ficticia.** El turno de la tarde recibe dos listas. Desde el cierre de ayer cambiaron los horarios y la cantidad de lugares disponibles. Antes de abrir la inscripción, necesitás saber qué cambios autorizó la dirección.

## Qué compara el comando

Un **manifiesto** es una lista de huellas y nombres de archivo. Al ejecutar `sha256sum -c cierre.txt`, el programa toma cada nombre de ese manifiesto, calcula la huella del archivo actual y la compara con la que figura al lado. En estas salidas mostramos solo las líneas de cada archivo.

```text
$ sha256sum -c cierre.txt
turnos.csv: FAILED
cupos.csv: FAILED
$ sha256sum -c aprobados.txt
turnos.csv: OK
```

`FAILED` indica aquí que el contenido difiere del cierre. `OK` indica que coincide con la referencia de **esa pasada**. El segundo manifiesto reúne solo las versiones aprobadas después del cierre. No hay una línea de `cupos.csv` en esa salida: el segundo control no lo comparó. Una omisión no cuenta como coincidencia.

> **Referencia para después del intento:** [sha256sum(1)](https://man7.org/linux/man-pages/man1/sha256sum.1.html), Ulrich Drepper, Scott Miller y David Madore, GNU Coreutils, opción `-c`. Ejemplo propio con archivos sintéticos.

## Qué decidió la dirección

**Misma pileta ficticia.** La dirección guarda aparte un registro completo de decisiones. Leé estas columnas como una tabla, no como un manifiesto para `-c`. Para que entre en la página, la tabla muestra solo el comienzo de la huella; el cotejo usa los 64 caracteres.

| archivo | huella_nueva | estado | autorizo |
|---|---|---|---|
| turnos.csv | 480df381… | aplicado | dirección |
| cupos.csv | | rechazado | dirección |

En la primera fila, la dirección aprobó una versión concreta. En la segunda, resolvió **rechazar** el pedido. Por eso hay una autoridad en ambas filas, pero solo una tiene huella nueva. El rechazo tampoco explica cómo llegó a cambiar la lista de cupos.

Si una versión difiere del cierre, conservá el cambio cuando coincida con la actualización aprobada. Si falta esa aprobación o la huella no coincide, dejá el cambio pendiente de consulta. Volver al cierre sin revisar las decisiones podría deshacer trabajo autorizado.

Antes del chequeo, escribí qué lista usarías para abrir la inscripción y qué dato pedirías para resolver la otra. Separá a quien decidió sobre el pedido de quien pudo haber editado el archivo.

> **Fuente:** adaptación de [Auditar el servidor de un taller: generación del registro de cambios](https://github.com/msenatori/gufa_ciberseguridad/blob/4589f54bc4ce06fb9d9637df4eee7f453c7fde11/materias/intro-seguridad/desafios/01-auditar-taller/entorno/generar.sh#L205-L217), Marcos Senatori, GUFA, [CC BY-SA 4.0](https://github.com/msenatori/gufa_ciberseguridad/blob/4589f54bc4ce06fb9d9637df4eee7f453c7fde11/LICENSE). Se seleccionaron cuatro columnas y se cambiaron el caso, los archivos y la autoridad. El manifiesto posterior es propio de este ejemplo.

## Para llevarte

- Distinguí el motivo posible de la oportunidad que daban los permisos.
- Quitá solo el permiso que sobra para la tarea.
- Cotejá cada versión con la referencia que le corresponde.
- Una huella permite comparar contenidos, no identificar a quien los cambió.
