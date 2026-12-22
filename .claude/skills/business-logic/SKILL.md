---
name: business-logic
description: "Fallos de lógica de negocio: cantidades negativas, cupones, pagos omitidos, pasos saltados, captcha reutilizable. Úsalo en cesta, checkout, membresías y límites. OWASP A04:2021."
---

# business-logic

## Dónde mirar en Juice Shop
| Flujo | Hipótesis |
|---|---|
| `POST`/`PUT /api/BasketItems` | `quantity` negativa → total negativo |
| `POST /rest/deluxe-membership` | `paymentMode` desconocido omite el cobro |
| `PUT /rest/basket/:id/coupon/:coupon` | cupón = z85 de `MMMYY-NN`, sin firma |
| `POST /api/Feedbacks` | captcha reutilizable; `rating: 0` |

## Procedimiento
1. Escribe la **regla de negocio** esperada antes de probar.
2. Ejecuta el flujo normal completo (control).
3. Rompe una suposición: signo, límite, orden, repetición, paso omitido.
4. Carga `references/payloads.md`.

## Evidencia
Regla esperada, petición y **efecto económico o funcional** persistido.

## Falsos positivos
Un valor raro aceptado en la cesta pero corregido en el checkout no es finding.

## Remediación
Validar rangos y estados en servidor; cupones firmados y de un solo uso.
