---
type: lead
target: juice-shop
class: sqli
created: 2026-12-22
status: confirmed
---

# Lead: bypass de autenticación por SQLi en login

**Resultado:** confirmado: `../findings/01-sqli-login.md`

**Hipótesis:** `email` se concatena en la consulta; cerrar la comilla y comentar el
resto evita la comprobación de contraseña.

**Superficie:** `POST /rest/user/login`, campo `email`

**Plan de prueba:**
1. Control: `noexiste@lab.local` → 401.
2. `' OR 1=2--` → 401 y `' OR 1=1--` → 200.
3. Decodificar el JWT y anotar id y rol.

**Qué confirmaría el bug:** token válido con `1=1` y rechazo con `1=2`.
**Qué lo descartaría:** misma respuesta en ambos.

**Skill aplicable:** `sqli` (`references/payloads.md`, Login)
**Notas origen:** `../notes/source-review-v20.5.0.md`
