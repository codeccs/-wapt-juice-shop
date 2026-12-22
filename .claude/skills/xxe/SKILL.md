---
name: xxe
description: "XML External Entity. Úsalo cuando la app acepta XML, SVG, DOCX o SOAP, o un endpoint JSON tolera Content-Type XML. En Juice Shop: subida B2B en /file-upload. OWASP A05:2021."
---

# xxe

## Dónde mirar en Juice Shop
`POST /file-upload` con archivo `.xml` (interfaz B2B obsoleta). El resultado del
parseo aparece en el mensaje de error 410.

**Docker:** el procesamiento XML está desactivado en ese despliegue. Solo es
comprobable con la app ejecutada desde el código.

## Procedimiento
1. Envía XML válido sin DTD y observa si se refleja.
2. Añade una entidad **interna**: si se expande, el parser procesa DTD.
3. Solo entonces, entidad externa a un archivo no sensible.
4. Carga `references/payloads.md`.

## Límites
Nada de expansión recursiva ("billion laughs") ni `/dev/random`: son DoS.

## Falsos positivos
Que acepte XML, o que expanda una entidad interna, no demuestra XXE externo.

## Remediación
Desactivar DTD y entidades externas en el parser (`noent: false`).
