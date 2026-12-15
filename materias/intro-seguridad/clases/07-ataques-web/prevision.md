Ayuda permitida: Sin ayuda. Trabajá primero a mano, de memoria y con tus palabras.

# El pedido de la tarde

**Propuesta para revisión.** El plan prevé primeros desafíos locales de OWASP Juice Shop. En este borrador se propone en su lugar una práctica documental de prevención. No se ejecuta una tienda ni se evalúa el manejo de esa aplicación. Todo sucede en papel o con fichas locales sin conexión. No uses sistemas ni datos reales.

**Tienda ficticia La Vuelta.** Antes de abrir el siguiente paso, prepará una recomendación provisoria para la encargada. Para M decidís si enviar la copia. Para N y P evaluás si el diseño documenta una protección, no si ya se aplicó. No hay que adivinar qué dicen los papeles que faltan.

**En papel.** Separá los tramos 1 y 2, los tramos 3 a 6 y el tramo 7 en tres sobres, en ese orden. Empezá el tramo 5 en una hoja aparte para no ver la tabla al preparar la ronda. Dejá la referencia fuera de los sobres hasta el final. Cada vez que se pida guardar en un campo, escribí en tu hoja.

## 1. Definí qué se puede decidir (20 min)

La tienda vende cuadernos. Una persona puede pedir una copia del recibo, encargar una dedicatoria y buscar por colección. Son las 15:00. La encargada quiere decidir sobre tres servicios antes del retiro de las 17:00:

- M. Enviar otra copia del recibo 81 a quien llamó a las 14:05. Solo recibe copias la persona que compró o quien tenga una delegación vigente para leer ese recibo. La persona destinataria debe estar identificada.
- N. Mostrar la dedicatoria de cada compra como texto de un párrafo de la página de retiro. El personal de entrega lee esa página.
- P. Contar los cuadernos disponibles de una colección elegida por la clientela. La consulta se hace en una base SQL.

Dibujá tres recorridos. Poné en cada uno quién aporta el dato, qué parte de la tienda toma la decisión, qué está en juego y quién podría sufrir el daño. Marcá dónde termina cada recorrido. En uno de ellos agregá una segunda acción sobre el mismo objeto que no se pueda justificar con la primera.

**Para retomar:** guardá los dibujos con las letras M, N y P y la distinción entre las dos acciones.

## 2. Prepará una predicción que puedas corregir (25 min)

Los únicos papeles a la vista son la nota telefónica de la apertura, una muestra en papel de una dedicatoria y una lista de nombres de colecciones admitidos. La encargada pide un visto bueno para cada servicio por separado.

Armá tres filas. Para cada una, indicá si darías el visto bueno con lo disponible, la protección que exigirías, qué constancia concreta esperás recibir y qué resultado contrario te haría cambiar de opinión. Para una de las filas, proponé otra explicación compatible con lo que sabés. Ordená las tres por el daño que priorizás evitar y hacé explícito un supuesto de ese orden.

Guardá ahora las tres predicciones y tu orden en el campo de resultado. En papel, fechá la hoja y doblala antes de abrir el segundo sobre. No borres las predicciones después.

**Para retomar:** llevá el orden y los tres dibujos a la mesa de turnos. Usá el segundo sobre solo cuando hayas cerrado esta hoja.
