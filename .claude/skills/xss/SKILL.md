---
name: xss
description: Detección y validación de XSS (reflejado, almacenado, DOM). Juice Shop tiene varios; frontend Angular, ojo con el sanitizado y con bypassSecurityTrust.
---

# xss

## Dónde mirar en Juice Shop
- Búsqueda de productos (`q`) — DOM XSS vía `innerHTML`/`bypassSecurityTrustHtml`.
- Campos de perfil, reseñas/feedback, cesta, direcciones — XSS almacenado.
- Parámetros reflejados en páginas de error o redirecciones.

## Procedimiento
1. **Reflejado/DOM:** inyecta un marcador inocuo (`csxss123`) y localiza dónde se
   refleja (HTML, atributo, JS, sink DOM). Angular escapa por defecto; busca
   sinks que lo eviten (`bypassSecurityTrust*`, `innerHTML`).
2. **Payload de prueba no dañino:** usa `<iframe src="javascript:alert(\`xss\`)">`
   o `<img src=x onerror=alert(1)>` según el contexto. El objetivo es demostrar
   ejecución, no desplegar nada malicioso.
3. **Almacenado:** inyecta en un campo persistente, recarga como otra sesión y
   confirma la ejecución en esa segunda sesión.
4. Determina el **contexto** (HTML, atributo, JS, URL) para elegir el escape
   correcto.

## Severidad
- Reflejado/almacenado con ejecución en sesión de víctima → Medium/High.
- **Self-XSS** sin vector de entrega → no es finding salvo encadenamiento.

## Evidencia
Captura Caido del request que almacena/entrega el payload + nota de dónde ejecuta.
Mapea al reto en `/api/challenges` (DOM XSS, Bonus Payload, etc.).

## Payloads
Antes de probar, lee `references/payloads.md` (en la carpeta de esta skill) y busca
primitivas del stack con `primitives-store`. Empieza por el payload de detección y
su control negativo.
