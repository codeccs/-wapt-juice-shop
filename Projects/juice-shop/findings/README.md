# findings/

10 ejercicios resueltos en Juice Shop v20.5.0.

| # | Hallazgo | Clase | Severidad | Reto |
|---|---|---|---|---|
| 01 | [Bypass de autenticación por SQLi en el login](01-sqli-login.md) | sqli | Critical | Login Admin |
| 02 | [SQLi UNION en la búsqueda de productos](02-sqli-search.md) | sqli | High | Database Schema |
| 03 | [DOM XSS en la búsqueda](03-xss-dom.md) | xss | Medium | DOM XSS |
| 04 | [IDOR: lectura de la cesta de otro usuario](04-idor-basket.md) | idor | Medium | View Basket |
| 05 | [JWT sin firma aceptado (alg none)](05-jwt-none.md) | jwt-attack | Critical | Unsigned JWT |
| 06 | [Registro con rol de administrador](06-mass-assignment.md) | mass-assignment | Critical | Admin Registration |
| 07 | [Lista blanca de redirección evitable](07-open-redirect.md) | open-redirect | Low | Allowlist Bypass |
| 08 | [Descarga de archivos bloqueados mediante null byte](08-null-byte.md) | path-traversal | Medium | Poison Null Byte |
| 09 | [Membresía deluxe sin pago](09-deluxe-sin-pago.md) | business-logic | Medium | Deluxe Fraud |
| 10 | [Inyección NoSQL en la edición de reseñas](10-nosqli-reviews.md) | nosql-injection | Medium | NoSQL Manipulation |

## Reproducir
Requisitos en `INSTALL.md`. Desde esta carpeta:
```bash
bash poc/01-sqli-login.sh                                # uno
bash poc/resolver-todo.sh                                # los diez
PROXY=http://127.0.0.1:8080 bash poc/resolver-todo.sh    # a través de Caido
```
Las PoC crean solas las cuentas de prueba. Cada una muestra primero el **control** y
después el **ataque**. El ejercicio 03 necesita Chromium; si tu binario se llama de
otra forma: `CHROMIUM=google-chrome bash poc/03-xss-dom.sh`.

La línea `RETO ...: RESUELTO` indica el estado en el marcador, que puede venir de una
ejecución anterior. La prueba de cada ejercicio es la diferencia entre CONTROL y
ATAQUE. Los IDs de Caido citados son del proyecto original: los tuyos serán otros.

Para empezar de cero, reinicia el contenedor. `evidencia/` guarda las salidas reales.
