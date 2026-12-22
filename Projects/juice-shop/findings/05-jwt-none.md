---
type: finding
target: juice-shop
slug: 05-jwt-none
class: jwt-attack
owasp: A06:2021 Vulnerable and Outdated Components
challenge: Unsigned JWT
severity: Critical
status: valid
created: 2026-12-22
---

# JWT sin firma aceptado (alg none)

## Resumen
El verificador obedece el algoritmo que declara el propio token y acepta `alg: none`. Se puede fabricar una identidad de administrador sin clave.

## Ubicación
- **Endpoint:** `GET /api/Users`
- **Parámetro / campo:** cabecera Authorization
- **Precondición:** ninguna

## Pasos de reproducción
Con Juice Shop v20.5.0 en `http://localhost:3000`:
```bash
bash Projects/juice-shop/findings/poc/05-jwt-none.sh
```

Petición clave:
```http
GET /api/Users HTTP/1.1
Host: localhost:3000
Authorization: Bearer <cabecera alg none>.<claims admin>.
```

**Payload:**
```text
{"alg":"none","typ":"JWT"}
```

## Evidencia
Salida real de la PoC (`evidencia/05-jwt-none.txt`):
```text
CONTROL sin token      -> 401
CONTROL firma alterada -> 401
ATAQUE  alg none       -> 200  (id=1 email=jwtn3d@juice-sh.op role=admin)
CONTROL pedidos de todos, cliente A        -> 403
IMPACTO pedidos de todos, rol forjado      -> 200
RETO Unsigned JWT: RESUELTO
```
- **Caido:** petición 446, 468, registrada en la pestaña Findings.
- Al reproducirlo con `PROXY`, filtra tus peticiones con `req.raw.cont:"wapt-05"`.

## Impacto
Suplantación de cualquier identidad o rol sin credenciales. Con el rol `accounting` forjado se accede a los pedidos de todos los clientes (`/rest/order-history/orders`), que a un cliente le responden 403.

## Qué no funciona
- Sin token: 401.
- Token legítimo con la firma cambiada: 401. La firma se comprueba, salvo que el token diga que no lleva.
- El token necesita el punto final, con la firma vacía.
- `/api/Users` admite cualquier sesión válida: demuestra que el token forjado se acepta. El salto de privilegio lo demuestra la prueba de pedidos.

## Por qué funciona
El token se lee antes de saber si es auténtico. Si el servidor deja que ese contenido elija cómo verificarse, el atacante elige "sin verificación".

## Remediación
Fijar en el servidor los algoritmos admitidos (`algorithms: ["RS256"]`) y actualizar `jsonwebtoken` (0.4.0) y `express-jwt` (0.1.3).

## Validación
VERDICT: VALID
SEVERITY: Critical
CONFIDENCE: high
REASONING: Reproducido con peticiones propias, incluido el acceso con rol forjado.
