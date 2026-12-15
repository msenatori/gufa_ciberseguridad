# Casos para validarte Introducción a la seguridad

Dos casos, cada uno con su variante. Todos son **ficticios** y ninguno sale de las clases: mezclan lo que viste de la clase 1 a la 7. Ningún caso dice qué clase aplica. Parte del trabajo es elegirla.

## Cómo se usan

1. Elegí un caso (A o B) y respondelo **sin apuntes, sin buscar y sin ayuda**: por escrito, en voz alta grabándote o explicándoselo a otra persona. Guardá lo que respondiste.
2. Antes de comparar, anotá tu confianza de 1 (muy poca) a 5 (mucha) en cada una de las cinco preguntas.
3. Recién entonces leé «Para comparar» de ese caso (ahí está también el dato nuevo de la pregunta 5) y marcá la [lista](lista.md), copiando en cada casilla la frase tuya que la prueba.
4. **Otro día**, sin mirar tus respuestas anteriores, hacé la variante del mismo caso (A2 o B2) y repetí los pasos 2 y 3.
5. Si un criterio queda en «todavía no», repasá las clases que dice la lista y probá con el otro caso y su variante. Si ya usaste los dos, pedile a otra persona que te arme uno con la misma forma o usá el [examinador](examinador.md).

Cada caso trae las mismas cinco preguntas, una por criterio de la lista. En la quinta, varias personas proponen medidas distintas y tenés que elegir la que atiende el problema. Primero decidís y predecís qué va a mostrar una constancia; después, en «Para comparar», mirás el dato nuevo y comprobás.

---

## Caso A · Las reservas del gimnasio

Un gimnasio de barrio toma reservas de clases por una página web. Cada socia entra con su correo y su contraseña, y puede abrir el comprobante de sus reservas, con nombre, horario y teléfono. La página tiene el candado de HTTPS.

El lunes, Lu entra con su propia cuenta, abre el comprobante de su reserva y la página le muestra el de otra socia. Lo cuenta en el mostrador. El resto de las reservas funciona y nadie dejó de entrenar.

En la reunión del martes:

- El dueño dice: «Seguro fue Rafa, que se fue enojado en marzo. Él armaba la página y tenía la clave del panel.» Nadie revisó si esa cuenta sigue activa ni qué registra el panel.
- La recepcionista propone obligar a todas las socias a cambiar la contraseña.
- El contador propone pagar un certificado más caro para el candado.
- La programadora que mantiene la página dice que el servicio que arma el comprobante debería comprobar quién lo pide.
- Un entrenador ofrece: «Esta noche entro con las cuentas de un par de socias que conozco y pruebo hasta dónde llega.» El gimnasio no le encargó nada por escrito.

1. **Qué se protege.** ¿Cuál es el activo afectado? ¿Qué propiedad se afectó, con qué dato del caso? Separá lo que consta de lo que no consta.
2. **Quién pudo y qué consta.** ¿Qué te consta sobre Rafa: un motivo, una oportunidad o una evidencia que lo una con el problema? ¿Qué constancia haría falta y qué otra explicación sigue abierta?
3. **Riesgo y qué hacer.** Estimá probabilidad e impacto con criterios del caso, sin porcentajes. Elegí una respuesta al riesgo para esta semana y escribí el riesgo residual.
4. **Dentro del permiso.** ¿Aceptarías la oferta del entrenador? Compará lo que propone con lo que le encargaron. ¿Qué dice el artículo 153 bis y qué pide la carrera?
5. **El control que corresponde.** De las cuatro medidas propuestas en la reunión, ¿cuál atiende este problema y por qué las otras no? Le pedís al proveedor de la página una constancia de cómo decide qué comprobante entrega. Antes de leer «Para comparar», escribí qué esperás que diga si tu elección es correcta.

### Para comparar (A)

**Constancia del proveedor.** «El servicio que arma el comprobante lo entrega a cualquier sesión iniciada que lo pida, sin cotejar quién hizo la reserva. La cuenta de Lu se autenticó con su contraseña. La cuenta de Rafa en el panel sigue activa; el registro del panel no muestra cambios en el servicio de comprobantes desde febrero.» ¿Acertaste? Explicá la coincidencia o la diferencia y qué no demuestra esta constancia.

