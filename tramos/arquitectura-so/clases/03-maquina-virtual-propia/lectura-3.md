# Cuánta CPU y cuánta memoria darle

Al crear la máquina virtual de la práctica vas a elegir dos números: cuántas CPU virtuales y cuánta memoria. Este bloque te da las reglas y un caso para decidir vos.

## Lo que dicen los manuales

**Memoria.** En VirtualBox, la memoria de la máquina virtual se llama **memoria base** (*base memory*). Según su manual:

- se le pide al anfitrión cada vez que arranca la máquina virtual, y mientras corre **no está disponible para el anfitrión**;
- el sistema invitado la informa como su memoria instalada;
- si al anfitrión no le queda memoria suficiente, puede empezar a mover memoria al disco sin parar y quedar casi detenido;
- una máquina virtual sin memoria suficiente para arrancar no arranca.

El ejemplo del manual: con un anfitrión de 4 GB y una máquina virtual de 2048 MB, al resto de los programas del anfitrión le quedan 2 GB mientras la máquina corre.

La guía de instalación de Debian, el Linux de la práctica, recomienda para una instalación **sin escritorio** al menos 512 MB de memoria, mejor 1 GB, y 4 GB de disco.

**CPU.** El manual de VirtualBox da dos reglas, en dos lugares distintos:

- al crear la máquina: no asignar más de la mitad de los **hilos** del anfitrión;
- en la configuración del procesador: no asignar más CPU que los **núcleos físicos**, sin contar hilos (*hyperthreads*).

Muchos procesadores ejecutan dos hilos por núcleo físico: el sistema muestra entonces el doble de procesadores lógicos que de núcleos. Por eso las dos reglas no siempre dan lo mismo.

**Para mirar desde adentro.** Ya instalado, el invitado tiene comandos para ver qué recibió:

- `nproc` muestra cuántas CPU puede usar;
- `free -m` muestra la memoria, en MB, a partir de lo que informa el núcleo en `/proc/meminfo`;
- `systemd-detect-virt` dice si está en una máquina virtual y cuál: en VirtualBox responde `oracle`.

## Un caso para decidir

Caso ficticio. Abril tiene una notebook con 4 núcleos físicos, 8 hilos y 8 GB de memoria. Quiere una máquina virtual con Debian sin escritorio para el servidor del tramo, y seguir usando en el anfitrión el navegador y el editor, que juntos ocupan unos 3 GB. Un compañero le propone darle a la máquina virtual 8 CPU y 7 GB: «así anda lo más rápido posible».

En papel, sin seguir leyendo, anotá:

- qué le pasa al anfitrión mientras corre la máquina virtual con 7 GB;
- cuántas CPU virtuales permite cada una de las dos reglas del manual en esta notebook;
- qué asignación elegirías vos, con las cuentas;
- Abril instala con 2048 MB y, adentro, `free -m` dice que el total es 1967. ¿Le falta memoria a la máquina virtual?

Decidilo solo, sin ayuda: el chequeo pregunta por cada punto.

## Para llevarte

- El hipervisor deja correr al invitado directamente en la CPU real. Las operaciones privilegiadas, como tocar el disco o instalar manejadores de excepciones, saltan al hipervisor, que las emula.
- Una CPU virtual es tiempo de una CPU real, repartido por el hipervisor como un sistema operativo reparte la CPU entre programas.
- Cada acceso de un programa invitado pasa por dos tablas: la del sistema invitado lleva la página a un marco del invitado, y la del hipervisor, ese marco a un marco real. Qué memoria real puede tocar el invitado lo decide la tabla del hipervisor.
- La memoria que le das a una máquina virtual se la sacás al anfitrión mientras corre. Asigná con las cuentas, no con «cuanto más, mejor».

> **Fuente:** la memoria base, sus efectos sobre el anfitrión, el ejemplo de 4 GB y 2048 MB y las dos reglas para las CPU salen del [manual de VirtualBox 7.2](https://www.virtualbox.org/manual/), de Oracle (secciones «Creating a New Virtual Machine» y «Processor Tab»), que solo se enlaza. Los requisitos de una instalación sin escritorio salen de la [Guía de instalación de Debian GNU/Linux](https://www.debian.org/releases/stable/amd64/ch03s04.es.html), §3.4, del equipo del instalador de Debian, con licencia GPL 2, que solo se enlaza. Qué muestra cada comando sale de sus páginas de manual: [nproc(1)](https://man7.org/linux/man-pages/man1/nproc.1.html), [free(1)](https://man7.org/linux/man-pages/man1/free.1.html) y [systemd-detect-virt(1)](https://man7.org/linux/man-pages/man1/systemd-detect-virt.1.html), con licencias GPL y LGPL, que solo se enlazan. Cambios: recorte y traducción; el caso de Abril es propio.
