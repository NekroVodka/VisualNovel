# Traspaso del proyecto

**Estado:** activo.
**Actualizado:** 2026-12-09.
**Rama de trabajo:** `story`.
**Commit de referencia:** `59cae01`.

> [!important] Para qué sirve
> Este documento permite que otra persona o IA continúe el proyecto sin acceso al historial de conversación ni al diario local del agente. No sustituye al guion ni a las ADR: es el mapa de situación.

## Qué es el proyecto

Visual novel narrativa con **núcleo 2D** y un **hub 3D recurrente** para conversaciones y exploración.

- La experiencia principal es una VN: ilustración, UI, tipografía y ritmo.
- El 3D sirve al hub social, no sustituye a la VN.
- La forma final del hub está pendiente de cerrar.
- Duración objetivo: hipótesis de ~2 horas.
- Primer entregable: slice vertical de 15–20 minutos.
- El juego completo se diseña antes de producir. La producción se divide en secciones S0–S5, no en episodios.
- Se puede parar al final de cualquier sección: queda una build estable y el diseño completo documentado.
- No hay finales provisionales por defecto.

Detalle de alcance: [`narrative/01_Concepto/Alcance.md`](../narrative/01_Concepto/Alcance.md).
Detalle de producción: [`narrative/07_Produccion/Secciones.md`](../narrative/07_Produccion/Secciones.md).

## Fuentes de verdad

1. **Guion ejecutable:** `narrative/05_Guion/main.ink`. Si una nota y el `.ink` se contradicen, manda el `.ink`.
2. **Diseño narrativo:** notas de la bóveda `narrative/`.
3. **Decisiones técnicas:** `docs/tecnico/ADR-*.md`.
4. **Historial:** commits del repo.

`DIARIO_AGENTE.md` es local y **no está versionado**. No asumas que existe ni que su contenido está en el repo.

## Estado actual

- La historia **no está escrita**.
- `Premisa`, `Mundo`, `Protagonista`, `Antagonista` y las escenas siguen en `TODO`.
- `main.ink` es un **scaffold neutro**: `inicio → decision → ruta_a/ruta_b → final_a/b/c`.
- No hay proyecto Unity, arte, audio ni build.
- La bóveda está limpia: sin frontmatter, con estado visible en el texto.
- El Canvas funciona y sus rutas están actualizadas.
- La documentación técnica está alineada con el hub recurrente, pero `ADR-003` es **provisional**.
- No existe `ADR-004`: falta cerrar la forma del hub.

## Canon, scaffold y material descartado

**Canon**
- Las decisiones de este documento y de las ADR.
- `Alcance.md`, `Secciones.md` y `Criterio de referencias.md`.
- La premisa que defina el autor cuando exista.

**Scaffold técnico, no canon**
- Los nodos `final_a`, `final_b` y `final_c`.
- Los textos `Pendiente —` de `main.ink`.
- Las fichas vacías y las plantillas.
- Los nodos del Canvas: muestran la estructura, no la historia real.

**No canon**
- El dossier externo de referencias y su propuesta de misterio urbano de siete noches.
- Cualquier detalle de H-001 que no esté confirmado por el autor.
- Visual Kei como dirección visual global: es una capa para personajes y escenas concretas.

## Decisiones cerradas

- **Obsidian:** bóveda en `narrative/`; se versiona la configuración estable y se ignoran `workspace*.json`, `graph.json`, `cache`, `.trash` y datos de plugins.
- **Notas privadas:** `narrative/_privado/`, ignorado por Git.
- **Diario del agente:** local, fuera de Git, no compartido.
- **Narrativa primero:** prototipar en ink antes de invertir en Unity.
- **Mapa:** Canvas + una nota por escena, ruta y final; sin Bases ni propiedades.
- **Ramas:** `main` integración estable, `story` narrativa, `gameplay` Unity y mecánicas.
- **Presentación:** núcleo 2D; 3D acotado con fallback 2D.
- **Hub:** se eligió la dirección de hub 3D recurrente (H-001), pero su forma no está cerrada.
- **Producción:** diseño completo antes de producir; secciones S0–S5 con criterio de parada.
- **Sin capas prestadas:** nada de frontmatter, Bases, manifiesto de assets, réplica de la carpeta de assets del Desktop ni vocabulario de rol.
- **Referencias:** se adopta la sensación de *HOPE LEFT ME*, no sus assets ni contenido.
- **Historia:** la define el autor. El asistente no inventa premisa, personajes, conflicto ni finales.
- **Idioma:** la documentación está en español; el idioma del juego sigue sin decidir.

## Dirección abierta: H-001

Hipótesis de trabajo, **no canon cerrado**:

