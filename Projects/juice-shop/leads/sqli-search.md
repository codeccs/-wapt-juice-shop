---
type: lead
target: juice-shop
class: sqli
created: 2026-12-22
status: confirmed
---

# Lead: SQLi UNION en la búsqueda de productos

**Resultado:** confirmado: `../findings/02-sqli-search.md`

**Hipótesis:** `q` se concatena dentro de `(('%...%'` y los resultados son visibles,
así que un UNION devuelve datos de otras tablas.

**Superficie:** `GET /rest/products/search?q=`

**Plan de prueba:**
1. Oráculo: `zzz')) OR 1=1--` frente a `zzz')) OR 1=2--`.
2. Contar columnas con `ORDER BY` (10 previstas).
3. Leer `sqlite_version()` y **una** fila de `Users` (id=1, email y rol).

**Qué confirmaría el bug:** la versión de SQLite en el JSON.
**Qué lo descartaría:** `q` tratado como texto literal.

**Skill aplicable:** `sqli` (`references/payloads.md`, Búsqueda)
**Notas origen:** `../notes/source-review-v20.5.0.md`
