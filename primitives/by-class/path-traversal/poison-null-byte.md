---
type: primitive
class: path-traversal
tags: [null-byte, extension-filter, node, php, file-read]
created: 2026-12-22
verified: true
---

# Primitiva: null byte contra filtro de extensión

**Qué es:** se valida la extensión final y después se corta el nombre en el nulo.
**Aplica a:** apps con truncado propio y plataformas antiguas (PHP < 5.3.4).

**Uso:**
```
<archivo bloqueado>%00.<ext permitida>
<archivo bloqueado>%2500.<ext permitida>
```

**Señal de éxito:** 403 sin el sufijo, 200 con contenido real con él.
**Referencias:** CWE-158; skill `path-traversal`.
