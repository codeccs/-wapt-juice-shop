---
name: file-upload
description: "Subida de archivos insegura: validación solo en cliente, tipo, tamaño, SVG activo, zip slip. Úsalo ante cualquier formulario multipart. En Juice Shop: /file-upload y /profile/image/file. OWASP A04:2021."
---

# file-upload

## Dónde mirar en Juice Shop
- `POST /file-upload`: el frontend limita tipo y tamaño (100 kB); el servidor solo
  registra el incumplimiento y sigue.
- `POST /profile/image/file`.
- `.zip` en `/file-upload`: zip slip, desactivado en Docker.

## Procedimiento
1. Sube un archivo válido (control) y localiza dónde queda.
2. Salta el frontend con `curl` y cambia **una** variable: extensión, MIME,
   contenido, tamaño.
3. Comprueba si se almacena, se sirve y con qué `Content-Type`.
4. Carga `references/payloads.md`.

## Límites
No sobrescribas archivos (el reto de zip slip pisa `ftp/legal.md`: pide permiso).
Tamaño: lo justo por encima del límite.

## Falsos positivos
Un 204 no demuestra almacenamiento ni ejecución. Sin impacto posterior, es Low.

## Remediación
Validar en servidor tipo real y tamaño, renombrar y servir desde otro origen.
