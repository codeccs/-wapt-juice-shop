---
name: csrf
description: "Cross-Site Request Forgery. Úsalo cuando una acción que cambia estado se autentica solo con cookie y sin token anti-CSRF. En Juice Shop: POST /profile. OWASP A01:2021."
---

# csrf

## Dónde mirar en Juice Shop
`POST /profile` (cambia `username`): se autentica con la cookie `token`, acepta
formulario y no lleva token anti-CSRF. Las rutas con `Authorization: Bearer` no
son vulnerables: el navegador no añade esa cabecera solo.

## Procedimiento
1. ¿Autenticación por cookie, cambio de estado y parámetros predecibles? Las tres.
2. Mira `SameSite`. Sin atributo, los navegadores actuales suelen aplicar `Lax`,
   que bloquea el POST entre sitios.
3. Prueba el formulario en un navegador real, con la cuenta A.
4. Carga `references/payloads.md`.

## Falsos positivos
Que `curl` funcione con la cookie **no** demuestra CSRF. El proyecto indica que
este reto ya no funciona en navegadores modernos: decláralo en el hallazgo.

## Remediación
Token anti-CSRF, `SameSite=Lax/Strict` y verificación de `Origin`.
