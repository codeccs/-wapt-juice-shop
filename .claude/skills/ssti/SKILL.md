---
name: ssti
description: "Server-Side Template Injection. Úsalo cuando la entrada se evalúa en una plantilla del servidor (Pug, Jinja2, Twig, Freemarker) o una expresión aritmética vuelve calculada. En Juice Shop: username en /profile. OWASP A03:2021."
---

# ssti

## Dónde mirar en Juice Shop
`POST /profile` (`username`) y `GET /profile`: si el nombre casa con `#{...}`, el
servidor lo pasa por `eval` antes de compilar la plantilla Pug.

**Docker:** el reto SSTi está desactivado en ese despliegue y el nombre se trata
como texto.

## Procedimiento
1. Envía una expresión aritmética y comprueba si vuelve **calculada**.
2. Identifica el motor con la tabla de `references/payloads.md`.
3. Repite con otros operandos para descartar coincidencias.
4. La aritmética evaluada en servidor basta como prueba. Ejecutar comandos no es
   necesario para demostrar la clase.

## Falsos positivos
Que lo evalúe Angular en el navegador es inyección de plantilla en **cliente**:
mira la respuesta cruda con `curl`.

## Remediación
No construir plantillas con entrada de usuario; pasarla como variable. Sin `eval`.
