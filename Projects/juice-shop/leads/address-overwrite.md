---
type: lead
target: juice-shop
class: idor
created: 2026-12-22
status: open
---

# Lead: sobrescritura de direcciones ajenas

**Hipótesis:** `GET` y `DELETE` filtran por `UserId`, pero `PUT` solo añade el
`UserId` de la sesión y pasa al CRUD autogenerado, que buscaría solo por `id`. La
dirección de B podría cambiar de contenido y de dueño.

**Superficie:** `PUT /api/Addresss/:id`

**Plan de prueba:**
1. B crea una dirección de prueba; anotar su `id`.
2. Control: A la lee → "Malicious activity detected."
3. A envía `PUT` con `{"city":"poc-idor"}`; B y A releen.

**Qué confirmaría el bug:** la dirección cambia o pasa a A.
**Qué lo descartaría:** error, o dirección de B intacta.

**Skill aplicable:** `idor`. No se le conoce reto asociado.
**Notas origen:** `../notes/source-review-v20.5.0.md`
