---
type: primitive
class: mass-assignment
tags: [orm, sequelize, rails, signup, privilege-escalation]
created: 2026-12-22
verified: true
---

# Primitiva: rol inyectado en el registro

**Qué es:** el alta vuelca el cuerpo entero en el modelo, incluido el rol.
**Aplica a:** APIs CRUD autogeneradas y ORMs sin lista blanca de campos.

**Uso:**
```json
{"email": "<prueba>", "password": "<clave>", "role": "admin"}
```

**Señal de éxito:** una acción de administrador funciona con la cuenta nueva.
**Referencias:** OWASP API3:2023; skill `mass-assignment`.
