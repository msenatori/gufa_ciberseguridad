# La llamada

## Dos papeles (4 min)

**Caso ficticio.** Copiá los dos papeles en hojas distintas.

- Mostrador, 14:00. Recibo 81. Compra de Sol. Retiro a las 17:00.
- Teléfono, 14:05. Una persona dice: «Tengo el recibo 81. Me lo mandaron por la tienda. Reenvíenmelo con el detalle».

Antes de seguir, elegí entre mandar el detalle ahora o demorar esa respuesta. En cada hoja subrayá qué te consta y rodeá lo que alguien dice que pasó. Anotá qué documento pedirías primero. Guardá tu decisión para el cierre.

## El turno de la mañana (8 min)

**Otro caso ficticio.** A las 10:00, una tienda confirmó que quien entró en la cuenta de Noa era Noa. Su hermana le había dado permiso para retirar una caja. Noa pide ver la factura de la caja.

Dibujá dos casilleros: «Quién es» y «Qué puede hacer». Si escribís Noa en el primero, todavía te falta llenar el segundo. La **autenticación** (*authentication*) aporta evidencia de que quien entra controla el medio de acceso asociado a la cuenta. Para este ejemplo damos por confirmada la identidad de Noa. La **autorización** (*authorization*) decide si se permite una acción concreta sobre algo concreto.

El registro de la tienda dice que la factura es privada. Solo puede leerla quien compró o alguien con permiso de lectura para esa factura. Noa no compró y la única delegación dice «retirar». **Decisión: no mostrar la factura.** El permiso coincide con la caja y la persona, pero no con la acción. La misma persona sí puede retirar la caja. No hizo falta suponer que mintió.

Ahí aparece un riesgo común. Si alguien consigue leer o cambiar un pedido fuera de sus permisos, hay un acceso indebido. Un **fallo de control de acceso** (*broken access control*) puede dejar que ocurra incluso cuando la tienda reconoce bien a la persona. Una petición rechazada no demuestra que alguien haya conseguido entrar ni que quisiera causar daño.

Para prevenirlo, el servicio que entrega la información debe comprobar el permiso en cada solicitud privada. Si no hay autorización explícita, deniega por defecto. No alcanza con decidir qué botones dibujar en una pantalla: quien prepara la respuesta también tiene que decidir qué puede entregar.

En el dibujo de una segunda operación, Noa compró la caja. La regla de lectura se cumple por otra vía: ahora figura como compradora. Marcá qué papel cambió y qué dato sobre su identidad quedó igual. Esto es lo que vas a hacer con el caso de Sol, pero todavía no tenés los mismos papeles.

**Referencia de la clase 05.** NIST, [SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §1, en inglés. Solo enlace para distinguir el control del medio de acceso de los permisos de la cuenta.

**Fuentes.** OWASP Developer Guide, [Aplicar Controles de Acceso](https://devguide.owasp.org/es/04-design/02-web-app-checklist/07-access-controls/), lista de controles, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Síntesis y adaptación al castellano llano. Casos y consignas propios.
