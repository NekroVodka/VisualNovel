# Secciones de producción

**Estado:** activo.

> [!important] Regla
> Primero se diseña el juego completo. Después se produce por secciones.
> Una sección es un hito de producción, no un episodio.
> Se puede parar al final de cualquiera: queda una build estable y el diseño completo documentado.

## Criterios comunes

- **Entregable:** qué existe al cerrar la sección.
- **Parada:** cuándo se considera cerrada.
- **Si se para:** qué queda jugable y qué queda documentado.
- **Prohibido:** añadir contenido para tapar un sistema que no funciona.

Una sección no se cierra por tener notas, sino por tener algo jugable y probado. Si no se puede probar, no está cerrada.

## Resumen

| Sección | Objetivo | Entregable | Criterio de parada |
|---|---|---|---|
| S0 | Diseñar el juego completo | Premisa, mundo, reparto, actos, hub, rutas, finales y contrato ink ↔ 3D | Las preguntas que bloquean la escritura están resueltas |
| S1 | Prototipo narrativo | 15–20 min en ink, una decisión principal y sus finales | Se juega de inicio a final sin callejones sin salida |
| S2 | Hub 3D mínimo | Una sala, dos personajes y conversaciones en cualquier orden | Entrar, hablar, salir y devolver el estado a ink |
| S3 | Slice vertical | 2D, UI, audio de prueba y hub integrados | Una persona juega el slice y entiende la decisión |
| S4 | Juego completo | Todos los actos, rutas, finales y assets | La historia completa se puede jugar |
| S5 | Cierre | Build, créditos, licencias y pruebas | Build pública con créditos y problemas conocidos |

## S0 — Diseño completo

**Objetivo:** cerrar el diseño antes de producir. Sin esto, las secciones se convierten en parches.

**Entregable:**

- Premisa y logline.
- Mundo, reglas, tono y atmósfera.
- Reparto y relaciones.
- Actos, escenas y mapa de decisiones.
- Estructura del hub: espacios, personajes, pistas y oportunidades.
- Rutas y finales.
- Contrato de estado entre ink y el hub 3D.

**Criterio de parada:** las preguntas que bloquean la escritura están resueltas. No hay placeholders en la premisa, el conflicto ni los finales.

**Si se para aquí:** no hay build, pero el diseño completo queda documentado. Es la única sección que no deja algo jugable.

## S1 — Prototipo narrativo

**Objetivo:** demostrar que la historia funciona antes de tocar arte o 3D.

**Entregable:**

- 15–20 minutos de historia en `05_Guion/main.ink`.
- Una decisión principal con consecuencias visibles.
- Los finales que necesite esa porción, escritos como finales reales.
- Prueba en Inky de todas las opciones.
- `Estado de escenas` actualizado.

**Criterio de parada:** se puede jugar de inicio a un final sin elecciones pendientes ni nodos rotos. Una persona que no conoce el proyecto entiende qué ha provocado el final.

**Si se para aquí:** queda un prototipo narrativo jugable en Inky. No hay arte ni hub, pero la historia se puede leer y probar.

## S2 — Hub 3D mínimo

**Objetivo:** validar el bucle de conversación y el contrato de estado, sin construir el hub completo.

**Entregable:**

- Una sala 3D.
- Dos personajes con conversaciones en cualquier orden.
- Entrada y salida del hub conectadas a ink.
- Estado de “con quién has hablado” y “qué has descubierto” devuelto a ink.
- Fallback 2D documentado.

**Criterio de parada:** el jugador entra, habla con los dos personajes en el orden que quiera, sale y la VN refleja lo ocurrido. No hay bloqueos.

**Si se para aquí:** queda una VN con un segmento 3D mínimo. El resto de la historia sigue en 2D.

## S3 — Slice vertical

**Objetivo:** tener una porción completa del juego real, no un experimento.

**Entregable:**

- 15–20 minutos jugables.
- Arte 2D y UI de la dirección visual elegida.
- Audio de prueba o ambiente mínimo.
- Hub mínimo integrado.
- Una ruta completa hasta un final real.
- Build que se ejecuta en otra máquina.

**Criterio de parada:** una persona externa juega el slice de principio a fin, entiende la decisión y no se queda atascada.

**Si se para aquí:** queda un slice publicable como demo. No es el juego completo, pero es estable y coherente.

## S4 — Juego completo

**Objetivo:** producir todo el contenido diseñado en S0.

**Entregable:**

- Todos los actos, rutas y finales.
- Hub expandido: espacios, personajes, pistas y oportunidades.
- Assets finales o placeholders aceptables.
- Guardado/carga si la historia lo necesita.
- Pruebas de todas las rutas.

**Criterio de parada:** la historia completa se puede jugar de inicio a final. Todas las rutas y finales son alcanzables. No hay rutas huérfanas ni estados sin salida.

**Si se para aquí:** queda una build completa pero sin cierre de publicación. Se puede seguir puliendo sin rehacer el diseño.

## S5 — Cierre

**Objetivo:** publicar sin sorpresas.

**Entregable:**

- Build final.
- Créditos y licencias de todos los assets.
- Lista de problemas conocidos.
- Prueba en otra máquina.
- Página de publicación.

**Criterio de parada:** la build se puede descargar, abrir y terminar. Los créditos y licencias están completos.

**Si se para aquí:** el juego está publicado; solo queda mantenimiento.

## Orden y dependencias

1. S0 antes de escribir en serio.
2. S1 antes de modelar personajes o espacios.
3. S2 antes de prometer un hub grande.
4. S3 antes de producir el juego completo.
5. S4 antes de cerrar.
6. S5 al final.

No se salta una sección para “ir más rápido”. Si una sección se atasca, se recorta su alcance, no se abre otra en paralelo.

## Finales

No hay finales provisionales por defecto. Si una sección necesita un final para ser jugable, se escribe el final real de esa porción; no se inventa un final falso que luego haya que borrar.

## Registro

| Sección | Estado | Nota |
|---|---|---|
| S0 | Pendiente | El autor define la premisa |
| S1 | Pendiente | Depende de S0 |
| S2 | Pendiente | Depende de S1 |
| S3 | Pendiente | Depende de S2 |
| S4 | Pendiente | Depende de S3 |
| S5 | Pendiente | Depende de S4 |
