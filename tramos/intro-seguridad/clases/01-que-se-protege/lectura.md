# Activos y pérdidas: ¿qué atendés primero? (7 min)

**Caso resuelto · Taller ficticio.** Inés coordina un taller de bicicletas. Hoy tiene dos avisos: el cartel electrónico se apagó y alguien cambió sin permiso un importe del tarifario que usa el mostrador. Hay una hoja con los precios aprobados. Sigamos la decisión de Inés.

## 1. Del objeto a lo que vale

Un **activo** es algo que valorás y querés proteger. Separá el aparato, los datos que guarda y los accesos que permite.

Para empezar un inventario usá estas cinco familias como ayuda, no como categorías obligatorias. Los ejemplos siguen el caso ficticio del taller.

| Familia | Ejemplo | Pregunta para Inés |
|---|---|---|
| Información | Pedidos pendientes | ¿Dónde está la versión más reciente? |
| Cuenta | Correo del taller | ¿Quién puede entrar? |
| Dispositivo | Teléfono | ¿Qué quedó guardado ahí? |
| Servicio | Agenda en línea | ¿Cómo se trabaja si se interrumpe? |
| Reputación | Confianza de la clientela | ¿Qué pasaría si llegaran avisos falsos? |

> **Fuente:** adaptación de [Su plan de seguridad](https://ssd.eff.org/es/module/avaliando-seus-riscos), de Electronic Frontier Foundation, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.es). Cambios: se condensaron las preguntas de inventario y se agregaron familias y un taller ficticio.

## 2. Separar las consecuencias

Para cada activo, distinguí tres propiedades. Sus iniciales en inglés forman la tríada **CIA**: confidencialidad (*confidentiality*), integridad (*integrity*) y disponibilidad (*availability*).

| Propiedad | Criterio | Caso ficticio: lista de entregas |
|---|---|---|
| Confidencialidad | Restringir la divulgación a quienes tienen permiso. | Alguien ajeno al taller leyó las direcciones. |
| Integridad | Evitar cambios o destrucción sin autorización. | Una persona cambió el domicilio sin permiso. |
| Disponibilidad | Poder usar los datos de manera confiable y a tiempo. | La lista abre recién después de que salió el reparto. |

Una dirección visible desde la calle queda expuesta; eso no demuestra que alguien la haya leído. Una corrección autorizada tampoco equivale a una alteración indebida. Para evaluar una interrupción, fijate en el plazo de la tarea, no solo en si el archivo vuelve a abrir.

> **Fuente:** adaptación de [FIPS 199, págs. 1 a 3](https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.199.pdf), del National Institute of Standards and Technology (NIST), [dominio público en EE. UU.](https://www.nist.gov/open/license#techpubs). Cambios: traducción de las propiedades, criterios propios y adaptación de ejemplos al taller ficticio. Republished courtesy of the National Institute of Standards and Technology.

## 3. Priorizar por el daño

Para la práctica tomamos como referencia los niveles de impacto de FIPS 199: **bajo** para un efecto limitado, **moderado** para uno serio y **alto** para uno grave o catastrófico. No estamos clasificando un sistema federal. En la columna de confidencialidad de información intencionalmente pública podés usar **no aplica**. No confundas «no aplica» con «no averigüé».

**Resolución del taller ficticio.**

1. Inés identifica el activo: el tarifario aprobado, no el cartel. Publicarlo es intencional; para esos precios, confidencialidad no aplica.
2. Estima el efecto de la interrupción. Mostrar la hoja alcanza para atender: impacto bajo en disponibilidad.
3. Considera el importe cambiado. En este caso, aceptar esos encargos a pérdida provocaría un daño serio: impacto moderado en integridad.
4. Suspende las cotizaciones con la versión alterada y coteja los importes con la hoja antes de reparar el cartel. La alternativa en papel reduce el costo de esperar, pero no corrige el importe por sí sola.

> **Fuente:** adaptación de [FIPS 199, págs. 1 a 3](https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.199.pdf), del National Institute of Standards and Technology (NIST), [dominio público en EE. UU.](https://www.nist.gov/open/license#techpubs). Cambios: traducción de los niveles de impacto, resumen de los efectos adversos y adaptación del ejemplo de información pública al taller ficticio. Republished courtesy of the National Institute of Standards and Technology.
