# De la radio al archivo

## Faltan diez minutos (4 min)

**Caso ficticio.** En la cartelera de la radio figura la feria a las 16. El correo del que hablaba la pregunta previa menciona el patio cubierto y propone las 18. El patio coincide con el plano que el club dejó la semana pasada. Una compañera recuerda que ayer se habló de lluvia.

Hacé dos columnas en una hoja: «Puedo mostrarlo» y «Lo estoy suponiendo». Repartí los datos entre las dos. Subrayá la frase exacta que te animarías a leer al aire. Si preferís no anunciar nada, anotá qué te falta. Guardá la hoja.

## Dos nombres casi iguales (8 min)

La **ingeniería social** (*social engineering*) busca influir en lo que hacés. En el **phishing** alguien aparenta ser de confianza para que entregues información o hagas algo riesgoso. Mirá qué acción te propone, incluso si conocés el nombre que aparece en pantalla.

**Simulación A · Archivo Nimbo. Ejemplo resuelto.** El directorio que ya tenía la escuela registra al archivo bajo `nimbo.example.org`. Los recuadros de toda la clase son fichas de papel: los cuerpos están resumidos, los destinos son etiquetas sin ruta y los adjuntos son solo nombres. No escribas a nadie, no visites destinos ni abras archivos. No uses datos reales.

```text
A · SIMULACIÓN · SIN ENVÍO
De: Archivo Nimbo <sala@nimbo.example.com>
Responder a: mesa@nimbo.example.com
Asunto: Inventario de la sala
Cuerpo: Se alega un cierre inminente y se pide la contraseña del archivo.
Texto visible del enlace: nimbo.example.org
Destino anotado: nimbo.example.com
Adjunto: inventario.pdf (solo nombre)
```

1. Tapá «Archivo Nimbo». En **De** (*From*) quedan la dirección declarada y, después de la arroba, su dominio. Comparalo hasta el final con el directorio: terminan en `.com` y `.org`. El nombre visible no arregla esa diferencia. **Responder a** (*Reply-To*) indica adónde iría una respuesta: cambia el buzón, aunque siga el mismo dominio de De.
2. Leé por separado el rótulo y el destino ya anotado. El rótulo coincide con el directorio; el destino no. No hace falta probarlo. El nombre del adjunto tampoco dice qué contiene.
3. Decidí qué frenar. La amenaza de cierre apura. La contraseña es un secreto que se usa para autenticarse. Una **credencial** (*credential*) como esa no resiste por sí sola el phishing: otra persona podría usar el secreto que le entregues. No la entregaría, aunque los dos dominios coincidieran. No respondería ni usaría el enlace. Dejaría un parte para soporte por la vía de la escuela.

Dibujá dos columnas: «dato» y «qué no prueba». Un cambio de buzón podría ser una derivación normal. El pedido de una contraseña merece frenar la acción por sí mismo; no hace falta identificar al autor ni suponer que alguien ya perdió el acceso.

> **Fuentes:** [Argentina.gob.ar, ¿Qué es el phishing?](https://www.argentina.gob.ar/justicia/convosenlaweb/situaciones/phishing), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.es). Síntesis con ejemplos propios. [RFC 5322, §§3.4 y 3.6.2](https://www.rfc-editor.org/rfc/rfc5322#section-3.6.2), P. Resnick, campos de correo; [NIST, SP 800-63B-4, contraseñas](https://pages.nist.gov/800-63-4/sp800-63b.html#password), resistencia al phishing; [IANA, dominios de ejemplo](https://www.iana.org/help/example-domains). Solo enlaces. Simulaciones propias.
