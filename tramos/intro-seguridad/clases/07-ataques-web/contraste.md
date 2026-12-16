Ayuda permitida: Sin ayuda. Usá tus predicciones y elegí una sola vía: las dos salidas locales o su equivalente en papel.

# Las dos salidas

## 8. Contrastá las representaciones (15 min)

**Caso ficticio.** En la vía local usá la misma carpeta del laboratorio, sin red y sin cambiar los datos. La ejecución y la observación inicial llevan unos tres minutos. Dedicá el resto del tramo a señalar las diferencias y justificar qué demuestran. Solo vas a leer texto; no lo pegues en otra herramienta.

**Colección.** Antes de ejecutar o destapar la primera salida, releé tu predicción y anotá qué recuento la contradiría. Si trabajás en la computadora, ejecutá `python3 comparar.py coleccion`. Si trabajás en papel, destapá solo estas líneas:

```text
Concatenada: SELECT COUNT(*) FROM catalogo WHERE coleccion = 'D'Ávila'
Respuesta de SQLite: rechazo (near "Ávila": syntax error)
Plantilla: SELECT COUNT(*) FROM catalogo WHERE coleccion = ?
Parámetro: D'Ávila
Cantidad: 2
Filas del catálogo: 3
```

SQLite es una base de datos que en este ejemplo vive en memoria, con los tres cuadernos de la predicción. Antes de las consultas, el programa la deja en modo de solo lectura. La primera línea es la consulta concatenada, es decir, armada pegando fragmentos de texto. El programa se la pasa a la base, y la segunda línea es su respuesta, en inglés: rechaza la consulta por un error de sintaxis cerca de «Ávila». La tercera línea es la plantilla que pide contar las filas de la colección indicada. Rodeá las marcas de la primera línea y uní el signo `?` con el valor de la cuarta. Contrastá el recuento con el catálogo y con la última línea. ¿Dónde se conserva el nombre entero como dato? ¿Qué te dice el rechazo sobre dónde terminó el valor para la base? Con otro valor, el texto pegado podría no fallar y pedir otra cosa: ¿qué no te permite concluir este error?

**Nota.** Antes de ejecutar o destapar la segunda salida, releé qué signos marcaste. Si trabajás en la computadora, ejecutá `python3 comparar.py nota`. En papel, destapá ahora el resto:

```text
Literal: Papel & tinta: quedan < 20
Codificado: Papel &amp; tinta: quedan &lt; 20
```

Trazá una línea entre cada signo que cambió y la secuencia que lo representa. ¿Qué conservarías como dato original y qué usarías al componer el texto del párrafo? Explicá qué no viste hacer a un navegador.

En el resultado de este paso guardá, para cada encargo, predicción, comando o línea impresa, observación, decisión y límite. No uses estos ejemplos como si fueran actas de la tienda.

**Para retomar:** reservá una línea para lo que aún necesitás saber de la página de retiro. Ahora sí, abrí el tercer sobre.

**Referencias.** Python Software Foundation, [sqlite3, Cursor.execute](https://docs.python.org/es/3/library/sqlite3.html#sqlite3.Cursor.execute), para ubicar los parámetros, y [html.escape](https://docs.python.org/3/library/html.html#html.escape), en inglés, para contrastar los signos. Solo enlaces. Ejemplos, datos y salidas propios.
