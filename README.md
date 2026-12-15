# Ciberseguridad para un mundo de agentes

Carrera abierta y gratuita de GUFA (Guía Universal de Formación Abierta). Este repo guarda todo su material: el plan, las materias, las clases y los laboratorios.

Está en construcción. Ya están el plan de la carrera, el de la primera materia y la [primera clase en borrador](materias/intro-seguridad/clases/01-que-se-protege/).

## Qué hay

- `carrera.json`: las 27 materias y el proyecto final, con su orden sugerido y sus correlativas.
- `materias/<id>/`: una carpeta por materia, con su plan (`materia.json`), sus recursos externos (`recursos.json`), sus clases, sus laboratorios y sus desafíos. La primera es `materias/intro-seguridad/`.
- Las materias comunes, las que sirven también para otras carreras, están en [gufa_base](https://github.com/msenatori/gufa_base): Pensamiento crítico, Programación, Lógica y Escritura. `carrera.json` las nombra con su paso y sus correlativas y `"desde": "msenatori/gufa_base"`, y su material se propone en ese repo. Lo que avances en ellas cuenta también en las otras carreras que las usen.
- [COMO-ARMAR-UNA-CLASE.md](COMO-ARMAR-UNA-CLASE.md): las reglas para sumar o mejorar una clase. Cualquiera puede proponer una por pull request.
- [DESAFIOS.md](DESAFIOS.md): qué es un desafío, cómo se arma y cómo se corrige. Los desafíos son la forma de demostrar lo que sabés para avanzar.
- `desafiar.sh`: genera una instancia de un desafío en tu máquina y la verifica, por ejemplo `bash desafiar.sh materias/intro-seguridad/desafios/01-auditar-taller`.

## Reglas de la carrera

- Solo se ataca lo propio o lo que tiene autorización escrita.
- Lo primero se hace a mano: de memoria, sin ayuda y con tus palabras. Los agentes entran después, para escalar lo que ya sabés hacer.
- Todo resultado lleva su evidencia.
- El material se arma con fuentes que existen y se citan. Lo que no tiene fuente no va.

## Licencia

El contenido es [CC BY-SA 4.0](LICENSE). Los recursos externos conservan su propia licencia.
