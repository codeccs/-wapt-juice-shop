---
name: http-triage
description: Árbol de decisión para una sola petición/respuesta HTTP. Dado un request, decide qué clases de vuln probar y qué skill invocar. Punto de entrada para examinar un endpoint.
---

# http-triage

Dado un par petición/respuesta, decide dónde mirar. No es exhaustivo; orienta.

## Señales → hipótesis

- **Parámetro numérico de ID** (`/api/users/42`, `?id=7`) → `idor`,
  `broken-access-control`.
- **Reflejo de entrada en la respuesta** (HTML/JS/atributo) → `xss`.
- **Entrada que llega a consulta de datos** (login, search, filtros) → `sqli`.
- **Token JWT** en Authorization/cookie → `jwt-analysis`.
- **Campos de objeto en JSON de entrada** (POST/PUT con cuerpo rico) →
  `mass-assignment` / `broken-access-control`.
- **URL/host controlado por el usuario** (webhooks, import, fetch) → `ssrf`.
- **Operación sensible por rol** (admin, precios, estado de pedido) →
  `business-logic` / `broken-access-control`.
- **Descuentos, cantidades negativas, repetición** → `business-logic`,
  `race-condition`.
- **JSON hacia MongoDB o similar** → `nosql-injection`.
- **XML, SVG o multipart** → `xxe`, `file-upload`.
- **Nombre de archivo en ruta o parámetro** → `path-traversal`.
- **Parámetro de destino** (`to`, `next`, `return`) → `open-redirect`.
- **Expresión que vuelve calculada** → `ssti`.
- **Login, reset, cambio de clave, login social** → `account-takeover`, `oauth`.
- **Cambio de estado autenticado solo por cookie** → `csrf`.

## Procedimiento

1. ¿Está en alcance? (`scope-checker`). Si no, para.
2. Clasifica la petición con las señales de arriba.
3. Abre una `note` por cada señal relevante (`templates/note.md`).
4. Para las prometedoras, crea un `lead` con plan de prueba e invoca la skill de
   la clase, que carga su `references/payloads.md`.
5. En Juice Shop, cruza con `/api/challenges` para ver si el endpoint mapea a un
   reto conocido.
