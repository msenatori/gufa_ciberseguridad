# La explicación de los permisos de la ferretería

Caso ficticio. Unos días después, Marta volvió a sacarse la escritura de `stock.txt`, agregó un script, `cierre.sh`, y volvió a dejar un `proveedor.txt` en `pedidos`. Para el registro del servidor, alguien guardó cómo quedó todo. Las salidas, de una prueba propia (las cuentas tienen los grupos de la primera lectura: Marta y Tomás están en `ferreteria`; Lucía no):

```text
$ ls -ld /srv/ferreteria
drwxr-x--x 4 marta ferreteria 4096 Dec 19 06:23 /srv/ferreteria
$ ls -l /srv/ferreteria /srv/ferreteria/pedidos
/srv/ferreteria:
total 20
-rw-r----- 1 marta ferreteria   28 Dec 19 06:23 cierre.sh
drwxrwx--- 2 marta ferreteria 4096 Dec 19 06:23 pedidos
drwxr-xr-x 2 marta ferreteria 4096 Dec 19 06:23 precios
-r--rw-r-- 1 marta ferreteria   37 Dec 19 06:23 stock.txt
-rw------- 1 marta ferreteria   26 Dec 19 06:23 sueldos.txt

/srv/ferreteria/pedidos:
total 4
-r--r----- 1 marta marta 13 Dec 19 06:23 proveedor.txt
```

Pidió una explicación y recibió esta, ordenada y segura. **Tiene tres afirmaciones equivocadas.**

1. Las demás cuentas tienen `--x` en `/srv/ferreteria`: Lucía no puede listar la carpeta, pero sí abrir `precios/lista.txt`, porque conoce el nombre y tiene `x` en cada carpeta del camino.
2. Tomás no puede leer `sueldos.txt`: es del grupo `ferreteria`, pero el grupo tiene `---`, y que el archivo sea de su grupo no le da nada.
3. Tomás puede borrar `stock.txt`: el grupo tiene `rw-` sobre el archivo, y quien puede escribir un archivo puede borrarlo.
4. Aunque Marta se sacó la escritura, igual puede agregarle líneas a `stock.txt`, porque además de dueña es del grupo `ferreteria`, que tiene `rw-`.
5. Tomás puede borrar `pedidos/proveedor.txt`, que no puede leer ni modificar, porque el grupo tiene `rwx` en `pedidos`.
6. root puede leer `sueldos.txt`, aunque sea `-rw-------` de Marta.
7. Marta puede pasarle `stock.txt` a Tomás con `chown tomas stock.txt`, sin `sudo`, porque es la dueña.
8. root no puede correr `./cierre.sh`, aunque pase por encima de los permisos de lectura y escritura: para ejecutar, alguna de las tres clases tiene que tener `x`.
9. Marta puede volver a darse la escritura con `chmod u+w stock.txt`, aunque ahora no pueda escribirlo: cambiar los permisos le toca a la dueña.

Antes de buscar nada, anotá tu veredicto para cada afirmación. Después buscá en las salidas, en la lectura y en las páginas de manual lo que la decide. Para cada afirmación equivocada, escribí qué dato o qué documento la refuta y la afirmación que sí firmarías; si tenés tu máquina virtual a mano, decí también la prueba mínima que lo muestra. Para cada afirmación correcta, señalá qué la respalda. Guardá tu dictamen antes de abrir la solución.
