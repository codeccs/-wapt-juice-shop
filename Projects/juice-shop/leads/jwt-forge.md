---
type: lead
target: juice-shop
class: jwt-attack
created: 2026-12-22
status: open
---

# Lead: JWT forjado (alg none y RS256→HS256)

**Resultado:** `alg none` confirmado (`../findings/05-jwt-none.md`); RS256→HS256 pendiente

**Hipótesis:** el verificador acepta el algoritmo que declara el token, y la clave
pública está expuesta en `/encryptionkeys/jwt.pub`.

**Superficie:** cabecera `Authorization` en `GET /api/Users`

**Plan de prueba:**
1. Controles: sin token y con firma alterada → 401.
2. Token `alg: none`.
3. Token HS256 firmado con `jwt.pub`.

**Qué confirmaría el bug:** 200 con un token forjado y 401 en los controles.
**Qué lo descartaría:** 401 en ambas variantes.

**Skill aplicable:** `jwt-analysis`. Son dos causas: un finding por cada una.
**Notas origen:** `../notes/source-review-v20.5.0.md`
