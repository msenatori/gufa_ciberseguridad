# Qué debía resolver cada medida

**Taller ficticio.** Las tres correcciones son:

- **2 → Disponibilidad.** El papel permite consultar turnos durante un corte. En la fila 1 se usa el mismo papel para detectar alteraciones: ahí sí importa la integridad.
- **5 → Confidencialidad.** La llave restringe quién puede leer los pedidos. No recupera los datos de un disco roto. La fila 6 prevé otra copia para continuar trabajando.
- **7 → Disponibilidad.** El canal mantiene la recepción de encargos durante una interrupción. La fila 8 también propone otra vía, pero para contrastar datos y detectar alteraciones.

Las filas 3 y 4 protegen la integridad: la aprobación busca evitar tanto cambios indebidos de tarifas como borrados no autorizados de pedidos. La fila 9 limita quién puede leer los costos. Fijate en la tarea que cada medida sostiene, no solo en el objeto que se usa.
