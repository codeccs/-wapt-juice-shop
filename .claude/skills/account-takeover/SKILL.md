---
name: account-takeover
description: "Toma de cuentas: recuperación por pregunta de seguridad, cambio de contraseña sin la actual, 2FA, enumeración de usuarios. Úsalo en login, reset y cambio de contraseña. OWASP A07:2021."
---

# account-takeover

## Dónde mirar en Juice Shop
- `GET /rest/user/change-password`: si falta `current`, no se comprueba.
- `GET /rest/user/security-question?email=`: responde distinto si existe la cuenta.
- `POST /rest/user/reset-password`: basta la respuesta a la pregunta.

## Procedimiento
1. Usa **solo** las cuentas A y B; las sembradas, únicamente si el reto lo pide.
2. Mapea cada camino a una sesión: login, reset, cambio, OAuth, 2FA.
3. Omite parámetros uno a uno y compara.
4. Carga `references/payloads.md`.
5. Encadena: XSS o JWT + cambio sin `current` = toma completa.

## Límites
Sin fuerza bruta: el endpoint de reset tiene límite de peticiones y cambiar claves
sembradas altera el lab. Pide permiso.

## Falsos positivos
Cambiar tu propia clave sin `current` exige ya una sesión: por sí solo es Medium
como mucho; explica la cadena.

## Remediación
Exigir la clave actual, POST en lugar de GET, reset por enlace de un solo uso.
