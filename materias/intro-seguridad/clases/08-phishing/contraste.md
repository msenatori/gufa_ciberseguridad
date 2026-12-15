Ayuda permitida: Sin ayuda. Usá solo las hojas de la clase y, si querés, el comprobador local después del intento.

# El archivo del turno

## 5. Abrí el archivo y mové las tarjetas (22 min)

**Simulación ficticia.** Estos son los únicos resultados disponibles. Nada de esta hoja describe contactos reales. Leé solo el documento que elegiste para cada actividad. Tapá las otras filas. Registrá primero qué dato publicarías con ese respaldo y cuál quedaría en espera. Si elegiste una copia del correo, solo recuperás la propuesta original.

Producción obtuvo estos documentos por el directorio previo. Todos corresponden a hoy.

| Documento | Constancia |
|---|---|
| Registro de asignación del teatro | El concierto tiene asignada la sala azul. |
| Hoja de llegada de la compañía | El elenco se presenta a las 18 en la plaza. |
| Plano del club | La feria ocupa el patio cubierto. |
| Parte de funciones de la compañía | Función de hoy en la plaza confirmada. Hora en revisión. |
| Lista de salas libres del teatro | Hay disponibilidad en la sala verde. |
| Acta de programación del club | Feria de hoy confirmada. Horario aprobado: 18. |

Ahora destapá las demás filas y compará las dos fuentes de cada entidad. Para cada tarjeta, escribí qué aporta la segunda, si cambia tu decisión y qué sigue sin demostrarse. No confundas un dato sobre otro momento o uso del lugar con el dato discutido.

Trazá tres zonas: **E** para espera, **R** para original ratificado y **C** para corrección confirmada. Mové cada tarjeta y anotá al lado la frase de la constancia que permite el movimiento. En una segunda hoja, la cartelera de salida, copiá únicamente los datos que podrías difundir. Dejá un hueco visible por cada dato pendiente. Compará con tu pronóstico: ¿qué habría oído de distinto el barrio? ¿Qué falta para completar cada hueco?

Hacé una prueba de control: tapá el horario de la constancia del club y dejá visible solo la confirmación del evento. Anotá antes qué tarjeta debería moverse. Reconstruí la salida sin esa hora y explicá por qué cambió. Restaurá el original.

**Para retomar:** dejá juntas la cartelera inicial, la de salida y la variante. Conservá la razón de cada movimiento.

## 6. Segunda edición: laboratorio documental (28 min)

**Nueva simulación ficticia.** Cada fila es un evento distinto. En cada una hay hora inicial, propuesta y una constancia del responsable obtenida por el directorio previo. Un guion indica que el responsable no informó hora. Aplicá los mismos tres estados. La salida muestra el horario publicable o un hueco. Elegí un solo recorrido.

**En papel.** Cubrí el extremo derecho de la próxima tabla antes de leer las filas. Dejá tapada la columna «Constancia» hasta anotar una predicción por fila. Para variar la ronda, mezclá las filas copiadas en tarjetas y conservá ese orden.

| Fila | Inicial | Propuesta | Constancia |
|---|---|---|---|
| A | 11 | 13 | 11 |
| B | 15 | 14 | — |
| C | 18 | 19 | 19 |
| D | 10 | 12 | 12 |

**En la computadora.** Desde la carpeta del laboratorio `labs/08-phishing` de la materia, ejecutá `python3 ronda.py`. Conservá el número de ronda y la tabla. Para una impresión equivalente, copiá las filas tal como aparecen. No hay que instalar servicios ni usar internet.

En ambos recorridos, antes de descubrir las constancias dibujá la salida que esperás. En la computadora, revelalas con `python3 ronda.py NUMERO`, reemplazando NUMERO por tu ronda. Compará con tu pronóstico y escribí una letra por fila, en orden, junto con la salida que esperás del verificador. Guardá la primera versión.

- En papel, armá la cartelera que producen tus letras: C copia la propuesta, R la hora inicial y E deja un hueco. Hacé una segunda pasada empezando por la última fila. Tapá tus letras. Si falta la hora, dejá un hueco; si aparece, copiala y rastreá de cuál de las dos columnas salió. Volvé al orden inicial y contá cuántas de las cuatro celdas coinciden con tu cartelera, incluidos los huecos.
- En la computadora usá `bash check.sh NUMERO LETRAS`. Reemplazá LETRAS por tus cuatro letras juntas. El comprobador muestra el efecto de tus decisiones y cuántas filas coinciden con la regla.

Si todo coincide, elegí una letra para cambiarla. Si no, aislá una diferencia y proponé una sola corrección. Anticipá el efecto en la cartelera y en la cantidad de coincidencias antes de probar el cambio. Explicá qué cambió en la salida y qué no comprueba ni siquiera un acierto completo.

**Para retomar:** guardá orden o ronda, predicción, primera salida, cambio y segunda salida. Volvé a las tres tarjetas del turno para redactar el parte.