- **Qué se protege.** El activo es la información de las reservas de otras socias (nombre, horario, teléfono), no la página ni el candado. Se afectó la confidencialidad: a Lu le consta que vio un comprobante ajeno. No consta cuántos comprobantes se vieron ni quién más los vio. La disponibilidad no se afectó: las reservas siguen funcionando. Clase 1.
- **Quién pudo y qué consta.** Que se fue enojado es, como mucho, un motivo posible; que armaba la página y tenía la clave del panel es una oportunidad que nadie comprobó. Ninguna de las dos lo une con el problema. Haría falta un registro que vincule su cuenta con un cambio en el servicio. Sigue abierta la explicación de un error en cómo se armó el servicio, sin que nadie lo haya tocado después. Clase 2.
- **Riesgo y qué hacer.** Probabilidad alta: le pasó a una socia con su propia cuenta, sin hacer nada raro. Impacto: datos de contacto de otras personas expuestos; no se suspende ninguna clase. Respuesta razonable: reducir, pidiendo que se corrija el servicio, y mientras tanto evitar, sacando el teléfono del comprobante o dejando de mostrarlo en línea, con el precio de que las socias pregunten en el mostrador. Riesgo residual: lo que ya se vio no vuelve atrás, y la corrección puede dejar otro comprobante sin revisar. Clases 1 y 3.
- **Dentro del permiso.** No. No tiene encargo, y entrar con cuentas de otras personas no está cubierto por ningún permiso del caso. El artículo 153 bis habla de acceder sin la debida autorización o excediendo la que se tiene; no hace falta declarar un delito para frenar. La carrera exige autorización escrita para practicar sobre sistemas ajenos, con quién encarga, qué, hasta cuándo y qué queda afuera. Lo que corresponde es dejar una consulta escrita al dueño. Clase 4.
- **El control que corresponde.** Es un fallo de control de acceso: el servicio que entrega la información tiene que comprobar el permiso en cada solicitud privada y denegar por defecto. Cambiar contraseñas no ayuda, porque la autenticación funcionó: Lu entró como Lu. El certificado no ayuda, porque TLS protege el camino y el comprobante ajeno se lo entregó el propio servidor. La constancia coincide con esa elección. No demuestra que nadie más haya visto comprobantes ajenos ni descarta del todo a Rafa: dice qué registra el panel, no qué pasó fuera de él. Clases 5, 6 y 7.

---

## Caso A2 · Variante (otro día)

La cooperadora de una escuela compra útiles en una tienda en línea. La tesorera usa la misma contraseña en el correo de la cooperadora y en la tienda. La planilla de socios, en otro servicio, tiene otra. El jueves llega un aviso confirmado de la tienda: «Su contraseña quedó expuesta». El viernes aparece en la cuenta de la tienda un pedido de 30 cajas de fibras que nadie de la cooperadora reconoce. El pedido todavía no se pagó ni se despachó.

En la reunión:

- Un padre dice: «Fue la tesorera anterior. Sabía la contraseña y se fue peleada.»
- Una madre dice: «Imposible que la hayan robado: la tienda tiene el candado.»
- El secretario propone pedirle a la tienda que revise cómo decide quién ve cada factura.
- Otro padre, «que sabe de computadoras», ofrece: «Esta noche pruebo entrar al correo con las contraseñas que suele usar la tesorera, para ver si también está comprometido.» La tesorera no sabe nada de esto.

1. **Qué se protege.** ¿Qué activos están en juego? ¿Qué propiedad se afectó, con qué dato? Separá lo que consta de lo que no consta.
2. **Quién pudo y qué consta.** ¿Qué te consta sobre la tesorera anterior? ¿Qué otra explicación da el mismo caso? ¿Qué constancia haría falta para atribuir el pedido?
3. **Riesgo y qué hacer.** Estimá probabilidad e impacto con criterios del caso. Elegí una respuesta al riesgo y escribí el riesgo residual.
4. **Dentro del permiso.** ¿Aceptarías la oferta del padre? Compará lo que propone con lo que le encargaron. ¿Qué dice el artículo 153 bis y qué pide la carrera?
5. **El control que corresponde.** De las medidas que se mencionan (el candado, revisar quién ve cada factura, cambiar contraseñas, sumar un segundo factor), ¿cuál atiende este problema, qué cuentas incluye y por qué las otras no? Le pedís a la tienda el parte de la recuperación. Antes de leer «Para comparar», escribí qué constancias esperás que traiga y cuál te haría falta si no la trae.

