---
name: start-target
description: Bootstrap de un objetivo nuevo bajo Projects/. Crea el esqueleto de carpetas, scope.md, creds.md y el CLAUDE.md del objetivo. Úsalo al empezar a trabajar un target.
---

# start-target

Dado un nombre de objetivo y una URL, prepara `Projects/<target>/`.

## Pasos

1. Confirma con la usuaria el **host único** permitido. En este workspace el
   único objetivo autorizado es **Juice Shop** (por defecto `http://localhost:3000`).
   Si piden otro host, **detente y pregunta** — no está en alcance.
2. Crea (si no existen):
   ```
   Projects/<target>/
   ├── .claude/CLAUDE.md   ← desde templates/target-claude.md
   ├── scope.md
   ├── creds.md
   ├── notes/_session.md
   ├── leads/  primitives/  findings/  reports/  recon/
   ```
3. Rellena `.claude/CLAUDE.md` desde `templates/target-claude.md` con la URL.
4. En `scope.md` escribe el host permitido y las reglas: nada fuera de ese host,
   nada destructivo.
5. Recon inicial legítimo de Juice Shop:
   - `GET /api/challenges` (lista de retos → mapa de superficie)
   - `GET /rest/admin/application-configuration`
   - identificar la versión y el stack (Angular + Express + SQLite).
6. Con el stack identificado, consulta `primitives-store` y propone qué probar.
7. Resume en `notes/_session.md` qué hay y por dónde empezar.

No arranques el contenedor tú misma salvo que te lo pidan; sugiere el comando:
`docker run --rm --name juice-shop -p 127.0.0.1:3000:3000 bkimminich/juice-shop:v20.5.0`.
