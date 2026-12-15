# Evaluación de Introducción a la seguridad

Cinco piezas para comprobar lo aprendido en las clases 1 a 7 de la materia, sin profesor. Ninguna exige un servicio pago. Siguen el kit de validación de la guía: [DESAFIOS.md](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), sección 10.

| Pieza | Qué es | Quién corrige |
|---|---|---|
| [`verdadero-falso.json`](verdadero-falso.json) | Un banco de 55 afirmaciones de verdadero o falso, con «No sé» como opción. Cada intento sortea 28, 4 de cada criterio. Mide si reconocés una idea, no si la sabés usar. | El sitio, solo |
| [`casos.md`](casos.md) | Dos casos nuevos, cada uno con una variante para otro día. Cada caso mezcla clases distintas y trae cinco preguntas, una por criterio de la lista. En la última hay que elegir qué control aplica, y al final un dato para comprobar tu predicción. | Vos, con la lista |
| [`lista.md`](lista.md) | La rúbrica en casillas que se pueden observar. Cada casilla se marca solo si copiás al lado la frase tuya que la muestra. | Vos o otra persona |
| [`examinador.md`](examinador.md) | **Opcional.** Un texto para pegar en el chat de tu propio asistente de IA (uno gratuito también sirve). Te toma un oral con casos nuevos, repregunta y te da una devolución con citas tuyas. No decide si aprobaste. | Tu asistente, como sugerencia |

## Los criterios

El verdadero o falso tiene **un criterio por clase**, para que el resultado diga qué clase repasar:

| Criterio | Prefijo | Clases |
|---|---|---|
| Activos, propiedades y permisos de la tarea | `vf-cia` | 1 |
| Motivo, oportunidad y evidencia | `vf-adv` | 2 |
| Riesgo, respuestas y recuperación | `vf-rie` | 1 y 3 |
| Autorización y alcance | `vf-ley` | 4 |
| Contraseñas, factores y recuperación de cuentas | `vf-aut` | 1 y 5 |
| Qué ve cada observador y qué cubre TLS | `vf-red` | 6 |
| Permisos, consultas y salida en la web | `vf-web` | 5 y 7 |

La lista y los casos usan **cinco criterios**, todos **esenciales**. Los cuatro primeros siguen a las clases 1 a 4. El quinto junta las clases 5, 6 y 7, porque en un caso nuevo lo difícil es elegir cuál de sus controles aplica:

1. Qué se protege.
2. Quién pudo y qué consta.
3. Riesgo y qué hacer.
4. Dentro del permiso.
5. El control que corresponde.

## En qué orden

1. **Recuperar.** Hacé el examen de verdadero o falso hasta aprobarlo, con al menos un día entre un intento y el siguiente. Si un criterio sale marcado para repasar, repasá esas clases antes de seguir.
2. **Caso nuevo.** Resolvé un caso de [`casos.md`](casos.md) sin apuntes y guardá lo que escribiste. Anotá cuánta confianza tenés en cada respuesta (de 1 a 5) antes de comparar.
3. **Cotejar con evidencia.** Leé «Para comparar» y marcá la [lista](lista.md). Una casilla cuenta solo con la frase tuya copiada al lado. Después compará lo que marcaste con la confianza que habías anotado.
4. **Variante, otro día.** Al menos un día después, resolvé la variante del mismo caso y volvé a cotejar con una lista nueva.
5. **Si algo quedó en «todavía no».** Repasá las clases que nombra la lista y probá con el otro caso, con el examinador o con un caso que te escriba otra persona.

El examinador sirve para practicar más y para que alguien te repregunte, pero no reemplaza a la lista ni decide nada.

## Cuándo las clases 1 a 7 cuentan como aprobadas para vos

La evaluación cubre las clases 1 a 7, no la materia entera. Las clases 1 a 7 cuentan como aprobadas para vos cuando se cumplen las tres cosas a la vez:

