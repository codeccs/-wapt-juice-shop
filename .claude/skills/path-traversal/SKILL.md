---
name: path-traversal
description: "Path traversal, listados de directorio y bypass de filtros de extensión (null byte). Úsalo con rutas o parámetros que nombran archivos. En Juice Shop: /ftp, /encryptionkeys, /support/logs. OWASP A01:2021."
---

# path-traversal

## Dónde mirar en Juice Shop
- `/ftp`: listado abierto; `/ftp/:file` solo permite `.md` y `.pdf`, pero comprueba
  la extensión **antes** de cortar en `%00`.
- `/encryptionkeys`, `/support/logs`, `/.well-known`, `/infrastructure`: listados.
- `/ftp` y `/encryptionkeys` rechazan `/` en el nombre: el traversal clásico no
  aplica ahí.

## Procedimiento
1. `robots.txt` y listados de directorio.
2. Pide un archivo permitido y otro bloqueado (control).
3. Prueba el bypass de extensión y luego el de ruta.
4. Carga `references/payloads.md`.

## Evidencia
Mismo archivo: 403 sin bypass, 200 con bypass, y unas líneas del contenido.

## Falsos positivos
La SPA devuelve 200 con `index.html` en rutas inexistentes: compara el cuerpo.

## Remediación
Canonicalizar primero y validar después; servir por identificador, no por nombre.
