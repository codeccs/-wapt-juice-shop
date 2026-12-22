---
type: primitive
class: sqli
tags: [sql, sqlite, mysql, postgres, login, auth-bypass]
created: 2026-12-22
verified: true
---

# Primitiva: bypass de login por comentario SQL

**Qué es:** se cierra la cadena del usuario y se comenta la comprobación de clave.
**Aplica a:** logins que concatenan el usuario en la consulta.

**Uso:**
```
<usuario>'--
' OR 1=1--
' OR 1=2--      (control: debe fallar)
```
En MySQL, `--` necesita un espacio detrás (`-- -`).

**Señal de éxito:** sesión válida con el primero y rechazo con el control.
**Referencias:** PortSwigger SQLi cheat sheet; skill `sqli`.
