# Dos tablas para cada dirección

Las instrucciones del invitado corren en la CPU real, así que sus accesos a memoria pasan por la MMU real. Pero el Linux de Norte cree tener una memoria física propia, que empieza en 0, y arma sus tablas como si fuera el dueño de la máquina. Esa memoria es, en realidad, memoria del anfitrión que le dio el hipervisor.

## Tres clases de direcciones

- La **dirección virtual** de un programa del invitado, como en la clase anterior.
- La **dirección física del invitado** (*guest physical address*): la que el sistema invitado cree que es física. La escribimos «física» entre comillas cuando hace falta recordarlo.
- La **dirección real** (*host physical address*, o *machine address*): el lugar de verdad en la memoria del anfitrión.

Por eso hay **dos tablas**:

1. La del sistema invitado, una por programa, como en la clase anterior: página del programa → marco del invitado.
2. La del hipervisor, una por máquina virtual: marco del invitado → marco real.

En los dos pasos el desplazamiento se conserva.

## El modelo de esta clase

Seguimos con el modelo decimal de la clase anterior, ficticio: páginas de 10, la primera cifra de una dirección virtual es la página y la segunda, el desplazamiento. La memoria real del anfitrión tiene 300 lugares, en 30 marcos de 10, numerados de 00 a 29.

La máquina virtual Norte tiene 100 lugares de memoria «física», en 10 **marcos del invitado**, numerados de 0 a 9. Dentro de Norte corre un programa, J. Estas son las dos tablas:

| Página de J | La arma el Linux de Norte |
| --- | --- |
| 0 | marco del invitado 3 |
| 1 | marco del invitado 7 |
| 2 | en el disco de Norte |
| 3 a 9 | sin asignar |

La tabla que arma el hipervisor para Norte, marco del invitado → marco real: 0 → 04; 1 → 09; 2 → 13; 3 → 21; 4 → 02; 5 → en el disco del anfitrión; 6 → 16; 7 → 18; 8 → 27; 9 → 12.

## Un caso resuelto

J lee su dirección 14.

```mermaid
flowchart LR
  accTitle: Cómo llega la dirección 14 de J a la memoria real
  accDescr: La dirección virtual 14 de J está en la página 1, desplazamiento 4. La tabla de J, que arma el Linux de Norte, pone la página 1 en el marco del invitado 7: la dirección física del invitado es 74. La tabla del hipervisor para Norte pone el marco del invitado 7 en el marco real 18: la dirección real es 184.
  A[Virtual 14 de J] -->|tabla de J: página 1 en el marco 7| B[Física del invitado 74]
  B -->|tabla de Norte: marco 7 en el marco real 18| C[Real 184]
```

1. La 14 está en la página 1, con desplazamiento 4.
2. La tabla de J pone la página 1 en el marco del invitado 7: la física del invitado es $7 \times 10 + 4 = 74$. Hasta acá, todo lo que el Linux de Norte sabe.
3. La tabla de Norte pone el marco del invitado 7 en el marco real 18: la dirección real es $18 \times 10 + 4 = 184$.

El 4 del final pasa intacto por las dos tablas: real = marco real × 10 + desplazamiento.

Ahora completalo vos en papel, sin seguir leyendo: J lee su dirección 06. Anotá la página, el marco del invitado, la física del invitado, el marco real y la dirección real. Después anotá qué pasa si J lee su dirección 25, y quién tiene que resolverlo. Los dos van al chequeo.

## Quién recorre las dos tablas

Traducir dos veces encarece cada acceso. Una solución por software es la **tabla sombra** (*shadow page table*), que va directo de la dirección virtual del invitado a la real, pero el hipervisor tiene que actualizarla cada vez que el invitado cambia sus tablas. Hoy las CPU recorren las dos tablas por hardware: es la **traducción de segundo nivel** (*Second Level Address Translation*, SLAT), que Intel llama EPT; AMD, RVI; y ARM, tablas de etapa 2. El costo aparece cuando hay que recorrer las tablas: con tablas de varios niveles, si la física del invitado tiene el mismo tamaño que la virtual y las páginas de las dos tablas también, se duplica la cantidad de niveles a recorrer. Por eso importa más guardar en caché los valores de los niveles intermedios de las dos tablas.

## Lo que el invitado no puede nombrar

El Linux de Norte manda en la tabla de J: puede poner cualquier página en cualquiera de sus marcos del invitado, del 0 al 9. Pero no escribe la tabla del hipervisor. Es la misma idea de la clase anterior, un nivel más abajo.

> **Fuente:** las tres clases de direcciones y las dos tablas, una del sistema invitado por programa y otra del hipervisor por máquina virtual, salen del apéndice B, «Virtual Machine Monitors», de [Operating Systems: Three Easy Pieces](https://pages.cs.wisc.edu/~remzi/OSTEP/vmm-intro.pdf), de Remzi y Andrea Arpaci-Dusseau, que solo se enlaza (sin licencia abierta). La memoria del invitado como memoria del anfitrión, la tabla sombra, la traducción de segundo nivel, sus nombres en Intel, AMD y ARM y la duplicación de niveles con la caché de los niveles intermedios se adaptaron de [Second Level Address Translation](https://en.wikipedia.org/w/index.php?title=Second_Level_Address_Translation&oldid=1389216975), en inglés, de colaboradores de Wikipedia, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Cambios: recorte y traducción; el modelo decimal de Norte, sus tablas, el diagrama y el caso a completar son propios.
