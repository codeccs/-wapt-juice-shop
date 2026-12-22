---
type: primitive
class: oauth-provider-quirk
tags: [oauth, google, account-takeover, frontend]
created: 2026-12-22
verified: false
---

# Primitiva: contraseña local derivada del perfil OAuth

**Qué es:** el cliente crea una cuenta local con clave calculada a partir de datos
públicos del perfil.
**Aplica a:** apps que añadieron login social sobre un sistema de contraseñas.

**Uso:** busca en el bundle `btoa(`, `md5(` o `sha` junto a `email` y reproduce el cálculo.
```bash
printf '%s' "$EMAIL" | rev | tr -d '\n' | base64 -w0    # caso Juice Shop
```

**Señal de éxito:** el login con contraseña acepta el valor calculado.
**Referencias:** CWE-330; skill `oauth`.
