# Tres expedientes ficticios

**Ayuda permitida: Sin ayuda.** Con la práctica impresa alcanza: usá los tres partes de papel, reconstruí las cuatro conclusiones por caso en otra hoja y compará antes de abrir la referencia. Esta variante local cambia los partes, no agrega una tarea. No necesitás Docker, red ni cuenta. No escribas contraseñas, códigos ni datos personales.

Con una copia local, Linux o macOS y Python 3.8 o posterior, desde la raíz de la carrera:

```sh
cd materias/intro-seguridad/labs/05-autenticacion
sh preparar.sh
cat trabajo/actas.txt
```

Frená si hay un error. Usá la misma versión de Python durante todo el intento. Si ya hay contenido en `trabajo`, conservalo y usá otra copia limpia del laboratorio. No uses enlaces en lugar de carpetas o archivos. Editá solo `trabajo/respuestas.txt` como texto plano. Mantené la serie y el orden de las tres instituciones. La serie identifica los documentos; no es una credencial.

En cada institución se confirmó la exposición de la contraseña de agenda. El teléfono perdido no es el dispositivo de ingreso. Los cinco registros de cada parte tienen un identificador al comienzo. Reemplazá los nueve signos de pregunta de la fila correspondiente por estos campos separados por espacios:

1. Alcance del reemplazo (`agenda` o `ambas`) e identificador de Inventario. El registro compara la contraseña de correo con la de agenda.
2. Factores del correo (`uno` o `dos`) e identificador de Prueba. Además de la contraseña, se pide otro dato memorizado o se verifica posesión de un dispositivo independiente.
3. Estado de la única copia de respaldo del correo (`disponible` o `perdido`) e identificador de Respaldo. El armario es seguro y accesible. La copia del teléfono no está al alcance.
4. Alcance del cierre de sesiones de agenda (`cubre` o `pendiente`), identificador de Retorno y después identificador de Cierre. El proveedor acredita la invalidación de todos los inicios anteriores a la hora de Cierre. Compará esa franja con los inicios anteriores a la hora de Retorno del mismo día.

Guardá las razones y los límites aparte. Antes del control anotá qué esperás obtener para cada institución. Desde la carpeta del laboratorio:

```sh
sh check.sh
```

Si aparecen instituciones para revisar, volvé a sus actas y comprobá también el orden de las referencias. Compará con tu predicción. El control reconstruye los documentos de la serie y coteja etiquetas y referencias. No evalúa argumentos ni certifica cuentas reales.

Para mantenimiento, `sh probar.sh` usa una carpeta temporal. La imagen opcional de integración usa el mismo directorio de trabajo con la carpeta `trabajo` montada por el usuario y sin red en ejecución.
