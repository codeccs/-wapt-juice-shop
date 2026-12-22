---
name: primitives-store
description: "Busca y guarda primitivas reutilizables (gadgets, payloads, oráculos) en primitives/. Úsalo al empezar un objetivo, al identificar su stack, antes de improvisar un payload y tras confirmar una técnica que sirva en más de un objetivo."
---

# primitives-store

## Buscar (siempre antes de añadir o improvisar)
Desde la raíz del workspace:
```bash
node primitives/search.ts jwt      # o: bun search.ts jwt
node primitives/search.ts          # lista todo
```
Busca por clase, tecnología (`express`, `sqlite`) o síntoma. Abre el `.md` del
resultado y adapta sus parámetros.

## Añadir
1. ¿Sirve en **más de un** objetivo? Si no, es un `finding` o va en
   `Projects/<target>/primitives/`.
2. ¿Ya existe? Actualízala, no dupliques.
3. Crea `primitives/by-class/<clase>/<slug>.md` desde `templates/primitive.md`.
4. Añade su fila a `primitives/index.json`: `slug`, `name`, `class`, `tags`,
   `path`, `summary`, `verified`.
5. Comprueba que `search.ts` la encuentra.

## Reglas
- `verified: false` hasta reproducirla contra un objetivo autorizado; después,
  `true` y enlaza el finding.
- Sin datos de clientes, tokens ni credenciales reales.

## Promoción
Una primitiva nace en `Projects/<target>/primitives/` y sube al almacén global
cuando se entiende por qué funciona fuera de ese objetivo.
