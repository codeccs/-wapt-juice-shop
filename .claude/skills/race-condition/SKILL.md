---
name: race-condition
description: "Condiciones de carrera (TOCTOU): comprobación y escritura separadas. Úsalo en likes, cupones, saldo, canjes y cualquier 'una vez por usuario'. En Juice Shop: like de reseñas. OWASP A04:2021."
---

# race-condition

## Dónde mirar en Juice Shop
`POST /rest/products/reviews` (like): comprueba `likedBy`, espera 150 ms y luego
escribe. Las peticiones simultáneas pasan todas la comprobación.

## Procedimiento
1. Confirma el límite en serie: el segundo like debe dar 403 (control).
2. Con un recurso nuevo, lanza **3** peticiones en paralelo.
3. Relee el estado final y compáralo con el límite.
4. Carga `references/payloads.md`.

## Límites
Máximo 3-5 peticiones simultáneas. Más es carga, no evidencia.

## Falsos positivos
Varios 200 no bastan: lo que cuenta es el estado persistido.

## Remediación
Operación atómica o transacción, restricción única, clave de idempotencia.
