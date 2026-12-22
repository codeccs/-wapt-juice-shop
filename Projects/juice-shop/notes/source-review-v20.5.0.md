---
type: note
target: juice-shop
created: 2026-12-22
---

# Nota: revisión del código v20.5.0

**Observación:** lectura estática del repositorio público (commit `2ce4a9b`). La
instancia local estaba apagada. Lo confirmado después está en `../findings/`.

| Archivo | Observación | Lead |
|---|---|---|
| `routes/login.ts` | `email` concatenado en SQL; `password` pasa antes por MD5 | sqli-login |
| `routes/search.ts` | `q` concatenado, corte a 200 caracteres, 10 columnas | sqli-search |
| `lib/insecurity.ts` | `jsonwebtoken` 0.4.0 y `express-jwt` 0.1.3 sin fijar algoritmo | jwt-forge |
| `routes/basket.ts` | busca por `id` sin comparar propietario | idor-basket |
| `routes/basketItems.ts` | valida el primer `BasketId` y guarda el último | idor-basket |
| `server.ts` | `PUT /api/Products/:id` con el control comentado | product-tampering |
| `server.ts` | `PUT /api/Addresss/:id` sin filtro de propietario visible | address-overwrite |
| `routes/profileImageUrlUpload.ts` | `fetch(url)` sin validar | ssrf-profile-image |
| `routes/changePassword.ts` | si falta `current`, no se comprueba | change-password |

**Petición Caido:** N/A (revisión de código)
**Siguiente paso:** sí, suben a `leads/` y se prueban al levantar el lab.
