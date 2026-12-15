# Segunda edición de la radio

Simulación documental ficticia para una persona. Solo requiere Bash y Python 3.9 o posterior. No usa red, cuentas, permisos especiales ni archivos de trabajo. Desde esta carpeta, con un usuario común:

1. Ejecutá `python3 ronda.py`. Guardá el número y predecí qué horarios quedarán visibles.
2. Usá `python3 ronda.py NUMERO` con las ocho cifras de la ronda para descubrir las constancias. Mantené la misma versión de Python durante la ronda.
3. Elegí una letra por fila de A a D: C publica la propuesta confirmada, R conserva el horario inicial ratificado y E deja en espera la hora pendiente. Anotá qué esperás ver y por qué.
4. Ejecutá `bash check.sh NUMERO LETRAS` con las cuatro letras en mayúscula, sin espacios. Compará tu salida y cambiá una decisión. El resultado indica coincidencias con la tabla, no si reconociste un fraude. Código 0: coincide todo; 1: hay diferencias; 2: entrada inválida.

En papel, usá las cuatro filas impresas del tramo 6. Cubrí las constancias hasta predecir y repetí el cotejo en orden inverso. Contá las celdas que coinciden, incluidos los huecos. Antes de cambiar una letra, anticipá el efecto en la cartelera y en esa cuenta. No hace falta instalar nada.

Con Docker opcional y la base ya disponible, prepará la imagen con `docker build --network none -t radio-local .` y entrá con `docker run --rm -it --network none --read-only --cap-drop ALL --security-opt no-new-privileges radio-local`. Repetí los mismos pasos. Para mantenimiento, `bash probar.sh` comprueba el recorrido completo y las entradas incorrectas.
