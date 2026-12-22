---
type: finding
target: juice-shop
slug: {{slug-kebab}}
class: {{clase de vuln}}
owasp: {{categoría OWASP, p.ej. A01:2021 Broken Access Control}}
challenge: {{reto Juice Shop si aplica, o N/A}}
severity: {{Critical|High|Medium|Low|Info}}
status: unvalidated   # unvalidated | valid | rejected
lead: {{leads/<slug>.md}}
created: {{DATE}}
---

# {{TÍTULO DEL HALLAZGO}}

## Resumen
{{Causa raíz y qué permite, en 2-3 frases. Incluye la consulta o el código
afectado si se conoce.}}

## Ubicación
- **Endpoint:** {{método + ruta}}
- **Parámetro / campo:** {{...}}
- **Precondición:** {{autenticación, rol, etc.}}

## Pasos de reproducción
1. **Control:** {{petición legítima o negativa}} → {{respuesta}}
2. **Ataque:**

```http
{{MÉTODO}} {{ruta}} HTTP/1.1
Host: localhost:3000
Content-Type: application/json

{{cuerpo con el payload}}
```

**Respuesta:** {{código + fragmento que prueba el bug}}

**Payload:** `{{payload}}` — origen: {{skill/references/payloads.md o primitiva}}

## Evidencia
- Caido req {{ID}} / resp {{ID}} (o salida adjunta)
- {{Dato que demuestra la causa raíz: error, consulta filtrada, diferencia con el control}}

## Impacto
{{Qué consigue un atacante. Concreto, sin exagerar.}}

## Qué no funciona
{{Variantes probadas sin éxito y por qué. Delimita el bug.}}

## PoC
Ver `findings/{{slug}}-poc.{{ext}}` (generada por exploit-builder).

## Remediación
{{Recomendación accionable.}}

## Validación
<!-- Rellenado por el agente validator -->
VERDICT:
SEVERITY:
CONFIDENCE:
REASONING:
ISSUES:
REQUIRED EVIDENCE TO SUBMIT:
