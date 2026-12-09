# VisualNovel — Inicio

**Estado:** preproducción; historia pendiente de definir.

> [!info] Proyecto
> Visual novel con **núcleo 2D** y un **hub 3D recurrente** para conversaciones y exploración. La forma final del hub está pendiente de cerrar.
> **Rama de narrativa:** `story`.
> **Referencia visual:** [[Referencia visual - HOPE LEFT ME]].
> **Criterio de referencias:** [[Criterio de referencias]].

## Empezar aquí

- [[Premisa]] — la historia en una frase.
- [[Mundo]] — lugar, reglas y atmósfera.
- [[Alcance]] — qué entra, qué no y cómo se para.
- [[Secciones]] — hitos de producción y criterios de parada.
- [[MapaDecisiones.canvas|Mapa de decisiones]] — el árbol visual.
- [[Protagonista]] y [[Antagonista]] — fichas base.
- [[Estado de escenas]] — seguimiento manual.
- [[Referencias]] — enlaces, atmósfera e identidad.

## Cómo usar esta bóveda

1. **Una nota, una cosa.** Personaje, escena, ruta, final o referencia.
2. **El estado se escribe en la nota.** No hay propiedades ni tableros automáticos.
3. **El `.ink` manda.** `05_Guion/main.ink` es la fuente de verdad del guion ejecutable.
4. **No dupliques.** En las notas pon sinopsis, intención y estado; el diálogo vive en ink.
5. **Actualiza `Estado de escenas`.** Si una escena cambia, la tabla lo refleja.
6. **Una sección se cierra cuando se juega.** No se acumulan notas sin probar.

## Flujo de trabajo

```text
Idea → Premisa → Mapa → Ficha de escena → Guion ink → Inky → Hub 3D → Build
```

1. Completa [[Premisa]] y [[Alcance]].
2. Ajusta el [[MapaDecisiones.canvas|mapa]] hasta que el árbol quepa en el alcance.
3. Rellena una escena, no diez.
4. Escríbela en `05_Guion/main.ink` y pruébala en Inky.
5. Actualiza [[Estado de escenas]].
6. Solo cuando el slice narrativo funcione, integra el hub 3D acotado.

## Estado del proyecto

| Área | Estado | Nota |
|---|---|---|
| Concepto | Pendiente | [[Premisa]], [[Mundo]] |
| Alcance | Activo | [[Alcance]] |
| Producción | Activo | [[Secciones]] |
| Mapa | Base creada | [[MapaDecisiones.canvas]] |
| Personajes | Pendiente | [[Protagonista]], [[Antagonista]] |
| Rutas | Pendiente | [[Estado de escenas]] |
| Guion ink | Esqueleto neutro | `05_Guion/main.ink` |
| Presentación | Provisional | Núcleo 2D + hub 3D recurrente |
| Referencia visual | Analizada | [[Referencia visual - HOPE LEFT ME]] |
| Publicación | Pendiente | Plataforma por decidir |

## Principios del proyecto

- **La historia manda.** No se escribe para rellenar una estructura; la estructura se adapta a la historia.
- **Núcleo 2D.** La experiencia principal es una visual novel: ilustración, UI, tipografía y ritmo.
- **3D con propósito.** El hub 3D sirve para conversar, explorar y tomar decisiones; no sustituye a la VN.
- **Todo tiene fallback.** Si el hub no llega, la historia debe poder seguir en 2D.
- **Referencia, no copia.** *HOPE LEFT ME* y Visual Kei marcan atmósfera e identidad; no se reutilizan assets, personajes, historia, música ni layouts.
- **Git es la fuente de verdad.** Las notas de Obsidian son diseño; el `.ink` es el guion ejecutable.

## Siguiente paso

El autor define la **premisa nueva**: mundo, protagonista, conflicto, tono, decisiones y finales. Después se rellena [[Premisa]], se ajusta el mapa y se convierte el esqueleto neutro en un slice jugable.

> [!note] Historia
> La historia de ejemplo anterior fue eliminada. Todo el contenido narrativo de esta bóveda es un scaffold neutro; la historia real se escribe en la rama `story` a partir de la premisa del autor.