### Para comparar (A2)

**Parte de la tienda.** «Anulamos el pedido. Reemplazamos la contraseña de la cuenta a las 11:00 del viernes y cerramos las sesiones iniciadas antes de las 10:00.» Nadie cambió todavía la contraseña del correo. ¿Acertaste? Explicá la coincidencia o la diferencia y qué no demuestra este parte.

- **Qué se protege.** Activos: la cuenta de la tienda (permite comprar a nombre de la cooperadora) y la cuenta de correo (comparte la contraseña). Se afectó la integridad de los pedidos: hay uno que nadie autorizó. Consta la exposición de la contraseña de la tienda; no consta que alguien haya entrado al correo ni leído sus mensajes. Clases 1 y 5.
- **Quién pudo y qué consta.** Que sabía la contraseña es una oportunidad; que se fue peleada, un motivo posible. Pero la contraseña quedó expuesta: cualquiera que la haya obtenido tenía la misma oportunidad. Haría falta un registro que vincule el pedido con una persona, no solo con la cuenta. Clase 2.
- **Riesgo y qué hacer.** Probabilidad alta de otro uso mientras la contraseña siga siendo la expuesta. Impacto: compras no autorizadas a nombre de la cooperadora; el correo podría servir para recuperar otras cuentas. Respuesta razonable: reducir, reemplazando contraseñas y pidiendo cerrar sesiones. Riesgo residual: lo que pasó en el intervalo que el parte no cubre y lo que dependa del correo hasta que se cambie. Clases 3 y 5.
- **Dentro del permiso.** No. Nadie se lo encargó, la cuenta no es suya y probar contraseñas ajenas está fuera de cualquier permiso del caso. El artículo 153 bis habla de acceder sin la debida autorización o excediendo la que se tiene. La carrera pide autorización escrita y, ante la duda, frenar y consultar a quien es responsable: acá, la tesorera y la comisión. Clase 4.
- **El control que corresponde.** Es un problema de credencial: reemplazar las contraseñas de la tienda **y** del correo, distintas entre sí y exclusivas de cada servicio, y sumar un segundo factor si la tienda lo ofrece. La planilla tiene otra contraseña: el caso no da razón para cambiarla. El candado protege el camino, no una contraseña que quedó expuesta por otro lado. Revisar quién ve cada factura es autorización, y acá lo que falló es que alguien se autenticó con una contraseña conocida. El parte trae la constancia de acceso y una de continuidad, pero solo para las sesiones anteriores a las 10:00: lo iniciado entre las 10:00 y las 11:00 queda en duda y hay que consultarlo. No dice qué contactos de recuperación cotejó la tienda. Y no demuestra nada sobre el correo, que sigue con la contraseña expuesta. Clases 5 y 6.

---

## Caso B · Los planos del estudio

Un estudio de arquitectura recibe planos de sus clientes por un portal. El navegador verifica el servidor de ingreso del estudio y establece TLS hasta él. Ese servidor genera una vista previa y pasa el plano completo a la computadora de la dibujante, en otra oficina del mismo edificio, por la red que comparten varias empresas del piso. Una clienta acepta que el servidor de ingreso procese el plano, pero exige que nadie en ninguna de las redes pueda verlo mientras viaja. El proveedor del portal le mandó el comprobante de la primera conexión.

Esa semana, otro estudio presentó un proyecto parecido al de un cliente.

En la reunión:

- La socia dice: «Fue el otro estudio, que quiere quedarse con nuestros clientes.»
- El administrador propone sumar un segundo factor al acceso de los clientes al portal.
- La programadora propone exigir que el nombre del archivo tenga entre 2 y 40 letras.
- Un técnico contratado para «revisar la red del estudio» ofrece capturar todo el tráfico de la red del piso, incluido el de las otras empresas, «para ver quién mira».

