# VisualNovel

Visual novel narrativa con **núcleo 2D** y un **hub 3D recurrente** para conversaciones y exploración. La forma final del hub está pendiente de cerrar.

- **Estado:** preproducción; la historia está pendiente de definir.
- **Motor narrativo:** ink.
- **Runtime previsto:** Unity + ink; fallback web con inkjs si hiciera falta.
- **Presentación:** visual novel 2D; hub 3D acotado y recurrente (forma provisional).
- **Referencia visual:** *HOPE LEFT ME* (Astrophysics) — post-noir, frío, VHS e ilustración estilizada.
- **Identidad:** [Visual Kei](narrative/06_Referencias/Visual%20Kei.md) como capa para personajes y escenas concretas, no como dirección global.
- **Bóveda de diseño:** [`narrative/`](narrative/) (Obsidian).
- **Rama de narrativa:** `story`.
- **Rama de mecánicas:** `gameplay`.

> [!note]
> El proyecto **no** está definido por una jam concreta. Se evaluó la Winter Visual Novel Jam 2026 al principio, pero la historia, el tono y el alcance los decide el autor. La jam es contexto opcional, no requisito.

## Estructura

```text
.
├─ narrative/              # bóveda Obsidian + prototipo narrativo
│  ├─ 00_Inicio.md         # índice y estado del proyecto
│  ├─ 01_Concepto/         # premisa, mundo, alcance
│  ├─ 03_Personajes/       # fichas
│  ├─ 04_Narrativa/        # escenas, rutas, finales y mapa de decisiones
│  ├─ 05_Guion/            # guion ink (fuente de verdad)
│  ├─ 06_Referencias/      # enlaces, atmósfera e identidad
│  ├─ 07_Produccion/       # secciones y criterios de parada
│  ├─ 99_Plantillas/       # plantillas de Obsidian
│  └─ _privado/            # notas locales (ignoradas por Git)
├─ docs/tecnico/           # ADRs y decisiones técnicas
├─ unity/                  # se añadirá en la rama gameplay
└─ build/                  # builds (ignorado)
```

## Ramas

| Rama | Propósito | Carpetas principales |
|---|---|---|
| `main` | Integración estable | Todo el repo, sin trabajo directo |
| `story` | Narrativa, mundo, personajes, rutas y guion ink | `narrative/` |
| `gameplay` | Unity, mecánicas, UI, arte 2D/3D y build | `unity/`, `docs/tecnico/` |

Reglas:

1. `story` no toca `unity/`; `gameplay` no reescribe el guion salvo la integración técnica.
2. Commits con prefijo: `story: ...`, `gameplay: ...`, `docs: ...`, `chore: ...`.
3. `main` solo recibe merges de hitos; no se trabaja directamente en ella.
4. Sincronizar la rama de trabajo con `main` al menos una vez por semana.
5. Los cambios en archivos compartidos (`README.md`, `.gitignore`, `docs/`) se hacen con cuidado y se explican en el commit.

La estrategia completa está en [`docs/tecnico/ADR-001-estrategia-de-ramas.md`](docs/tecnico/ADR-001-estrategia-de-ramas.md).

## Cómo abrir la bóveda

1. Abre Obsidian.
2. Elige **Abrir carpeta como bóveda**.
3. Selecciona `narrative/`.
4. Empieza por `00_Inicio.md`.

## Cómo probar la narrativa

