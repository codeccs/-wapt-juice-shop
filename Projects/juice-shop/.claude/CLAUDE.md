# CLAUDE.md — Objetivo: juice-shop

Contexto específico del objetivo. Hereda las reglas de `.claude/CLAUDE.md` de la raíz del workspace.

## Alcance
- **Host permitido (ÚNICO):** `http://localhost:3000`
- Detalle en `scope.md`. Nada fuera de ahí.

## Credenciales de prueba
- Ver `creds.md` (cuentas A y B de laboratorio).

## El objetivo
- **Versión fijada:** v20.5.0 (ver `INSTALL.md`).
- **Stack:** Angular (SPA) + Node/Express + SQLite (Sequelize). JWT RS256.
- **Superficie útil:**
  - `/rest/user/login`, `/rest/products/search` → sqli
  - `/rest/basket/:id`, `/api/BasketItems`, `PUT /api/Addresss/:id` → idor
  - `/rest/admin/*`, panel admin → broken-access-control
  - búsqueda y campos persistentes → xss
  - token JWT → jwt-analysis
  - `/profile/image/url` → ssrf; `/redirect?to=` → open-redirect
  - `/ftp`, `/encryptionkeys` → path-traversal; `/file-upload` → file-upload, xxe
  - `/rest/products/reviews` → nosql-injection, race-condition
  - `POST /api/Users` → mass-assignment; cesta, cupones, deluxe → business-logic
  - `/rest/user/change-password`, reset → account-takeover
- **Mapa de retos:** `GET /api/challenges`.
- **Config:** `GET /rest/admin/application-configuration`.

## OOB
- `OOB_HOST` = (sin definir; pídemelo si lo necesitas)

## Notas
- Retos marcados `disabledEnv: 'Docker'` o Web3/MetaMask no son resolubles en el
  despliegue local por Docker; no pierdas tiempo con ellos.
