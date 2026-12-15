# Feria ficticia

Usá una copia local de la carrera, Linux o macOS, terminal y Python 3.8 o posterior. No necesitás red, cuentas ni permisos especiales. No ingreses datos reales, firmas ni una declaración de aceptación en el laboratorio.

Desde la raíz de la carrera:

```sh
cd materias/intro-seguridad/labs/04-ley-etica
sh preparar.sh
cd trabajo
cat pedidos.txt
```

Si falla un paso, frená. Cada preparación crea una variante sintética. Para repetirla con otros pedidos, conservá la carpeta anterior con otro nombre y prepará una nueva. No cambies de versión de Python en medio de un intento. Editá únicamente `ficha.txt` en texto plano. No cambies `serie` ni `pedidos.txt`. El control reconstruye el caso desde la serie, no comprueba si alguien editó el enunciado.

Reemplazá los ocho campos del primer renglón en orden, separados por espacios: rol que autoriza, equipo, tarea, cuadro incluido, cuadro excluido, inicio, fin y rol que recibe la consulta. Usá las palabras exactas de la nota, sin puntos, y horas HH:MM. El verbo es el que describe la acción sobre las filas. Mesa recibe las consultas.

Los pedidos son alternativas independientes de la misma jornada. Conservá sus números y el orden. Si encaja todo, escribí después del número `encaja coincide`. Si algo no coincide, escribí `frenar` seguido del nombre de la columna que lo impide: `equipo`, `cuadro`, `tarea`, `hora` o `nota`. Una nota revocada deja de valer para ese pedido. Estas palabras solo clasifican documentos.

Antes de comprobar, anotá tu predicción. Desde `trabajo/`:

```sh
sh ../check.sh
```

Si falla, revisá la primera diferencia indicada. El control no lee tu redacción ni registra aceptación. Mantenimiento: `sh probar.sh` desde el laboratorio usa una carpeta temporal y la elimina al salir.
