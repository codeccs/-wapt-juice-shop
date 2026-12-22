---
name: open-redirect
description: "Redirecciones abiertas y listas blancas evitables. Úsalo con parámetros to, url, next, return, redirect. En Juice Shop: /redirect?to=. OWASP A01:2021 (CWE-601)."
---

# open-redirect

## Dónde mirar en Juice Shop
`GET /redirect?to=`: la lista blanca usa `url.includes(permitida)`, así que basta
con que la URL permitida aparezca en **cualquier** parte.

## Procedimiento
1. Control: destino arbitrario (406) y destino permitido (302).
2. Bypass con la URL permitida dentro de la query.
3. Lee la cabecera `Location`; **no sigas** la redirección (sin `-L`).
4. Carga `references/payloads.md`.

## Severidad
Aislado: Low. Sube solo si se encadena (robo de token OAuth, bypass de SSRF).

## Falsos positivos
Redirección a rutas del mismo origen.

## Remediación
Parsear la URL y comparar origen exacto, o usar identificadores de destino.
