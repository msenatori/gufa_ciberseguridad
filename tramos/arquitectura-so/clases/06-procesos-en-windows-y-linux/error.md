# El informe sobre `copias`

Caso ficticio. Para el registro del servidor, alguien juntó los dos listados de `copias` de la primera lectura, de una noche en que todavía corrían los dos scripts que lo lanzan: `noche.sh`, con el PID 1302, y `noche.cmd`, con el `cmd.exe` 5904. Para que no tengas que volver:

```text
$ ps -L -o pid,ppid,lwp,nlwp,stat,rss,cmd -C copias
    PID    PPID     LWP NLWP STAT   RSS CMD
   1310    1302    1310    3 Sl    2216 ./copias
   1310    1302    1312    3 Sl    2216 ./copias
   1310    1302    1313    3 Sl    2216 ./copias
```

```text
ProcessId ParentProcessId ThreadCount HandleCount Name
--------- --------------- ----------- ----------- ----
     6248            5904           3          97 copias.exe

  Id ThreadState
  -- -----------
6252        Wait
7016        Wait
3480     Running
```

Pidió una explicación y recibió esta, ordenada y segura. **Tiene tres afirmaciones equivocadas.**

1. En Linux, las tres filas son un solo proceso, el 1310, con tres hilos, y el hilo con `LWP` 1310 es el que arrancó el programa.
2. En Windows, que ningún hilo tenga el identificador 6248 no es un error del listado: cada hilo tiene el suyo, y la lista sola no dice cuál es el principal.
3. `ThreadCount` 3 y las tres filas de la lista de hilos dicen lo mismo que `NLWP` 3: en los dos sistemas, `copias` es un proceso con tres hilos que comparten su espacio de direcciones.
4. Los 97 handles no quieren decir que `copias.exe` tenga 97 archivos abiertos: un handle puede ser también de un hilo, de un proceso o de un evento.
5. Cuando termina `noche.sh`, `copias` sigue corriendo con sus tres hilos y su `PPID` sigue en 1302, aunque ese proceso ya no exista.
6. Cuando termina `noche.cmd`, el `ParentProcessId` del 6248 pasa a ser el del proceso que adopta a `copias.exe`, y el 5904 deja de figurar en su fila.
7. Si el hilo principal de `copias.exe` termina con `ExitThread` mientras los otros dos siguen copiando, el proceso termina con los tres hilos, igual que en Linux cuando el hilo principal vuelve de `main`.
8. En Linux, las tres filas dicen 2216 en `RSS` porque `ps -L` repite en cada hilo la memoria del proceso: no hay que sumarlas.

Antes de buscar nada, anotá tu veredicto para cada afirmación. Después buscá en los listados y en la documentación lo que la decide. Para cada afirmación equivocada, escribí qué columna o qué documento la refuta y la afirmación que sí firmarías. Para cada afirmación correcta, señalá qué la respalda. Guardá tu dictamen antes de abrir la solución.
