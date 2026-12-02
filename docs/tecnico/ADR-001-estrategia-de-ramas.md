---
tipo: adr
estado: aceptada
actualizado: 2026-12-02
---

# ADR-001: Estrategia de ramas Git

## Contexto

El proyecto tiene dos tipos de trabajo que avanzan a ritmos distintos:

1. **Narrativa:** premisa, mundo, personajes, rutas, mapa de decisiones y guion `.ink`.
2. **Jugabilidad y mecánicas:** Unity, integración de ink, UI, arte 2D/3D, audio y builds.

Mezclar ambos en una sola rama produce commits ilegibles y hace difícil revertir un cambio de mecánica sin afectar a la historia, o viceversa. La jam dura hasta el 31 de diciembre de 2026, así que la separación debe ser simple y barata de mantener.

## Opciones consideradas

| Opción | Ventajas | Desventajas |
|---|---|---|
| **A. Una sola rama `main`** | Cero overhead; todo visible de inmediato | Commits mezclados; difícil separar historia de mecánicas; revertir es arriesgado |
| **B. `story` + `gameplay` desde `main` (elegida)** | Separación clara; merges controlados; histórico legible | Requiere sincronizar ramas y resolver conflictos en archivos compartidos |
| **C. Git Flow completo (`develop`, `feature/*`, `release/*`, `hotfix/*`)** | Muy estructurado | Excesivo para un proyecto de jam de 4 semanas |
| **D. Un branch por escena** | Máxima granularidad | Demasiadas ramas; cuello de botella en integración |

## Decisión

Usar tres ramas permanentes con un modelo de **integración por hitos**:

| Rama | Contenido | Regla |
|---|---|---|
| `main` | Base estable y COMMON: configs, `narrative/` vacío de historia, `docs/`, README | No se trabaja directamente; solo recibe merges de hitos |
| `story` | Toda la narrativa y el guion ejecutable | No toca `unity/`; no cambia mecánicas |
| `gameplay` | Unity, UI, mecánicas, arte, audio y build | No reescribe el guion; solo lo integra técnicamente |

**Convenciones de commits:**

- `story: ...` — contenido narrativo.
- `gameplay: ...` — motors, Unity, UI, arte, audio.
- `docs: ...` — documentación y ADRs.
- `chore: ...` — configuración, .gitignore, herramientas.

**Flujo:**

1. Trabajar siempre en `story` o `gameplay`.
2. Actualizar la rama de trabajo con `git merge main` al menos una vez por semana o antes de un hito.
3. Cuando la narrativa llega a un punto jugable (slice de 5 minutos), merge `story` → `main`.
4. Cuando la build funciona con ese slice, merge `main` → `gameplay`, y después `gameplay` → `main`.
5. `main` se mantiene siempre compilable y con el `.ink` válido.

**Archivos compartidos:** `README.md`, `.gitignore`, `.gitattributes`, `.editorconfig` y `docs/tecnico/`. Cambiarlos en una rama debe explicarse en el mensaje del commit y replicarse en la otra rama lo antes posible.

## Consecuencias

### Positivas

- `git log --first-parent main` muestra una línea de hitos clara.
- Se puede revisar la evolución de la historia sin ruido de builds.
- Un error en Unity no obliga a tocar el guion, y una reescritura de diálogo no obliga a recompilar la build.

### Negativas / riesgos

- Los cambios en archivos compartidos pueden generar conflictos: mitigarlo con merges frecuentes.
- El `.ink` debe copiarse a `unity/Assets/Ink/` en la rama `gameplay`; esa copia puede quedar desactualizada. Mitigación: una sola fuente de verdad (`narrative/05_Guion/main.ink`) y copia documentada en `narrative/05_Guion/README.md`.
- Requiere disciplina al hacer commits: cada commit debe llevar el prefijo correcto.

## Alternativa de rescate

Si en algún momento la separación estorba más de lo que ayuda (por ejemplo, una sesión muy corta antes del cierre), se permite trabajar en `main` con prefijos correctos y documentar la excepción en el diario local. La jam premia terminar, no la pureza del flujo.
