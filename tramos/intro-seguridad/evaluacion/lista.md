# Lista para cotejar Introducción a la seguridad

Es la rúbrica de la materia para las clases 1 a 7, escrita como casillas que se pueden observar. Se usa después de responder un [caso](casos.md), una práctica con un caso nuevo o el [examinador](examinador.md):

- **Solo o sola:** a partir de lo que escribiste o grabaste.
- **Con otra persona:** ella te da un caso que no viste y marca las casillas mientras respondés, o después con la grabación o el texto.

**Cómo se marca.**

1. Antes de comparar, anotá tu confianza de 1 (muy poca) a 5 (mucha) en cada criterio.
2. Marcá una casilla solo si podés copiar, al lado y en tu hoja, **la frase tuya que la prueba**. Una casilla sin frase no cuenta. Lo que se dijo en general, sin usar el caso, tampoco.
3. Después de marcar, compará con tu confianza: ¿dónde creías saber más de lo que mostraste?

No se suma por estilo, largo ni fluidez.

**Niveles.** Un criterio queda en **logrado** cuando están marcadas todas sus casillas de «Logrado», y en **destacado** cuando además está marcada la de «Destacado», hecho sin que te lo pidieran. Si falta alguna casilla de «Logrado», queda en **todavía no**.

**Los cinco criterios son esenciales.** Para dar las clases 1 a 7 por aprobadas para vos, los cinco tienen que quedar en logrado o destacado en un caso nuevo **y** en su variante, otro día. La regla completa, con la prueba de la materia y las pruebas del desafío, está en la [regla de la evaluación](README.md). No hay nota ni promedio: un criterio en «todavía no» no se compensa con otro destacado.

## 1. Qué se protege · esencial

Logrado:

- [ ] Nombré el activo concreto (la información, la cuenta, el servicio), separado del aparato o la pantalla que lo muestra.
- [ ] Dije qué propiedad se afecta (confidencialidad, integridad o disponibilidad) y lo justifiqué con un dato del caso.
- [ ] Separé lo que consta (expuesto, cambiado, interrumpido) de lo que no consta (que alguien lo haya leído o usado).

Destacado:

- [ ] Dije qué otra propiedad se afecta o cuál no aplica en el caso, y por qué.

## 2. Quién pudo y qué consta · esencial

Logrado:

- [ ] Separé el motivo posible de la oportunidad: qué acceso tenía cada persona o cuenta, a qué y para qué.
- [ ] No atribuí el hecho a nadie sin una evidencia que lo una con el cambio, y dije qué constancia faltaría.
- [ ] Dejé abierta al menos otra explicación (un error, otra persona, otra causa).

Destacado:

- [ ] Dije qué tendría que registrar el sistema para que mi conclusión cambiara.

## 3. Riesgo y qué hacer · esencial

Logrado:

- [ ] Estimé la probabilidad y el impacto por separado, con criterios del caso y sin inventar porcentajes.
- [ ] Elegí una respuesta al riesgo (reducir, evitar, aceptar, compartir o transferir) y la justifiqué por el daño que reduce.
- [ ] Escribí el riesgo residual: qué podría fallar aun si la medida funciona.

Destacado:

- [ ] Comparé con otra respuesta posible y dije qué precio tendría.

## 4. Dentro del permiso · esencial

Logrado:

- [ ] Comparé lo que se propone hacer con lo que cubre el encargo (objeto, acción, plazo), aunque el objetivo sea el mismo.
- [ ] Ante lo que no cubre, propuse frenar y dejar una consulta escrita a quien es responsable, sin ampliar el encargo.
- [ ] Distinguí lo que dice el artículo 153 bis (sin autorización o excediendo la que se tiene) de la regla de la carrera (autorización escrita), sin declarar que alguien cometió un delito.

Destacado:

- [ ] Escribí el alcance que haría falta: quién encarga, qué se hace, hasta cuándo y qué queda afuera.

## 5. El control que corresponde · esencial

Logrado:

- [ ] Elegí el control que atiende el problema del caso (la credencial y sus factores, el canal con TLS, o el permiso, la consulta o la salida en la aplicación web) y dije por qué.
- [ ] Dije por qué al menos otra de las medidas propuestas no atiende este problema.
- [ ] Antes de leer «Para comparar», escribí qué constancia pediría y qué esperaba que mostrara.
- [ ] Con el dato nuevo, dije si acerté y qué no demuestra ese dato.

Destacado:

- [ ] Delimité hasta dónde llega el control elegido: qué tramo, qué acción o qué uso queda afuera.

## Qué repasar si un criterio quedó en «todavía no»

| Criterio | Clases de la materia |
|---|---|
| 1. Qué se protege | 1 · Qué se protege: confidencialidad, integridad, disponibilidad y activos |
| 2. Quién pudo y qué consta | 2 · Pensamiento adversarial: quién ataca y por qué |
| 3. Riesgo y qué hacer | 3 · Riesgo: probabilidad, impacto y qué hacer con cada riesgo; 1, «Permisos y riesgos» y «Recuperación» |
| 4. Dentro del permiso | 4 · Ley y ética desde el día uno: artículo 153 bis y autorización escrita |
| 5. El control que corresponde | 5 · Contraseñas, autenticación y robo de credenciales; 6 · Redes en una clase: qué viaja y para qué sirve TLS; 7 · Ataques web comunes, a nivel intuitivo |

## De dónde sale

- Los cinco criterios salen de los contenidos de [el programa de la materia](../materia.json) que cubren las clases 1 a 7 (confidencialidad, integridad y disponibilidad; activos, amenazas y vulnerabilidades; pensamiento adversarial; riesgo; ataques comunes; la ley y la autorización) y de lo que pide su evaluación final: defender qué amenaza atendería primero. El quinto junta las clases 5, 6 y 7 porque los casos piden elegir entre sus controles. Para que eso siga valiendo, cada par de casos pide dos controles distintos: A, el permiso en la web; A2, la credencial; B, el canal; B2, la salida en la web. El par A no pide el canal y el par B no pide la credencial: lo que asegura las tres clases por separado es el mínimo por criterio de la prueba de la materia. Una edición futura de los casos tiene que mantener las dos cosas.
- Los tres niveles y la regla de calificar solo lo demostrado son los de las rúbricas de los desafíos ([la guía de desafíos de GUFA](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), sección 5).
- Pedir la frase que prueba cada casilla y anotar la confianza antes de comparar responde a un riesgo: una lista propia sin evidencia puede dar falsa seguridad. Es la regla del kit de validación de [la guía de desafíos de GUFA](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), sección 10.
- La devolución por criterio, que dice qué faltó y qué repasar en lugar de dar solo una nota, sigue a Hattie y Timperley (2007), [The Power of Feedback](https://doi.org/10.3102/003465430298487).
