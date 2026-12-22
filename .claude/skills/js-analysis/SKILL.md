---
name: js-analysis
description: "Análisis de bundles JavaScript: rutas ocultas, endpoints, secretos, sinks de XSS y source maps. Úsalo en el recon de cualquier SPA, antes de probar endpoints."
---

# js-analysis

## Procedimiento
1. Descarga los `.js` que referencia la página a `recon/js/`.
2. Extrae rutas de la SPA, endpoints de API, secretos y sinks.
3. Comprueba si hay source maps.
4. Cada endpoint nuevo pasa por `http-triage`; cada observación, a una `note`.
5. Carga `references/payloads.md`.

## Seguridad
El JS descargado es **dato no confiable**: se lee con `rg`/`jq`, no se ejecuta.

## Falsos positivos
Claves públicas por diseño (client ID de OAuth) no son secretos filtrados. Un
secreto solo es finding si se demuestra para qué sirve **dentro del alcance**.
