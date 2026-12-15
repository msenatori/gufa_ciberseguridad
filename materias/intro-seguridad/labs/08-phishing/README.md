# El boletín de la radio

Simulación local ficticia, Bash y Python 3.9 o posterior. Sin red, cuentas, datos personales, archivos de trabajo ni privilegios. Desde esta carpeta, como usuario común:

1. Corré `python3 ronda.py`. Conservá las ocho cifras y las horas. Predecí el resultado de dos anuncios distintos.
2. Ejecutá `python3 ronda.py NUMERO` con esas cifras y la misma versión de Python. «Directorio» significa que la organización respondió por un contacto previo. «Aviso» indica que el propio mensaje proporcionó el contacto. Un guion significa que falta la hora.
3. La regla del ejercicio exige una hora específica y una confirmación independiente. Para cada fila, elegí repetir la hora inicial (R), cambiar a la propuesta (C) o dejar el espacio en espera (E). Anotá la salida y el efecto que esperás por fila.
4. Usá `bash check.sh NUMERO LETRAS`, con las cuatro letras en mayúscula y sin espacios, de A a D. Código 0: coinciden las cuatro decisiones; 1: hay diferencias; 2: formato inválido. Primero cambiá una decisión de origen «Aviso» y después una con hora confirmada por directorio. Antes de cada intento anotá su efecto esperado.

En papel, usá la primera edición y después la hoja de respuestas de la clase. Guardá las letras antes de destapar la tabla de consecuencias. Cada fila representa una actividad distinta. El tiempo de llegada supone que el público siguiera el horario anunciado; si falta confirmación independiente no se calcula una demora.

Con Docker opcional y la base ya disponible, usá `docker build --network none -t radio-local .` y `docker run --rm -it --network none --read-only --cap-drop ALL --security-opt no-new-privileges radio-local`. Para mantenimiento, `bash probar.sh` comprueba el recorrido, las decisiones de la edición impresa y las entradas inválidas.
