# VisualNovel

Visual novel para la **Winter Visual Novel Jam 2026** (tema: invierno).

- **Estado:** base del proyecto; historia nueva por escribir.
- **Motor narrativo:** ink.
- **Presentación:** híbrido **2D/3D** — sprites y UI en 2D, personajes 3D en escenas clave.
- **Bóveda de diseño:** [`narrative/`](narrative/) (Obsidian).
- **Rama de narrativa:** `story`.
- **Rama de mecánicas:** `gameplay`.
- **Jam:** https://itch.io/jam/winter-vn-jam-2026

## Estructura

```text
.
├─ narrative/              # bóveda Obsidian + prototipo narrativo
│  ├─ 00_Inicio.md         # índice y estado del proyecto
│  ├─ 01_Concepto/         # premisa, mundo, alcance
│  ├─ 02_Mapa/             # mapa de decisiones (.canvas)
│  ├─ 03_Personajes/       # fichas
│  ├─ 04_Rutas/            # escenas, rutas y finales
│  ├─ 05_Guion/            # guion ink (fuente de verdad)
│  ├─ 06_Referencias/      # enlaces y assets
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
2. Commits con prefijo: `story: ...`, `gameplay: ...`, `chore: ...`, `docs: ...`.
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

- **2D:** fondos, UI, sprites, efectos y elementos de escena.
- **3D:** personajes y props en escenas concretas; cámara ortográfica fija y materiales toon/unlit.
- **Render:** Unity URP con Universal Renderer para mezclar 2D y 3D; composición por camera stacking o RenderTexture.
- **UI:** uGUI + TextMeshPro para velocidad de iteración.
- **Arte:** Blender → FBX/glTF → Unity; un personaje 3D primero como prueba de pipeline.

La decisión completa está en [`docs/tecnico/ADR-002-presentacion-2d-3d.md`](docs/tecnico/ADR-002-presentacion-2d-3d.md).

## Estado y siguientes pasos

- [x] Estructura base de la bóveda.
- [x] Índice, mapa de decisiones y plantillas.
- [x] Esqueleto ink neutro y compilable.
- [x] Estrategia de ramas y dirección 2D/3D documentadas.
- [ ] Premisa nueva.
- [ ] Fichas de personajes.
- [ ] Slice vertical de 5 minutos.
- [ ] Página de itch.io con captura.
- [ ] Build publicada.

## Convenciones

- El guion ejecutable vive en `narrative/05_Guion/*.ink`.
- Las notas de Obsidian son diseño y contexto; no duplicar el diálogo completo.
- Una nota por escena, ruta o final, con propiedades `tipo`, `estado` y `ruta`.
- No subir binarios grandes sin evaluar Git LFS.
- Los archivos `.obsidian/workspace.json` y `graph.json` no se versionan.
- Para este proyecto, **Git es la fuente de verdad**. Si usas Obsidian Sync, evita sincronizar la misma bóveda por dos vías sin una estrategia clara de conflictos.
