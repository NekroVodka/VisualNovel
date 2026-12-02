---
tipo: indice
estado: activo
actualizado: 2026-12-02
---

# VisualNovel — Inicio

> [!info] Proyecto
> Visual novel narrativa con **núcleo 2D** y **mecánicas 3D puntuales**.
> **Estado:** base creada; historia pendiente de definir por el autor.
> **Rama de narrativa:** `story`.
> **Referencia visual:** [[Referencia visual - HOPE LEFT ME]].

> [!note] Contexto
> El proyecto **no** está atado a una jam concreta. Se evaluó la Winter Visual Novel Jam 2026 al inicio, pero el tono, la historia y el alcance los decide el autor. La jam es una opción, no el marco del proyecto.

## Empezar aquí

- [[Premisa]] — la historia en una frase.
- [[Mundo]] — lugar, reglas y atmósfera.
- [[Alcance]] — qué entra y qué no entra.
- [[MapaDecisiones.canvas|Mapa de decisiones]] — el árbol visual.
- [[Protagonista]] y [[Antagonista]] — fichas base.
- [[Estado de escenas]] — seguimiento de rutas y finales.
- [[Referencias]] — enlaces, referencia visual y assets.

## Cómo usar esta bóveda

1. **Idea primero, guion después.** Escribe la premisa y el mapa antes de redactar diálogo.
2. **Una nota por nodo.** Cada escena, ruta o final tiene su propia nota con propiedades.
3. **El `.ink` manda.** `05_Guion/main.ink` es la fuente de verdad del guion ejecutable.
4. **No dupliques.** En las notas pon sinopsis, intención y estado; el diálogo vive en ink.
5. **Actualiza el estado.** Si una escena cambia, actualiza `Estado de escenas`.

## Flujo de trabajo

```text
Idea → Premisa → Mapa de decisiones → Ficha de escena → Guion ink → Prueba en Inky → Mecánica 3D puntual → Build
```

1. Completa [[Premisa]] y [[Alcance]].
2. Ajusta el [[MapaDecisiones.canvas|mapa]] hasta que el árbol quepa en el alcance.
3. Rellena las notas de [[01_Inicio]], [[02_Decision_Principal]], rutas y finales.
4. Escribe el guion en `05_Guion/main.ink`.
5. Prueba en Inky y actualiza [[Estado de escenas]].
6. Solo cuando la historia funcione, integra la mecánica 3D acotada y decide el runtime final.

## Estado del proyecto

| Área | Estado | Nota |
|---|---|---|
| Concepto | Pendiente | [[Premisa]], [[Mundo]] |
| Alcance | Activo | [[Alcance]] |
| Mapa | Base creada | [[MapaDecisiones.canvas]] |
| Personajes | Pendiente | [[Protagonista]], [[Antagonista]] |
| Rutas | Pendiente | [[Estado de escenas]] |
| Guion ink | Esqueleto neutro | `05_Guion/main.ink` |
| Presentación | Decidida | Núcleo 2D + mecánicas 3D puntuales |
| Referencia visual | Analizada | [[Referencia visual - HOPE LEFT ME]] |
| Publicación | Pendiente | Plataforma por decidir |

## Principios del proyecto

- **La historia manda.** No se escribe para rellenar una estructura; la estructura se adapta a la historia.
- **Núcleo 2D.** La experiencia principal es una visual novel: ilustración, UI, tipografía y ritmo.
- **3D con propósito.** El 3D solo entra si aporta una mecánica concreta, como una sala con varios personajes con los que hablar.
- **Todo tiene fallback.** Si una mecánica 3D no llega, la historia debe poder seguir en 2D.
- **Referencia, no copia.** *HOPE LEFT ME* marca atmósfera y sensación; no se reutilizan assets, personajes, historia, música ni layouts.
- **Git es la fuente de verdad.** Las notas de Obsidian son diseño; el `.ink` es el guion ejecutable.

## Siguiente paso

El autor define la **premisa nueva**: mundo, protagonista, conflicto, tono, decisiones y finales. Después se rellena [[Premisa]], se ajusta el mapa y se convierte el esqueleto neutro en un slice jugable en `05_Guion/main.ink`.

> [!note] Historia
> La historia de ejemplo anterior fue eliminada. Todo el contenido narrativo de esta bóveda es un scaffold neutro; la historia real se escribe en la rama `story` a partir de la premisa del autor.
