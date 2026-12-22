---
name: scope-checker
description: Verifica que un host/URL está dentro del alcance antes de enviarle nada. Úsalo siempre antes de la primera petición a cualquier destino.
---

# scope-checker

Antes de enviar cualquier petición, confirma que el destino está permitido.

## Regla

El alcance lo define `Projects/<target>/scope.md`. En este workspace el único
objetivo autorizado es la instancia local de **Juice Shop**.

## Pasos

1. Extrae el host (y puerto) del destino.
2. Compáralo con la lista blanca de `scope.md`. Coincidencia exacta de host:puerto.
3. Si **coincide** → adelante.
4. Si **no coincide** → NO envíes nada. Avisa a la usuaria: "fuera de alcance:
   <host>". Si cree que debería estar en alcance, que lo añada ella a `scope.md`;
   tú no lo reescribes.
5. Si el MCP de Caido está activo, además usa `caido_is_in_scope` para hosts que
   no vengan del proyecto.

Nunca asumas que "la misma red" o "el mismo dominio padre" implica alcance.
