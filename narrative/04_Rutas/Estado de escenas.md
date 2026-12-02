---
tipo: produccion
estado: activo
actualizado: 2026-12-02
---

# Estado de escenas

| Escena | Tipo | Estado | Nodo ink | Notas |
|---|---|---|---|---|
| [[01_Inicio]] | Inicio | Pendiente | `inicio` | Por escribir |
| [[02_Decision_Principal]] | Decisión | Pendiente | `decision` | Por escribir |
| [[03_Ruta_A]] | Ruta | Pendiente | `ruta_a` | Por escribir |
| [[03_Ruta_B]] | Ruta | Pendiente | `ruta_b` | Por escribir |
| [[04_Final_A]] | Final | Pendiente | `final_a` | Por escribir |
| [[04_Final_B]] | Final | Pendiente | `final_b` | Por escribir |
| [[04_Final_C]] | Final | Pendiente | `final_c` | Por escribir |

## Leyenda de estados

- **Pendiente:** solo existe la estructura.
- **Borrador:** hay texto provisional.
- **Escrito:** el texto está cerrado, pendiente de integrar.
- **En ink:** existe el nodo jugable.
- **Probado:** se ha jugado y revisado.

## Cómo actualizar

1. Cambia el estado en la nota de la escena y en esta tabla.
2. Si cambia el nodo de ink, actualiza la columna `Nodo ink`.
3. Si una escena se elimina, deja la fila marcada como `Descartada` durante un tiempo; no borres el historial de golpe.

## Notas

- Esta tabla es deliberadamente simple. Si el proyecto crece, se puede migrar a **Bases** de Obsidian usando las propiedades `tipo` y `estado`.
- La historia nueva se escribe en la rama `story`. `main` solo contiene el scaffold.
