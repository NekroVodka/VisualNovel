// ============================================================
// main.ink — esqueleto neutro
// ------------------------------------------------------------
// La historia real se escribe en la rama `story`.
// Este archivo solo define la estructura mínima para validar
// el flujo: inicio -> decisión -> rutas -> finales.
// Los nodos A/B/C son de prueba; no fijan el número de finales.
//
// Ojo: inkjs descarta el texto visible de las líneas que
// empiezan por TODO en mayúsculas. Usar "Pendiente —" o
// cualquier otra palabra en los placeholders.
//
// Probar con Inky: https://github.com/inkle/inky/releases
// Documentación: https://github.com/inkle/ink/blob/master/Documentation/WritingWithInk.md
// ============================================================

// Variable de ejemplo. Se puede eliminar o renombrar.
VAR confianza = 0

-> inicio


=== inicio ===
Pendiente — presenta el mundo, al protagonista y la situación inicial.

-> decision


=== decision ===
Pendiente — plantea la decisión principal.

* [Opción A] -> ruta_a
* [Opción B] -> ruta_b


=== ruta_a ===
Pendiente — consecuencia de la opción A.

~ confianza = confianza + 1

{confianza > 0: Pendiente — detalle que solo aparece por esta ruta.}

* [Camino A1] -> final_a
* [Camino A2] -> final_c


=== ruta_b ===
Pendiente — consecuencia de la opción B.

-> final_b


=== final_a ===
Pendiente — final A.

# ending: final_a
-> END


=== final_b ===
Pendiente — final B.

# ending: final_b
-> END


=== final_c ===
Pendiente — final C.

# ending: final_c
-> END
