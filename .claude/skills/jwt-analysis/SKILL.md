---
name: jwt-analysis
description: "Análisis de JSON Web Tokens: algoritmo, firma, claims. Juice Shop usa JWT con RS256 y tiene retos de forja (alg none, clave conocida)."
---

# jwt-analysis

## Procedimiento
1. **Decodifica** header y payload (base64url). Mira `alg`, `typ` y los claims
   (`email`, `id`, `role`, `iat/exp`).
2. **alg=none:** cambia el header a `{"alg":"none"}`, quita la firma y prueba si
   el servidor lo acepta. (Reto clásico de Juice Shop.)
3. **Confusión de algoritmo / clave débil:** Juice Shop firma con RS256 pero su
   clave pública/privada es conocida (está en el repo). Prueba forjar un token
   válido con la clave filtrada o confusión RS256→HS256 usando la pública como
   secreto HMAC.
4. **Manipulación de claims:** eleva `role` a admin o cambia `email` al de otra
   cuenta y comprueba si el servidor confía en el claim sin re-verificar.

## Herramientas
`openssl`, `jq`, y scripts Python mínimos (PyJWT) para firmar/verificar.

## Evidencia
El token forjado + la respuesta del servidor aceptándolo (acción privilegiada).
Mapea al reto en `/api/challenges` (Forged JWT, etc.).

## Falsos positivos
Un token manipulado que el servidor **rechaza** no es finding. La prueba es una
acción privilegiada aceptada con el token forjado.

## Payloads
Antes de probar, lee `references/payloads.md` (en la carpeta de esta skill) y busca
primitivas del stack con `primitives-store`. Empieza por el payload de detección y
su control negativo.
