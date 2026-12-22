---
type: lead
target: juice-shop
class: idor
created: 2026-12-22
status: open
---

# Lead: lectura y escritura en cestas ajenas

**Resultado:** lectura confirmada (`../findings/04-idor-basket.md`); escritura pendiente

**Hipótesis:** la lectura no compara propietario; la escritura valida el primer
`BasketId` y guarda el último.

**Superficie:** `GET /rest/basket/:id`, `POST /api/BasketItems`

**Plan de prueba:**
1. Crear A y B; añadir un producto a la cesta de B.
2. Leer la cesta de B con la sesión de A.
3. Con A, enviar `BasketId` duplicado (A primero, B después) y releer con B.

**Qué confirmaría el bug:** A ve los productos de B; aparece el artículo en B.
**Qué lo descartaría:** 401/403 o cesta vacía.

**Skill aplicable:** `idor`. Lectura y escritura son findings distintos.
**Notas origen:** `../notes/source-review-v20.5.0.md`
