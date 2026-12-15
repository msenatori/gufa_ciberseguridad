# El correo y la caja de la panadería (7 min)

Caso ficticio. Al cerrar el local, Julia encuentra dos notas en la carpeta de la caja:

- **Inventario de abril:** el correo y la tienda usan la misma contraseña. La planilla de turnos usa otra.
- **Aviso confirmado de mayo:** la contraseña de la tienda quedó expuesta. Desde abril nadie modificó los accesos.

Julia quiere saber **qué cambios pedir primero**. No hace falta ver ninguna contraseña para contestar. Durante tres minutos, seguí el razonamiento en las notas.

Una credencial (*credential*) vincula una cuenta con un medio para demostrar que podemos usarla. Al autenticarnos (*authentication*) presentamos una prueba de control de ese medio. Una contraseña (*password*) es una prueba basada en algo que sabemos. Si otra persona también la conoce, comprobar ese dato ya no alcanza para distinguirnos.

En la panadería hay tres servicios y solo dos grupos de exposición. La nota de mayo nombra a la tienda. El inventario agrega el correo, porque comparten el dato expuesto. Julia pide reemplazar las contraseñas de ambos por otras distintas entre sí y exclusivas de cada servicio. El expediente no da esa misma razón para cambiar la de turnos. Tampoco dice que alguien haya leído mensajes: exposición y uso son hechos diferentes.

Un gestor de contraseñas (*password manager*) permite conservar una distinta para cada cuenta. Al elegirlo también hay que prever cómo se va a recuperar el acceso al propio gestor. En esta clase trabajamos con las relaciones del inventario, nunca con los valores.

## Una política para el servicio

Si Julia contratara la tienda, ¿qué tendría sentido exigirle al proveedor? La guía estadounidense NIST SP 800-63B-4, apartado 3.1.1.2, distingue dos situaciones para el verificador (*verifier*), el componente que valida la prueba presentada:

| Uso de la contraseña | Mínimo que debe exigir según esa guía |
|---|---|
| Puede bastar por sí sola | 15 caracteres |
| Solo se admite como parte de una autenticación con varios factores | Puede admitir menos de 15, pero nunca menos de 8 |

Son requisitos dentro de esa guía, no una ley local ni una medida de cuánto resiste una contraseña concreta. La guía descarta exigir mezclas de tipos de caracteres y cambios periódicos por calendario. Sí exige forzar el cambio cuando hay evidencia de compromiso. En la panadería importa el aviso confirmado, no la fecha de abril.

**Reconstrucción, 4 min.** Dibujá los tres servicios y uní solo los que comparten contraseña. Marcá de dónde sale cada unión. Tapá el inventario, dejá el aviso a la vista y anotá qué parte de la recomendación de Julia ya no podrías justificar. Volvé a mirar ambas notas y corregí tu dibujo. No incluyas valores de acceso.

> **Fuente:** adaptación de [Crear y mantener contraseñas seguras](https://securityinabox.org/es/passwords/passwords/), Security-in-a-Box, Front Line Defenders, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Se acortaron las recomendaciones y se agregó la panadería ficticia. Contraste técnico propio con [NIST, SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §§1 y 3.1.1.2 (solo enlace).
