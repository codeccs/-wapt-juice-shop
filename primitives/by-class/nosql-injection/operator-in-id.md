---
type: primitive
class: nosql-injection
tags: [nosql, mongodb, marsdb, node, express, json]
created: 2026-12-22
verified: true
---

# Primitiva: operador en lugar de identificador

**Qué es:** el JSON permite enviar un objeto donde se espera una cadena.
**Aplica a:** APIs Node/Express con MongoDB o compatibles sin validación de tipo.

**Uso:** en escrituras, acota siempre a documentos propios.
```json
{"id": {"$in": ["<id propio 1>", "<id propio 2>"]}}
```

**Señal de éxito:** una petición afecta a los dos documentos.
**Referencias:** PortSwigger NoSQL injection; skill `nosql-injection`.
