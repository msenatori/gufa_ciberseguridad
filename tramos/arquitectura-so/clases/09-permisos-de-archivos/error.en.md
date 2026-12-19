---
original: 61becb395fc1
---
# The explanation of the hardware store’s permissions

Fictional case. A few days later, Marta removed her write permission on `stock.txt` again, added a script, `cierre.sh`, and left a `proveedor.txt` in `pedidos` again. For the server log, someone saved how everything ended up. The outputs, from our own test (the accounts have the groups from the first reading: Marta and Tomás are in `ferreteria`; Lucía isn’t):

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

They asked for an explanation and got this one, orderly and confident. **It has three wrong statements.**

1. The others have `--x` on `/srv/ferreteria`: Lucía can’t list the folder, but she can open `precios/lista.txt`, because she knows the name and has `x` on every folder on the path.
2. Tomás can’t read `sueldos.txt`: he’s in the `ferreteria` group, but the group has `---`, and the file belonging to his group gives him nothing.
3. Tomás can remove `stock.txt`: the group has `rw-` on the file, and whoever can write a file can remove it.
4. Even though Marta removed her write permission, she can still add lines to `stock.txt`, because besides being the owner she’s in the `ferreteria` group, which has `rw-`.
5. Tomás can remove `pedidos/proveedor.txt`, which he can’t read or modify, because the group has `rwx` on `pedidos`.
6. root can read `sueldos.txt`, even though it’s Marta’s and `-rw-------`.
7. Marta can hand `stock.txt` to Tomás with `chown tomas stock.txt`, without `sudo`, because she’s the owner.
8. root can’t run `./cierre.sh`, even though it bypasses the read and write permissions: to execute, one of the three classes has to have `x`.
9. Marta can give herself write permission again with `chmod u+w stock.txt`, even though she can’t write it now: changing the permissions is up to the owner.

Before looking anything up, write down your verdict for each statement. Then look in the outputs, in the reading and in the man pages for what decides it. For each wrong statement, write which fact or which document refutes it and the statement you would sign; if you have your virtual machine at hand, also give the minimal test that shows it. For each correct statement, point out what backs it up. Save your ruling before opening the solution.
