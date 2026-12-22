---
name: broken-access-control
description: "Control de acceso roto: acceso a funciones/datos sin el rol requerido, escalada horizontal/vertical, endpoints de admin expuestos. OWASP A01."
---

# broken-access-control

## Dónde mirar en Juice Shop
- Panel de administración y endpoints `/rest/admin/*`.
- Acciones de admin invocadas como usuario normal (cambiar estado de pedidos,
  ver todos los usuarios, aprobar reseñas).
- Rutas de la SPA ocultas (grep del bundle Angular: `main.js`) que no se
  comprueban en el servidor.

## Procedimiento
1. **Enumera** funciones privilegiadas: revisa el bundle JS (`rg` sobre
   `main*.js`) y `/api/challenges` para pistas. Clona el repo si hace falta y
   greparea `routes/` y `lib/`.
2. **Escalada vertical:** con una cuenta de usuario normal, llama al endpoint de
   admin directamente (sin pasar por la UI). ¿Responde con datos/acción?
3. **Escalada horizontal:** ver idor (acceso a recursos de otro usuario del mismo
   nivel).
4. **Forced browsing:** accede a rutas de admin de la SPA; comprueba si el
   servidor realmente valida el rol o solo lo oculta el frontend.

## Evidencia
Petición Caido desde una sesión sin privilegios que ejecuta la acción
privilegiada con éxito. La ausencia de comprobación server-side es el bug.

## Falsos positivos
Que el frontend oculte un botón no es control de acceso roto si el servidor sí
valida. La prueba es el servidor aceptando la acción sin el rol.

## Payloads
Antes de probar, lee `references/payloads.md` (en la carpeta de esta skill) y busca
primitivas del stack con `primitives-store`. Empieza por el payload de detección y
su control negativo.
