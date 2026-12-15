# El parte de cierre (7 min)

**Lectura, 3 min.** Una sesión (*session*) permite que el servicio reconozca la continuidad de un acceso después de autenticar a la persona. Si alguien vuelve a entrar, sabemos algo de ese acceso. Para saber qué pasó con los anteriores hace falta otro registro.

Un aviso inesperado merece atención. Por sí solo no identifica a quien entró ni confirma el robo de una credencial. Ante la sospecha, en este ejercicio proponemos consultar al proveedor por su canal oficial conocido, sin depender del enlace del aviso. Si perdió acceso, corresponde seguir el procedimiento de recuperación (*account recovery*) del proveedor. Una dirección de recuperación recién modificada no debería ser la única prueba de que habla con la persona correcta.

Al revisar una recuperación por posible compromiso, separá estas constancias:

- **Acceso:** qué medio afectado se reemplazó o dejó de valer y cuándo volvió a entrar la persona titular.
- **Continuidad:** qué sesiones anteriores se invalidaron, a qué hora y con qué alcance. Pedí también constancia de que se anularon los enlaces o códigos de recuperación pendientes, nunca sus valores.
- **Recuperación futura:** qué contactos y métodos de autenticación cotejó el proveedor con la persona titular y qué cambios no autorizados se retiraron.

Son criterios para evaluar la respuesta del servicio. No todos los proveedores muestran el mismo detalle. Si el parte no lo dice, dejá la comprobación pendiente. Tampoco interpretes el silencio como prueba de que una sesión sigue abierta.

## Una decisión sin ayuda

Caso ficticio. Una radio registra estos hechos en el mismo día:

| Hora | Documento |
|---|---|
| 08:10 | R1. La productora desconoce un aviso de acceso. |
| 08:25 | R2. El proveedor confirma que cambió el contacto de recuperación. No figura quién lo pidió. |
| 09:00 | R3. La titular recuperó el acceso por la mesa oficial. |
| 09:20 | R4. El proveedor confirmó el cierre de las sesiones iniciadas antes de las 08:00. |

**Trabajo individual, 4 min.** Trazá la línea de tiempo y marcá con una barra el límite de R4. Decidí si firmarías un parte que da por revisados todos los accesos anteriores a la recuperación. Citá un documento, precisá el intervalo en duda y redactá una sola consulta al proveedor. No la envíes.

## Para llevarte

- La reutilización extiende una exposición a otros servicios.
- Contá clases de prueba, no pantallas.
- Verificá si el respaldo sobrevive a la pérdida prevista.
- Pedí constancias separadas para recuperar el acceso y cerrar sesiones.

> **Fuente:** adaptación de [Forgot Password Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Forgot_Password_Cheat_Sheet.html), OWASP Cheat Sheets Series Team, «User Resets Password» y «Account Recovery After Suspected Compromise», [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Traducción parcial, selección de controles y caso ficticio propio. Contraste con [NIST, SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §§4.2 y 5 (solo enlace).
