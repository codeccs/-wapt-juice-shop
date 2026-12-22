---
name: nosql-injection
description: "Inyección NoSQL por operadores ($ne, $in, $regex) o JavaScript ($where). Úsalo cuando un JSON llega a una base tipo MongoDB. En Juice Shop: reseñas y seguimiento de pedidos (MarsDB). OWASP A03:2021."
---

# nosql-injection

## Dónde mirar en Juice Shop
- `PATCH /rest/products/reviews`, campo `id`: llega sin validar a
  `update({_id: id}, ..., {multi: true})`.
- `GET /rest/track-order/:id` y `GET /rest/products/:id/reviews`: concatenan en
  `$where`, pero sus retos están desactivados en Docker.

## Procedimiento
1. Sustituye el valor escalar por un objeto operador y compara.
2. Confirma con un par verdadero/falso.
3. Si la operación **escribe**, limita el filtro a tus propios documentos.
4. Carga `references/payloads.md`.

## Límites
No uses `{"$ne": -1}` en el PATCH: reescribe **todas** las reseñas. No uses
`sleep()` ni bucles en `$where` (DoS).

## Evidencia
Respuesta con `modified` > 1 tras enviar un operador donde se espera un id.

## Falsos positivos
Un 400/500 por tipo inesperado no prueba que el operador se interprete.

## Remediación
Validar tipo (`typeof id === 'string'`), comprobar autoría, evitar `$where`.
