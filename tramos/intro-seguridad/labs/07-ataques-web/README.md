# Mesa de turnos

Caso ficticio. La ronda y las dos comparaciones usan datos sintéticos en memoria. No hay servicios, red, archivos de trabajo, cuentas ni datos de clientes. En papel, usá la tabla, la segunda pasada y la hoja de salidas de la práctica.

En una copia local, sin conexión y sin privilegios especiales, con Python 3.8 o posterior, su módulo sqlite3 y sh ya disponibles:

1. Después de predecir cómo decidirías, desde esta carpeta ejecutá `python3 ronda.py`. Guardá el número y la tabla. Cada ronda incluye los seis motivos de la hoja impresa en orden variable. Usá una ronda nueva si cambiaste de versión. Para recuperar la misma ronda en el mismo entorno, ejecutá `python3 ronda.py NUMERO` reemplazando NUMERO por el valor guardado.
2. Aplicá la regla de lectura de la práctica. Anotá motivos, límites y predicción antes de comprobar.
3. Ejecutá `sh check.sh`. Escribí el número de ronda y después seis letras S o N juntas en orden de fila. Cada letra indica permitir o denegar respectivamente. Si hay diferencias, revisá las filas indicadas con tu hoja. Un acierto no comprueba el razonamiento.

4. Después del tramo 7, con las dos predicciones escritas, ejecutá primero `python3 comparar.py coleccion` y después `python3 comparar.py nota`. Antes de cada comando releé tu predicción. Compará las líneas de texto con tu hoja. La primera comparación le pasa a una base SQLite en memoria y de solo lectura la consulta concatenada, que la base rechaza, y después la parametrizada, con los mismos datos ficticios. La segunda solo imprime texto. No abras la salida en un navegador.

Para mantenimiento, `sh probar.sh` genera una ronda, reconstruye las decisiones a partir de lo impreso y comprueba también desacuerdo y formato inválido. `verificar.py` contrasta los seis motivos en mil semillas y ambas salidas con la hoja impresa. No uses los programas de mantenimiento como referencia del ejercicio.

## Opción con Docker

Si ya usás Docker, prepará la imagen desde esta carpeta antes de empezar. La construcción puede requerir conexión para obtener la imagen base. No hace falta montar carpetas ni publicar puertos.

```sh
docker build -t pathsto-turnos .
docker run --rm -it --network none --read-only pathsto-turnos
```

Dentro del contenedor, seguí los mismos cuatro pasos y salí con `exit`. La imagen usa un usuario sin privilegios. Para comprobarla desde afuera, ejecutá `docker run --rm --network none --read-only pathsto-turnos bash probar.sh`.
