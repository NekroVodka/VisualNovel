---
tipo: adr
estado: provisional
actualizado: 2026-12-09
---

# ADR-003: 3D para mecánicas puntuales

> [!warning] Decisión provisional
> La dirección elegida es un **hub 3D recurrente**, no una sala aislada. Esta ADR sigue siendo válida en lo esencial —núcleo 2D, 3D acotado, fallback y estado compartido—, pero el alcance del hub está en revisión. La forma final se documentará en una ADR-004 cuando el diseño del hub esté cerrado.

## Contexto

La dirección inicial (ADR-002) contemplaba personajes 3D en escenas clave. El autor ha precisado el alcance:

- La carga principal del juego, en narrativa y tiempo, es una **visual novel 2D**.
- La sensación visual de referencia es *HOPE LEFT ME* de Astrophysics: post-noir, frío, concreto, grano/VHS e ilustración estilizada.
- El 3D se usa para **mecánicas pequeñas y concretas**, no para sustituir la presentación principal.
- Ejemplo clave: una **sala con varios personajes** con los que se puede hablar y continuar la historia desde cada uno.

La decisión anterior era demasiado amplia y podía convertir el 3D en un segundo pilar del proyecto. Esta ADR la sustituye.

## Opciones consideradas

| Opción | Ventajas | Desventajas |
|---|---|---|
| **A. 3D como presentación principal** | Coherencia total; libertad de cámara | Mucho modelado, rigging, animación, iluminación y UI 3D; desplaza la narrativa |
| **B. 3D en escenas clave (ADR-002)** | Impacto visual fuerte | Alcance difuso; cada escena 3D puede crecer sin control |
| **C. 3D para mecánicas puntuales (elegida)** | Aporta interactividad y presencia sin cambiar el núcleo; se puede aislar y probar | Requiere integrar el estado 3D con ink y cuidar la mezcla visual |
| **D. Sin 3D** | Menor riesgo y más tiempo para la historia | No cumple la intención del autor |

## Decisión

El proyecto es una **visual novel 2D** con **segmentos 3D acotados**. La forma concreta —una sala puntual o un hub recurrente— se decide en la ADR-004.

### Qué significa en la práctica

1. **Capa principal 2D:** fondos, retratos/sprites, UI, tipografía, transiciones y efectos. Es donde ocurre la mayor parte del tiempo de juego.
2. **Segmento 3D:** una escena interactiva breve, cargada desde el flujo de ink. Ejemplo: una habitación con 2–4 personajes; el jugador elige con quién hablar, en cualquier orden, y las conversaciones actualizan flags.
3. **Vuelta a la VN:** al terminar el segmento, el juego vuelve a la capa 2D y el guion continúa con la información obtenida.
4. **Estado compartido:** las variables relevantes (`hablo_con_ana`, `vio_el_reloj`, `confianza`) viven en ink o se sincronizan con él. El 3D no mantiene una historia paralela.
5. **Alcance cerrado:** una sala, un conjunto de personajes, una salida. Nada de mundo abierto, navegación libre larga ni sistemas de inventario 3D.

### Stack técnico

- Unity + URP.
- Escena 3D **aditiva** o prefab cargado bajo demanda; la UI de diálogo se reutiliza o se superpone.
- Cámara fija u ortográfica, encuadre de visual novel.
- Materiales toon/unlit, luces duras, paleta y post-proceso compartidos con la capa 2D (grano/VHS).
- Animación mínima: idle y un gesto por personaje; el diálogo no necesita animación facial detallada.
- Entrada/salida del segmento mediante una función externa de ink o un tag de evento, documentada en `narrative/05_Guion/README.md` cuando exista el proyecto Unity.

### Regla de fallback

Si el segmento 3D no funciona o cuesta más de lo previsto, se sustituye por una **pantalla 2D equivalente**: una sala ilustrada con retratos y las mismas opciones de diálogo. La historia no puede depender de que el 3D esté terminado.

## Criterio de éxito del primer prototipo

- Se entra en la sala desde la VN.
- Se puede hablar con al menos dos personajes en cualquier orden.
- Cada conversación deja un flag legible por ink.
- Se puede salir y continuar la historia en 2D.
- La paleta y el tratamiento visual no rompen la sensación de la VN.
- No hay bloqueos, callejones sin salida ni pérdida de estado.

## Consecuencias

### Positivas

- La historia sigue siendo el centro y se puede terminar sin 3D.
- El 3D aporta variedad y una mecánica propia sin convertirse en un proyecto aparte.
- El prototipo se puede probar y recortar de forma aislada.

### Negativas / riesgos

- **Integración de estado:** si el 3D y el `.ink` no comparten flags, aparecen inconsistencias. Mitigación: una única fuente de estado y un contrato claro de entrada/salida.
- **Mezcla visual:** el 3D puede parecer de otro juego. Mitigación: misma paleta, luces, post-proceso y encuadre.
- **Tiempo:** modelar, importar y animar sigue costando. Mitigación: un solo prototipo, arte simple y fallback 2D.
- **Sobreventa:** no prometer más salas o personajes de los que el prototipo demuestre.

## Referencias

- [Referencia visual — HOPE LEFT ME](../../narrative/06_Referencias/Referencia%20visual%20-%20HOPE%20LEFT%20ME.md) — dirección de atmósfera y tratamiento visual.
- [ADR-002](ADR-002-presentacion-2d-3d.md) — propuesta anterior, conservada como histórico.