- Edificio de dos plantas con un anexo o edificio abandonado.
- Confinamiento por nieve.
- Movimiento libre entre puntos; el desplazamiento debe servir a la historia.
- Hub social: varios personajes, conversaciones en cualquier orden.
- Presión por oportunidades: elegir una conversación puede limitar otra.
- Bloqueos de relación permanentes, temporales o de profundidad; algunas relaciones se pueden recuperar.
- Pistas opcionales mediante objetos, mirilla o minijuegos breves.
- La historia del protagonista se revela al conocer la de los demás.
- Tono de purgatorio: hablar, conectar, perdonar, salvarse.

Pendiente: escribir una **ADR-004** que sustituya o amplíe `ADR-003` cuando la forma del hub esté cerrada.

## Preguntas abiertas

### Bloquean la escritura

- ¿Cuál es la **logline**: protagonista, qué quiere, qué se lo impide y qué decisión toma?
- ¿Cuál es el mundo, el conflicto, el tono y el tema?
- ¿Cuántos actos, decisiones reales y finales necesita la historia?
- ¿El juego será en español, inglés o ambos?
- ¿El protagonista y el antagonista quiénes son?

### Bloquean el hub

- ¿La forma final es un hub recurrente o una sala puntual ampliada?
- ¿Cuántas plantas, espacios y personajes tiene el hub?
- ¿Movimiento libre en todo el edificio o solo dentro del hub?
- ¿Personajes con modelos 3D reales o sprites/billboards en espacio 3D?
- ¿Qué estado entra y sale de ink: conversaciones, pistas, cierres, oportunidades?
- ¿Cómo se muestra al jugador que una oportunidad se está cerrando?

### Producción y presentación

- ¿Unity es obligatorio o basta una build web con inkjs?
- ¿Hay equipo, arte o audio, o todo será placeholder al principio?
- ¿Qué partes de *HOPE LEFT ME* se conservan: paleta, VHS, tipografía, ritmo?
- ¿Cuántos personajes usan lenguaje Visual Kei y con qué grado de teatralidad?
- ¿Plataforma de publicación: itch.io web, Windows o ambas?
- ¿Se necesitan guardado y carga desde el primer slice?

## Próximo paso

1. Pedir al autor la **logline** con tres datos: quién es el protagonista, qué quiere y qué se lo impide.
2. Rellenar `narrative/01_Concepto/Premisa.md` sin inventar nada que el autor no haya dicho.
3. Ajustar `Mundo.md`, las fichas y el Canvas.
4. Cerrar S0: premisa, reparto, actos, hub, rutas, finales y contrato ink ↔ 3D.
5. Solo entonces escribir el prototipo narrativo de S1.

## Reglas para continuar

- Responde y documenta en español; el contenido del juego puede ser bilingüe si se decide.
- No inventes premisa, personajes, conflicto ni finales. Pregunta.
- No reintroduzcas la jam, el misterio urbano de siete noches, el 3D como presentación principal, el frontmatter, las Bases ni el manifiesto de assets sin que el autor lo pida.
- Una nota por cosa; estado visible en el texto; enlaces manuales.
- No dupliques el diálogo completo en las notas: vive en `main.ink`.
- Actualiza `narrative/04_Narrativa/Estado de escenas.md` cuando cambie una escena.
- Valida enlaces, JSON, Canvas y compilación de ink antes de dar algo por cerrado.
- Commits con prefijo `docs:`, `story:`, `gameplay:` o `chore:`.
- `main` solo recibe merges de hitos; no se trabaja directamente en ella.

## Material externo que no está en el repo

- `C:\Users\videojuegos\Downloads\dossier_novela_visual_referencias.md`: análisis de referencias, útil como lente, no canon.
- `C:\Users\videojuegos\Desktop\Visual novel\`: esqueleto de assets del Desktop, fuera del repo.
- Imágenes de referencia: si se guardan, van en `narrative/06_Referencias/Adjuntos/` y se anota su fuente.
- Si solo tienes acceso al repo clonado, no verás el diario, `_privado`, `.trash` ni esos archivos externos.

## Verificación rápida

- `narrative/05_Guion/main.ink` compila con `inkjs`.
- Las tres ramas del scaffold llegan a `final_a`, `final_b` y `final_c` sin elecciones pendientes.
- El Canvas tiene 8 nodos y 6 aristas.
- 25 notas revisadas sin enlaces rotos.
- 0 archivos con frontmatter en `narrative/`.
- Sin restos de la historia antigua.

## Lectura recomendada

1. [`README.md`](../README.md)
2. [`narrative/00_Inicio.md`](../narrative/00_Inicio.md)
3. [`narrative/01_Concepto/Alcance.md`](../narrative/01_Concepto/Alcance.md)
4. [`narrative/07_Produccion/Secciones.md`](../narrative/07_Produccion/Secciones.md)
5. [`narrative/06_Referencias/Criterio de referencias.md`](../narrative/06_Referencias/Criterio%20de%20referencias.md)
6. [`docs/tecnico/README.md`](tecnico/README.md)
