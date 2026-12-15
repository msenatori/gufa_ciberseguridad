# Almacén ficticio

Solo archivos sintéticos propios. No uses cuentas reales, paquetes descargados ni privilegios de administrador. Necesitás Linux o macOS con Bash, tar con gzip y sha256sum o shasum. No hace falta conexión para la práctica local.

Desde la raíz de tu copia de la carrera:

```sh
cd ./materias/intro-seguridad/labs/03-riesgo
bash preparar.sh
cd ./trabajo
ls
```

Si falla la preparación, no sigas. El generador deja tres listas en `datos/`, dos paquetes, el cierre, el registro de cambios aprobados, un mapa, un formulario y la carpeta vacía `ensayo/`. La práctica indica qué se puede cambiar. No edites el sello de control.

Desde `trabajo/`, después de anotar tu predicción:

```sh
bash ../check.sh
```

Para repetir, salí de trabajo y mové esa carpeta completa a otro lugar propio antes de preparar otra ronda. No mezcles archivos entre rondas.

## Contenedor opcional

Desde la carpeta del laboratorio, antes de preparar una ronda. Construir la imagen requiere red. La sesión de práctica queda sin red.

```sh
docker build -t almacen-local .
mkdir -p trabajo
docker run --rm -it --network none --user "$(id -u):$(id -g)" -v "$PWD/trabajo:/almacen/trabajo" almacen-local
```

Adentro ejecutá `bash preparar.sh` y `cd ./trabajo`. Podés editar el formulario desde afuera. Para salir, escribí `exit`.

## Mantenimiento

Desde el laboratorio, `bash probar.sh` prepara y resuelve una ronda temporal sin tocar la carpeta de quien estudia. El verificador comprueba el resultado local, no la autoría, la calidad de la matriz ni el orden de los pasos.
