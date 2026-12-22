---
type: primitive
class: parameter-pollution
tags: [json, idor, node, express, authz-bypass]
created: 2026-12-22
verified: false
---

# Primitiva: clave JSON duplicada

**Qué es:** el control de acceso lee la primera aparición y la lógica usa la última.
**Aplica a:** backends con dos parsers (gateway + servicio, parser propio + estándar).

**Uso:**
```json
{"ownerId": "<propio>", "ownerId": "<otra cuenta de prueba>"}
```
Prueba ambos órdenes. Envíalo como texto: `jq` y los clientes HTTP eliminan duplicados.

**Señal de éxito:** pasa el control y el cambio se aplica al segundo valor.
**Referencias:** OWASP WSTG, HTTP Parameter Pollution; skill `idor`.