- **Los cinco criterios en «logrado» o «destacado»**, con evidencia copiada en la lista, **en un caso nuevo y en su variante**, resueltos en días distintos.
- **El examen de verdadero o falso aprobado** (23 puntos o más de 28, y al menos 2 en cada criterio), por separado. El mínimo por criterio no sobra: el quinto criterio de la lista junta las clases 5, 6 y 7, y cada par de casos pide solo dos de sus controles (el par A no pide el canal y el par B no pide la credencial). Lo que asegura las clases 5, 6 y 7 por separado es el mínimo en `vf-aut`, `vf-red` y `vf-web`.
- **Las pruebas del desafío 1**, [Auditar el servidor de un taller](../desafios/01-auditar-taller/consigna.md), corridas en tu máquina y marcadas como pasadas en la página del desafío.

No se promedia: un criterio en «todavía no» no se compensa con otro en «destacado» ni con un buen puntaje en el examen. La devolución del examinador no cuenta para esta regla, ni a favor ni en contra.

El umbral de 23 puntos sobre 28 (el 82 % de los puntos, cerca del piloto de 16 sobre 20) y el mínimo de 2 por criterio son decisiones de diseño de GUFA, no umbrales que la investigación haya fijado. Se van a ajustar cuando haya datos de quienes cursen. Esta regla dice si las clases 1 a 7 te quedaron firmes para seguir con las siguientes; no reemplaza la aprobación de la carrera que describe la guía, que pide el proyecto y el oral de la materia completa.

## El examen de verdadero o falso

**Qué mide.** Si reconocés una propiedad afectada, un permiso que no alcanza, una respuesta al riesgo o lo que cubre un control cuando lo ves en un caso corto. No mide si sabés defender una decisión en un caso nuevo: para eso están los casos y la lista. Por eso no alcanza solo para aprobar.

**Cómo es un intento.**

- Se sortean 28 afirmaciones del banco: 4 de cada criterio, en orden mezclado. El criterio sale del id (`vf-cia-…`, `vf-adv-…`, `vf-rie-…`, `vf-ley-…`, `vf-aut-…`, `vf-red-…`, `vf-web-…`).
- Cada afirmación tiene tres respuestas: **Verdadero**, **Falso** y **No sé**.
- Puntaje: **+1** por acierto, **−1** por error, **0** por «No sé».
- Se aprueba con **23 puntos o más de 28** y **al menos 2 puntos en cada criterio**. Un criterio con menos de 2 puntos se marca para repasar y el intento no aprueba, aunque el total alcance.
- Los 23 son puntos, no aciertos: cada error resta uno. Algunos ejemplos que aprueban: 23 aciertos y 5 «No sé»; 24 aciertos, 1 error y 3 «No sé». Si contestás las 28, hacen falta 26 aciertos: con 25 aciertos y 3 errores sumás 22 y no aprobás. En cada criterio, los 2 puntos se cumplen con 3 aciertos y 1 error, o con 2 aciertos y 2 «No sé».
- Al cerrar el intento se muestran el puntaje por criterio y cada afirmación con su respuesta y su explicación. Las explicaciones nombran la clase para repasar.
- Si no se aprueba, se repasa y se vuelve a intentar con otro sorteo. **Esperá al menos un día antes de otro intento.** Cada criterio tiene 8 afirmaciones (7 en `vf-ley`) y se sortean 4, así que en el segundo intento ya viste resueltas, en promedio, la mitad de las que te tocan, y en el tercero, unas tres de cada cuatro. Si intentás enseguida, aprobás recordando lo que viste y no sabiendo. Esperar un día, además, es espaciar la práctica.

**Por qué no se aprueba adivinando.** Con +1 y −1, adivinar en una afirmación de verdadero o falso suma 0 en promedio, y «No sé» suma 0 siempre. Contestar al azar no ayuda, y decir «No sé» no castiga. Probabilidad de alcanzar el puntaje total (23 o más) según cuántas afirmaciones de las 28 sabés de verdad, si adivinás el resto o si decís «No sé»:

