---
tipo: indice
estado: activo
actualizado: 2026-12-02
---

# Documentación técnica

Decisiones técnicas versionadas del proyecto. Cada decisión importante se registra como **ADR** (Architecture Decision Record): contexto, opciones, decisión y consecuencias.

| ADR | Tema | Estado |
|---|---|---|
| [ADR-001](ADR-001-estrategia-de-ramas.md) | Estrategia de ramas Git | Aceptada |
| [ADR-002](ADR-002-presentacion-2d-3d.md) | Presentación híbrida 2D/3D | Superada por ADR-003 |
| [ADR-003](ADR-003-mecanicas-3d-puntuales.md) | 3D para mecánicas puntuales | Provisional (hub en revisión) |

## Convención

- Un ADR no se reescribe sin más: si una decisión cambia, se escribe un ADR nuevo que la reemplaza y se marca el anterior como *superado*.
- Los ADRs viven en `docs/tecnico/` y se versionan en todas las ramas.
- Las notas de diseño y el diario local no sustituyen a estos documentos.
