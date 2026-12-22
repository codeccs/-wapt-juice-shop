---
name: oauth
description: "Fallos de OAuth 2.0 / OpenID Connect. Úsalo con login social, redirect_uri, state, code o access_token en la URL, o cuentas creadas desde un proveedor externo. OWASP A07:2021."
---

# oauth

## Dónde mirar en Juice Shop
El componente `oauth` del frontend registra al usuario con una contraseña
**derivada del email** (`btoa(email invertido)`). Quien conozca el email de una
cuenta creada por OAuth puede calcularla y entrar por el login normal.

## Procedimiento
1. Dibuja el flujo: cliente, proveedor, `redirect_uri`, `response_type`, `state`.
2. Revisa en el bundle qué hace el cliente con el token (ver `js-analysis`).
3. Comprueba `state`, PKCE, coincidencia exacta de `redirect_uri` y reutilización
   de `code`.
4. Comprueba la vinculación de cuentas: ¿se confía en el email sin verificar?
5. Carga `references/payloads.md`.

## Alcance
Google (el proveedor) está **fuera de alcance**. Solo se prueba el lado de Juice
Shop; no envíes peticiones manipuladas al proveedor.

## Evidencia
Cálculo de la contraseña + `POST /rest/user/login` aceptado, sin pasar por el
proveedor.

## Falsos positivos
Falta de `state` sin CSRF de login demostrado; `redirect_uri` variable que el
proveedor rechaza.

## Remediación
No crear contraseñas para cuentas federadas; identificar por `sub` + emisor;
Authorization Code con PKCE y `state`.