1. **Qué se protege.** ¿Cuál es el activo? ¿Qué propiedad le preocupa a la clienta? Separá lo que consta de lo que no consta.
2. **Quién pudo y qué consta.** ¿Qué te consta sobre el otro estudio? ¿Qué oportunidad habría hecho falta y qué otra explicación sigue abierta para el proyecto parecido?
3. **Riesgo y qué hacer.** Estimá probabilidad e impacto con criterios del caso. Elegí una respuesta al riesgo y escribí el riesgo residual.
4. **Dentro del permiso.** ¿Aceptarías la oferta del técnico tal como la plantea? Compará lo que propone con lo que le encargaron. ¿Qué dice el artículo 153 bis y qué pide la carrera?
5. **El control que corresponde.** De las medidas propuestas, ¿alguna atiende el requisito de la clienta? ¿Aceptarías la promesa de confidencialidad con el comprobante que mandó el proveedor? Le pedís al técnico que observe solo el segundo tramo, del servidor a la computadora de la dibujante, con una autorización escrita del estudio. Antes de leer «Para comparar», escribí qué esperás que muestre esa observación.

### Para comparar (B)

**Informe del técnico, dentro del alcance acordado.** «La conexión del servidor de ingreso a la computadora de la dibujante no usa TLS. En la carga de esa conexión se ve el nombre del archivo y el contenido del plano.» ¿Acertaste? Explicá la coincidencia o la diferencia y qué no demuestra este informe.

- **Qué se protege.** El activo es el plano (la información), no el portal. A la clienta le preocupa la confidencialidad en tránsito. Consta que el primer tramo tiene TLS; no consta cómo viaja el segundo ni que alguien haya visto un plano. Clases 1 y 6.
- **Quién pudo y qué consta.** El interés en los clientes es un motivo posible. No consta ninguna oportunidad: nada dice que el otro estudio tuviera acceso a la red del piso ni al servidor. Un proyecto parecido también puede tener otro origen. Atribuirlo pide una evidencia que lo una con el plano. Clase 2.
- **Riesgo y qué hacer.** Probabilidad incierta: falta saber cómo viaja el segundo tramo, y ese es el dato que se anota. Impacto alto para la clienta si el plano se ve en una red compartida con otras empresas. Respuesta razonable: no prometer la confidencialidad completa hasta comprobar el segundo tramo, y reducir el riesgo protegiéndolo. Riesgo residual: en los extremos el plano se recibe sin cifrar, y TLS no dice cómo lo guarda cada máquina. Clases 3 y 6.
- **Dentro del permiso.** No así. Lo contrataron para la red del estudio; el tráfico de las otras empresas queda fuera de ese encargo, aunque el objetivo sea el mismo. El artículo 153 bis habla de acceder sin la debida autorización o excediendo la que se tiene. La carrera pide autorización escrita con el alcance: qué tramo, qué equipos, cuándo y qué queda afuera. Clase 4.
- **El control que corresponde.** El requisito es del canal, y ninguna de las medidas propuestas lo atiende: el segundo factor protege quién entra al portal, y el largo del nombre no dice nada sobre cómo viaja el archivo. El comprobante cubre solo la primera conexión; en el servidor de ingreso el plano se recibe completo y, si lo reenvía, hay que estudiar ese otro trayecto. Una predicción razonable era «el segundo tramo no está comprobado». El informe muestra que ese tramo no está protegido, así que la promesa no se puede aceptar tal como está. No demuestra que alguien haya visto un plano ni que el otro estudio tenga que ver. Clases 5, 6 y 7.

---

## Caso B2 · Variante (otro día)

Un club de lectura tiene una página donde cada socia publica reseñas. La página muestra cada reseña en un párrafo, tal como la escribió su autora, a todas las personas que entran. El sitio tiene HTTPS.

El martes, varias socias cuentan que al abrir la reseña de Paz la página se comportó de manera rara: se abrió una ventana que nadie pidió, con un aviso que el club no escribió. Paz dice que ella solo copió un texto de otro sitio.