| Sabés | Adivinando el resto | Con «No sé» en el resto |
|---|---|---|
| 0 | 1,5 en un millón | 0 |
| 18 | 5,5 % | 0 |
| 20 | 14,5 % | 0 |
| 22 | 34,4 % | 0 |
| 23 | 50 % | 100 % |
| 24 | 68,8 % | 100 % |
| 26 | 100 % | 100 % |

Los números salen de la distribución binomial con probabilidad 1/2 por afirmación adivinada, y miran solo el total: el mínimo por criterio lo hace más difícil todavía. A quien sabe 23 o más le conviene decir «No sé» en lo que no sabe. A quien sabe menos, adivinar le alcanza pocas veces, y menos cuanto menos sabe: quien sabe 22 aprueba adivinando una vez de cada tres (34,4 %); quien sabe 18, una de cada veinte (5,5 %).

**Cómo está escrito el banco.**

- 28 afirmaciones verdaderas y 27 falsas; 8 por criterio (7 en `vf-ley`), con verdaderas y falsas en cada uno.
- Cada una se apoya en un caso corto o en una frase de las clases. Ninguna depende de una palabra como «siempre» o «nunca» para ser falsa. Para que no se respondan por la forma, hay verdaderas que dicen «alcanza» o «demuestra» y falsas que niegan o matizan, y algunas de las que repiten una definición de la clase cambian un término y son falsas.
- El banco no usa las situaciones de [`casos.md`](casos.md), para que los casos no se respondan de memoria.
- Las explicaciones dicen por qué y qué clase repasar, sin dar la respuesta de otra afirmación.
- Todo sale de las clases 1 a 7 y de sus fuentes. Los casos son ficticios, como los de las clases.

## Fuentes

- Puntaje con descuento por error y la opción de no responder en exámenes de verdadero o falso: Burton (2004), [Multiple choice and true/false tests: reliability measures and some implications of negative marking](https://doi.org/10.1080/02602930410001689153); Burton (2005), [Multiple-choice and true/false tests: myths and misapprehensions](https://doi.org/10.1080/0260293042003243904); Lesage, Valcke y Sabbe (2013), [Scoring methods for multiple choice assessment in higher education](https://doi.org/10.1016/j.stueduc.2013.07.001); Frary (1988), [Formula Scoring of Multiple-Choice Tests (Correction for Guessing)](https://doi.org/10.1111/j.1745-3992.1988.tb00434.x).
- Rúbrica analítica, niveles y devolución por criterio: ver «De dónde sale» en la [lista](lista.md). Las rúbricas ayudan a evaluar con más consistencia si tienen ejemplos y criterios claros: Jonsson y Svingby (2007), [The use of scoring rubrics](https://doi.org/10.1016/j.edurev.2007.05.002).
- Recuperar de memoria y espaciar los intentos (por eso la variante va otro día): Carpenter, Pan y Butler (2022), [The science of effective learning with spacing and retrieval practice](https://www.nature.com/articles/s44159-022-00089-1). Es buena base para practicar, no prueba de que se transfiera a casos lejanos.
- Cotejar con otra persona y con una lista: Double, McGrane y Hopfenbeck (2020), [The impact of peer assessment on academic performance](https://doi.org/10.1007/s10648-019-09510-3), con efectos positivos en promedio y mucha variación entre estudios. Una lista propia puede dar falsa seguridad; por eso se pide evidencia y se compara con la confianza anotada.
- Avanzar por dominio y reintentar: Kulik, Kulik y Bangert-Drowns (1990), [Effectiveness of mastery learning programs](https://doi.org/10.3102/00346543060002265). Sintetiza programas con acompañamiento; no prueba el umbral concreto ni el autoestudio solo.
- Un asistente general puede mejorar la práctica y empeorar lo que se hace después sin ayuda; uno con límites lo atenuó en ese estudio: Bastani y colegas (2025), [Generative AI without guardrails can harm learning](https://doi.org/10.1073/pnas.2422633122). Por eso el examinador es opcional y no decide.
- Comprobar sin ayuda lo que se practicó con ayuda: [DESAFIOS.md](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), sección 6.
