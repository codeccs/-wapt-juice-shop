---
name: caido-mode
description: Enruta todo el tráfico HTTP por el proxy Caido vía su MCP, para historial persistente, Replay y hallazgos en la UI. Úsalo siempre que Caido esté disponible.
---

# caido-mode

## Cuándo
Siempre que el MCP de Caido esté conectado. Si no lo está, cae a `curl` pero
avísalo (pierdes análisis de tráfico).

## Flujo
1. Confirma la instancia con `caido_get_instance` y el proyecto activo.
2. Antes de pegar a un host nuevo, `caido_is_in_scope` (además de `scope-checker`).
3. Envía/reenvía peticiones con `caido_send_request` / `caido_edit_request`;
   reutiliza el `sessionId` para mantener la cookie-jar de la sesión.
4. Busca tráfico con `caido_list_requests` (HTTPQL, `order:"desc"`).
5. Registra cada hallazgo con `caido_create_finding` para que salga en la UI.

## Evidencia
Cita los **IDs de la UI de Caido** (request/response) en notes, findings y report,
no las salidas crudas del MCP.

## Credenciales
`Authorization`, `Cookie`, `Set-Cookie` vuelven como `[REDACTED]` = presentes, no
ausentes. Nunca envíes el literal `[REDACTED]`. Para actuar como un usuario
capturado, usa `caido_edit_request` (reconstruye con las credenciales originales).
