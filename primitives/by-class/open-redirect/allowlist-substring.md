---
type: primitive
class: open-redirect
tags: [redirect, allowlist, oauth, ssrf]
created: 2026-12-22
verified: true
---

# Primitiva: lista blanca por subcadena

**Qué es:** el filtro busca la URL permitida en cualquier posición.
**Aplica a:** validadores con `includes`, `indexOf` o regex sin anclar; también SSRF.

**Uso:**
```
https://example.com/?x=<URL permitida completa>
https://example.com/#<URL permitida completa>
```

**Señal de éxito:** `Location` apunta a `example.com`; sin la subcadena, se rechaza.
**Referencias:** CWE-601; skill `open-redirect`.
