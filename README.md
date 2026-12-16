# Ciberseguridad para un mundo de agentes

Camino abierto y gratuito de GUFA (Guía Universal de Formación Abierta). Este repo guarda todo su material: el plan, los tramos, las clases y los laboratorios.

Está en construcción. Ya están el plan del camino, los planes de [Arquitectura](tramos/arquitectura-so/) e [Introducción a la seguridad](tramos/intro-seguridad/) y las [primeras cinco clases publicadas](tramos/intro-seguridad/clases/).

## Qué hay

- `camino.json`: los 27 tramos y el proyecto final, con su orden y sus correlativas.
- `tramos/<id>/`: una carpeta por tramo, con su plan (`tramo.json`), sus recursos externos (`recursos.json`), sus clases, sus laboratorios y sus desafíos. Un ejemplo es `tramos/intro-seguridad/`.
- Los tramos comunes, que sirven también para otros caminos, están en [gufa_base](https://github.com/msenatori/gufa_base): Pensamiento crítico, Programación, Lógica y Escritura. `camino.json` los nombra con su paso y sus correlativas y `"desde": "msenatori/gufa_base"`, y su material se propone en ese repo. Lo que avances en ellos cuenta también en los otros caminos que los usen.
- [COMO-ARMAR-UNA-CLASE.md](COMO-ARMAR-UNA-CLASE.md): las reglas para sumar o mejorar una clase. Cualquiera puede proponer una por pull request.
- [DESAFIOS.md](DESAFIOS.md): qué es un desafío, cómo se arma y cómo se corrige. Los desafíos son la forma de demostrar lo que sabés para avanzar.
- `desafiar.sh`: genera una instancia de un desafío en tu máquina y la verifica, por ejemplo `bash desafiar.sh tramos/intro-seguridad/desafios/01-auditar-taller`.

## Reglas del camino

- Solo se ataca lo propio o lo que tiene autorización escrita.
- Lo primero se hace a mano: de memoria, sin ayuda y con tus palabras. Los agentes entran después, para escalar lo que ya sabés hacer.
- Todo resultado lleva su evidencia.
- El material se arma con fuentes que existen y se citan. Lo que no tiene fuente no va.

## Licencia

El contenido es [CC BY-SA 4.0](LICENSE). Los recursos externos conservan su propia licencia.
