---
type: finding
target: juice-shop
slug: 07-open-redirect
class: open-redirect
owasp: A01:2021 Broken Access Control
challenge: Allowlist Bypass
severity: Low
status: valid
created: 2026-12-22
---

# Lista blanca de redirección evitable

## Resumen
La validación usa `url.includes(<permitida>)` (`lib/insecurity.ts:136`). Basta con que la URL permitida aparezca en cualquier parte del destino.

## Ubicación
- **Endpoint:** `GET /redirect`
- **Parámetro / campo:** to
- **Precondición:** la víctima abre un enlace

## Pasos de reproducción
Con Juice Shop v20.5.0 en `http://localhost:3000`:
```bash
bash Projects/juice-shop/findings/poc/07-open-redirect.sh
```

Petición clave:
```http
GET /redirect?to=https://example.com/?x=https://github.com/juice-shop/juice-shop HTTP/1.1
Host: localhost:3000
```

**Payload:**
```text
https://example.com/?x=https://github.com/juice-shop/juice-shop
```

## Evidencia
Salida real de la PoC (`evidencia/07-open-redirect.txt`):
```text
CONTROL https://example.com -> 406 
ATAQUE  https://example.com/?x=https://github.com/juice-shop/juice-shop -> 302 https://example.com/?x=https://github.com/juice-shop/juice-shop
RETO Allowlist Bypass: RESUELTO
```
- **Caido:** petición 434, registrada en la pestaña Findings.
- Al reproducirlo con `PROXY`, filtra tus peticiones con `req.raw.cont:"wapt-07"`.

## Impacto
Un enlace de la tienda puede llevar a un sitio externo, útil para phishing. Aislado, el impacto es bajo.

## Qué no funciona
- `https://example.com` sin la subcadena devuelve 406: la lista existe, pero compara mal.
- La PoC solo lee `Location`; no visita el destino.

## Por qué funciona
"Contiene" no es "es". Las URL se comparan por partes (esquema, host, puerto), nunca como texto.

## Remediación
Analizar la URL y comparar el origen exacto, o recibir un identificador en vez de una URL.

## Validación
VERDICT: VALID
SEVERITY: Low
CONFIDENCE: high
REASONING: Reproducido por el revisor con peticiones propias y control negativo.
