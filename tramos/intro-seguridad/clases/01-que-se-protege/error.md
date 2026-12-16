# Revisá el informe del taller

**Caso ficticio.** Un asistente clasificó las medidas del taller según su objetivo declarado. Solo la última columna tiene errores: son **tres**. Anotá número de fila, corrección y una consecuencia concreta antes de consultar la solución.

| Fila | Medida y objetivo | Propiedad |
|---|---|---|
| 1 | Imprimir la agenda aprobada para detectar cambios indebidos al cotejar turnos | Integridad |
| 2 | Imprimir la agenda aprobada para consultar turnos durante cortes de conexión | Integridad |
| 3 | Pedir aprobación para impedir cambios indebidos de tarifas | Integridad |
| 4 | Pedir aprobación para impedir que se borren pedidos sin autorización | Integridad |
| 5 | Guardar el disco bajo llave para impedir que terceros lean los pedidos | Disponibilidad |
| 6 | Guardar un segundo disco en otro local para recuperar los pedidos si falla el primero | Disponibilidad |
| 7 | Habilitar un canal alternativo para seguir recibiendo encargos si falla el principal | Integridad |
| 8 | Habilitar un canal alternativo para cotejar encargos con el cliente y detectar cambios indebidos | Integridad |
| 9 | Restringir el acceso a la lista de costos para que solo el equipo de compras pueda leerla | Confidencialidad |
