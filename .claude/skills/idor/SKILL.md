---
name: idor
description: Insecure Direct Object Reference. Acceso a recursos de otros usuarios cambiando identificadores. Juice Shop expone varios (cesta, pedidos, feedback).
---

# idor

## Dónde mirar en Juice Shop
- `GET /rest/basket/:id` — ver la cesta de otro usuario cambiando el id.
- `POST /api/BasketItems` con `BasketId` duplicado — escribir en otra cesta.
- `PUT /api/Addresss/:id` — en v20.5.0 los `GET` de direcciones y tarjetas ya
  filtran por `UserId`; el `PUT` de direcciones es la hipótesis abierta.
- Feedback/reseñas asociadas a un `UserId`.

## Procedimiento
1. Crea (o usa de `creds.md`) **dos cuentas de prueba**: A y B.
2. Con la sesión de A, identifica un recurso con id propio (p.ej. basket id de A).
3. Repite la petición cambiando el id al de B (o incrementando/decrementando).
4. **Confirma** que A obtiene datos de B sin autorización. Ese es el bug.
5. Variantes: id en cuerpo JSON, en parámetro, o reemplazo de `UserId` en un POST
   (mass-assignment adyacente).

## Evidencia
Secuencia Caido: (1) login A, (2) acceso legítimo de A, (3) acceso al recurso de
B con sesión de A devolviendo datos de B. Esa tercera petición es la prueba.

## Falsos positivos
Si el id es un UUID no adivinable y no hay forma de obtenerlo, el impacto baja.
Si el recurso es público por diseño, no es IDOR.

## Payloads
Antes de probar, lee `references/payloads.md` (en la carpeta de esta skill) y busca
primitivas del stack con `primitives-store`. Empieza por el payload de detección y
su control negativo.
