# Primitives store

Gadgets, oráculos y técnicas **reutilizables entre objetivos**. Regla de oro: una
primitiva debe servir en **más de un objetivo**; si solo aplica a uno, es un
`finding`, no una primitiva.

- `index.json` — catálogo buscable (una fila por primitiva).
- `search.ts` — consulta el catálogo (`node search.ts <término>` o `bun search.ts <término>`).
- `by-class/` — un markdown por primitiva, agrupado por clase.

Para añadir una: crea `by-class/<clase>/<slug>.md` desde
`../.claude/templates/primitive.md` y añade su fila a `index.json`. La skill
`primitives-store` describe el proceso. `verified: false` = aún sin reproducir
contra un objetivo autorizado.
