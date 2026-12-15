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

Si falla, revisá la primera diferencia indicada. El control no lee tu redacción ni registra aceptación.

## Contenedor opcional

Como alternativa a Python local, empezá desde la carpeta del laboratorio sin una ronda abierta. Descargar la imagen base puede requerir red. La práctica corre sin red y solo comparte la carpeta de trabajo.

```sh
docker build -t feria-local .
mkdir -p trabajo
docker run --rm -it --network none --user "$(id -u):$(id -g)" -v "$PWD/trabajo:/feria/trabajo" feria-local
```

Dentro del contenedor ejecutá `sh preparar.sh` con la carpeta vacía. Si funciona, seguí con `cd trabajo` y `cat pedidos.txt`. Editá `trabajo/ficha.txt` desde afuera. Anotá tu predicción y corré `sh ../check.sh` dentro del contenedor. Salí con `exit`. Para retomar la misma ronda, repetí solo el comando `docker run` y entrá en `trabajo` sin volver a preparar.

## Mantenimiento

Desde la carpeta del laboratorio, `sh probar.sh` usa una carpeta temporal y la elimina al salir. Con la imagen ya construida, la misma prueba corre con `docker run --rm --network none --user "$(id -u):$(id -g)" feria-local bash probar.sh`.
