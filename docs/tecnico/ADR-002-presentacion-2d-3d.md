---
tipo: adr
estado: superada
actualizado: 2026-12-02
---

# ADR-002: Presentación híbrida 2D/3D (histórico)

> [!warning] Decisión superada
> Esta ADR se conserva como histórico. La dirección vigente está en [ADR-003](ADR-003-mecanicas-3d-puntuales.md): el núcleo es una visual novel 2D y el 3D se limita a mecánicas puntuales.

## Contexto

El juego tendrá **sprites 2D** para la mayor parte de la presentación y **personajes 3D** en algunas escenas u otros elementos. El reto es mezclar ambos estilos sin que el pipeline de arte se coma el tiempo disponible.

Requisitos derivados del objetivo:

- La narrativa se prueba primero en ink/Inky, sin depender de Unity.
- La build final debe poder hacerse en días, no en semanas.
- Debe haber un fallback si el pipeline 3D resulta caro.

## Opciones consideradas

| Opción | Ventajas | Desventajas |
|---|---|---|
| **A. Todo 2D** | Más rápido y barato; fallback natural | No cumple el deseo de personajes 3D |
| **B. Todo 3D estilo visual novel** | Coherente; cámara y luces simples | Mucho más trabajo de modelado/animación; sprites descartados |
| **C. Híbrido: 2D + 3D por capas (elegida)** | Cumple la dirección visual; permite mantener ritmo; degrada bien a 2D | Requiere composición de cámaras y consistencia visual |
| **D. 3D prefabricado de asset store** | Rápido si hay presupuesto y licencia clara | Estilo inconsistentes; dependencia externa |

## Decisión

Adoptar un **pipeline híbrido con dominante 2D**:

- **2D:** fondos, UI, sprites de diálogo, transiciones y partículas de nieve. Es la capa por defecto.
- **3D:** personajes completos o props en escenas clave, y elementos puntuales que se beneficien de volumen y luz.
- **Motor:** Unity con **URP** y *Universal Renderer* (compatible con renderers 2D y 3D en el mismo proyecto).
- **Composición:** **camera stacking** (cámara 3D base + cámara 2D overlay con *Clear Flags: Don't Clear*) como primera opción. Si hay problemas de sorting con UI, usar **RenderTexture** para la capa 3D y mostrarla en un RawImage uGUI.
- **UI:** uGUI + TextMeshPro. Evitar UI Toolkit por ahora: menos experiencia y más tiempo de iteración.
- **Cámara 3D:** ortográfica y fija, con encuadre similar a un sprite. Reduced depth cues: luz suave, sombras limitadas.
- **Estilo:** materiales toon/unlit y paleta común con los sprites 2D para que la mezcla parezca intencionada.
- **Pipeline de arte:** Blender → FBX o glTF → Unity. Un primer personaje 3D como **prueba de pipeline** antes de comprometerse con más.
- **Animación:** como mínimo, un idle y un gesto simple. No se anima cada línea de diálogo.

## Reglas prácticas

1. Un personaje 3D solo entra si aporta algo que un sprite no puede: cambio de escala, luz, profundidad o presencia escénica.
2. Toda escena 3D debe tener un **fallback 2D** equivalente, aunque sea un sprite placeholder.
3. El tiempo máximo invertido en configurar el pipeline 3D antes del primer personaje visible es **1 día**. Si se supera, se congela el pipeline y se sigue en 2D.
4. Los assets binarios grandes se revisan antes de versionar: evaluar Git LFS y anotar licencia en `narrative/06_Referencias/Referencias.md`.
5. `main.ink` sigue siendo la fuente de verdad; la presentación nunca cambia el texto del guion.

## Consecuencias

### Positivas

- Se puede publicar una versión completamente 2D si el 3D falla.
- Un solo proyecto Unity cubre ambos estilos.
- El coste de iteración narrativa se mantiene bajo: Inky no depende de Unity.

### Negativas / riesgos

- **Riesgo de estilo:** 2D y 3D pueden verse dispares. Mitigación: paleta y materiales comunes, pruebas visuales tempranas.
- **Riesgo de tiempo:** importar, riggear y animar en Blender es lento. Mitigación: tiempo box de 1 día y fallback 2D.
- **Riesgo técnico:** camera stacking con uGUI puede requerir ajustes de *sorting order*. Mitigación: RenderTexture como plan B.

## Criterio de éxito

Al menos una escena jugable donde un personaje 3D aparezca junto a sprites 2D, con transición y diálogo funcionando, y una build que pueda capturarse para itch.io.
