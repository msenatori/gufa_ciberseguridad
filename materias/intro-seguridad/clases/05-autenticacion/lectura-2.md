# ¿Qué prueba cada paso? (7 min)

Caso ficticio. Una escuela de música quiere elegir un acceso para su agenda. En la reunión alguien defiende el plan más largo porque «pide dos cosas». Antes de contar pantallas conviene mirar qué comprueba el servicio en cada una.

**Lectura, 3 min.** Un factor de autenticación (*authentication factor*) describe la clase de prueba. Por ejemplo, conocer un dato, tener un dispositivo o presentar una característica propia. Para hablar de autenticación multifactor (*multi-factor authentication*, MFA) hacen falta factores de distinta clase e independientes. Con dos se habla de doble factor (2FA).

| Plan de la escuela | Lo que verifica el servicio |
|---|---|
| Atril | Contraseña y un número memorizado que se escribe en el mismo sitio |
| Sala | Contraseña y un código de uso único de una aplicación que está en un dispositivo independiente |

En Atril el servicio recibe dos datos que la persona recuerda. Ambos son conocimiento. Eso es distinto de usar un número local para desbloquear un dispositivo que después demuestra su posesión. En ese caso el sitio ni siquiera tiene por qué recibir el número.

En Sala, ¿qué agrega la aplicación? El código de uso único (*one-time password*, OTP) puede acreditar el control del dispositivo configurado. Importa saber si quien pierde una prueba pierde también la otra. Que aparezcan dos casilleros no resuelve esa duda.

La escuela agrega un requisito: el método debe resistir el engaño de un sitio que se hace pasar por otro (*phishing*). Según NIST, §3.2.5, ingresar un código a mano no lo vincula con la sesión específica que se está autenticando en el sitio legítimo. WebAuthn ofrece resistencia al engaño al vincular la prueba con el dominio del servicio. Son dos preguntas distintas: cuántos factores hay y si el método ofrece esa protección.

## Si se pierde el dispositivo

Un respaldo guardado únicamente en el teléfono que se perdió deja de estar al alcance de la persona justo cuando lo necesita. Conviene prever un medio admitido por el proveedor, protegido y accesible por separado. Que exista una copia no permite dar por hecho que siga vigente o que alcance para recuperar la cuenta.

**Completá una razón, 4 min.** En una hoja anotá qué prueba aporta cada pedido de Sala. Completá «Para exigir dos factores elegiría ___ en lugar de Atril porque ___». Después, debajo de tu frase, identificá qué palabra o dato del cuadro tendrías que revisar si el requisito pasara a ser resistencia al engaño. Dejá la hoja a un lado antes del chequeo.

> **Fuentes:** adaptación de [Multifactor Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Multifactor_Authentication_Cheat_Sheet.html), OWASP Cheat Sheets Series Team, introducción, y [Utiliza la autenticación de dos factores](https://securityinabox.org/es/passwords/2fa/), Security-in-a-Box, Front Line Defenders, apartado de respaldos. Ambas [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.es). Traducción parcial del inglés de OWASP, síntesis y planes ficticios propios. Contraste con [NIST, SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §§3.2.5 y 3.2.10 (solo enlace).
