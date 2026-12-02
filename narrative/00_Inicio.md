---
tipo: indice
estado: activo
actualizado: 2026-12-02
---

# VisualNovel — Inicio

> [!info] Proyecto
> Visual novel para la **Winter Visual Novel Jam 2026**.
> **Tema:** invierno.
> **Estado:** base creada; historia nueva por escribir.
> **Rama de narrativa:** `story`.
> **Fecha límite:** 31 de diciembre de 2026 (confirmar zona horaria en itch.io).

## Empezar aquí

- [[Premisa]] — la historia en una frase.
- [[Mundo]] — lugar, reglas y atmósfera.
- [[Alcance]] — qué entra y qué no entra en la jam.
- [[MapaDecisiones.canvas|Mapa de decisiones]] — el árbol visual.
- [[Protagonista]] y [[Antagonista]] — fichas base.
- [[Estado de escenas]] — seguimiento de rutas y finales.
- [[Referencias]] — enlaces, tutoriales y assets.

## Cómo usar esta bóveda

1. **Idea primero, guion después.** Escribe la premisa y el mapa antes de redactar diálogo.
2. **Una nota por nodo.** Cada escena, ruta o final tiene su propia nota con propiedades.
3. **El `.ink` manda.** `05_Guion/main.ink` es la fuente de verdad del guion ejecutable.
4. **No dupliques.** En las notas pon sinopsis, intención y estado; el diálogo vive en ink.
5. **Actualiza el estado.** Si una escena cambia, actualiza `Estado de escenas`.

## Flujo de trabajo

```text
Idea → Premisa → Mapa de decisiones → Ficha de escena → Guion ink → Prueba en Inky → Build
```

1. Completa [[Premisa]] y [[Alcance]].
2. Ajusta el [[MapaDecisiones.canvas|mapa]] hasta que el árbol quepa en el alcance.
3. Rellena las notas de [[01_Inicio]], [[02_Decision_Principal]], rutas y finales.
4. Escribe el guion en `05_Guion/main.ink`.
5. Prueba en Inky y actualiza [[Estado de escenas]].
6. Solo cuando la historia funcione, decide Unity o web.

## Estado del proyecto

| Área | Estado | Nota |
|---|---|---|
| Concepto | Borrador | [[Premisa]], [[Mundo]] |
| Alcance | Activo | [[Alcance]] |
| Mapa | Base creada | [[MapaDecisiones.canvas]] |
| Personajes | Pendiente | [[Protagonista]], [[Antagonista]] |
| Rutas | Pendiente | [[Estado de escenas]] |
| Guion ink | Esqueleto neutro | `05_Guion/main.ink` |
| Presentación | Decidida | Híbrido 2D/3D: sprites 2D + personajes 3D |
| Publicación | Pendiente | itch.io |

## Reglas de la jam

- La historia debe encajar con el tema **invierno**.
- Debe ser una **visual novel**.
- Se aceptan demos y proyectos en progreso.
- Nada de sexo explícito, gore extremo ni contenido de odio.
- **Al menos 1 captura de pantalla** en la página de itch.io.
- Sin rankings ni jueces: el objetivo es terminar y publicar.

## Siguiente paso

Escribir la **premisa nueva** en [[Premisa]]: una frase clara, conflicto y 3 finales. Después ajustar el mapa y convertir el esqueleto neutro en un slice de 5 minutos en `05_Guion/main.ink`.

> [!note] Historia nueva
> La historia de ejemplo anterior fue eliminada. Todo el contenido narrativo de esta bóveda es ahora un scaffold neutro; la historia real se escribe en la rama `story`.
