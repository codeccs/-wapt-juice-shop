---
type: primitive
class: ssrf-target
tags: [ssrf, fetch, webhook, image-url]
created: 2026-12-22
verified: false
---

# Primitiva: canario en el propio origen

**Qué es:** confirmar SSRF pidiendo un recurso de la misma app, sin tocar terceros
ni necesitar OOB.
**Aplica a:** funciones "importar desde URL" cuya respuesta se puede leer después.

**Uso:**
```
http://localhost:<puerto interno>/<ruta con contenido reconocible>
```

**Señal de éxito:** el contenido interno aparece donde debería estar el recurso remoto.
**Referencias:** PortSwigger SSRF; skill `ssrf`.
