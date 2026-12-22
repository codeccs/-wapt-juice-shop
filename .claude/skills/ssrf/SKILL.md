---
name: ssrf
description: "Server-Side Request Forgery. Úsalo cuando el servidor descarga o consulta una URL controlada por el usuario (imagen por URL, webhook, import, preview). OWASP A10:2021."
---

# ssrf

## Dónde mirar en Juice Shop
`POST /profile/image/url`, campo `imageUrl`: el servidor hace `fetch(url)` sin
validar y guarda la respuesta como imagen de perfil, legible después.

## Procedimiento
1. Localiza parámetros con URL, host o ruta remota.
2. **Confirma quién hace la petición**: apunta a un recurso conocido del propio
   lab y comprueba que el contenido aparece en el servidor.
3. Clasifica: con respuesta visible, semiciega (tiempos/errores) o ciega.
4. Carga `references/payloads.md`.

## Alcance
El destino que alcanza el servidor **también** debe estar en `scope.md`. No
escanees puertos, red interna ni metadatos cloud. Para OOB usa solo `OOB_HOST`;
si no está definido, pregunta.

## Evidencia
Petición con la URL + contenido obtenido por el servidor.

## Falsos positivos
Si la descarga falla, Juice Shop guarda la URL tal cual como `profileImage` y es el
**navegador** quien la pide: eso no es SSRF.

## Remediación
Lista blanca de destinos, bloqueo de rangos privados tras resolver DNS y sin
seguir redirecciones.