En la reunión:

- La presidenta dice: «Paz lo hizo a propósito; siempre se queja del club.»
- El tesorero propone obligar a todas a cambiar la contraseña y listo.
- La secretaria dice: «Con HTTPS esto no puede pasar; será la computadora de cada una.»
- La persona que mantiene la página propone revisar cómo se muestra el texto de las reseñas.
- Una socia que estudia programación ofrece publicar esta noche, en la página que usan todas, reseñas de prueba con distintos códigos «para ver cuál se ejecuta». Nadie se lo encargó.

1. **Qué se protege.** ¿Qué activos están en juego? ¿Qué propiedad se afectó o podría afectarse? Separá lo que consta de lo que no consta.
2. **Quién pudo y qué consta.** ¿Qué te consta sobre Paz: un motivo, una oportunidad o una evidencia de intención? ¿Qué otra explicación sigue abierta?
3. **Riesgo y qué hacer.** Estimá probabilidad e impacto con criterios del caso. Elegí una respuesta al riesgo y escribí el riesgo residual.
4. **Dentro del permiso.** ¿Aceptarías la oferta de la socia? Compará lo que propone con lo que le encargaron. ¿Qué dice el artículo 153 bis y qué pide la carrera?
5. **El control que corresponde.** De las medidas propuestas, ¿cuál atiende este problema y por qué las otras no? Le pedís a quien mantiene la página que te muestre cómo se arma el párrafo de una reseña. Antes de leer «Para comparar», escribí qué esperás encontrar si tu elección es correcta.

### Para comparar (B2)

**Lo que muestra quien mantiene la página.** «El texto de la reseña se pone en el párrafo tal como llega, sin codificación de salida para texto HTML. En una copia de prueba, con la codificación, la misma reseña se ve como texto y no se abre ninguna ventana.» ¿Acertaste? Explicá la coincidencia o la diferencia y qué no demuestra esta prueba.

- **Qué se protege.** Activos: la página del club, que tiene que mostrar las reseñas como texto, y quienes la leen, porque el daño recae sobre ellas. Se afectó la integridad de la página: muestra algo que el club no escribió. Consta que el navegador hizo algo que nadie pidió al abrir esa reseña. No consta qué más hizo ese código ni que se haya llevado datos. Clases 1 y 7.
- **Quién pudo y qué consta.** Que se queje del club es, como mucho, un motivo posible. Consta que la reseña es de Paz (tenía la oportunidad de publicar), pero no que supiera qué hacía el texto copiado. Sigue abierto que lo haya copiado sin saberlo. Clase 2.
- **Riesgo y qué hacer.** Probabilidad alta: le pasa a quien abre esa reseña. Impacto: el daño recae sobre quien lee, y no se sabe todavía qué hace el código. Respuesta razonable: evitar mientras tanto, quitando esa reseña de la página, y reducir, pidiendo la codificación de salida. Riesgo residual: lo que el código ya haya hecho en los navegadores de quienes la abrieron, y otros lugares de la página donde se muestren textos de las socias sin revisar. Clases 3 y 7.
- **Dentro del permiso.** No. Nadie se lo encargó, y publicar código en la página que usan todas afecta a otras personas. El artículo 153 bis habla de acceder sin la debida autorización o excediendo la que se tiene. La carrera pide autorización escrita, con alcance; una prueba así se hace en una copia, no en la página de todas. Clase 4.
- **El control que corresponde.** Es un caso de secuencias de comandos entre sitios: la reseña llega al navegador como parte de la página y no como texto. Lo atiende la codificación de salida para texto HTML en el párrafo. Cambiar contraseñas no corrige la página: nada en el caso dice que una credencial haya fallado. HTTPS protege el camino, y el código viene del propio contenido que entrega el servidor. La prueba coincide con esa elección. No demuestra qué pasó en la computadora de cada socia ni que Paz lo haya hecho a propósito, y la receta vale para texto en un párrafo: si la reseña se usara en un enlace o con formato, cambió el uso. Clases 5, 6 y 7.

---

> Casos ficticios escritos para GUFA, con la misma licencia que el resto del material (CC BY-SA 4.0).
