---
type: lead
target: juice-shop
class: account-takeover
created: 2026-12-22
status: open
---

# Lead: cambio de contraseña sin la actual

**Hipótesis:** la contraseña actual solo se comprueba si el parámetro llega.

**Superficie:** `GET /rest/user/change-password`

**Plan de prueba:**
1. Con A, `current` incorrecta → 401.
2. Con A, sin `current` → ¿200?
3. Login con la nueva y restaurar la original.

**Qué confirmaría el bug:** cambio aceptado sin `current`.
**Qué lo descartaría:** 401 al omitirlo.

**Skill aplicable:** `account-takeover`
**Notas origen:** `../notes/source-review-v20.5.0.md`
