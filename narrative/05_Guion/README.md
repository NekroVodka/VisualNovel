# Guion ink

**Estado:** activo

## Archivo principal

- `main.ink`: fuente de verdad del guion ejecutable.
- El texto actual es un **esqueleto neutro** para validar el flujo. La historia se escribe en la rama `story`.

## Cómo probar

1. Descarga [Inky](https://github.com/inkle/inky/releases).
2. Abre `main.ink` con Inky.
3. Escribe o edita el texto en el panel izquierdo.
4. Juega en el panel derecho: Inky recarga los cambios automáticamente.
5. Si hay errores, Inky los marca en la línea correspondiente.

## Convenciones

- Nombres de nudos (`=== nombre ===`) en minúsculas y sin espacios.
- Comentarios con `//` para decisiones de diseño.
- Variables en mayúsculas solo si son constantes; el resto en minúsculas.
- Un nudo = una escena o un final.
- Cada final termina con `-> END` y una etiqueta `# ending: nombre`.
- No editar a mano un `.ink.json` compilado.

## Flujo de trabajo

1. Actualiza la nota de la escena en `04_Narrativa/`.
2. Escribe el nudo en `main.ink`.
3. Prueba todas las opciones en Inky.
4. Actualiza `04_Narrativa/Estado de escenas.md`.
5. Si el texto se cierra, cambia el estado a `Escrito` y luego a `Probado`.
6. La sección de producción correspondiente está en [[Secciones]].

## Integración futura con Unity

1. Instala [ink-unity-integration](https://github.com/inkle/ink-unity-integration).
2. Copia `main.ink` a `unity/Assets/Ink/` cuando exista el proyecto Unity.
3. Deja que el plugin compile el JSON automáticamente.
4. No mantengas dos versiones divergentes: decide cuál es la canónica y documenta la copia.

## Alternativa web

Si Unity no es viable, se puede usar `inkjs` para publicar el mismo guion en el navegador. El `.ink` no cambia; solo cambia el runtime.
