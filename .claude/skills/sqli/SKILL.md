---
name: sqli
description: Detección y validación de inyección SQL. En Juice Shop el backend es SQLite vía Sequelize; apunta al login y a la búsqueda de productos.
---

# sqli

## Dónde mirar en Juice Shop
- `POST /rest/user/login` (campo `email`) — bypass de autenticación clásico.
- `GET /rest/products/search?q=` — inyección en la búsqueda (UNION sobre SQLite).

## Procedimiento
1. **Detección:** inyecta un carácter rompedor (`'`) y observa error SQL o cambio
   de comportamiento. En search, prueba `'` y mira si la respuesta cambia o lanza
   excepción de Sequelize.
2. **Confirmación booleana/UNION:** en SQLite, enumera columnas con
   `')) UNION SELECT ...--`. Ajusta el número de columnas hasta que cuadre (10 en
   v20.5.0, 9 en versiones anteriores).
3. **Bypass de login:** `email = ' OR 1=1--` con cualquier password. Confirma que
   devuelve un token de un usuario (idealmente admin: `' OR 1=1 ORDER BY id--`).
4. Nunca vuelques toda la base: extrae lo mínimo para probar impacto (p.ej. el
   email del primer usuario).

## Evidencia
Guarda la petición Caido que logra el bypass/extracción. Mapea al reto
correspondiente en `/api/challenges` (p.ej. "Login Admin", "SQL Injection").

## Falsos positivos
Un error 500 por input malformado no es SQLi si no hay señal de que la entrada
llega a la consulta. Confirma con un oráculo booleano antes de reportar.

## Payloads
Antes de probar, lee `references/payloads.md` (en la carpeta de esta skill) y busca
primitivas del stack con `primitives-store`. Empieza por el payload de detección y
su control negativo.
