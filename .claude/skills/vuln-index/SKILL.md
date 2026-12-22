---
name: vuln-index
description: Índice síntoma → skill. Consulta esto cuando no sepas qué skill aplicar a lo que estás viendo.
---

# vuln-index

| Síntoma observado | Skill(s) |
|---|---|
| ID en ruta/parámetro, recursos de otros usuarios | idor, broken-access-control |
| Entrada reflejada en HTML/JS | xss |
| Login/búsqueda/filtro que toca datos | sqli |
| Token JWT presente | jwt-analysis |
| Acción de admin accesible como usuario normal | broken-access-control |
| URL controlada por usuario hacia el servidor | ssrf |
| Lógica de precios/cantidades/cupones | business-logic, race-condition |
| Subida de archivos | file-upload, xxe |
| JSON que llega a MongoDB o similar | nosql-injection |
| XML o SVG aceptado | xxe |
| Expresión devuelta ya calculada | ssti |
| Archivo en ruta/parámetro, listado de directorio | path-traversal |
| Campos extra aceptados en POST/PUT | mass-assignment |
| Clave JSON o parámetro duplicado | idor (primitiva `parameter-pollution`) |
| Límite "una vez por usuario" | race-condition |
| Parámetro `to`, `next`, `return`, `url` | open-redirect |
| Cambio de estado con cookie y sin token | csrf |
| Reset, cambio de contraseña, enumeración | account-takeover |
| Login social, `redirect_uri`, `state` | oauth |
| SPA con bundle JavaScript | js-analysis |
| Stack identificado, falta payload | primitives-store |

Cada skill de vulnerabilidad tiene sus payloads en `references/payloads.md`. Para
clases sin skill propia (GraphQL, SAML, request smuggling, cache poisoning…) usa razonamiento manual y buenas fuentes (PortSwigger
Academy, OWASP WSTG, HackTricks) y, si resultan útiles, crea la skill.

> Receta para crear una skill nueva (del artículo): una skill, una fuente a la
> vez, y revísala a fondo antes de confiar en ella.
