---
type: lead
target: juice-shop
class: broken-access-control
created: 2026-12-22
status: open
---

# Lead: modificación de productos sin autenticación

**Hipótesis:** `PUT /api/Products/:id` quedó sin middleware de autorización.

**Superficie:** `PUT /api/Products/:id`

**Plan de prueba:**
1. Leer el producto 1 y guardar su precio.
2. Sin token, enviar `PUT` con el **mismo** precio.
3. Control: `POST /api/Products` sin token → 401.

**Qué confirmaría el bug:** `success` sin token y `updatedAt` nuevo.
**Qué lo descartaría:** 401.

**Skill aplicable:** `broken-access-control`
**Notas origen:** `../notes/source-review-v20.5.0.md`