1. Descarga [Inky](https://github.com/inkle/inky/releases).
2. Abre `narrative/05_Guion/main.ink`.
3. Usa el panel de juego de Inky para probar las decisiones.
4. Exporta a JSON solo cuando haga falta integrar en Unity o en la web.

## Dirección visual

### Núcleo: visual novel 2D

- Fondos ilustrados, sprites o retratos, UI y tipografía como capa principal.
- Paleta fría, alto contraste, grano y un filtro VHS ajustable.
- Atmósfera post-noir / post-soviética: concreto, noche, nieve, silencio, luces duras.
- Ritmo pausado, mucho diálogo y peso en la composición de cada plano.

La referencia principal es **HOPE LEFT ME** de Astrophysics. Se toma la **sensación** (atmósfera, paleta, VHS, tipografía, ritmo), nunca assets, personajes, historia, música ni layouts concretos. Análisis completo en [`narrative/06_Referencias/Referencia visual - HOPE LEFT ME.md`](narrative/06_Referencias/Referencia%20visual%20-%20HOPE%20LEFT%20ME.md).

### 3D: hub recurrente (provisional)

El 3D no sustituye a la visual novel. Se usa para un **hub social recurrente**:

- Varias salas o plantas con personajes con los que hablar en cualquier orden.
- Exploración breve, pistas opcionales y decisiones de a quién dedicar tiempo.
- Presión por oportunidades: hablar con alguien puede cerrar otra conversación.
- Volver a la VN con el estado actualizado.

La forma final —número de plantas, movimiento libre, cámara, modelos— está pendiente de cerrar. La decisión vigente es provisional y se documentará en una ADR-004 cuando el hub esté definido.

Reglas:

- Cada parte del hub debe ser **acotada** y tener un **fallback 2D** si el pipeline falla.
- La cámara 3D es fija u ortográfica, con encuadre de visual novel.
- Los personajes 3D comparten paleta, luz y materiales con la capa 2D para que la mezcla parezca intencionada.
- El estado relevante (quién has hablado, qué has descubierto) vuelve a ink como variables o flags.

La decisión base sigue en [`docs/tecnico/ADR-003-mecanicas-3d-puntuales.md`](docs/tecnico/ADR-003-mecanicas-3d-puntuales.md), marcada como provisional. La antigua propuesta de "personajes 3D en escenas clave" queda como histórico en `ADR-002`.

### Stack técnico previsto

- **Motor:** Unity con URP.
- **UI:** uGUI + TextMeshPro.
- **3D:** Blender → FBX/glTF → Unity; low-poly o stylized, cámara fija, animación mínima.
- **Narrativa:** ink como fuente de verdad; integración con `ink-unity-integration`.
- **Fallback:** build web con `inkjs` si Unity no llega.

## Producción

El juego completo se diseña antes de producir. La producción se divide en secciones: hitos con objetivo, entregable y criterio de parada. Se puede parar después de cualquiera dejando una build estable y el diseño completo documentado.

Ver [`narrative/07_Produccion/Secciones.md`](narrative/07_Produccion/Secciones.md).

## Retomar el proyecto

Para continuar sin el historial de conversación ni el diario local, empieza por [`docs/traspaso.md`](docs/traspaso.md): estado, decisiones cerradas, material descartado, preguntas abiertas y próximo paso.

## Estado y siguientes pasos

- [x] Estructura base de la bóveda.
- [x] Índice, mapa de decisiones y plantillas.
- [x] Esqueleto ink neutro y compilable.
- [x] Estrategia de ramas y documentación técnica.
- [x] Referencia visual y Visual Kei analizados.
- [x] Criterio de referencias y secciones de producción.
- [ ] Premisa, mundo y personajes (los define el autor).
- [ ] S0: diseño completo.
- [ ] S1: prototipo narrativo de 15–20 min.
- [ ] S2: hub 3D mínimo.
- [ ] S3: slice vertical.
- [ ] S4–S5: juego completo y cierre.

## Convenciones

- El guion ejecutable vive en `narrative/05_Guion/*.ink`.
- Las notas de Obsidian son diseño y contexto; no duplicar el diálogo completo.
- Una nota por cosa, con el estado visible en el texto. Sin frontmatter ni propiedades.
- No subir binarios grandes sin evaluar Git LFS.
- Los archivos `.obsidian/workspace.json` y `graph.json` no se versionan.
- Para este proyecto, **Git es la fuente de verdad**. Si usas Obsidian Sync, evita sincronizar la misma bóveda por dos vías sin una estrategia clara de conflictos.
- Las referencias visuales son inspiración, no plantillas para copiar.
