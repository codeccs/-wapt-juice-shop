---
type: lead
target: juice-shop
class: ssrf
created: 2026-12-22
status: open
---

# Lead: SSRF en imagen de perfil por URL

**Hipótesis:** el servidor descarga cualquier URL y publica el resultado en
`/assets/public/images/uploads/<id>.jpg`.

**Superficie:** `POST /profile/image/url`, campo `imageUrl`

**Plan de prueba:**
1. Con A, apuntar a `http://localhost:3000/rest/admin/application-version`.
2. Descargar la "imagen" y mirar su contenido.

**Qué confirmaría el bug:** el archivo contiene el JSON de versión.
**Qué lo descartaría:** `profileImage` guarda la URL literal (no hubo descarga).

**Skill aplicable:** `ssrf`. Sin destinos distintos de `localhost:3000`.
**Notas origen:** `../notes/source-review-v20.5.0.md`
