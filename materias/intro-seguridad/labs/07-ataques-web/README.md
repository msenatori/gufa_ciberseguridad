# Mesa de turnos

Caso ficticio. Solo se generan seis filas sintéticas en memoria. No hay servicios, red, archivos de trabajo, cuentas ni datos de clientes. En papel, usá la tabla y la segunda pasada de la práctica en lugar de estos pasos.

En una copia local, sin conexión y sin privilegios especiales, con Python 3.8 o posterior y sh ya disponibles:

1. Desde esta carpeta, ejecutá `python3 ronda.py`. Guardá el número y la tabla. Para recuperar la misma ronda en el mismo entorno, ejecutá `python3 ronda.py NUMERO` reemplazando NUMERO por el valor guardado.
2. Aplicá la regla de lectura de la práctica. Anotá motivos, límites y predicción antes de comprobar.
3. Ejecutá `sh check.sh`. Escribí el número de ronda y después seis letras S o N juntas en orden de fila. Cada letra indica permitir o denegar respectivamente. Si hay diferencias, revisá las filas indicadas con tu hoja. Un acierto no comprueba el razonamiento.

Para mantenimiento, `sh probar.sh` genera una ronda, reconstruye las decisiones a partir de lo impreso y comprueba también desacuerdo y formato inválido. No uses los programas de mantenimiento como referencia del ejercicio.

## Opción con Docker

Si ya usás Docker, prepará la imagen desde esta carpeta antes de empezar. La construcción puede requerir conexión para obtener la imagen base. No hace falta montar carpetas ni publicar puertos.

```sh
docker build -t gufa-turnos .
docker run --rm -it --network none --read-only gufa-turnos
```

Dentro del contenedor, seguí los mismos tres pasos y salí con `exit`. La imagen usa un usuario sin privilegios. Para comprobarla desde afuera, ejecutá `docker run --rm --network none --read-only gufa-turnos bash probar.sh`.
