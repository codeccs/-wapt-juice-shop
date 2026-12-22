---
type: primitive
class: crypto
tags: [z85, base85, encoding, coupon, business-logic]
created: 2026-12-22
verified: false
---

# Primitiva: códigos "secretos" que solo están codificados

**Qué es:** cupones, licencias o invitaciones codificados y sin firma.
**Aplica a:** cualquier código que se decodifique a texto con estructura.

**Uso:** decodifica varias muestras (base64, base32, hex, z85), deduce el formato y
genera uno nuevo. Para Juice Shop:
```bash
python3 z85-coupon.py 10
```

**Señal de éxito:** el servidor acepta un código que nunca emitió.
**Referencias:** ZeroMQ RFC 32 (Z85); skill `business-logic`.
